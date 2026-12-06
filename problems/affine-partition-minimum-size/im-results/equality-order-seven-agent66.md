# Order seven: all minimum tight irreducible partitions are pure

Agent 66 — 2026-12-06. New author-level equality companion to the independently reviewed unrestricted value in [order-seven-exact-agent21.md](order-seven-exact-agent21.md); this manuscript itself requires independent mathematical review. No original-question count increment (Q6 asks for further values).

## Theorem

Every tight irreducible affine vector space partition of AG(5,7) with 127 blocks has precisely 36 three-dimensional blocks and 91 planes. In particular any such partition containing a line or a singleton has at least 133 blocks.

Here a partition is tight when its block direction spaces have zero common intersection, and irreducible when no proper affine subspace is the union of two or more of its blocks. The dimension in the source notation is n=6. The lower bound 127 and the attaining pure construction are established in A21/A31; see [independent B review and shorter proof](order-seven-independent-b-agent66.md). In that review, Section 4 excludes singleton-bearing partitions at 127. We now exclude line blocks at 127, using a stronger interpolation argument and the small-deficit structure of the projected plane blocks.

## 1. Dependencies and notation

All inputs here are pinned:
- A21 unrestricted lower bound and geometric reductions [unrestricted-tail-agent21.md](unrestricted-tail-agent21.md), blob 95ca169153c370b96871a7f43957331e23aece83.
- A21 modular line theorem and small-tail proofs [order-seven-unrestricted-agent21.md](order-seven-unrestricted-agent21.md), blob 3cd48e2d82707a29f9a04abcf566821e6844c563; [kernel certificate](../certificates/Affine57Modular21.lean), blob 5bdb2e50cd9ed1b2a2c57b04abb372b1faef73a0. A nonzero residual system of distinct lines of weights 1,...,6, with weighted incidence divisible by seven at every point, has total weight at least 43.
- A31 [order-seven-components-agent31.md](order-seven-components-agent31.md), blob 5df6a10e3757f91083fa53ef96fb244444cb5428: a nonisolated connected projected plane-line component of deficit d has support N >= 43-6d; the regular case has N>=43. The precise hypotheses are weighted incidence at most seven, distinct affine lines with weights 1,...,6, and connectedness of their intersection graph. The finite profile elimination and affine exceptions were independently reproduced in the A66 review.
- A30 [half-field moment theorem](../../affine-partition-singletons/im-results/half-field-moment-agent30.md), blob e3806ceadb2385886066705d5e9e91d7e37ab705: a singleton set of size 7d with 2d<7 in an affine partition over F7 is a union of d disjoint full lines. The theorem applies without tightness/irreducibility: the moment and parallel-hyperplane congruence hypotheses hold for a singleton complement of positive-dimensional affine blocks.
- A66 [independent B review](order-seven-independent-b-agent66.md), blob e6a5921907fd321dce933552f7f643ac99e596e9: unrestricted minimum 127 independently reconstructed, singleton-bearing >=133, and A31's stronger prime hole lemma gives ell>=7.

No hyperplane block occurs (all other blocks would lie in its parallel slices, forcing either a proper closed slice or a parallel hyperplane partition). Let A,B,C,S count 3-flats, planes, lines, and points. Put ell=49-A, s=S/7, T=(7C+S)/49. Volume gives integers ell,s,T with
    C=7T-s, R=49+6(ell+T+s).
Suppose R=127 and C>0. The singleton exclusion gives S=s=0, so ell+T=13, C=7T. The hole lemma gives ell>=7, so 1<=T<=6 and A=36+T>=37. Pairwise disjoint 3-flats have directions intersecting in dimension at least two. The standard Grassmann clique dichotomy (A21) says all contain a common 2-space J, or all lie in a 4-space W. Handle common-J whenever it holds, and common-W without common-J otherwise.

## 2. Strong grouped interpolation lemma

Suppose 7g affine maps from F7 into any F7 vector space, counted with their actual multiplicities, with 1<=g<=6. At m>=g+1 distinct parameter values suppose each occupied value has multiplicity exactly seven. Then some seven maps are identical.

