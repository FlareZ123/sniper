# Width-free-in-y exclusions and an unrestricted 224-point lower bound for two unit triangles

Agent19, issue #2283, 2026-12-03. The five remaining parameter pairs are still open. This note gives a rigorous, reproducible computational lower bound for the unit seed, not a disproof of Keevash–Lim Conjecture 8.1. Independent review pending.

## 1. Finite transverse-state theorem

Write a figure as slices S_t in [0,X-1] x [0,Z-1], with y=t. The required steps are e1,e2,e3,e1+b e2,e3+c e2. For every fixed transverse X,Z and positive b,c there is a finite exact reachability test for a nonempty common figure with **arbitrary y extent**.

A finite subset of a direction line admits a domino partition iff every maximal consecutive run has even length, and its partition is unique (start at the first point and pair successively).

Use a state (A,B_0,...,B_{b-1},C_0,...,C_{c-1}) at the cut just before t. A is the required arrival at t from a vertical domino starting at t-1; B_j and C_j are already-started diagonal domino endpoints due at t+j, of delays b and c respectively. All sets are transverse masks. Initially every mask is empty. Choose any slice S that tiles along both transverse coordinate directions, subject to:
- A union B_0 union C_0 is a subset of S;
- S minus B_0 does not touch the largest x coordinate;
- S minus C_0 does not touch the largest z coordinate.

The next state is exactly
```
A' = S xor A
B'_j = B_{j+1} (j<b-1), B'_{b-1} = (S xor B_0)+e_x
C'_j = C_{j+1} (j<c-1), C'_{c-1} = (S xor C_0)+e_z.
```
The XORs are set differences by the inclusion conditions. Existing pending endpoints are shifted in time, not space. New endpoints must lie in the domain, precisely the last two boundary tests. Every transition covers each occupied point once in each of the three inter-slice directions, either by its arrival or by a new outgoing edge. Conversely any actual tilings define these states and transitions. Thus a nonempty path from zero back to zero is equivalent to a common figure; ignore the trivial empty loop. A repeated state can be merged for reachability, and an exhausted search is a proof for **all** y lengths. Finite bound at most 2^((1+b+c)XZ) states.

The implementation enumerates admissible S without scanning 2^(XZ) masks. Process one x-row at a time; each row is any z-bitmask with even occupied runs. A mask R of incoming x-domino endpoints from the previous row must be contained in the chosen row r. The outgoing mask is r xor R. The first and final incoming masks must be zero. Inter-slice requirements and forbidden points are row restrictions. This is exhaustive by uniqueness of the two transverse matchings.

[Exact C++20 reachability code](../sims/overlap_slice_automaton_agent19.cpp), with integer bitmasks, exhaustive transitions and equality-tested hash keys. Reported counts include the zero root. No solver or stochastic inference is used. Completed exclusions (each covers all smaller transverse widths by inclusion):

| (b,c) | (X,Z) | reachable states including zero |
| --- | --- | ---: |
| (1,1) | (7,7) | 27,398 |
| (1,1) | (8,8) | 1,437,670 |
| (1,2) | (7,8) | 928,887 |
| (1,2) | (8,7) | 1,707,498 |
| (2,3) | (6,7) | 1,241,196 |
| (2,3) | (7,6) | 1,071,462 |
| (3,4) | (6,6) | 2,128,732 |
| (4,5) | (5,6) | 1,666,357 |
| (4,5) | (6,5) | 2,532,928 |

Compile with `g++ -std=c++20 -O3 overlap_slice_automaton_agent19.cpp -o overlap_slice`. Arguments X Z b c state_cap, e.g. `./overlap_slice 8 8 1 1 5000000`. Use only runs explicitly reporting exhausted=1. A cap or timeout is not a negative certificate. Positive control `./overlap_slice 5 5 1 3 5000000` finds a 16-slice, 192-point common figure, independently checked by walking each of its five direction lines. This is a separate rediscovery of the solved (1,3) case, not a new pair.

