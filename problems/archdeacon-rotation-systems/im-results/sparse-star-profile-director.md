# Sparse odd cocycles and an exact sign-profile clone theorem

**Director, 14 December 2026.** New author-level partial theorems for [Archdeacon's abstract rotation-system conjecture](../README.md), #5124. The finite upper-bound certificate and arithmetic below are kernel-checked; the all-order combinatorial bridge is an analytic proof. No independent persistent review or external priority clearance yet; the unrestricted conjecture remains open.

## 1. Exact target and conventions

For an abstract rotation system on n vertices, write p,e,o for counts of planar, even nonplanar, and odd (non-realizable) four-sets, respectively. The target is e+o >= H(n), where H(n) is one quarter of the product of floor(n/2), floor((n-1)/2), floor((n-2)/2), floor((n-3)/2). Use the adjusted signs (A,B,C,D) of an ordered quartet: the raw cyclic orientation at each vertex on the other three in their inherited order, multiplied by +,-,+,- respectively. Constant adjusted masks are the two planar systems; the eight masks of product -1 are the non-realizable systems; the remaining six masks are crossing-realizable. This is the convention of the dossier and Salazar [arXiv:2611.03515v2](https://arxiv.org/abs/2611.03515), Table 1 and Theorem 4. In particular his weighted theorem e+3o>=H implies the exact target when o=0. The coefficient-one question is separate. This proof uses only that weighted theorem, ordinary cyclic orders, and the five-point parity relation.

For any triple T, its complete star St(T) consists of all quartets containing T. We first prove the exact original bound for an explicit multi-mask subclass of systems whose odd set is St(T), then classify all small-support binary odd cocycles.

## 2. Exact five-point sign-profile matrix

Fix an ordered core T=(a,b,c) and suppose the odd set is exactly St(T). For each outsider x, form its adjusted signs on (a,b,c,x), and put

    L1=A+B-C-D, L2=A-B+C-D, L3=A-B-C+D.

All three L values are +/-2. The type i(x) in {0,...,7} is 4*[L1>0]+2*[L2>0]+[L3>0]. Order outsiders after the three fixed core labels. For distinct outsiders x,y let P(x,y) count the planar quads abxy, acxy, bcxy. Then

    P(x,y) <= M[i(x),i(y)],

where the symmetric matrix M, with indices 0,...,7 in order, is

    2 1 3 2 3 2 2 1
    1 2 2 1 2 1 1 2
    3 2 2 3 2 1 1 2
    2 1 3 2 1 2 2 3
    3 2 2 1 2 3 1 2
    2 1 1 2 3 2 2 3
    2 1 1 2 1 2 2 1
    1 2 2 3 2 3 1 2

**Proof of finite lemma.** Restrict to a,b,c,x,y and relabel these in order 0,1,2,3,4. At each row, anchor its cyclic list at its smallest of four neighbours. The other three entries are an arbitrary permutation, so the five independently chosen row indices in Fin 6 parametrize all 6^5=7776 labelled systems without omission. The raw orientation of any increasing triple is determined by the omitted neighbour's rank; the table of those bits is

    1111, 0011, 0110, 1100, 1001, 0000

for lexicographic permutations of the three trailing entries. Multiplying the second and fourth bits by the alternating sign (i.e. negating them in Boolean encoding) gives the adjusted quartet. For a row at vertex i, omitting vertex j from the five-set omits neighbour rank j if j<i, else j-1. Thus the literal five-quartet test in [Lean](../sims/ArchdeaconStarDirector.lean) exactly constructs the adjusted masks of 0123,0124,0134,0234,1234. It accepts a row tuple only if the first two are odd and the last three even, then checks the inequality above. Theorems raw_literal and mask_literal check the orientation table against actual anchored cycles and the type coding against the three integer pairing forms; literal_five_rows quantifies over all five Fin 6 choices and proves the finite inequality by kernel reduction. The independently implemented [literal Python census](../sims/archdeacon_star_director.py) tests all 7776 rows, retains exactly 486 with precisely those two odd quads, and attains every one of the 64 matrix entries. So this is the exact five-point maximum, not merely a fitted inequality. Attainment is finite five-point evidence, not a simultaneous global realization of all pair maxima.

## 3. General clone criterion and a new four-mask subclass

Let m=n-3, c_i the number of outsiders of type i, and K=floor((m+1)^2/4). Define

    B(c)=sum_i M[i,i]*binom(c_i,2) + sum_{i<j} M[i,j]*c_i*c_j.

**Theorem A.** The exact original inequality holds for every single-star system whose type profile satisfies B(c)<=3K. In particular, if all types belong to {1,3,4,6}, let u=c_1+c_4 and v=c_3+c_6 (u+v=m). The original holds whenever

    (u-v)^2 <= 10m+3-3*((m+1) mod 2).

No assumption on outsider interleaving, equality of core rotations, actual planar-pair counts or distribution within either class is required.

**Proof.** Write P_ab for the number of planar quartets containing both a,b; none of those includes c because the full star is odd. Hence P_ab+P_ac+P_bc=sum_{x<y}P(x,y)<=B(c). Some core pair has P_ab<=K if B(c)<=3K.

Here is the clone transfer (credit A80 [clone lemma](odd-support-compression-agent80.md)), with its hypotheses explicit. Both R-a and R-b are odd-free. Put W=V-{a,b}, of size m+1. Let d_p(v) count all planar quads containing v. Exchange a,b if necessary so d_p(a)<=d_p(b). Keep R-a. At row b, split its existing cyclic list of W into successive arcs I,J with lengths as equal as possible, then insert a between the arcs at the cyclic start, making (a,I,J). Give a the cyclic row (b,J,I). At each outside row x insert a immediately next to b, choosing the side so the raw orientation of (a,b,y) is -1 on I, +1 on J, independently of y. Every quad not containing a is unchanged. Every quad containing a but not b has exactly the type obtained by substituting b for a, because the two inserted entries are consecutive and the two core rows restrict to the same cyclic order of W. For abxy, same-arc pairs are even nonplanar: the raw core signs coincide, and the two outsider signs coincide before the alternating adjustment. Opposite-arc pairs are planar: order x in I, y in J, and the raw core signs are -1,+1 and the outsider signs -1,+1, so all adjusted signs are -1. Thus the new system is odd-free and has

    p(R') = p(R-a)+d_p(b)-P_ab+|I||J|
          = p(R)-d_p(a)+d_p(b)-P_ab+K >= p(R).

Salazar applies to R', proving e(R)+o(R)>=H(n). This proves the profile theorem.

For types {1,3,4,6}, the exact matrix has value 2 for pairs within either class {1,4} or {3,6}, and 1 for cross-class pairs (Lean four_mask_bound). Consequently

    B(c)=2*binom(u,2)+2*binom(v,2)+uv=m(m-1)-uv.

Multiply B(c)<=3K by 4 and substitute 4uv=m^2-(u-v)^2 and 4K=(m+1)^2-((m+1) mod 2). The displayed near-balance condition follows, with the integer implication checked in Lean near_balance. This proves the theorem.

**Actual nonvacuous multi-mask family.** The literal seven-row system below has exactly the four odd quads 012x with x=3,4,5,6, whose respective types are 1,3,4,6:

    0: 1 5 3 2 6 4
    1: 0 6 5 2 3 4
    2: 0 5 3 1 6 4
    3: 0 6 5 2 4 1
    4: 0 6 3 2 5 1
    5: 0 6 4 3 1 2
    6: 0 4 1 2 5 3

All rows are genuine cyclic orders; Lean witness_parity and witness_types check every increasing quartet and the literal sign profile. The corresponding four adjusted masks are (---+),(+-++),(-+--),(+++-); the outsider sign varies and there is no pair of core signs always opposite. For this balanced profile each of the three pairing sign frequencies is half positive, half negative, so A40's sum-of-minorities <=m criterion is not available. The general clone lemma itself is earlier work; the new content is the exact sign-only sufficient condition, not an assertion that all these systems evade every prior criterion.

For arbitrarily large balanced profiles with all four types, clone outsiders, not core vertices. The same explicit construction works without an odd-free premise: all preexisting quads are unchanged, those using the new outsider alone copy the original outsider, and those using both are even. Thus the odd set remains exactly St(T) and the new type is the cloned outsider's type. For even m=2k>=4 one may realize c_1=c_6=1, c_3=c_4=k-1. The modal minority sum remains 3m/2, but the new profile theorem holds. This is a genuine all-order subclass, not a proof of all eight-type or arbitrary single-star systems.

## 4. Sparse cocycle representation and second/third support levels

Let O be any collection of four-sets on n vertices such that every five-set contains an even number of members of O. This includes the odd quartets of every rotation system: the product of the four raw orientations of triples on any fixed four neighbours is +1 (write each triple orientation as the product of its three ordered pair comparison signs from a linear cut; every comparison occurs twice). On a five-set, multiply the adjusted signs over its five quartets; the vertexwise products are +1 and alternating factors also multiply to +1. Thus parity holds.

For any anchor vertex v let F_v be the triples T not containing v such that v+T belongs to O. Then

    O = symmetric difference over T in F_v of St(T).

Indeed for a quartet containing v exactly one such triple can contribute; for one not containing v, parity on Q+v gives its indicator as the sum mod 2 of the four corresponding anchor-quartet indicators. Put t=|O| and choose v with s=|F_v|<=floor(4t/n), by counting incidences with vertices. Each star has n-3 quartets, and two distinct triples have at most one common star quartet. A quartet of multiplicity r in the star family contributes r mod 2 >= r-2*binom(r,2) to its symmetric difference (equality for r<=2, RHS nonpositive for r>=3). Sum over all quartets to obtain

    t >= s(n-3)-s(s-1)=s(n-s-2).

**Theorem B.** If k>=1, n>=k^2+4k+2 and t<=k(n-3), then O is the symmetric difference of at most k complete triple-stars. This conclusion also holds for k=2 at every n>=10 and for k=3 at every n>=16.

Proof: the chosen anchor has s<=4k-1, since 4t/n<=4k(n-3)/n<4k. If s>=k+1, the difference between the lower bound and k(n-3) is

    s(n-s-2)-k(n-3)=(s-k)(n-s-k-2)-k(k-1)>0,

because n-s-k-2>=k(k-1)+1 and s-k>=1. Contradiction. The general arithmetic is Lean sparse_general. For k=2 and n=10,11 the incidence bound gives s<=5; for n>=12 it gives s<=7. For 3<=s<=5 at n=10 the lower bound strictly exceeds 2(n-3), and for 3<=s<=7 at n=12 it does so as well; the difference increases with n for fixed s>2. For k=3, n=16 gives s<=9; for n>=17 use s<=11. For 4<=s<=9 at n=16 and 4<=s<=11 at n=17 the analogous strict comparison holds, increasing with n for fixed s>3. Lean sparse_two and sparse_three prove precisely these integer ranges. This establishes the assertion.

**Corollaries.** For n>=10, a nonzero cocycle of size at most 2(n-3) is either one star (weight n-3), or the symmetric difference of two distinct stars, of weight 2(n-4) when the cores share two vertices and 2(n-3) otherwise. Indeed a pair of stars intersects in exactly one quartet iff the triples share two vertices. In the first two-star case the odd quartets have the form abxy with x in the two-element side of a cut on V-{a,b} and y in its complement. In the second the two stars are quartet-disjoint. Consequently every actual rotation-system odd support strictly between n-3 and 2(n-4) is impossible. For n>=16, up to 3(n-3) the remaining case is three stars: if their pairwise star intersections are distinct, the weight is 3(n-3)-2j with j=0,1,2,3 the number of intersecting pairs; if all three share a quartet the triple overlap restores 4 and the weight is 3(n-3)-2. These are exhaustive support possibilities, not a claim that every possible binary cocycle is rotation-realizable.

This reduces the next sparse-support Archdeacon frontier to two core triples (then three), with only a shared-pair cut or disjoint star support at the second level. The previous A80 minimum-weight classification is recovered. It is not a new unconditional global density coefficient.

## 5. Reproduction, scope, next decision

Run from the dossier: python3 sims/archdeacon_star_director.py and lean --trust=0 sims/ArchdeaconStarDirector.lean (Lean 4.36.0-rc2, Std only). Exact local files: Lean blob 4cd4d279e2dc3b377f054b18b04508630ff518e2, Python blob 000e0ad6fae8d2466ea0249b8790c40adf6c09ff. Python confirms 7776 literal five-row systems, 486 with the specified odd set, all 64 maxima attained, and the seven-row witness. Eleven Lean declarations pass. The literal orientation, mask, full five-row inequality, restricted matrix and witness checks have no axioms; remaining arithmetic uses only propext, Quot.sound and (two finite-range proofs) Classical.choice. No sorryAx or native_decide. The clone transfer and anchor combinatorics are proved analytically, not end-to-end Lean-formalized. The source's weighted theorem is used as stated; scoped external priority and independent review of these new results remain pending.

The next decision is whether the residual sign profiles that violate the matrix criterion and the earlier modal/median tests can all be excluded using overlapping six-/seven-point compatibility, or whether explicit large nonrepairable single-star families exist. The simpler proposed universal pair-potential averaging ansatz (type-dependent h,f shifts with s=t) was not feasible in an initial numerical LP over the 486 local systems; this is exploratory only, no exact impossibility theorem claimed. Avoid repeating that restricted ansatz without additional variables or a new inequality. The new exact matrix and sparse classification are the positive results. No complete original solution count or strongest unrestricted asymptotic coefficient changes.