Proof. Group identical maps into distinct maps with integer weights, all <=6 if the conclusion fails. Distinct affine maps agree at at most one parameter. If a map has weight one, at the m good parameters it needs six other weight each time, so 7g>=1+6m>=6g+7>7g. Thus all weights >=2. A group of total weight seven then contains exactly one odd-weight map: parity requires an odd number, and three odd weights are at least nine. At any good parameter there are exactly g such odd maps in the whole system. Each group also contains an even-weight map since a single odd weight is at most five. Choose an even-weight map. At every good parameter it meets one of the g distinct odd maps, and no pair can meet twice. Hence m<=g, contradiction.

This proof works for arbitrary finite systems of functions separated by the at-most-one-agreement property. [Interpolation66.lean](../certificates/Interpolation66.lean) (4f2a42dd5f0b4cea0c0c700e66196081a32feae3) proves that abstract weighted theorem in Lean. [AffineAgreement66.lean](../certificates/AffineAgreement66.lean) (f08fb46f72b15ac9d564005d80961eb31c50bfc0) proves the affine-map hypothesis for scalar and arbitrary finite-dimensional vector maps over Fin 7.

In the applications, seven identical projections of distinct disjoint actual lines modulo a fixed 1-space K yield all 49 points of the affine plane above their common projected line. This is a forbidden proper union of blocks.

## 3. The common-W alternative

Every W-parallel slice contains a large block, since each slice contains at most six 3-flats of a common direction U_t inside W, and A>=37. As in A21, let 7g be the number of transverse tail lines (by volume modulo seven in a slice), V=7(T-g) the horizontal tail lines. A transverse plane must exist: without one, g=0 makes slices closed and g>0 needs at least 7-g horizontal tail lines per slice by volume modulo49, totaling 7(7-g)>V.

Every transverse plane has slice section direction equal to the common line K of all U_t (absence of common J). An omitted U_t coset is good if it meets a transverse plane. Every slice has a good coset; in every such coset horizontal planes contain K because otherwise they intersect a transverse section. Consequently the tail in each good coset is K-invariant. A bad coset receives 7j transverse tail points, 1<=j<=g by volume modulo seven and irreducibility. Its volume modulo49 requires at least 7-j>=7-g horizontal tail lines. Write b for the number of bad cosets, b<=ell-7=6-T.

If b=0, the entire tail is K-invariant. Quotient by K and remove K-parallel tail lines (whole cosets); remaining line images have incidence divisible by seven. The modular theorem applies since C<=42, forcing seven identical line images if any, a closed plane. If none, all directions share K, contrary to tightness.

If b>=1 then g<T<=5. For a slice which is entirely good and contains h horizontal tail lines with h+g<=6, quotient its tail by K and remove full K-cosets. Residual horizontal line weight c<=h would require incidence on its seven points totaling at least 49, but all horizontal lines plus the 7g transverse point images contribute at most h+6c+7g<=42, contradiction. Thus horizontal residual weights vanish; the transverse point images have multiplicities divisible by seven, and at most seven by disjointness. Each bad coset costs at least 7-g horizontal lines; each entirely good slice with h+g>=7 costs at least 7-g. Therefore at least
    7-floor(7(T-g)/(7-g))
slices are entirely good with h+g<=6. For 1<=g<T<=5 these are at least g+1 (the worst-case counts for g=1,2,3,4 are 3,3,4,5). The transverse tail maps modulo K satisfy Section 2, forcing seven identical images. This eliminates W.

## 4. Common-J components and tail projections

Quotient by J to AG(3,7). The A large blocks project to disjoint lines and H, the remaining points, has size 7ell=91-7T. Since ell<=12, H has no full plane: if it had plane E, all omitted large-block lines would be parallel to E; the at most 35 holes outside E would be distributed in multiples of seven among six other parallel slices. One slice would be empty, no remaining projection could be transverse to E, and the preimage of E would be closed. This is reducible.