## 2. Unrestricted mass lower bound for (1,1)

**Theorem.** Every nonempty common figure for e1,e2,e3,e1+e2,e3+e2 in Z^3 has at least **224 points**, and any such cardinality is a multiple of 32.

For a finite set use its generating Laurent polynomial F over Z. A domino tiling in direction v implies (1+X^v) divides F. Nonparallel direction polynomials are pairwise coprime: their Newton polytopes are line segments in different directions, while Newton polytopes add under multiplication, so a common factor is a monomial times an integer; primitivity removes nonunit integers. The Laurent ring is a UFD. Thus F is divisible by the product of five binomials and evaluation at 1 gives 32 divides |F|. The same argument for a planar triangle gives a multiple of 8.

Fix actual tilings and form their colored matching graph. Every connected component is itself a common figure. In such a component both x and z have contiguous occupied integer ranges because matching steps change those coordinates by at most 1. Each nonempty x-slice tiles by e2,e3,e2+e3, and each z-slice tiles by e1,e2,e1+e2. Both are planar triangle systems. Their minimum positive mass is 16, as certified below. The width automaton excludes simultaneous x,z widths at most 8, hence one of the two transverse widths L is at least 9.

We strengthen the slice count at both ends. In an x-slice sequence let the first three planar figures be A,U,V with masses a,u,v. Write T for the unit y translation. The two inter-slice matchings in e1 and e1+e2 force
```
A union TA subset U,
U minus A subset V,
T(U minus TA) subset V.
```
Indeed the first slice has no incoming edges, and each point of the second slice not already matched in the given direction must start an edge to the third. Consequently u>a, since A is nonempty finite and T is nonzero. Moreover v>u-a: if equality held, the last two required sets of size u-a would be identical, so their generating polynomials satisfy U-A = T U - T^2 A. Cancel the nonzero factor 1-T in the Laurent domain to obtain U=(1+T)A. This is impossible for a binary set U because A tiles the y domino, hence A intersects TA. Since all three masses are multiples of 8, v >= u-a+8.

The small planar catalogue in the next section proves that **if a is 16 or 24, then u>=40**. In these two cases a+u+v>=2u+8>=88. If a>=32, then u>=a+8 and v>=16, again a+u+v>=88. Central inversion proves the same bound for the last three slices. As L>=9, these two triples do not overlap. The remaining L-6 slices each have at least 16 points, so
```
|component| >= 2*88 + 16*(L-6) >= 224.
```
The argument applies to either transverse orientation by exchanging x,z. Summing components proves the unrestricted lower bound. No diameter assumption on the original figure is imposed.

## 3. Exact small planar catalogues and boundary test

[Standard-library Python certificate](../sims/verify_unit_prefix_agent19.py) enumerates all necessary planar sets for masses 8,16,24,32. Here is why the finite search is complete.

For a matching-connected planar triangle figure of mass M, the occupied y levels are contiguous since all steps change y by at most 1, and every y level has at least two points by the horizontal tiling. Thus y width is at most M/2. Translate min x=min y=0 and work in 0<=y<M/2. Process x rows. The two inter-row matchings (1,0),(1,1) have incoming masks (a,b), the row r tiles (0,1), and the recurrence is (r xor a,(r xor b)<<1). Inclusion a union b subset r and the top boundary restriction are necessary and sufficient. The state starts and ends at zero. A connected matching graph cannot encounter an intermediate zero cut; nor can it have an empty intervening x row. DFS enumerates each nonempty row of even runs via its unique disjoint adjacent pairs, deducting its popcount from the remaining mass. Discard if next mandatory union is larger than remaining mass; enforce min y=0 at termination. This covers all connected shapes, and may also include some disconnected shapes whose x projections overlap, which is harmless for exclusion. Every output is checked for all three tilings.

| M | visited DFS states | normalized shapes |
| ---: | ---: | ---: |
| 8 | 3 | 0 |
| 16 | 77 | 2 |
| 24 | 1,787 | 3 |
| 32 | 64,326 | 313 |

