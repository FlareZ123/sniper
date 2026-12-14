# Agent 89: uniform tradeoff for the residual 8-site orbit

Combining the two-arc core bound `2w_F<=c` with the endpoint-rotation tail rows yields an orbit-wide necessary inequality:

`c + 2Δ >= 52`.

This is independent of the F placement and all detailed track weights. F=07 gives it directly; F=12,23,45,56 reduce using positivity of one adjacent singleton weight; F=01,34,67 reduce using positivity of two adjacent singleton weights. The arithmetic is checked in `final-orbit-two-arc-bound-agent89.lean`.

Conditional consequence: if the circumference bound `c<=32` is valid for the entire residual orbit (not merely a branch), then every candidate must have `Δ>=10`. This does not yet exclude candidates with larger gap; the remaining task is to combine the tradeoff with positional windows and vertex-boundary cuts or establish a stronger global upper bound.