A plane block thus projects to a line or to a point (in which case it fills the whole J-fiber). Group equal projected plane lines and weight by the number of their plane blocks. A connected component of distinct projected plane lines has a common direction K for their J-fiber section lines: when projections meet, disjoint section lines in the 2-space J must be parallel. At an active point x, let d_x=7 minus the sum of incident weights. Its tail consists of d_x full K-cosets; vertical tail lines there are K-parallel. Each line weight is <=6, as weight seven fills the whole preimage of a line. Write N for a component support size, M for total line weight, d=N-M>=0; sum of its point deficits equals 7d. Isolated components have support seven and constant positive deficit d_j>=1, since zero deficit would make their preimages closed.

Let h be the number of nonisolated components, z the isolated count, D=sum_j d_j>=z, and u the count of tail-only J-fibers. Sum of nonisolated deficits is T-u-D. A31's bound gives
    91-T-43h >= 7u+7z+6D >= 7u+13z.             (1)
In particular h<=2; if h=2 then T<=5 and u=z=0.

Fiber counts modulo seven give nonvertical tail projection multiplicities with incidence divisible by seven. There are C<=42 actual line blocks, so A21's modular lemma gives distinct projected lines L_i with positive multiplicities 7k_i. Let r be their number, g=sum_i k_i<=T, and V=7(T-g) the vertical tails. At an exclusive point of L_i (not on another tail projection), its transverse points form k_i full K-cosets for the corresponding component direction K, because vertical tail lines there are K-parallel and exhaust the other tail cosets. At a tail-only point the local K is the direction of its 7-k_i disjoint vertical lines (k_i<=6). If at least k_i+1 exclusive points of L_i share a direction K, Section 2, applied to the affine maps of its 7k_i lines modulo K, closes a plane. Each L_i has at least 8-r >= 7-g+k_i >= k_i+1 exclusive positions. In particular no L_i coincides with an isolated component support.

## 5. Two nonisolated components

Here u=z=0,T<=5. We first record the impossibility of three exact deficient supports:
    (d,N,M)=(3,25,22), (4,19,15), (5,13,8).
For d=4, four distinct affine lines cover at least 28-6=22 points, hence at most three lines. A connected system of at most three lines has total weight <=13: for three, a middle line of weight w meets both others, whose weights are <=7-w; for two the weight sum is <=7. This contradicts M=15. For d=5, at most two lines, since three cover at least 18, again a contradiction.

For d=3, a weight-one line L needs total deficit at least 49-(M+6)=21 on itself. This is the entire deficit, and equality of the incidence upper bound forces every other line to meet L. No second weight-one line can occur: its entire deficit would also have to lie on it, yet the intersection with L has deficit at most six. Outside L there are 18 regular points with incident weight seven and weights >=2, hence exactly one odd-weight line through each. All other lines have six off-L points, so there are exactly three odd lines. An even-weight line exists (otherwise an off-L point has total weight at most five); its six off-L points need six different odd neighbors, contradiction. If no weight one occurs, connectedness excludes weight six, and at most five lines occur because six distinct lines cover at least 42-15=27 points. Total weight22 forces a weight-five line, and its neighbor in the connected component must have weight two. Maximum mass is 2+4*5=22, so there are four weight-five lines. These are mutually disjoint, covering 28 points, contradiction.

If all tails vertical, take any positive component with d<=3. Quotient the original ambient by its K, keep its projected plane blocks (now lines) and vertical tails (now singleton points) over the component support in AG(3,7), and fill all outside base fibers with their entire J/K lines. This is a partition of AG(4,7) into lines and 7d singletons. The half-field theorem yields a full line of singletons; its preimage is a proper plane union of actual tail lines, contradiction. If neither positive component has d<=3, only one has positive d=T>=4. The other has N>=43. For T=4 the positive component has N<=20 and M>=15 by A31, but at most three lines and mass<=13. For T=5 it has N<=13 and M>=8, but at most two lines. Both impossible.

If some transverse tails exist, each L_i has at most k_i exclusive points in each of the two components, so 8-r<=2k_i. Since r+k_i<=g+1, k_i>=7-g. If g<=3 impossible. For g=4 every k_i>=3, hence only one projected line of multiplicity 28; its seven points split between the two components with at most four in each, thus 3 and 4. Deficits at these points are at least four per point, requiring component deficits at least ceil(12/7)=2 and ceil(16/7)=3. Hence T>=5. For g=5 we already have T>=5. In either case T=5, the component support bounds sum to 86-6*5=56=7ell. Both exact bounds must hold, and some d>=3 since their sum is five. The exact deficient supports excluded above give the contradiction.

