# Strike Rotation Implementation - Cricket Scorecard

## Overview
Automatic strike rotation has been implemented in the cricket scorecard based on official cricket rules. The system now intelligently manages batsman positioning throughout the match.

---

## Implementation Details

### 1. **Strike Rotation Rules Implemented**

#### Rule 1: Odd Runs Rotation
- **When:** Batsman scores 1 or 3 runs off the bat
- **Action:** Strike automatically rotates to the other batsman
- **Code Location:** Ball entry endpoint, `runs_off_bat === 1 || runs_off_bat === 3`

#### Rule 2: Even Runs - No Rotation
- **When:** Batsman scores 2, 4, or 6 runs off the bat
- **Action:** Strike remains with the same batsman
- **Code Location:** Ball entry endpoint, implicit (no rotation applied)

#### Rule 3: Over Completion Strike Rotation
- **When:** 6 legal balls have been bowled
- **Action:** Strike automatically rotates between striker and non-striker
- **Code Location:** Ball entry endpoint, `legalBallsInOver === 6 && isLegal`

#### Rule 4: Legal Ball Tracking
- **Wide Balls:** Do NOT count as legal deliveries for over completion
- **No-Balls:** Do NOT count as legal deliveries for over completion  
- **Legal Balls:** Regular deliveries and boundaries count toward over completion
- **Code Location:** `isLegal` flag determines if ball counts

#### Rule 5: Wicket Handling With Proper Batsman Placement
- **When striker out:** New batsman comes on non-striker end
- **When non-striker out:** No position change needed
- **Automatic Action:** Previous non-striker becomes new striker (unless over ends)
- **Code Location:** New endpoint `/set-new-batsman`

#### Rule 6: Partnership Tracking
- **Automatic tracking:** Partnership runs and balls are maintained
- **Reset on wicket:** When new batsman comes, partnership stats reset
- **Code Location:** Match state updates with `partnership_runs` and `partnership_balls`

---

## Database Updates

### New Columns in `match_state` Table
```sql
-- From migration 0002_bowler_tracking.sql
legal_balls_this_over INTEGER DEFAULT 0    -- Tracks legal balls in current over
current_over_number INTEGER DEFAULT 0      -- Tracks which over is being bowled
over_completed_alert INTEGER DEFAULT 0     -- Alert for UI when over completes
```

---

## API Endpoints

### 1. Ball Entry Endpoint (Enhanced)
**POST** `/api/matches/:id/ball`

**Request Body:**
```json
{
  "innings_id": 1,
  "over_number": 1,
  "ball_number": 1,
  "bowler_id": 5,
  "batsman_id": 10,
  "non_striker_id": 11,
  "runs_off_bat": 1,
  "extra_type": null,
  "extra_runs": 0,
  "is_wicket": false,
  "wicket_type": null,
  "dismissed_player_id": null,
  "fielder_id": null,
  "commentary": ""
}
```

**Response includes:**
- Updated innings data
- Auto-rotated striker/non-striker based on runs
- Legal balls count in current over
- Commentary auto-generated

**Strike Rotation Logic:**
- 1 or 3 runs → Automatic strike rotation
- 2, 4, or 6 runs → Striker remains same
- 6 legal balls → Automatic rotation at over end
- Wides & No-balls → Not counted for over completion

---

### 2. Set New Batsman Endpoint (New)
**POST** `/api/matches/:id/set-new-batsman`

**Request Body:**
```json
{
  "new_batsman_id": 12,
  "innings_id": 1,
  "team_id": 1
}
```

**What it does:**
- Adds new batsman to batting scorecard if not present
- Previous non-striker becomes new striker
- New batsman placed on non-striker end
- Partnership tracking resets
- Updates batsman status to "batting"

**Response includes:**
- Updated match state with new striker/non-striker
- Player names and images for UI display

**Usage:** Call this immediately after wicket is recorded

---

### 3. Complete Over Endpoint (New)
**POST** `/api/matches/:id/complete-over`

**Request Body:**
```json
{
  "innings_id": 1
}
```

**What it does:**
- Validates that exactly 6 legal balls have been bowled
- Confirms strike has been rotated (done automatically by ball entry)
- Resets legal balls counter for next over
- Returns updated match state for UI refresh

**Status Codes:**
- `200`: Over successfully completed, strike rotated
- `400`: Over not complete (returns balls bowled count)
- `404`: Match state not found

**Response includes:**
- Message indicating strike rotation
- Updated match state with new striker/non-striker

---

## Match State Tracking

### Fields Updated Automatically

