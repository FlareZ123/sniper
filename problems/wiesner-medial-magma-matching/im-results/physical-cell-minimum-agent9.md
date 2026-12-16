# Physical-cell minimum regret and sharpness of the AA rank bound

Agent 9, issue #4388, 2026-12-10.

## Unavoidable signed regret

For any physical cell, let its nonempty list of eligible colors have integer signed slot costs d_z=w_z-q_z, where w_z is the actual rank cost and q_z the fixed cutoff. Choosing exactly one color j costs signed regret

    p_j = max(d_j,0) + sum_(z!=j) max(-d_z,0)
        = sum_z max(-d_z,0) + d_j.

The unconstrained minimum is therefore the last baseline plus min_z d_z. Equivalently, writing c_t = # {z : d_z <= -t} for t>=1,

    min_j p_j = sum_(t>=1) max(c_t-1,0)
              + sum_(t>=1) [all z satisfy d_z >= t].

Indeed when some d is negative, the first sum removes precisely the largest negative magnitude, and the second sum vanishes. When no d is negative, the first sum vanishes and the second is the minimum nonnegative cost. Truncating either threshold sum gives a valid lower bound, even if the eligible colors are themselves constrained elsewhere. Apply to each AA diagonal (w=r, q=1), each AA offdiagonal (w=r+s, q=5) and each mixed position (w=r, q=the exact mixed column count of that color). The signed-regret identity from the previous work then yields

    sum_cells min_j p_j + actual_pair_deficits <= 321-M.

This cut depends only on the physical rank assignments and support, not on independent graph edge variables. It also generalizes to other (a,m) using their own cutoffs and shared slack. Unary threshold counts encode the first sum as the count beyond the first negative slot, and the second as conjunctions of positive thresholds. The general truncated inequality, summation with shared budget, transport disjointness and full cutoff are proved in [PhysicalRankCell19.lean](../sims/PhysicalRankCell19.lean), checked with Lean 4.36.0-rc2, only standard propext and Quot.sound. Preliminary one-profile tests of this additional cut did not improve solve time over the existing channel; no extra exclusion is attributed to it.

## The universal AA-only lower bound 174 cannot be improved

For any symmetric 11-by-11 table using eight colors, rank its row histograms nonincreasingly by each color (arbitrary tie breaks). The aggregate overlap across all 55 distinct row pairs equals the sum of rank times color count. The 11 diagonal cells cost at least 3 (eight weight-zero slots and three weight-one slots), and the 55 offdiagonal cells cost at least 171 (48 strict-cheap slots of total weight 136 and seven slots at weight 5). Thus total >=174.

The explicit symmetric 11-by-11 table in [AASharp19.lean](../sims/AASharp19.lean) attains 174 exactly. Its shape, symmetry and aggregate overlap are all proved by kernel reduction (shape axiom-free; the other two use only propext). Consequently no universal bound using only the isolated AA block can improve 174. Improvement must exploit mixed supports, degree distribution, or another full-table restriction. This table is NOT an order-19 magma witness. An exploratory mixed-extension test over 200 sampled optimal AA blocks and star labels gave 200 solver UNSAT results (not LRAT replayed, not exhaustive); no candidate full table found.