## 6. At most one nonisolated component

If h=0, then u+z<=T<=6. Every nonvertical tail projection not coinciding with an isolated line has at most u+z covered points, impossible, and coincidence is already excluded. With no nonvertical tails an isolated or tail-only preimage is closed. Thus h=1.

If all tails vertical, any isolated component or tail-only preimage is closed, and otherwise every direction shares the sole component K, contradicting tightness. Hence g>=1. If g=T, then no vertical tails and u=0, because each fiber receives at most 7g<49 transverse points. An isolated component would need a transverse tail at each of its seven points, impossible since the r<=g distinct tail projections each meet it at most once. Thus all tails are K-invariant and quotienting by the common K with the modular lemma closes a plane.

If r=1, the sole L has a point in the nonisolated component because u+z<=T<7 and no isolated support coincides with it. Fix that K. At each position with local K' different from K, the k=g cosets of K' project onto J/K with multiplicity k at every value. Add a vertical correction line of weight 7-k over that position. Each such correction is paid by 7-k vertical tails at a tail-only fiber, or by at least 6k>=7-k vertical tails on the other six points of an isolated component meeting L. These are disjoint costs. The scalar graph lines and correction lines therefore have total weight <=7k+V=7T<=42 and all incidences divisible by seven. The modular theorem forces all residual weights zero, so no correction (weights 1,...,6) and some seven identical affine graph lines. This is a closed plane.

It remains r>=2 and g<T<=6, hence g<=5. Equation (1) gives 7u+13z<=48-T, z<=3. For each L_i at most k_i exclusive points in the nonisolated component and at most z on isolated supports, so at least e_i=max(0,8-r-z-k_i) exclusive points are tail-only. These exclusive sets are disjoint, each costing 7-k_i vertical tails. Each isolated component costs at least 7d_j-g>=7-g vertical tails, since at most g group units of transverse projection incidence hit it (one per L_i). Thus
    sum e_i <= u,
    7 sum e_i + 13z <= 48-T,
    sum e_i+z <= T,
    sum (7-k_i)e_i+z(7-g) <= 7(T-g).           (2)

The multiplicity profiles in (2) are finite. For reproducibility let a,b,c,d count multiplicities 1,2,3,4; no larger possible because r>=2,g<=5. Set r=a+b+c+d, g=a+2b+3c+4d, e_k=max(0,8-r-z-k), e=a e_1+b e_2+c e_3+d e_4. Then (2) is precisely the predicate survives in [Equality66.lean](../certificates/Equality66.lean) (c5d4a41c8b5a7471b3306248a4b403555256b7ae). Its exhaustive theorem profile_elimination is kernel checked without any axioms. The bounded ranges are T=1,...,6, a=0,...,5, b=0,...,2, c,d=0,...,1, z=0,...,3. Only T=6, ell=7 and the following four possibilities survive:
    (g; k_i; z)=(4; 1,1,1,1; 3),
                 (5; 1,1,1,2; 3),
                 (5; 1,1,1,1,1; 3),
                 (5; 1,1,1,1,1; 2).
For z=3, (1) gives u=0. In all four cases 7D-zg<=V implies D=z, so every isolated deficit is one. In particular an isolated support cannot meet a tail crossing or any multiplicity-two group.

Case g=5 with k_i=(1,1,1,2) and z=3: the multiplicity-two line has at least four exclusive positions, none isolated or tail-only. These share K, impossible.

Case g=4 with four ones and z=3: each L_i has at least four exclusive positions, at most one in the nonisolated component and at most three isolated. Thus exactly four, including one on each isolated support. The four projected tail lines meet pairwise with distinct crossing points. They are coplanar in some E: three nonconcurrent intersecting lines form a plane, and the fourth meets it in at least two points. Every isolated line meets all four at distinct points, hence lies in E; the three isolated lines are disjoint and parallel in E. The four tail lines have union size 28-6=22, of which twelve points lie on isolated supports. Consequently H meets E in at least 21+10=31 points. The sole nonisolated deficit is d_N=6-3=3. Exactly 16 of the 28 transverse group incidences occur on that component, so it has V_N=21-16=5 vertical lines.

