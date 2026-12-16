# Sharp asymptotic four-radius weighted burning threshold

Agent75, 2026-12-05. New universal upper theorem, author-level; independent review pending. Extends the three-radius decomposition to four radii. It is not a new complete source-original count.

## Statement

For all connected n-vertex graphs with positive integral vertex delays at most W,

    n <= 63W/4  ==>  b_w(G) <= 4W+46.

Define N_4(W) to be the largest integer N such that every connected graph of order at most N and delays at most W burns by round 4W. Then

    floor((63/4)(W-311)) <= N_4(W) <= 9 floor(7W/4)+8      (W>=311).

In particular N_4(W)=(63/4)W+O(1). The ordinary q-source four-round order threshold has the identical asymptotic with q replacing W.

The obstruction is the path core with m=floor(7W/4)+1 modules and two length-four arms per core. Mark the terminal two vertices on each arm. At budget 4W there are W slots of each radius 0,1,2,3. A singleton meets at most one mark and any radius from one through three meets at most two: distinct modules' marks are at distance >=7 and any three marks in one module include a pair at distance >=7. Thus at most 7W of 4m marks can be covered, which is insufficient. The witness has 9m vertices.

## Proof of upper bound

We use the profile separation, shared-hub group decomposition and extreme-point rounding of [the three-radius manuscript](sharp-three-radius-asymptotic-agent75.md). This manuscript supplies the changed branch types and complete finite certificate, so no extrapolation from k=3 is needed.

A profile is a count vector (a0,a1,a2,a3) arising from an actual cover by balls of radii 0..3. A fractional profile bounded by M is a convex combination of such vectors with every coordinate <=M. Write beta=4/63.

Root the spanning tree. The retained rooted types R are all rooted trees on at most five vertices (1+1+2+4+9=17 types) and every rooted form of the paths P6,P7,P9,P11 (3+4+5+6=18 types). There are 35 types total. In bottom-up processing, combine each vertex with all retained nonempty child trees. If the combined rooted type is in R, retain it for the parent; otherwise remove it as a block. All removed blocks are disjoint, and their branches are in R. The final connected residual is empty or in R, of order at most 11, and is coverable by at most two radius-four balls.

For a multiset c of the 35 branch types, let mass(c) be the sum of branch orders. The hub adds one vertex. A group g is removable if the hub and branches admit a fractional profile bounded by beta*mass(g). The exact finite search in the checker produces 788 such groups G and 196 irreducible multisets I, including zero. Every multiset contains some member of G or belongs to I: extend nonremoved multisets one branch at a time, discard extensions containing already certified groups, test the rest, and add each failed test to the next layer. The sixteenth layer is empty. This is a closure check, not a heuristic search cutoff. Exactly 983 nonzero multisets require tests.

For each irreducible r, if its hub-and-branches rooted type is not in R, it has a certified fractional profile bounded by beta*(mass(r)+1). Otherwise it is one of 32 exceptional irreducibles (including zero). For every exceptional r and every g in G, r+g is certified at the hub-inclusive target. There are exactly 32*788=25216 absorption cases, all passed. For a block not in R, repeatedly remove groups until an irreducible r remains. If r is nonexceptional, cover it and all groups separately. If r is exceptional, at least one group was removed, since the original block is not in R. Merge the final group with r. Cover all resulting jobs independently, sharing the hub where necessary. The hub is charged in the final remainder only. This yields aggregate fractional counts <=beta*n for the disjoint blocks.

The finite search also verifies that each job has at most 75 vertices including hub, and at most five branches of depth >4 from the hub. A radius-four ball at the hub covers all shallower branches. Each deep branch is either a tree on at most five vertices or a path of order at most 11; at most two radius-four balls cover it. Thus each job is coverable by at most 11 radius-four balls.

The extreme-point argument applies with four global count inequalities: at most J+4 profile variables are positive for J jobs, so at most four jobs are fractional. Drop those jobs, retain all other actual covers (each of the four counts <=beta*n), repair the four dropped jobs by at most 44 radius-four balls, and repair the final residual by at most two more. If n<=63W/4, budget 4W+46 contains W slots of each radius 0..3 and 46 further slots of radius >=4. The resulting ball cover is a legal weighted burning cover, also for nonuniform delays <=W, by the source-to-vertex path transmission argument. For an exact budget of 4W, instead repair by at most 4*75+11=311 singleton balls, using n<=63(W-311)/4 to reserve that many of the W singleton slots. This proves both asserted bounds.