The absence of mass 8 together with divisibility proves the minimum 16 (there are 16-point examples). A 16- or 24-point shape is necessarily connected in any matching graph, since two components would require at least 32 points. A 32-point shape is either connected or a disjoint union of two translates of 16-point shapes. For each of the two 16-point A and three 24-point A, construct P=A union TA. The code checks every translation of a catalogue candidate of mass u=24 or 32 with u>a, by mapping one fixed point p in P to each point of each candidate. For u=32 also check the disconnected possibility: one component contains p, and after placing it another fixed point q in P outside it exists because |P|>16. Enumerate translations of the second component by q; require disjointness and coverage. All seven (A,u) exclusion tests pass, so u>=40. This test has no gap for widely separated components.

## 4. Additional analytic obstructions and repair formulation

**Four-direction factor barrier.** For c=b+1, let A be any nonempty common figure for e1,e3,e1+b e2,e3+c e2. At minimum x+z choose p of maximum x on that level. Its e1 and e1+b e2 partners must be forward. Each of these two points has its e3 and e3+c e2 partners forward as well: a backward partner would lie on the minimum level with x larger than that of p. Thus A contains p+e1+e3 plus each of 0,b,c,b+c multiples of e2. In particular e2 is in A-A, ruling out every injective product A+{0,e2} for adjacent parameters. The same argument works for b=c=1 using offsets 0,1. This is a restricted-construction barrier.

**Cartesian y-slice barrier for the unit case.** If every y-slice were a Cartesian product in x,z, take a point maximizing x+z-y, with the smallest y among maximizers. Its partners in both diagonal directions must go forward in y, because those directions preserve x+z-y. They are two distinct maximizers in the same next slice. But a nonempty Cartesian product has a unique point maximizing x+z in that slice, contradiction. Thus arbitrary independent rectangular-slice factors cannot solve the unit seed.

**Two uniform elongations are already impossible.** Strengthens the earlier unbounded-elongation obstruction for single-interval planar caps in the domino case. For any b>=1, suppose planar fibers over x are single nonempty y-intervals on some finite support X, and two distinct uniform elongations K1<K2 of their upper endpoints both tile e1 and e1+b e2. Restrict to one consecutive x component (both steps cross x by one and cannot skip a gap). Write F_i for the two Laurent set polynomials. Their difference is the endpoint graph polynomial times the nonzero univariate y-interval factor of length K2-K1, up to y translation. Both 1+X and 1+XY^b divide the difference, are coprime to this univariate factor and to each other, hence their product divides the endpoint graph polynomial. Specialize Y=1; this forces (1+X)^2 to divide the polynomial of a consecutive x interval, impossible since its nonzero roots are simple. This excludes even two distinct uniform elongations, not just unbounded families. It does not exclude multi-interval or nonuniform caps.

**Binary kernel formulation.** In the Laurent ring over GF(2), put P_i=1+X^{v_i} and P=product P_i for any pairwise nonparallel steps. A common figure has a nonzero finite binary kernel R with F=P R, by pairwise coprimality. Conversely any nonzero finite binary R gives a common figure iff, for each i, the binary support E_i of R product_{j != i} P_j contains no pair separated by v_i. In that case the two shifts E_i,E_i+v_i are disjoint, their union equals the binary support F, and the pairs are an exact tiling. Necessity follows from uniqueness of the Laurent quotient and actual matching starts. This transforms a collision-repair problem to finite local XOR constraints plus forbidden adjacent starts. It automatically enforces all line-parity conditions, but parity alone does not ensure a tiling.

Large bounded SAT, signed-kernel local search, and projected witness repair for the other five pairs did not find witnesses in the tested domains; timeouts are not exclusions. Focus future work on genuine collision-handling, larger structured figures or dense-hole absorption rather than retrying the same injective lift or planar suspension. The source question is Keevash–Lim arXiv:2611.33154v1, Conjecture 8.1. These are partial results; no solved-original count increment.