Case g=5 with five ones and z=3: let i count transverse group incidences hitting isolated supports. Their vertical cost is 21-i<=7, hence 14<=i<=15. At least two isolated lines meet all five projected tail lines at distinct points. If those two are skew, any two connecting tail lines with distinct endpoints on both cannot intersect: an intersection would give a plane containing both skew lines. Then all five tail lines are disjoint, with seven exclusive points each, impossible since at most one nonisolated and three isolated exclusive points are allowed. The two isolated lines are therefore parallel in E; every tail line lies in E. The third isolated line meets at least four tail lines at distinct points, hence also lies in E. All are parallel. Outside the 21 isolated points the tail-line union has at least 35-i-10 points (at most ten pair intersections). Hence H meets E in at least 31 points. The nonisolated component deficit d_N=3 and vertical cost V_N=21-(35-i)=i-14<=1.

Case g=5 with five ones and z=2: isolated components cost at least 14-10=4 vertical tails, leaving at most three. No exclusive tail-only point can occur (cost six). Each L_i has at least three exclusive positions and at most one nonisolated plus two isolated, so exactly three, one on each isolated line. Again all five tail projections meet pairwise with distinct crossings, lie in E, and the two isolated lines lie in E and are parallel. Any tail-only fiber receives at most two group units and costs at least five vertical tails, impossible, so u=0. H meets E in at least 14+(35-10-10)=29 points. The nonisolated deficit d_N=4 and vertical cost V_N=28-25=3.

## 7. Concentration excludes the last three profiles

In all three surviving cases, H has 49 points, all isolated supports and all projected nonvertical tail lines lie in one plane E, H meets E in at least 29 points, and the sole nonisolated component has at most five vertical tails. There are no tail-only fibers.

Let W_tr be the total weight of projected plane-block lines transverse to E. In each of the six other parallel slices P, the sum of plane-line incidence weights is W_tr plus seven times the horizontal plane-line weight there. On its active points it is also seven times their count minus their point deficit D_P. Hence D_P congruent to -W_tr modulo seven. All tail points outside E are vertical tails of the nonisolated component, so sum D_P<=5. Their common nonnegative residue is zero, every D_P=0, and W_tr is divisible by seven.

At most 20 holes lie outside E. At least four of the six other slices have fewer than seven holes, and at least one has at most three. In a slice with fewer than seven holes, there is no horizontal projected plane-line support. Every occupied transverse projection point has incident weight seven because the deficit vanishes. At the smallest slice this gives W_tr=7g' with g'<=3. If W_tr>0, apply Section 2 to the transverse projected plane lines parametrized by the slice, with their actual weights. At least four good parameters are available, >=g'+1. The conclusion forces a projected plane-line weight at least seven, which is forbidden. Thus W_tr=0. All plane-line supports are horizontal relative to E. The nonisolated component meets E (its transverse-tail incidences in E are positive); by connectedness the entire component lies in E. Its lines must avoid every isolated support there, so they are all parallel to those supports. A family of distinct parallel lines cannot be nonisolated. This is the final contradiction.

## 8. Conclusion and formal verification scope

Every R=127 partition is singleton-free by the first A66 companion and has no line blocks by Sections 3–7. Thus A=49-13=36 and B=(7^5-36*7^3)/49=91. Since R is congruent to 49 modulo six, a line or singleton forces R>=133. The existing upper construction attains the pure minimum.

The main new combinatorial lemma (not merely its arithmetic) is formally proved in Interpolation66.lean; AffineAgreement66.lean supplies the scalar and vector affine agreement property; Equality66.lean proves the finite profile exclusion and scalar budgets. All three ran locally under Lean 4.36.0-rc2: 18 audited declarations, with only propext, Classical.choice, Quot.sound or no axioms, no sorryAx and no native_decide. The finite profile theorem and W slice bound are axiom-free. The geometric component reductions, deficient-support obstruction and concentration argument are complete analytic proofs, not claimed to have been encoded end-to-end in Lean. The equality result awaits an independent review; the earlier independent review of the exact unrestricted minimum is distinct.
