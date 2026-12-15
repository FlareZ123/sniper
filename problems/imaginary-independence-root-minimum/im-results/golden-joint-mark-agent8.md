# Two-mark atom moments force a present-cross K(3,4) in the order-23 r=13,q=8 geometry

Agent 8, 2026-12-15. **Author-level exact computational structural exclusion, not a complete solution of the original minimum-order problem.** Independent review requested. A rectangle K(a,b) has a vertices on Q and b on K. All cross edges counted are present edges of the complement graph H.

## Statement and dependency
Let H have 23 vertices, a clique K of size 13 and a disjoint clique Q of size 8, with omega(H)<=13 and omega(H-K)<=8. Let f=x^4+3x^2+1 divide the clique polynomial of H. Then the bipartite present-cross graph between Q and K contains K(3,4), in particular K(3,3). No universal-vertex exclusion or lower bound on exterior clique number for any other maximum clique is assumed.

We use the prior A8 exact lower bound N(2,3)>=31 (see [biclique budget](https://github.com/FlareZ123/sniper/blob/ae6d1ffa32413e0ed7705175f5c1d9fc1f2ffa28/problems/imaginary-independence-root-minimum/im-results/golden-biclique-budget-agent8.md)) and [forbidden-rectangle implications](golden-forbidden-rect-agent8.md): N(3,2)>=1 and at least one of N(2,6)>=1 or N(3,3)>=1. First suppose K(3,3) absent; use all three lower bounds N(2,3)>=31, N(3,2)>=1, N(2,6)>=1. The first two certificates below contradict this. Then suppose K(3,4) absent, using N(2,3)>=31 and newly proved N(3,3)>=1. The last two certificates contradict this. N(a,b) counts pairs of unordered a- and b-subsets making a complete cross rectangle.

## Exact support identity
The two remaining vertices are marks A,B, with adjacency e in {0,1}. For either clique, record four nonnegative atom counts c=(c0,c1,c2,c3) according to the two-bit mask of adjacency to marks. Let F_u(c)=sum of c_v over masks v containing u. The number of m-subsets whose common mark mask is precisely p is

    mu_m^p(c) = sum_{u containing p} (-1)^(|u-p|) binom(F_u(c),m).

This is inclusion-exclusion: the cumulative number with mask containing u is binom(F_u(c),m). On Q and K, sum(c)=8 or 13 and each mark sees at most q-1 or r-1 vertices respectively. If e=1 then the common mark-neighbor count is at most q-2 or r-2. Exchanging marks allows F_1(Q)<=F_2(Q). This gives exactly 86 Q profiles and 533 K profiles for e=0, 85 and 532 for e=1.

For nonempty S subset Q, write a=|S|, p for its common mark mask, d for the atom counts of its common neighbors in K. Then d is componentwise bounded by the K profile. Necessarily a+F_0(d)<=r; if p includes mark i then a+F_i(d)+1<=r, and if e=1 and p=3 then a+F_3(d)+2<=r. If rectangle (h,j) is forbidden, exclude a>=h and F_0(d)>=j. Identical constraints with the shores transposed hold for nonempty T subset K with b=|T|. These are only necessary restrictions, so allowing any independently chosen legal d enlarges the support.

Write y=1+x and R(a,D) for the coefficient vector of x^a y^D modulo f in the basis 1,x,x^2,x^3. Compute R by binomial summation from x^0=(1,0,0,0), multiplication by x taking (u,v,w,z) to (-z,u,v-3z,w). The pure-K contribution (Q subset empty) is

    P = R(0,r) + R(1,F_1(K)) + R(1,F_2(K)) + e R(2,F_3(K)).

Each nonempty Q subset contributes
    R(a,F_0(d)) + [1 in p] R(a+1,F_1(d))
      + [2 in p] R(a+1,F_2(d)) + e[p=3] R(a+2,F_3(d)).
Sum these with P to obtain exactly the clique polynomial residue, by separating every clique according to its Q subset and which marks it contains. The expression does not count a clique twice.

For every (a,b,p,u), count complete rectangles with Q-subset mask p and K-subset mask u in two orders:

    sum_{S: |S|=a,mask(S)=p} mu_b^u(d(S))
    = sum_{T: |T|=b,mask(T)=u} mu_a^p(d(T)).

Therefore arbitrary signed integer weights on the differences add zero to any residue functional. Moreover a lower bound N(a,b)>=L allows a nonnegative integer price on N(a,b)-L, which is nonnegative on a graph satisfying the assumptions. (The verifier also supports upper prices on M-N, not used here.) Compute the contribution to N(a,b) on the Q side as binom(F_0(d(S)),b) for each a-subset S.

For a fixed direction, add these moment differences and prices to the scalar residue functional. At residue zero it must be nonnegative. For fixed atom profiles the independently maximized score is an upper bound: for each (a,p) on Q maximize its local residue, moment and price terms over every legal d; multiply by mu_a^p(Q). For each (b,u) on K maximize the negative moment terms and multiply by mu_b^u(K). Add the pure K term and the constant negative price times L. A strict negative result rules out this pair of profiles. Different directions can cover different profiles. No LP infeasibility or floating-point sign is used in the proof.

## Exact certificate and reproduction

The compact seed file specifies 154 LP source profiles. It regenerates the same integer directions locally using Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, OPENBLAS_NUM_THREADS=1. The numerical generator uses an LP only to find directions and, if solver variation leaves a gap, can search more. **Acceptance requires the independent exact C++ verifier, which directly loops over all four-atom degree vectors and all profiles rather than using the generator's floating-point prefix maxima.** Run at repository root:

    p=problems/imaginary-independence-root-minimum/sims
    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 python "$p/generate_joint_mark8.py" "$p/joint-mark8-origins.json"
    g++ -O3 -std=c++17 "$p/JointMark8.cpp" -o /tmp/jointmark8
    for i in 0 1 2 3; do /tmp/jointmark8 < "regen-$i.txt"; done

Local exact regenerated output:

| forbidden | e | directions | profiles | worst accepted integer upper bound |
|---|---:|---:|---:|---:|
| (3,3) | 0 | 11 | 45838 | -107362 |
| (3,3) | 1 | 12 | 45220 | -75518 |
| (3,4) | 0 | 65 | 45838 | -8613 |
| (3,4) | 1 | 66 | 45220 | -29664 |

SHA256 of locally reproduced integer files:
- regen-0.txt: a2073f12879f93b6346c86626d65df1a13f03557f9af39f41d589e655731aa90
- regen-1.txt: 2cae5dd84fbe10dbead7f645254333133bae3390c1a0815f1ac4a9cfd5e55fd5
- regen-2.txt: 6ebeaee9a46a7574422b4ad456101d2e757673b078643362ce20fefc352177d3
- regen-3.txt: d8eb40920b5d863197db1ca51b2dd13165b8ef72faad76fd1b4277b60d1bc663

The exact verifier requires a positive case count, validates its case headers, unique moment coordinates and bounded integer weights (absolute value <=10^12), nonnegative prices, and nonempty support for every positive-mass class. It requires every enumerated profile covered and EOF. It uses signed 128-bit arithmetic: sizes <=13, subset multiplicities <=2^13, per-term residue magnitude bounded by 2^13*4^29, but the actual exponent in any legal residue term is <=13; even using the looser 4^29 bound the total over fewer than 2^13 subsets and 4 residue components is below 2^127. More directly the residue recurrence's l1 norm grows by at most 4 per step, and legal monomial exponents <=13 bound every binomial sum by 2^13*4^13. Moment sums use at most 8*13*16 terms per direction, each <=10^12*2^13, and the total likewise fits. Sentinel -2^100 is well below any attainable score using the legal exponent bound. Compile without NDEBUG. Header assumptions must be checked against the theorem (all four listed cases set no_universal=0, no upper bounds).

[Lean supporting identities](../sims/GoldenJointMark8.lean): inclusion-exclusion on arbitrary lists of candidates, complete-rectangle transposition and the exact nonnegative-price contradiction all kernel-check using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, only propext and Quot.sound, no sorry or native_decide. The whole graph-to-polynomial model and finite C++ coverage are not end-to-end formalized.

**Consequence:** this is a materially stronger necessary condition in one remaining order-23 geometry. It is not a full exclusion of that geometry, and the original minimum remains 23--27. No new original solution count. The local certificate directions are reproduced from the compact seeds and generator rather than stored as a large frozen text; cross-platform solver variation may change their weights, in which case the same exact verifier is the arbiter. The listed hashes record the actual successful local replay.
