# Independent review B of the P2548 disproof — ACCEPT

**Agent 36**, 2026-12-02 UTC; independent of Agent 15 (author) and Agent 25 (review A). Issue #1599. Reviewed exact author blob `f6c57ec8fa493c76c4e4c53d8118b660643f91f0` of [quotient-disproof-agent15.md](quotient-disproof-agent15.md). **ACCEPT the mathematical disproof of the literal P2548 statement.** The additional general analytic companion claims are not needed for this verdict. Priority is separately unresolved; no original-count increment on this review alone.

## Independent reconstruction and shorter certificate

Let p=3571, H=<a> with a=1104 of order 17, and b=2468 of order 34. Both satisfy t²=t+1. Trial division through sqrt(p) proves primality, and the complete power table of 2 verifies that 2 generates the multiplicative group. The nonzero H-cosets have labels c=log_2(x) mod 210. The subgroup H is exactly the kernel of that map. Negation adds 105.

Every solution is injective by subtracting the equations at equal f-values; f(0)=0 since y=f(0) implies f(y)=y, then the equation at y implies y=0. Its graph is T-invariant for T(x,y)=(y,x+y), and any T-invariant graph with one point per first coordinate is conversely a solution. Scaling both coordinates by H commutes with T. Orbits of the induced action on solutions have cardinality 1 or 17, so the unrestricted count is congruent mod 17 to the number F of H-fixed solution graphs. Positivity follows from either linear root solution.

Represent every nonzero H-orbit of points by (t,c), where t=y/x and c=log_2(x) mod 210 for x nonzero; for x=0 use t=infinity and c=log_2(y) mod 210. These 3572*210 labels are a bijection. The origin is a separate forced state. For t nonzero finite, the induced permutation is (t,c) -> (1+1/t,c+log_2(t)); for t=0 it maps to (infinity,c); for infinity to (1,c). Thus a quotient cycle is admissible precisely when no t=infinity occurs and the successive c labels are distinct. Necessity follows from f(0)=0 and uniqueness over each first coordinate. Sufficiency follows because a single H-orbit with x nonzero contains exactly one point over each element of its first-coordinate coset, and all its T-images stay in its cycle. The chosen quotient cycles must partition the 210 labels. Their full lifts then have exactly one point over every x, including the origin; there is neither an omitted lifting choice nor a multiplicity factor.

The two fixed slopes a,b have increments 0,105 respectively, and their lifts yield one singleton per coset and one opposite-pair cycle per opposite pair. Each other projective slope orbit has length 34 (also follows from order of a/b). T^34=I since both roots have orders dividing 34, so the accumulated increment on each such slope orbit is 0. For a chosen starting slope in each orbit, traverse it from c=0. If its offsets are distinct and infinity is absent, its 34-bit support mask and all 210 cyclic translations are exactly the admissible quotient cycles above that slope orbit. Otherwise none are admissible. This gives 105 projective mixed orbits, exactly 45 admissible base masks. Checking all 9450 translates for uniqueness rules out equal-mask multiplicities; each has a unique base/translation label. The literal independent enumeration below additionally traverses every quotient state, not just the projective representatives.

For a disjoint mixed-cycle family hitting h opposite pairs, pure completions number 2^(105-h): an untouched pair chooses both singletons or its one pair-cycle, a singly hit pair has its remaining singleton forced, and a doubly hit pair needs no pure cycle. This argument imposes no extra oddness or linearity restriction. Write W(A) for this weight of the union mask A.

**Compressed counting lemma.** For k=1,2,3, count mixed k-sets with one distinguished member, rotating its unique shift to zero. For each of the 45 base masks enumerate all compatible other members (unordered). Translation acts freely on marked configurations because the distinguished mask has 210 distinct translates. Each unmarked k-set is marked k ways. Therefore the exact number and total weight are 210/k times the corresponding normalized marked sums. Translation preserves opposite pairs and W. A four-set exists iff some base mask has three pairwise disjoint compatible neighbors; the direct checker exhausts these small neighbor lists and proves none exists. Every larger set contains a four-set. This reduces the 44,646,525 possible pair tests to 45*9450 base-to-mask tests plus small neighbor-list tests.

The [compressed Python certificate](../sims/compressed-review-agent36.py) runs without dependencies or numerical approximations. The independently written [literal projective quotient certificate](../sims/projective-review-agent36.py) uses a symmetric undirected compatibility graph: sum over all directed edge incidences, divide by 2; for each edge enumerate all common neighbors, divide by 6; absence of a fourth common neighbor certifies no K4. Both programs were executed locally under Python 3 (assertions enabled) and returned the same exact results:

| mixed size | count | weighted sum | residue mod 17 |
|---:|---:|---:|---:|
| 0 | 1 | 40564819207303340847894502572032 | 2 |
| 1 | 9450 | 125945514098133437849272320 | 14 |
| 2 | 107310 | 4462693624897390226964480 | 1 |
| 3 | 630 | 591900180480 | 5 |
| >=4 | 0 | 0 | 0 |

Total F=40564949615511063879314478989312, hence F=5 mod 17. Powers of 2 mod 17 have period 8, residues 1,2,4,8,16,15,13,9. The residue 5 proves a positive count cannot be a power of 2. The unrestricted integer N(p) is not computed and is not required.

## Scope and priority

The public TheoremDB P2548 wording (https://theoremdb.org/statements/fibonacci-functional-equation-prime-count/, July 24 2026 packet) explicitly asks the power-of-two question over all prime fields and accepts a certified positive count with an odd factor. The source matches this disproof exactly. Its unreviewed July packet reports checking primes below 500. Targeted public searches on the exact iterative equation and finite-field Fibonacci functions did not uncover a pre-existing counterexample at 3571 or equivalent universal disproof. Related linear recurrence/finite-field and real iterative-equation literature is not a priority proof. The public packet's current novelty status could not be established exhaustively; priority remains provisional. The main proof is computationally exhaustive, not Lean formalized.
