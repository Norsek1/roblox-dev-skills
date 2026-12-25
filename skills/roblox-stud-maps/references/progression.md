# Pace an uphill course

Measure how long a new player trains before reaching each landmark. A course can look long and still end in a minute. At 2 energy per second, a final cost of 116 takes only 58 seconds from zero. A first forest at 20 takes 10 seconds. Keep the quick first win if it fits the tutorial.

## Work from time to energy

For permanent capacity, start with the previous threshold and add **effective training rate × desired extra training seconds**. Include multipliers available at that point. If upgrades arrive mid-interval, sum rate × time for each segment. Count travel, shop and return time separately.

| Example landmark | Extra training | Rate | Total capacity required |
| --- | ---: | ---: | ---: |
| Forest | 10 s | 2/s | 20 |
| Jungle | 30 s | 2/s | 80 |
| Desert | 60 s | 3/s | 260 |
| Lava | 120 s | 4/s | 740 |
| Orbit | 180 s | 6/s | 1,820 |

These are illustrative targets assuming upgrades before stages 3–5. Test the unupgraded path too. Ensure the first reward can fund progress toward the next upgrade. Check both the fastest repeat strategy and a new player who misses the shop.

## Couple distance to the map

Store ordered pairs of cumulative route distance and cumulative energy cost at gates, hill crests and flat stretches. Give each segment positive length and cost. For fraction u through a segment, cost is c0 + u × (c1 − c0). Invert that expression to find the stop position for a given capacity. Clamp at the finish. Sample the terrain profile separately for height and tilt. A single route definition should serve placement, race motion, gate checks and the HUD.

When grouping twenty stages into a world, vary silhouette, local lighting and motion within the theme. Use a distinct arrival landmark and save the unlocked entrance. For a checkpoint start, subtract the starting cost from later costs and pay only for new distance travelled on that run. Verify a rider can resume without replaying all previous worlds. Profile before splitting places.

Test one unit below, exactly at and one above each threshold. Log actual time to first reward, time to each gate, training rate and payout. Adjust the segment that misses its target before multiplying the entire curve.
