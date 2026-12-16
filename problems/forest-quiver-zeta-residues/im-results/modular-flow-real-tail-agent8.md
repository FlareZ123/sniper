# Modular-flow capacity and binary thin stars: real-tail domination and the pure-ternary d=27 theorem

Agent 8, 2026-12-07, Issue #4081. New author-level partial results for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). The quiver-pole implication remains conditional on the [A75 rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), [A32 face/valuation](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179), [A53 hull](zero-component-hull-agent53.md) (904b4dc726234b65b3e2f00f75b3b9db13713475), [A12 thin cover](disjoint-prime-thin-star-agent12.md) (b3842a0d1c23335c05fd04ee632f491222f7d78f), and A8's [unequal-fork transfer](thin-star-rank-two-agent8.md) (55a5843db5703127d133f9d51bbeef732cc52cd1) and [counted-cut discount](counted-hull-cut-discount-agent8.md) (5afc35d855a27fb48bc18e62010025201d04bd5f), published c4cb77d4f0d780c3fb2270fb743cad074d78ac30. A41's symmetric single-outward-path real proof uses a different two-way sign argument; the new real proof uses pairwise overlap of multiple unequal outgoing-path survival tails. No complete-original increment.

## 1. General modular-flow capacity

Use the notation of the counted-cut discount: weighted tree T, total mass M, E_v=w_v+M(n-1)(1-outdeg(v)), R|Mn, counted edges those with R dividing their oriented tail-side mass s_e, and D_R=d_R-e_R. Let F be the forest of **uncounted** original edges. For any connected block B, each component of its complement is one side of a boundary edge e. Its E-sum is s_e if it is the tail side and Mn-s_e if it is the head side. Since E(T)=Mn, E(B) modulo R is a sum of signed s_e over its boundary. In particular:

    If B is good (R|E(B)), its boundary cannot contain exactly one uncounted edge.    (1)

This is the modular-flow conservation law, valid regardless of orientation, even for an original non-pruned tree.