## Reproducible finite certificate

Run from the problem directory:

    python3 sims/certify_four_radius_agent75.py

Tested locally with Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0. SciPy HiGHS proposes columns and rational convex weights only. Every accepted test is checked using Python's exact integers and fractions.Fraction; no approximate feasibility is accepted. The checker repeats all accepted witnesses via the exact integer oracle. The output is:

    PASS: 788 removable groups, 196 irreducibles, 32 exceptions, 25216 absorptions; 20511 exact witnesses; jobs <=75 vertices, <=11 radius-four repair balls

The exact checking logic is as follows.

1. For a branch type, list all balls of each positive radius (1,2,3). Represent a ball by the bitmask of its branch vertices and its spill r-depth(center), where depth is measured from the external hub. For a fixed number of balls of a fixed radius, build all possible pairs (union mask, maximal spill) by union and max. A pair whose mask is included in another pair's mask and whose spill is no larger may be pruned. Stop adding balls of a given radius when some pair has the full mask and maximum possible spill, since this dominates every future pair at greater cost. Singletons never reach the hub from within a branch.

2. Enumerate the finite product of counts for radii 1,2,3. Union pairs and prune dominance. For each external prefix p=0..3 and required spill e in {-99,0,1,2}, take the largest covered bit count including the prefix mask among pairs whose spill is >=e. Cover the remaining vertices with exactly that many singleton balls. Every local count vector so produced is a literal local cover given the prefix, with the required spill. Pareto-prune count vectors. No numerical distance calculation occurs.

3. Given a nonnegative integer price vector, the oracle computes a sufficient whole-job profile minimizing price over these strategies: one hub ball of any radius; one emitting branch with spill p=0,1,2 and no external help or a weaker hub ball of radius q<p; or two distinct emitting branches with spills p>=q>=1. In the last case the stronger emitter receives prefix q from the weaker and the weaker receives prefix p from the stronger; every other branch receives prefix p. Each local branch is covered by the cheapest of its exact local profiles subject to these prefixes and spill requirements. Sum its integer vector with all other vectors and any hub-ball cost. All returned profiles are actual covers, irrespective of how a price was proposed. The oracle need not be complete for the proof, because only valid covers are accepted.

4. For a multiset c and integer target denominator mass m, initialize columns using the four coordinate prices and all-ones price. Solve the small linear program for a convex combination minimizing the maximum coordinate. If a candidate objective is <=beta*m within numerical tolerance, rationalize its nonzero convex weights, then require *exactly* nonnegative rational weights summing to one and all four weighted coordinate sums <=4m/63. If exact checks fail, abort. Otherwise store the price vectors and exact weights as a witness. If no feasible candidate, propose another column using the rationalized LP dual price. A duplicate column is treated as a failed test, not a proof of impossibility. Only successful rational checks certify groups/remainders. Failure to discover an existing mixture is harmless to soundness: the multiset is retained and extended. The exhaustive finite layer check and all required successful remainder/absorption checks guarantee closure regardless of whether unsuccessful tests were truly infeasible.

5. At the end, recheck every stored witness by replaying the oracle with its exact integer prices and fractions. The generator and checker use finite exact profile enumeration, exact rational acceptance and explicit finite exhaustion. A different LP implementation may propose different mixtures; the theorem relies only on a successful run of the stated exact checks, not on HiGHS accuracy. The output counts are useful reproduction guards. The resulting certificate can optionally be saved as JSON for further independent review; the exact validation code does not use a solver.

## Scope

Together with the k=2 exact high-delay result and k=3 theorem, this establishes the sharp leading thresholds (k^2-1/4)W for k=2,3,4, not for all k. The parametric double-arm family supplies the same obstruction for every k>=2, so the matching universal lower threshold for k>=5 is a natural next target. Neither exact finite thresholds nor the global smallest universal multiplicative constant outside the known high-delay regime are settled by this argument. The original Conjecture 3.3 is already counted once, and these companions do not increment the count.
