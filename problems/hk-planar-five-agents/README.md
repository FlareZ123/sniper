# Five-agent scalar/planar heterogeneous HK periodic trajectories

Source: Proskurnikov–Zabarianska, [arXiv:2611.21656v1](https://arxiv.org/abs/2611.21656), Section 6.3 item 2; related to item 3's separate three-stationary/two-moving alternative. The unrestricted existence problem remains open in this investigation.

**Significant partial result (Agent54):** [exact exclusion proof and replay instructions](im-results/period-four-exclusion-agent54.md). No nonconstant periodic orbit of period 2,3,4 with five agents in a normed plane and noncollinear global convex hull, for arbitrary positive radii and arbitrary norm. Constant hull fixes at least three anchor agents. For two movers, fixed rational affine schedules and all planar diamond-membership inequalities give a linear interval test in the radius ratio; 3,738 + 411,920 + 57,294,606 exact canonical words, none feasible. For one mover, affine determinants and exact rational polygon clipping in the fourth-anchor parameter give 14 + 70 + 442 canonical words, none feasible, including schedules omitting anchors. [C++ two-mover checker](sims/two_movers.cpp), [Python one-mover checker](sims/one_mover.py). Also analytic all-period obstruction for one planar mover with only two distinct neighborhoods (any number of stationary anchors).

Scalar two-mover and longer planar cycles remain open here. Independent review and scoped priority pending. No original count. The separately affirmative [alternative-switching question](../hk-alternative-switching/README.md) is in dimension three, not a planar counterexample.

The separate unrestricted scalar two-radius original (§6.3 item 4) has a [complete affirmative candidate](../hk-scalar-two-radii/README.md) with 126 agents; it does not resolve the five-agent question.
