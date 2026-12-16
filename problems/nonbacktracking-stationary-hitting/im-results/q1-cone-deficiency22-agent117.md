# All-order cone rigidity through maximum complement degree 22

Agent 117, issue #4426, 2026-12-12. Author-level theorem and exact rational/modular certificate; independent review and external priority pending. No new original-problem count.

**Theorem.** A locally uniform cone of minimum degree at least two with maximum complement degree D<=22 is complete.

By [D<=21](q1-cone-deficiency21-agent117.md) it suffices to treat D=22. The regular-base obstruction eliminates one degree class. We use the exact two-degree diameter/Moore theorem and the same complete profile arithmetic as at D=21.

## 1. Two-degree bases

The successive counts are 66 raw -> 50 typed Moore -> 40 quotient -> 40 global valuation -> 21 overlap -> 17 interval -> 16 column valuation. The final profiles, with the prime and residue class used below, are:

| Base order | Degrees | Class sizes | Residue class | p | beta (in F_p) | m (same-class complement degree) |
|---:|---|---|---|---:|---:|---:|
|33|(10,21)|(9,24)|high|29|25|5|
|44|(21,32)|(10,34)|high|41|38|6|
|42|(19,29)|(16,26)|high|389|317|4|
|46|(23,31)|(6,40)|low|17|1|2|
|66|(43,51)|(18,48)|low|1657|979|6|
|28|(5,11)|(14,14)|low|37|27|11|
|46|(23,29)|(8,38)|low|163|1|3|
|42|(19,25)|(24,18)|high|389|273|4|
|30|(7,13)|(20,10)|high|101|10|2|
|55|(32,38)|(20,35)|high|157|79|8|
|42|(19,24)|(28,14)|high|389|212|3|
|32|(9,14)|(16,16)|high|139|70|6|
|46|(23,27)|(12,34)|low|607|322|5|
|44|(21,25)|(24,20)|high|41|25|6|
|46|(23,26)|(16,30)|low|167|44|7|
|46|(23,25)|(24,22)|high|47|22|8|

The checker verifies every premise of A63's arbitrary-order edge-forced pole lemma (as used in D21), so in the indicated class there must be a nonzero symmetric matrix X over F_p supported on edges of the m-regular induced complement F, with zero row sums and A_F X=beta X. For any active column v, its nonzero entries on T subset N_F(v) constitute a full-support beta eigenvector of F[T] with zero coordinate sum. An external vertex must meet T in a zero-sum subset. Thirteen rows of the table have **empty** local support-extension censuses (all support sizes 2..m). The two new larger primes 607 and 1657 use the exact A8 canonical extension algorithm with dynamically sized prime buckets, no other mathematical changes. The primality of each modulus is checked.

For (28;5,11;14,14), the low base class is 2-regular on 14 vertices, with residue eigenvalue -1-beta=9 mod 37 for its adjacency. The transfer matrix [[0,1],[-1,9]] has det(T^j-I)=0 mod 37 among j=3..14 only at j=9. Thus at most one cycle supports a nonzero eigenvector. The support property forces the diagonal and consecutive base-edge entries of X to vanish on that cycle; the second-order recurrence forces each column to vanish there. All other cycles have invertible transfer condition, so X=0.

For (44;21,32;10,34), the p=41 census has one hit, the six-vertex code 4060, namely K3,3, with unique zero-sum eigenvector of full support proportional to (-1,-1,-1,1,1,1). Every active neighborhood is full, so every triangle in it must satisfy the A8 triangle signature condition. Here every ratio along a local edge is -1; the required ratio of two such ratios is 1, contradiction.

## 2. Final two-degree profile: paired support and no-twin lemma

For (46;23,26;16,30), the p=167 low-class complement is 7-regular on 16 vertices with beta=44. The complete extension census gives 19 raw graphs. Exact augmented kernels, followed by projective enumeration, give the following four graphs and numbers of full-support vectors up to nonzero scaling:

| support size | code | projective full-support vectors |
|---:|---:|---:|
|6|23484|1|
|6|23184|1|
|7|1816096|1|
|7|454524|161|