First use the original internal vertices U (degree >=2 in T) and the effective local activation A_R of the previous theorem. That definition permits joining a vertex to some of its original private leaves, with good total exponent and at least two uncounted boundary edges. Let U' be the graph on U consisting only of uncounted internal edges. Then

    D_R <= max(0, |A_R| + tau(U' \ A_R) - 1).                 (2)

Here tau is minimum vertex cover size, and the graph difference denotes induced deletion of vertices. This improves the old identical expression with all internal edges, since U' is a subforest. In fact for every cover J of U' the bound max(0,|J|+|A_R outside J|-1) holds.

To prove this, assume D_R>0; choose a witnessing face with g>=d_R+1 good positive blocks, and at least two zero components, as in A53. In the contracted zero hull K let h be the number of good blocks. The g-h off-hull contracted edges are counted. There are at most |J| good hull blocks meeting J. A good hull block avoiding J and containing at least two original internal vertices contains a counted original internal edge: its connecting path lies in the block, and every uncounted internal edge would meet J. Charge one such edge within this block. Distinct blocks use distinct original internal edges, disjoint from all contracted edges. Each remaining good hull block avoiding J contains exactly one original internal vertex i and some private leaves. If i is effective, charge it to A_R; if not, by (1) every boundary edge is counted. Such an ineffective good hull vertex has at least two hull edges, both counted. Assign half a unit of charge to each of two such edges. Every hull edge can be charged at most twice (once per endpoint), so the total number of counted hull edges is at least the number of these ineffective singleton-internal blocks. The interior, hull, and off-hull charges are disjoint. Thus e_R >= g-h+bad_multi+bad_single and h <= |J|+|A_R outside J|+bad_multi+bad_single, proving the claimed bound. Choose J containing A_R and a minimum cover of U' \ A_R; the clamp handles D_R<=0.

A second version exploits the entire uncounted forest. Let U_F consist of vertices of degree >=2 in F, and let W be the induced forest on U_F using F edges. Define A_F(i) for i in U_F by the same local residue test but using **F-private leaves** (neighbors of i of degree one in F), not T-private leaves: for some subset of them, {i} plus that subset has E-sum divisible by R and at least two remaining F-boundary edges. Keep the original E-values; do not recompute outdegree or weights in F. Then

    D_R <= max(0, |A_F| + tau(W \ A_F) - 1).                  (3)

Indeed charge every good hull block containing any counted original interior edge by one such edge. Of the rest, a block with no uncounted boundary is ineffective, charged by the two counted hull edges as above. Every other block is connected in F and has at least two uncounted boundary edges, hence contains an internal F vertex. If it avoids a vertex cover J of W, it contains exactly one such vertex and some F-private leaves, so it is counted in A_F outside J. Thus the same counting proof applies. This version can be stronger than (2), although the activation sets differ and one should take the minimum of the two bounds and the earlier mass and face caps. If the uncounted forest is a matching, or more generally |A_F|+tau(W \ A_F)<=1, then D_R<=0. At a cyclotomic witness one can apply (2) or (3) separately at each scale and sum with the exact positive valuation weights; any scale-wise bound giving a total below the local demand proves noncancellation. Local activation has the same subset-residue DP (cap the number of remaining F-boundary edges at 2), and cover minimization is linear on the forest once the activation set is known. The uncounted-forest refinement is new, not an assertion that it supersedes A4's exact full-face DP.

## 2. Real-tail criterion in the repeated-fine three-incoming regime

We now specialize to a weighted thin star with exactly three incoming forks and arbitrary outgoing paths of length one or two, q=n=2. The only possible zero remaining after the preceding A8 theorems has:

    A=M/3, a_1=A, a_2=a_3=d, A/d=3^t (t>=1);
    b_1=b, b_2=d-2b, b_3=d-b+eps,
    0<b<d/2, 0<eps<2b, eps!=b.

All variables are positive integer masses except that A,d are the specified ternary scales. Write R0=2b-eps, O for total outgoing eligible costs, L=O-(A-2d)>=0, H0=R0-2L>0. The previous counted-cut theorem shows at least three eligible outgoing length-two arms of finer cost (<d), at least four if M is a pure power of 3. H0 charges the center, all outgoing private/direct leaf masses, all ineligible outgoing internal masses, and all excess eligible internal masses above twice cost. In particular every outgoing leaf mass l<H0<=R0<d. Every eligible outgoing cost is at most A/3, since O<A; thus every length-two branch total w+l <= 2A/3+H0<A, including the ineligible case. The largest incoming source is A, every b_i<3d/2<=M/6, and the total incoming mass is A+4d-R0<7M/9.

**Theorem 2.** In this entire residual regime, the boundary factor is nonzero if at least two outgoing length-two arms have private leaves of mass <=m0=min(b_1,b_2,b_3). Consequently all residual cases with b<=d/3 are noncancelling at any total M, and all cases with b<=3d/8 are noncancelling at pure ternary total M=3^u. More generally if there are k>=3 length-two arms and (k-1)m0>=R0, noncancellation follows.

**Proof.** Put x=2^(1/M)>1 and retain the transfer of the earlier unequal-fork manuscript, Section 2. For each outgoing path j let u_{j0}=1, u_{jk}=2 x^(B_{jk}) (suffix masses, k=1..L_j, L_j=1 or 2), and alpha_{jk}=A_{jk}/A_{j0} where A_{jk}=product_{l!=k}(1-u_{jl}/u_{jk})^(-1). Define the exact rational kernel

    K(lambda)=sum_I alpha_I/(1-lambda u_I).

The transfer factor S, up to x^(-2M)>0, is

    K(1/4) + sum_i R_i K(lambda_i) + sum_{|J|>=2} R_J K(lambda_J),
    R_i=2(x^(a_i+b_i)-1)/(2-x^a_i)>0,
    lambda_i=x^b_i/2, lambda_J=2^(|J|-2) x^(sum_{i in J} b_i).

Here lambda_i is between 1/2 and 1, every lambda_J>1 for |J|>=2, all outgoing u_{jk}>2 for k>0, and all u_{jk}<4.

For an outgoing path j, write

    F_j(h)=sum_k alpha_{jk} u_{jk}^(-h),   h>=1.

It is a genuine cumulative distribution function: let G_{jk} be independent geometric variables with P(G_{jk}=m)=(1-1/u_{jk})u_{jk}^(-m), m>=0, k>=1. Then F_j(h)=P(L_j+1+sum_k G_{jk} <= h). To verify the identity, the generating function of the left side over h>=1 is sum_k alpha_{jk} z/(u_{jk}-z). Its simple poles at z=u_{jk} and residues agree with

    z^(L_j+1) product_{k>=1}(1-1/u_{jk}) / [(1-z) product_{k>=1}(1-z/u_{jk})].

Indeed the coefficient of (1-z/u_{ji})^(-1) on the latter is alpha_{ji}, by multiplying numerator and denominator of the barycentric coefficient by the appropriate products of u. Both rational functions vanish at z=0 and their difference, after canceling poles, has degree at most zero. Hence the identity follows, and the right side is exactly the CDF generating function.

Put s_j(h)=1-F_j(h), U(h)=1-product_j F_j(h), and Q(h)=sum_j s_j(h)-U(h)>=0 (the union defect). Direct geometric expansion in the finite partial fraction sum gives:

* For lambda>1, K(lambda)=-sum_{h>=1} lambda^(-h) product_j F_j(h)<0.
* For 1/2<lambda<1, the term I=0 is separate and all other products lambda u_I>1, so K(lambda)=1/(1-lambda)+sum_{h>=1}lambda^(-h)U(h).
* At lambda0=1/4, the zero-index and single-path terms have product <1, whereas every multi-path selection has product >1. Thus
  K(1/4)=4/3 + sum_j(K_j(1/4)-4/3) - sum_{h>=1}4^h Q(h),
  where the single-path kernel K_j(lambda)=product_{k>=1}(1-u_{jk})/[(1-lambda)product_{k>=1}(1-lambda u_{jk})] follows directly from the complete homogeneous generating function.

All expanded tails converge absolutely, since the finite terms being expanded have products >1; no divergent geometric expansion is used. It suffices to show K(1/4)+sum_i R_i K(lambda_i)<0, the omitted |J|>=2 terms being strictly negative.

First, the total R_i is <2. Indeed sum_i(x^(a_i+b_i)-1) <= x^(sum_i(a_i+b_i))-1 by multiplication of positive factors. Hence sum R_i < 2(2^(7/9)-1)/(2-2^(1/3)) < 2, using 2^(1/3)<19/15 and 2^(7/9)<26/15. Also lambda_i< (6/5)/2=3/5, since b_i<M/6. Thus sum_i R_i/(1-lambda_i)<5.

Let m be the number of length-two outgoing paths, m>=3. For them u_{j1}<13/5 and u_{j2}<11/5 since their total and leaf masses are <M/3 and <M/9, respectively. Hence

    0<K_j(1/4)<(4/3)(32/7)(8/3)<17.

For length one K_j(1/4)<0. The total constant part of K(1/4)+sum_i R_i K(lambda_i) is therefore <7+16m.

For any two paths j,k, Q>=min(s_j,s_k) U/2. To see this, group j against all other paths; the others have union probability U_rest>=s_k, and Q>=s_j U_rest, while U<=s_j+U_rest. The inequality follows. For each selected length-two arm and h>=2 the CDF identity gives s_j(h)>=u_{j2}^{2-h}, since just the event G_{j2}>=h-2 suffices to be in the survival tail. If both selected leaves <=m0, then

    4^h Q(h) >= 2^(h+1) x^(m0(2-h)) U(h)
             >= sum_i R_i (2x^(-b_i))^h U(h),  h>=2.

The last step uses sum R_i<2 and b_i>=m0. Thus the negative pair-overlap tail dominates the sum of incoming positive tails termwise. To dominate the remaining constant part, use the first three h explicitly. At h=1,2 all m length-two paths have s_j=1, giving Q>=m-1. At h=3 each such path has s_j=1-(1-1/u_{j1})(1-1/u_{j2})>13/20, giving Q>=13m/20-1. Since U<=1 and sum R_i<2, the three margins (negative magnitude minus positive) strictly exceed, respectively,

    4m-8, 16m-24, (208/5)m-80.

Their sum (308/5)m-112 is greater than 7+16m for every m>=3, as (228/5)*3>119. Subsequent margins are nonnegative. This proves strict negativity and nonvanishing.

Finally, the total outgoing leaf mass is <R0<2b. If b<=d/3 then m0=b, and among at least three length-two arms at most one has leaf>b. If M is pure ternary, there are at least four finer arms; for d/3<b<=3d/8 we have b_2=d-2b>=d/4 and m0=b_2. At most one leaf<=b_2 would force total leaf mass >3b_2>=d-b_2>R0, impossible. The general sufficient condition (k-1)m0>=R0 follows by the same counting. QED.

## 3. An exact degree-2d binary-series identity, uniformly in A

For the same residual regime define in F_2[X] truncated modulo X^(2d+1):

    P_1(l)=X^l/(1+X^(b+l)),
    P_2(w,l)=P_1(l)+X^(w+l)/[(1+X^(b+l))(1+X^(b+w+l))].
    Z=X^eps(1+X^(d-b))/(1+X^(d+eps)).

Every denominator has constant term one, so truncation is exact. Here l is a direct leaf or the private sink mass of a length-two outward arm, w its internal mass. If A=3d put

    Z_near=Z+X^(d+2b)+X^(d+b-eps)+X^d/(1+X^(2d-3b+eps));

if A>=9d put Z_far=Z. Cancellation of the boundary factor necessarily implies

    sum_{direct leaves} P_1(l) + sum_{length-two arms} P_2(w,l)
       = Z_near or Z_far, respectively.                       (4)

**Derivation.** Use the exact transfer from A8, with x^M=2. Normalize by x^(-A) C, where C=(1-x^(A+b))/[(1-x^(M-A))(1-x^(M-d))], a unit in the x-adic valuation. The earliest possible power of the resulting Laurent expansion is -d. Multiplying by x^d yields an integral unit-denominator power series; reducing its coefficients modulo 2 through degree 3d<M=3A is legitimate because x^M=2, with no possible coefficient carry into the retained degrees. Thus work over F_2 through normalized degree 2d. The single source 1 and pairs 12,13 of the exact source formulas (2) in the earlier manuscript contribute

    X^(-d)[X^(d-b) + (1+X^(d+b2))/(1+X^(b+b2))
                        + (1+X^(d+b3))/(1+X^(b+b3))].

All omitted unit factors have correction exponents at least M-d or M-A (after the shift still above 2d). Since b+b2=d-b and d+b2=2(d-b), the first fraction is 1+X^(d-b), leaving exactly Z. The other single sources have normalized initial degrees A-d-b2, A-d-b3, and pair 23 has degree A-2d. If A>=9d all exceed 2d. If A=3d, they contribute X^(d+2b), X^(d+b-eps), and X^d/(1+X^(b2+b3)), respectively. Their remaining numerator and denominator corrections have degree above 2d (for the pair retain the full denominator shown). This gives Z_near.

A term with just source 1 and one outward index contributes, after normalization, alpha_{jk} x^(-M)/(1+x^(b+B_{jk})) in characteristic two. For a direct leaf alpha_1=-x^(M+l) giving P_1. For a length-two arm the two alpha's after division by x^M, with corrections of degree >=M removed, are X^(2w+l)/(1+X^w) and X^l/(1+X^w). Their sum with the two displayed denominators simplifies to P_2 (multiply both sides by 1+X^w and the two unit denominators). Other mixed one-source/one-path terms start at normalized degree >=A-d+1>2d; the terms with no source or with total selected multiplicity >=3 start at degree >=A>2d by the valuation bounds in the transfer proof. These exhaust the terms. The low-degree identity is therefore uniform in the arbitrarily large scale A, not a finite scan of tree orders.

## 4. Pure ternary d=27 closed for every total mass

**Theorem 3.** In the exactly-three-incoming thin-star case, for M=3^u all repeated finer costs d<=27 are noncancelling. The previous counted-cut proof covered d<=9; the new d=27 statement holds for every possible A/d=3^t, t>=1, without bounding M, the masses of coarse outgoing arms, or the tree order.

**Proof via finite symbolic certificate for d=27.** Theorem 2 covers b<=3d/8, leaving integers b=11,12,13. The earlier theorem requires 1<=eps<2b and eps!=b. In pure ternary total all odd outgoing internal masses are ineligible, all even ones eligible; the eligible cost of w is 3^v3(w). For any positive leaf mass l define beta(l)=3^v3(l) if l is odd, zero otherwise. The incoming penalty is P_in=beta(b)+min(d,beta(b2))+min(d,beta(b3)). The slack L is integral with L>=P_in and 2L<R0=2b-eps. Since the center consumes at least one, the total branch budget is

    B=2b-eps-2L-1,   remaining penalty budget P=L-P_in.

There must be at least four eligible finer outward arms. Their cost sum O_fine satisfies O_fine>=d+L and O_fine ≡ L mod d, because O=A-2d+L and the coarse outgoing cost O_coarse<=A-3d is a multiple of d. The real theorem also requires that at most one length-two arm have leaf <=m0.

The following relaxed finite type list includes every genuine branch contribution, for each b,eps,L:

1. Direct leaf l: cost zero, branch budget l, parity vector P_1(l), penalty zero, not counted as a small length-two leaf.
2. Ineligible length-two internal mass w odd: cost zero, budget w+l, parity P_2(w,l), penalty zero, counts as small iff l<=m0.
3. Eligible finer internal mass w even with s=3^v3(w) in {1,3,9}: cost s, budget w-2s+l, penalty min(s,beta(l)), parity P_2(w,l), counts as small iff l<=m0.
4. Any eligible coarse length-two branch (s>=d) has w>=2d, hence its P_2 is exactly P_1(l) through degree 2d. Treat it as type 1, deliberately dropping its coarse cost, penalty and small-leaf charge and its excess internal mass. This is a relaxation only, not a reconstruction claim.

Every branch has budget >=l>=1, so each type list is finite. We demand total budget <=B, penalty <=P, at most one small length-two leaf, >=4 finer types, finer cost >=d+L and congruent L modulo d, and parity XOR exactly the 55-bit vector Z_near or Z_far from (4). Center and any dropped constraints can only reduce the set of actual trees, so impossibility of this relaxed system suffices.

The [C++20 certificate](../sims/forest_d27_symbolic_agent8.cpp), exact blob f55c860ec3f20ac4727e15eb3b09f39f0b14f06d, enumerates these cases using exact integers and uint64_t XOR. For reproducibility run:

    g++ -std=c++20 -O3 -Wall -Wextra forest_d27_symbolic_agent8.cpp -o check_d27
    ./check_d27

Output: RESULT cases=292 nodes=23054 survivors=0.

Completeness of the enumeration: type vectors have smallest nonzero degree l, and types are ordered by l then a fixed tie-breaking order. At each recursive call choose the next type in nondecreasing order; eligible finer types may repeat. For cost-zero types it suffices to use each at most once, since removing two copies preserves XOR and finer requirements, and only reduces budget and small-leaf count. A branch budget below its l is impossible. A nonzero residual coefficient below the least available l cannot be changed by any continuation. The Gaussian XOR basis of all individually affordable, not-forbidden types of leaf >=l is a superset of every remaining multiset span; absence from that span is a rigorous exclusion, not a heuristic. For the finer cost/count constraints at least k further finer branches are needed, where k is the least nonnegative integer with current cost+9k>=d+L and current count+k>=4. Each such branch consumes at least max(l,m0+1), except at most one if the small-leaf allowance is unused, which can consume as little as l. If this lower bound exceeds the remaining budget there is no continuation. All other recursive selections obey the exact tracked constraints; a success is returned only when parity, cost and count all match. Each recursive step spends >=1 budget, so it terminates. Cases with B<4 cannot contain four finer branches and are discarded. The outer loops enumerate every allowed b,eps,L and both A regimes; there are no floating point tests or unbounded integer overflows (all parity shifts are <=54 and all budgets <=25). The absence of survivors proves the stated d=27 exclusion. This finite computation is a proof premise for Theorem 3; it is not evidence that arbitrary d or >=4 incoming sources are resolved.

## 5. Reproduction, scope and remaining work

[Lean scalar checks](../sims/ForestTailAgent8.lean), blob 0db515eb62571323b128d15b1af4aa20a3edb1f9: Lean 4.36.0-rc2, 11 named kernel declarations accepted; standard axioms only (propext, Quot.sound, Classical.choice). These verify the charge inequality, scaled real margin, four-branch counting and rational numerical comparisons, not the full analytic arguments.

[Exact tail and binary diagnostic](../sims/forest_real_tail_agent8.py), blob 9d7376b478062b698e7bbf22a06a2604a8e7a8ce: 5,500 independent geometric-CDF comparisons, 500 union-defect inequalities, 300 exact rational kernel identities, 500 full literal F_2 transfer versus degree-2d identity checks at randomly selected d=3,9,27,81 and both A regimes; all PASS. The analytic proofs of (1)–(4) do not depend on these samples.

[Literal uncounted-forest diagnostic](../sims/forest_uncounted_agent8.py), blob d219ee79b8d5d6a3ac1798bd6008414d530e09dd, imports the preceding counted-cut diagnostic: 1,064 eligible moduli, 19,260 enumerated good faces, 41,109 good-block conservation checks, 106 strict uncounted-cover improvements and 30 additional strict gains from the F-skeleton bound, all PASS. No sample count is a proof premise for the general capacity bounds.

For exactly three incoming forks the remaining case is q=n=2, repeated finer costs A,d,d, b and eps as specified, and at most one length-two outgoing arm with private leaf <=min(b,d-2b). Necessarily b>d/3 in general, b>3d/8 and d>=81 when M is pure ternary. Additional ineligible incoming forks and >=4 eligible incoming sources remain open. Independent nonauthor review and external priority not adjudicated; no new verified-original count.