```typescript
// In match_state table:
striker_id              // Current striker
non_striker_id          // Current non-striker
current_bowler_id       // Bowler for this over
legal_balls_this_over   // Count of legal balls (0-6)
current_over_number     // Which over is being played
partnership_runs        // Runs in current partnership
partnership_balls       // Balls in current partnership
balls_in_current_over   // Redundant field (maintained for compatibility)
```

---

## Strike Change Scenarios

| Scenario | Runs | Action |
|----------|------|--------|
| Single run | 1 | Rotate ✓ |
| Two runs | 2 | No rotation |
| Three runs | 3 | Rotate ✓ |
| Four runs | 4 | No rotation |
| Six runs | 6 | No rotation |
| Over end | 6 legal balls | Rotate ✓ |
| Wicket - Striker out | N/A | New batter on non-striker end |
| Wicket - Non-striker out | N/A | No position change |
| Wide ball | - | Not counted for over completion |
| No-ball | - | Not counted for over completion |
| Bye (1 run) | 1 | No rotation (extra, not off bat) |
| Leg-bye (1 run) | 1 | No rotation (extra, not off bat) |

---

## UI Integration Points

### Real-Time Updates Required

The UI should:
1. **Instantly update striker/non-striker display** when:
   - Ball is recorded (check `match_state.striker_id` and `match_state.non_striker_id`)
   - New batsman is set
   - Over completes

2. **Show legal balls count:**
   - Display from `match_state.legal_balls_this_over` (0-6)
   - Reset visually when new over starts

3. **Show partnership stats:**
   - Display `partnership_runs` and `partnership_balls`
   - Reset when wicket falls and new batsman comes

4. **Visual indicators for:**
   - Current striker (highlight/border)
   - Current non-striker
   - Legal balls progress bar in over
   - Strike rotation animation

### Recommended API Calls from Frontend

```typescript
// After recording a ball
const ballResponse = await POST('/api/matches/:id/ball', ballData)
// Update UI from ballResponse.innings and ballResponse.data

// After a wicket, set new batsman
const newBatsmanResponse = await POST('/api/matches/:id/set-new-batsman', {
  new_batsman_id: nextBatsman.id,
  innings_id: innings.id,
  team_id: innings.team_id
})
// Update UI: striker and non-striker from newBatsmanResponse.data

// Optional: Confirm over completion
const overCompleteResponse = await POST('/api/matches/:id/complete-over', {
  innings_id: innings.id
})
```

---

## Cricket Rules Compliance

✅ **Rule 1:** Odd runs (1, 3) rotate strike  
✅ **Rule 2:** Even runs (2, 4, 6) keep striker  
✅ **Rule 3:** Over completion (6 legal balls) rotates strike  
✅ **Rule 4:** Wicket handling (new batsman on non-striker end)  
✅ **Rule 5:** Wides and No-Balls NOT counted for over completion  
✅ **Rule 6:** Strike changes only on legal balls  
✅ **Rule 7:** Partnership tracking maintained  

---

## Error Handling

The implementation includes robust error handling:

- Invalid match ID → 404 error
- Invalid innings → 404 error
- Incomplete over → 400 error with ball count
- Database errors → 500 with error message
- SQL injection prevention via parameterized queries

---

## Performance Considerations

- **Indexed queries:** `match_state` is accessed frequently, optimized
- **Atomic updates:** Strike rotation happens in single transaction
- **Legal ball tracking:** Minimal overhead with simple counter
- **Partnership tracking:** Updated alongside strike rotation

---

## Testing Recommendations

1. **Test 1 run:** Verify strike rotates
2. **Test 3 runs:** Verify strike rotates
3. **Test 2, 4, 6 runs:** Verify strike stays
4. **Test 6 legal balls:** Verify automatic rotation
5. **Test wicket with wicket remaining:** Verify new batsman on non-striker end
6. **Test wide balls:** Verify not counted for over
7. **Test no-balls:** Verify not counted for over
8. **Test partnerships:** Verify reset on wicket

---

## Future Enhancements

- [ ] Automatic bowler change at over end
- [ ] Automatic next bowler suggestion
- [ ] History of strike changes with reasons
- [ ] Statistics: Most active partnerships
- [ ] Animated strike change indicators
- [ ] Batch over completion for catch-up scoring

---

## Version History

- **v1.0** (March 4, 2026): Initial implementation with all cricket rules

---

## Support

For issues or questions about the strike rotation logic:
1. Check the test scenarios above
2. Review the API responses for `legal_balls_this_over`
3. Verify `match_state` is properly initialized
4. Check for SQL migration errors (ensure migration 0002 is applied)