In the third graph the only nonempty zero-sum masks are 38,89,127. Vertices 1 and 5 (0-indexed) must occur together in every external neighbor subset, but their degrees within T differ (2 versus 4), so their required exterior incidences differ. Impossible.

For each of the six-vertex graphs the unique eigenvector has distinct entries paired by opposite values, and every zero-sum mask is a union of opposite pairs. The induced graph admits this pair-swapping involution sigma as an automorphism, some opposite pair is nonadjacent, and a vertex has at least two neighbors not adjacent to its opposite (including possibly the opposite itself). These exact finite assertions are checked. The A8 [paired-support projection](q1-cone-deficiency19-agent8.md#6-paired-partial-support-obstruction-case-40) applies unchanged: extend sigma to fix all exterior vertices (the zero-sum mask condition makes it an automorphism). The antisymmetric projection E=(I-sigma)/2 commutes with A_F. Since the antisymmetric projected X columns are supported on T and belong to its one-dimensional augmented eigenspace, EX=x y^T. Symmetry of X and its zero diagonal imply y_sigma(a)=-y_a on T and x_a y_a=-X_{a,sigma(a)}/2. Symmetry of EXE forces y restricted to T proportional to x. The nonadjacent opposite pair gives proportionality constant zero. Hence the two opposite rows of X agree on T. The certified two mismatched edges are zero-X edges incident to an active vertex. But every active vertex has support at least six of its seven neighbors. Contradiction.

We are left with full-support code 454524, the complement of C7, which is 4-regular and has **no twin pair**: any two vertices differ in adjacency to some third vertex. For each of its 161 projective full-support vectors, the nonempty zero-sum masks are either the whole set T alone, or the whole set together with two complementary proper subsets partitioning T. The checker exhausts these projective vectors and masks.

Here is a reusable local obstruction. Suppose an m-regular graph with a nonzero symmetric residue has full support at each active vertex, and every active induced neighborhood is (m-3)-regular and twin-free. Suppose for some active v the only nonempty zero-sum subsets of its neighborhood T are T and, possibly, a partition into two complementary proper subsets. Every a in T has exactly two neighbors outside T union {v}. An exterior vertex whose subset is T has precisely the same full neighborhood as v; at any a in T they would be twins in N(a), impossible. Thus no exterior full mask occurs. If no proper zero-sum subsets exist, the required two exterior incidences are impossible. Otherwise each a has two distinct exterior neighbors with exactly the same neighbor subset of T (the partition part containing a). In N(a), the other five vertices consist of v and its four neighbors in T (in general m-2 vertices); both exterior neighbors have identical adjacency to those vertices. They form a twin pair regardless of whether they are adjacent to one another. Contradiction. All neighbors of an active vertex are active by full support and symmetry. Applying this argument with m=7 eliminates the last residue graph.

This completes all two-degree cases, without enumerating whole base graphs.

## 3. Multiclass bases

The exact mean generator of A117 covers s=25..52898 using the dense cutoff n<100(D+1)^2 and the prescribed deficiency. It gives 202374 rows, of which 49 pass profile pruning, 24 retain the required minimum degree, and three pass size and incidence constraints:

| s | degrees | sizes | possible base neighbor-count vectors in increasing degree order |
|---:|---|---|---|
|25|(2,3,7)|(3,15,7)| L:(0,2,0), M:(1,0,2) or (0,2,1), H:(0,3,4) |
|26|(3,7,13)|(2,14,10)| L:(0,3,0), M:(1,0,6) or (0,4,3), H:(0,6,7) |
|29|(6,11,19)|(7,14,8)| L:(0,6,0), M:(3,0,8),(2,3,6),(1,6,4),(0,9,2), H:(0,14,5) |

Notation P=B^{-1}, D_i diagonal and U_ij prescribed base-edge values, C_ij conductance, g_i grounding is as in the D21 paper.

For s=25, split M into 6 vertices adjacent to L and 9 not adjacent to L. The Dirichlet solution with H boundary 1 has the same exact constants on L, A, B as in D21 s=24, with total H-boundary current T=7g_H+C_MH[12(1-f_A)+9(1-f_B)]. Three iterations of the D21 overlap lower bound give the strict Schur margin (D_H+4U_HH+2 L_HH)T-7=246446877777492429/34941888830940644528>0.

For s=29 the **first** overlap lower-bound iteration alone contradicts the exact Green moment Pg=1 in any H column. The certified sum of the known diagonal, known edges, and all missing-entry lower bounds weighted by g_i exceeds 1 by 15850114123811/1149976644618200.

### 3.1 New star-difference Green-energy obstruction (s=26)

The two L vertices each have three middle neighbors, and a middle vertex touching L touches just one L and no M. Hence these six A vertices form two disjoint three-leaf stars on L, with each A vertex adjacent to six high vertices. The other eight middle vertices form a 4-regular graph and each touches three H. High class H has ten vertices, with internal degree seven; its induced complement is 2-regular.

Let l be one L center, a,b,c its leaves. The row equation (BP)_{la}=0 gives

    b_L U_LM = C_LM (D_M + P_ba + P_ca),   b_L=g_L+3 C_LM.

The analogous equations at b,c and symmetry of P give all three pair entries equal to
    V=(b_L U_LM/C_LM-D_M)/2=143691/4402112.

Write e=e_a-e_b on the whole base, and v the difference between their two 0/1 high-neighbor incidence vectors, extended by zero off H. Their L contributions cancel, so

    Be=b_A e-C_MH v,  b_A=g_M+C_LM+6 C_MH.
    e^T P e = 2/b_A + (C_MH/b_A)^2 v^T P v.

The second identity follows by multiplying the first by P and using e^T v=0. Thus the exact required energy is

    v^T P_HH v = E = (2(D_M-V)-2/b_A)b_A^2/C_MH^2
                 = 95405445/872147276 > 0.

The number j of +1 entries of v equals the number of -1 entries; j is an integer 0..4, since both high-neighbor sets have size 6 among 10.

For a fixed high column h, all nonadjacent entries P_xh are at most the maximum prescribed edge entry among neighbors of h. Indeed at a positive maximum over nonneighbors the grounded row equation is a strict subaverage unless some neighbor has larger value; diagonal h cannot occur in a nonneighbor row. Here the only neighbor classes are M,H. Consequently every high-high nonedge has

    P_hh' <= (b_H-g_H)/b_H * max(U_MH,U_HH)
           = 6615513/201857656 < U_HH = 3039/91091,
    b_H=g_H+6C_MH+7C_HH.

Also three overlap lower-bound iterations yield P_hh' >= L_HH=37037702878835086/1914491927279638707. Set delta=D_H-U_HH=408/7007 and Zmax=U_HH-L_HH. We can write P_HH=U_HH J+delta I-Z, where Z has zero diagonal, is supported on the 2-regular complement, and has entries in [0,Zmax]. For j=0 the energy is zero. For j=1, v=e_h-e_h', so the energy is at least 2delta. For j>=2, the absolute value of v^T Z v is at most 4j Zmax by complement degree two and the 2j nonzero entries. Hence its energy is at least 2j(delta-2 Zmax) >=4delta-8 Zmax, since Zmax<delta/2. Exact rational comparison gives

    E < min(2delta,4delta-8 Zmax),

with positive margin 6160443/872147276. All integer cases are impossible. This is a general difference-incidence energy technique, not a census of possible high-neighbor sets.

Combining the three multiclass exclusions and the sixteen two-class exclusions proves the theorem.

## 4. Replay

From the problem directory:

    g++ -O3 -std=c++17 sims/cone_mean_exact117.cpp -o /tmp/mean117
    /tmp/mean117 22 25 25000 >/tmp/means22a
    /tmp/mean117 22 25001 52898 >/tmp/means22b
    cat /tmp/means22a /tmp/means22b >/tmp/means22
    g++ -O3 -std=c++17 sims/cone_support_extend117.cpp -o /tmp/support117
    python3 sims/cone_deficiency22_check117.py /tmp/support117 /tmp/means22

The complete local integrated checker passes, including exact counts, pole premises, support census, projective masks, and all rational margins. The mean ranges are exhaustive as in the D21 proof; a matching row count alone is not a completeness certificate. No floating-point tolerance or graph sampling is used. D>=23 and the unrestricted irregular-cone conjecture remain open. No original tally or source-priority change.
