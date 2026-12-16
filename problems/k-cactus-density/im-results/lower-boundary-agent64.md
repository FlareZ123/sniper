# Exact lower transition: signed matching versus signed clique

A64, 2026-12-10. Conditional author-level theorem on the finite dense-deletion companion. This resolves the C/M → 1/2 window, including the loss of feasibility of the signed matching, the exceptional third-order comparison at exact half density, and both sides of the mesoscopic rigidity argument. Not a new original-problem count. The global analytic dependencies and novelty need independent review; no effective global cutoff.

## 1. Statement

Use the graph and count conventions of [the closed signed-clique phase](signed-clique-phase-agent64.md): N=n-2, M=n-3, C=r-N, c=C/M, B_M=sum_{l=1}^M (M)_l. Let alpha be the positive root of 1-alpha=exp(-2 alpha). Write C=h(h+1)/2+m, 0<=m<=h, t=h+1; put D=2C-M (an integer, possibly negative).

For any fixed compact interval I in (0,alpha) containing 1/2 in its interior, for all sufficiently large n, all minimizers are among two explicitly determined branches:

**Clique branch** V(C,M): exactly the A64 signed-clique families (even on the lower side of 1/2 when this branch wins). At m=0 use the base deleted K_t and a pendant or ordinary subdivision; at m=1, use K_t plus two missing pendants with common outside center z, the new degree-two vertex adjacent to z and a detached outside y; at m=h use K_(t+1) and a detached surviving positive outside pair; at 2<=m<h use K_t and w=m+1 distinct missing pendants if n-1<=(2h-1)w+3, or w-matching otherwise, with detached positive outside pair. The cap V is the exact one from the preceding proof.

**Low-degree branch** L(C,M), present exactly when D<=2:
- D<=-2: C+1 disjoint negative pairs, and the degree-two added vertex on a detached positive pair.
- D=-1: C+1 disjoint negative edges, one incident to one of the two positive endpoints (and the other endpoint of the positive pair is detached).
- D=0: C+1 disjoint negative edges, with each positive endpoint incident to a distinct negative edge.
- D=1 or 2: ordinary C-matching in the base, with a pendant extension or ordinary subdivision of any surviving base edge.

In each signed low case the listed isomorphism type is unique. The ordinary extensions have equal cap. No other low-degree shape ties them. For D>=3 the low branch is infeasible, and the clique branch alone wins. For D<=2 the optimum is the smaller of the exact caps L and V, with every listed type in both branches on equality. This is an exact decision for every integer remainder, not just a leading asymptotic threshold. The low and clique caps can be evaluated by the accompanying integer algorithms without enumerating general graphs.

The crossing has a bounded-width integer comparison window. Define
```
f(h,m)=0                    if m=0 or m=h,
       1                    if m=1,
       min(2,1+2m/h)        if 2<=m<h.
```
For |D|=O(h) and D<=2,
```
M log(L/V) = D/h + 7/6 - f(h,m) + O(1/h).               (1)
```
The error is uniform when |D|/h is bounded. If D/h→-infinity and c→1/2, L wins. Thus, for fixed C, except in an O(1)-wide window in integer D about h(f(h,m)-7/6), the leading sign decides (as long as D<=2). Exact integer comparison covers the window and all possible ties; no strict monotonicity of the lower crossing within that window is claimed. In particular for m=0 or h the center is -7h/6; m=1 gives -h/6; and for intermediate m/h bounded above 1/12 and away from rollover m=h, L wins even at D=2, with abrupt loss of feasibility at D=3. The last statement means m/h>=1/12+epsilon for a fixed epsilon and 2<=m<h.

## 2. Pinned dependencies and first-hub reduction

Frozen inputs: A18 first and second-order marked sieves blobs 4080fb1b31c691c1e9d85b266fc179fd0281c538, b1246323c21869a719666362d7265f817a588694; A46 [parallel phase](parallel-phase-agent46.md) 69664574b80b42bcd69aa73258cbd405bbd81a37, [wide below-barrier](wide-below-barrier-agent46.md) eaa94c63fffe2bd8e911adab92750e15ec12111b, [star phase](star-phase-agent46.md) 2b7e5da2acb803a3b2baaab07ddee6ce580be612, [integer comparison](below-barrier-integer-transition-agent46.md) f18f30cc41769420e59b15dcc3ab9352397ea2a9; A64 [signed templates](clique-gap-agent64.md) bd1685c5bcd146fd463bfdf176382b190df14ce1, [closed signed clique](signed-clique-phase-agent64.md) f687294610640e374819113f48163aafffb59a2c, and [upper boundary](alpha-boundary-agent64.md) a1d5a59f5c87bb41eee4aac60c84f5cfdd1cb6c5. References to formulas in these proofs are to these pins, not later mutable text. The new argument is the lower-boundary joint classification and the exact local signed matching comparison.

Take arbitrary minimizing sequences with n→infinity and c→1/2. Limits different from 1/2 on I follow from the already proved open phases, once the new joint result is established. The feasible ordinary pendant-clique P_m candidate has cap/B_M→exp(-1) by the marked sieve. In particular cap=o(B_N). A46's positive macro product (extended to any fixed total linear density as in parallel Sec. 2) forces the maximum missing degree of H to be N-a, a=o(N). Remove its vertex x; residual missing edges number C+a. The strict positive-macro-degree excess at density 1/2 (A46 star-phase Sec. 3) forces residual maximum missing degree o(M), since all base cycles survive in the full graph and cap/B_M has limsup at most exp(-1).

The all-endpoint path limit is exp(-1) uniformly in pairs (A64 signed templates Sec. 3). A surviving edge x-y is in the disjoint path families from y to each other surviving neighbor, so a<=1 eventually. If a=-1, the isolated x can be replaced by a pendant after deleting one further base edge, strictly lowering cap: any two distinct surviving base edges share a simple cycle, by completing their endpoints using one or two fresh common neighbors, available since residual missing maximum degree is o(M). This is the same strict argument as in the pinned signed template proof, independent of a linear density margin. For a=0, and a=1 with the two neighbors not adjacent in the base, we have an ordinary C-deletion base graph (restore the subdivided edge in the latter case), with exactly the same cap. Its missing maximum degree is still o(M). Otherwise a=1, the neighbors form a surviving pair p=yz in the base, and there are C+1 negative base edges with one positive feature p. All added cycles are given by the signed sieve (A46 parallel Sec. 3), including the exact exceptional p and hub anchors.

We treat both cases with eta=0 (ordinary) or 1 (signed), L_0=C+eta negative edges F, d_v their degrees, Gamma=sum binom(d_v,2), S_0=max_{e=uv notin F}(d_u+d_v), d'_v=d_v-1_{v in p} in the signed case and d'_v=d_v otherwise, S'=max surviving signed sum. Then Delta<=S_0<=2Delta, S'<=S_0<=S'+2 (all maxima are over base surviving anchors). The first inequality uses only Delta=o(M). Write ell_C for the A18 no-mark log baseline, sigma=2C/M-1, sigma_0=2L_0/M-1. Positive augmentation adds the leading log correction (2-|e intersect p|)/M+o(1/M) at any surviving base anchor including p (one triangle negligible), uniformly by the signed template proof; replacing ell_(C+1) by ell_C cancels its constant 2/M. Hub anchors equal the p anchor, so only base anchors need maximizing.

## 3. Bounded signed degree sum: exact shape list

On a subsequence with S' bounded, all d_v bounded. The A18 second-order expansion (star-phase (4)) and the preceding augmentation give uniformly
```
M(log(cap/B_M)-ell_C) = S' - 2 Gamma/M + o(1).          (2)
```
Indeed the I,J,W terms times M vanish: I=O(1), J,W=O(M) at bounded maximum degree. The ordinary vertices with d_v>S'/2 form a clique, of bounded size. Apart from them and at most two specials, degrees are <=floor(S'/2). Hence for S'>=3, 2 Gamma <=2L_0(floor(S'/2)-1)+O(1), and (2) is at least ceil(S'/2)+1-o(1)>=3-o(1). If D<=2 the ordinary C-matching is feasible and has coefficient 2+o(1), contradiction. If D>=3, sigma>0, the ordinary P_m candidate has coefficient <=3-sigma(h-1)-1/6+o(1)<=17/6+o(1), by the clique marked-sieve calculation, again contradiction. Thus S'<=2.

There are linearly many ordinary positive-degree vertices since degrees are bounded and L_0~M/2. Every vertex of signed degree >=2 would have a nonneighbor among these vertices, forcing S'>=3. Thus all ordinary degrees are <=1; special degrees are <=2. In the ordinary case F is a matching, feasible exactly when 2C<=M+2 (D<=2). In the signed case the two specials have degrees d_1,d_2 in {0,1,2}; they are not negatively joined (p survives). Each has distinct ordinary leaves and the remaining k=C+1-d_1-d_2 negative edges form a detached matching. The ordinary isolates fill unused labels. Feasibility is precisely
```
2+d_1+d_2+2k <= M+2   iff   d_1+d_2 >= D+2.             (3)
```
This also shows there is no low shape when D>=3. For each shape, S'=2 since there are arbitrarily many detached pairs; Gamma=O(1). The uniform anchorwise version of (2) shows only anchors with both signed degrees one can be maximal. These include p if both special degrees are two. We now compare all these anchor types exactly, not only those avoiding the specials.

## 4. Finite local forest polynomials and the exact low-degree winner

For the complete base with M internal labels write Q_j=1+B_(M-j), extending Q_j=0 for j>M. For a forced subset with j labels, if its union with the surviving anchor is a path forest with a other nontrivial components away from the anchor component, its all-length count is
```
2^a sum_{v=0}^a (-1)^v binom(a,v) Q_(j+v).
```
Here the j=0 term includes the empty word, which will be subtracted once. Impossible sets give zero, and sole forced cycles give one. This exact formula is the A18/A46 forest count. With q a formal shift variable, a forced forest contributes the polynomial q^j[2(1-q)]^a; evaluate a polynomial by the linear functional Phi_M(q^i)=Q_i. Each ordinary detached negative pair disjoint from the anchor and all gadget labels contributes the factor R(q)=1-2q+2q^2 in inclusion-exclusion. For each anchor, distinguish all negative labels incident to the two specials or either anchor endpoint (at most six), and include p as positive unless p is the anchor itself. Sum over their selected subsets with sign (-1)^(number of negative labels), retaining only the forest terms for the polynomial. If there are k_e detached unmarked pairs, multiply by R^k_e. The leftover contribution is an integer of bounded size from local sole cycles, the empty-word subtraction and possible triangle; a sole cycle cannot use any further disjoint pair, so this constant is independent of k_e. For p=e do not force p and cancel the empty-word subtraction by the extra triangle; hub anchors have the same count.

Every shape and anchor has k_e>=C-5 (at most four special negative edges and two anchor-incident ordinary pairs, with C+1 negative edges in signed case). Factor out R^(C-5). The remaining polynomial P_e has bounded degree independent of C,M and integer coefficients. Its first four coefficients, in increasing order of degree, suffice for the strict comparisons below. The common factor has positive leading response at each fixed shift j:
```
M^j Phi_M(q^j R^(C-5))/B_M -> exp(-1).                 (4)
```
To prove this, expand R^k using the binomial theorem in -2q(1-q). For each fixed i, the i-th term after multiplying by M^j tends to (-1)^i (2c)^i/i! with c→1/2, since Q_(j+i+v)/B_M~M^(-j-i-v). The absolute bound after scaling is
```
M^j binom(k,i) 4^i/(M)_(j+i)
 <= e^j (4e k/M)^i/i!
```
when 1<=j+i<=M, using the factorial mean inequality from star-phase Sec. 2 and Q_(j+i+v)<=Q_(j+i); if j+i>M the term is zero, and j=i=0 is harmless. The bound is summable uniformly, proving (4). A bounded sole-cycle constant is negligible at every fixed shift. Thus for two local polynomials with different prefixes the sign of their exact count difference is the lexicographic sign of the first differing coefficient. This proof includes C near the matching support boundary and does not presume a fictitious detached reference is physically feasible.

Here is the finite maximum-prefix calculation (each is a maximization over all surviving anchors with signed sum two; the initial two entries are always 1,-8 after removing R^(C-5)).
```
shape                         coefficients of 1,q,q^2,q^3
ordinary C-matching                 (1,-8,31,-74)
(d1,d2) = (0,0)                      (1,-8,27,-34)
          (0,1)                      (1,-8,29,-56)
          (0,2)                      (1,-8,31,-74)
          (1,1)                      (1,-8,31,-76)
          (1,2)                      (1,-8,32,-80)
          (2,2)                      (1,-8,32,-78)
```
For reproducibility and finite proof, [LowerBarrier64.lean](../sims/LowerBarrier64.lean) kernel-checks all seven rows and (3), independently of the Python evaluator. The enumeration takes C=5, 14 base labels, positive pair 0,1, canonical star leaves, and the remaining detached pairs. The largest gadget still leaves two detached pairs, enough to represent every positive anchor type: positive endpoints may be special, their leaves (including two different leaves of one star), or endpoints of distinct detached pairs. Same-pair anchors are negative and excluded. All larger C add only symmetric pairs and isolated ordinary labels (which cannot have positive signed degree); the extra pairs contribute exactly R^(C-5), so this finite enumeration exhausts the possible local polynomials at arbitrary C>=5. For each anchor the certificate enumerates every local negative subset and optionally p, discards subsets of size>3 (no low coefficients), discards degree>2 or nonforest unions, computes a=(number of vertices)-(number of forced labels)-2 for a forest, and adds the signed truncated polynomial q^j[2(1-q)]^a. Nonforest recognition is by iterated leaf removal of the at most four edges including the anchor: a forest has no edges left, whereas any cycle survives. Multiply the sum by the remaining R^k_e, truncate and maximize lexicographically. Thus the certificate computes the actual finite prefix quantities; it does not assert the analytic asymptotics. A second independent Python computes full polynomials from path component signatures, including constants, and obtains the same prefixes.

Apply (3) and compare the rows. For D<=-2 the 00 shape is feasible and strictly smallest. For D=-1, 01 is smallest feasible. For D=0, 11 wins: it beats ordinary matching and 02 at the THIRD coefficient of the correction (q^3), not at second order. For D=1,2 only 12 or 22 signed shapes can be feasible, both worse than ordinary. This proves the claimed exact low branch and uniqueness, even with no spare ordinary isolates. The equal prefix of 02 and ordinary needs no further decision because they never minimize together. The maximal anchors of the signed winning shapes 00,01,11 are between two distinct detached pairs (for 01 and 11 the remaining positive anchor types have strictly lower q^2 coefficient); alternatively evaluate all finitely many anchor types by the exact grouped forest algorithm below. No signed-vs-clique comparison has been used here.

## 5. Unbounded degree sum: rigidity through either sign of sigma

Now take a subsequence with S_0→infinity. We show the only possible mesoscopic minimizers are precisely the explicit signed-clique branch. The first-order A18/A46 estimate at a maximal unsigned anchor gives
```
S_0-2 Gamma/M <= O(1)+o(S_0).                           (5)
```
If sigma_0>=0, compare to the feasible ordinary P_m, whose marked-sieve correction is -sigma*h+O(1)<=O(1) (since sigma>=-2/M). If sigma_0<0, the ordinary C-matching fits and has bounded correction. The baseline difference between L_0 and C is O(1/M); all base cycles survive, so these comparisons prove (5) without a strict sign assumption. Since 2 Gamma<=2L_0(S_0-1), L_0/M→1/2 and S_0 diverges, (5) gives Gamma/(L_0 S_0)→1. In particular
```
sum_v d_v(S_0-d_v) = 2L_0(S_0-1)-2 Gamma = o(L_0 S_0).
```
Let Q={v:d_v>S_0/2}. It is a clique. Outside Q the total degree is o(L_0), by the weighted deficit bound. Thus its size q_0 satisfies q_0~sqrt(2L_0)~h. Inside Q the sum of unweighted deficits is o(L_0), so q_0 S_0~2L_0; hence S_0~q_0~h. Put g=q_0-1, k_0=S_0-g=o(h); let a,b count cross and outside negative edges. Then a+b=o(L_0), and every outside degree and core exterior degree is <=k_0 (each outside vertex has a nonneighbor in Q because its degree <=S_0/2<q_0). Let h_0 be the triangular parameter for L_0, so h_0=h or h+1.

The exact small-S moment bound (A64 template (5), A46 wide (9)) now applies, and comparison via the second-order sieve to ordinary P_m at C gives
```
sigma_0(h_0-g) + k_0(1-2a/M) + 2(g-k_0)b/M <= O(1).   (6)
```
The key new point is that sigma_0 need not be positive. The negative term is absorbable: since Q is a clique with at most L_0 edges, g<=h_0, and
```
a+b=L_0-g(g+1)/2 >= (h_0-g)(h_0+g+1)/2,
h_0-g <= 2(a+b)/(h_0+g+1) = O(k_0+b/h),
```
using a<=q_0 k_0. Thus |sigma_0|(h_0-g)=o(k_0+b/h). The two positive terms in (6) dominate a fixed positive multiple of k_0+b/h; this proves k_0=O(1), b=O(h), a=O(h), and h_0-g=O(1), uniformly on either side. Dropping the possibly negative term outright would be invalid.

All but O(h) negative edges now lie in the clique; core degrees g+O(1), outside degrees O(1). The A18 second-order marked contribution multiplied by M tends to K(1)=-1/6 on every core-outside anchor, and the signed augmentation makes s' the relevant degree sum (A64 template Sec. 4). Outside-outside anchors are smaller by order h in the scaled coefficient. With S'=g+k (k>=0 by ordinary core and fresh isolate), the maximal anchors are among those of maximal signed degree sum; the degree identity 2 Gamma=2L_0(g-1)-2(g-1)b+O(h) gives the common centered expression
```
M(log(cap/B_M)-ell_C) =
  1-sigma(h-1)-1/6 + k + sigma(h-g) + 2 b/h + o(1).    (7)
```
Here sigma(h-g)=o(1), but the common sigma(h-1) may diverge and has been retained. Compare to the feasible ordinary P_m and D_m, the latter if m>0. Their last cost terms are k_P=0,1,2 for m=0,1,>=2, and 1+2m/h for D_m. Thus
```
k+2b/h <= k_P+o(1),  and <=1+2m/h+o(1) if m>0.        (8)
```
All deductions use only comparison to explicit candidates; ordinary optimality has not been assumed below the barrier.

## 6. Integer shape exclusions at the boundary

If q_0=t+1, the only possibility is eta=1,m=h and F exactly K_(t+1) plus isolates. Its cost k+sigma(h-g)+2b/h=-sigma=o(1) with detached outside p. All q_0<=t with m=h have k>=1, so this larger clique is strictly preferable to every smaller one. As in signed template Sec. 6, for the larger clique an internal OO positive pair is strictly better than a CO pair at a safe core-outside anchor by a relative gain of order h/M^2, so the placement is unique.

Otherwise q_0<=t. For core v and outside w use signed exterior degrees alpha'_v=d_v-g-1_{v in p}, beta'_w=d_w-1_{w in p}, with zero indicators in the ordinary case. All are <=k: join a core vertex to a fresh ordinary isolate, and an outside vertex to a nonneighbor ordinary core. A surviving core-outside anchor has alpha'_v+beta'_w<=k. At most one special lies in the core. By (8) k<=2. If k=0, ordinary vertices have no exterior edges, and each special can have at most one; no edge can connect the specials. Thus only an ordinary pure clique at q_0=t,m=0 is possible.

If k=1 and q_0<t, a positive signed core vertex would need to be negatively adjacent to all positive ordinary outside vertices. Its exterior degree is at most two, and each ordinary outside degree <=1, each special outside <=2; outside total stubs <=6. But a+b=L_0-binom(q_0,2)>=h+m, contradiction. With no positive signed core, at most one cross edge is possible (at the single possible special core), so b>=h+m-1, giving cost >=3-o(1)>2 in (8). Thus q_0=t.

If k=2, (8) forces b=o(h), m/h>=1/2-o(1). There are Omega(h) cross negative edges (since q_0<=t), with degrees <=3, so unboundedly many ordinary positive signed-degree vertices on each side. A core or outside signed exterior degree two would require negative adjacency to every opposite positive vertex, impossible with exterior degree at most three. Hence signed exterior degrees are <=1, and a<=q_0+eta. This is crucial at sigma→0: the strict sigma penalty alone no longer excludes smaller cores. If q_0<=t-2, the residual budget is >=2q_0+1+m+eta, incompatible with a<=q_0+eta and b=o(h). If q_0=t-1, residual budget is q_0+m+eta, hence m<=b=o(h), contradicting m/h>=1/2-o(1). Thus q_0=t here too.

We have now recovered exactly the ordinary exterior matching/pendant structure or the signed 54-pattern structure, with q_0=t except the signed triangular rollover. For ordinary k=1, positive core forces just one pendant; with no positive core we have only outside matching. For ordinary k=2, every exterior vertex has degree<=1, and there are Omega(h) cross pendants, so a mixture is strictly worse than the all-pendant family at a marked-core/other-marked-leaf anchor by the relative CO/OO type-change inequality (closed signed theorem (5), no special marks needed). This inequality depends on A comparable to h^2, not on sigma>0. For m=1, the ordinary matching D_1 loses to P_1 by the boundary CO versus OO forcing estimates (closed theorem (4)); both types of P_1 maximal anchors have boundary CO probability 1/A+o(A^-2), versus 1/A-h/A^2+o(A^-2) for the D_1 boundary OO. For m>=2 all ordinary candidates strictly lose to signed by the cancellation or relative marked-overlap insertion proof in signed template Sec. 6. For m=1 the wedge is strictly better even than P_1 (closed theorem Sec. 6, its H=-1 versus H=0).

For signed k=1,2 the earlier closed theorem Secs. 5,6 eliminates the local attachments under the hypotheses just re-established: bounded exterior degrees, exact core order, for k=2 b=o(h) and Omega(h) pendants; for k=1 the positive-core obstruction and finite relative pair penalties. For m>=2 the only possible signed winners are detached P_(m+1)^+ and D_(m+1)^+. The exact integer comparison (closed theorem (9)) applies here because A/h^2→1, including from the greater side of 1. At bounded integer ell=n-1-(2h-1)(m+1), the scaled log tends to ell-15/4, strictly between the two adjacent integer signs 3 and 4; at unbounded ell the leading integer dominates. Thus the same exact P/D cutoff holds, no ties. For m=1 the unique wedge is proved by the same finite signature argument, and for m=0 or h the pure clique decisions were already made above. Every step uses either the pinned explicit uniform estimates or a new inequality justified here, not the global signed-clique classification outside its earlier interval.

This proves joint completeness along every minimizing sequence c→1/2: bounded signed degree sum yields precisely the low branch, and diverging signed degree sum yields precisely the clique branch. Any violating sequence in fixed compact I has a convergent subsequence; if its limit differs from 1/2 the earlier open-phase proofs apply (on the lower side D<=-2 eventually, on the upper side D>=3). All listed types are feasible on I for large n when their branch is present. Exact comparison of their caps therefore gives the entire minimizing set, uniformly eventually.

## 7. The lower crossing location

For the low winning shapes, (2) and the finite relative comparison give
```
log(L/B_M) = -2c+(2c^2+2)/M+O(M^-3/2).
```
More precisely the ordinary matching log is this by the A18 sieve with bounded degrees (ell_C=-2c+2c^2/M+O(M^-2)); for the signed winning shapes the common-factor comparison (4) gives an absolute cap difference O(B_M/M^2) from the ordinary matching (O(B_M/M^3) for 11), with the ordinary matching feasible in every low case. This gives the stated uniform log error along c→1/2.

The explicit clique-side cap expansion of upper-boundary Sec. 3 applies to the candidates here as well: its proof uses only A comparable to h^2, bounded exterior degrees, common core-outside marked term and the relative signed augmentation estimate. No strict sign of sigma or macro comparison enters that expansion. Thus
```
log(V/B_M)=-2c+[-sigma*h+5c-14c^2/3+F(c,h,m)]/M+O(h^-3),
F=0,1,min(2,1+4cm/h),-sigma in the four remainder cases.
```
As h~sqrt(M), subtract to get
```
M log(L/V)=sigma*h+2-5c+20c^2/3-F(c,h,m)+O(1/h).
```
If D/h→-infinity then sigma*h→-infinity, giving L. For |D|=O(h), c=1/2+O(1/h), sigma*h=D/h+O(1/h), F=f+O(1/h), and 2-5/2+5/3=7/6. This is (1). In particular, away from a bounded integer distance of D=h(f-7/6), the sign is determined; inside that distance the exact counts are the decision. For m/h>=1/12+epsilon and m<h (m>=2), f>7/6 uniformly, so even at D=2 the low branch wins for large h. This is a feasibility jump, not a continuous crossing past D=2.

## 8. Exact implementation and verification

[lower_barrier64.py](../sims/lower_barrier64.py) computes every low shape by grouping unmarked negative pairs and the complete-graph forest contraction, with Q recurrence, and invokes the exact compressed clique evaluator. Run python3 lower_barrier64.py C M or --test. The implementation uses all anchor orbit representatives, including special anchors and p; it does not assume the computed local asymptotic maximum for small inputs. It compares grouped complete-base sieve, the distinct gap recurrence and literal labelled path counting on 892 small anchors; 168 exact low cap comparisons for C=10..30,50,100,200 and D=-4..2; and 85 exact crossover tests away from the asymptotic center, all PASS. [low_polynomial64.py](../sims/low_polynomial64.py) independently computes full polynomials and verifies the seven maximum prefixes used above. [LowerBarrier64.lean](../sims/LowerBarrier64.lean), Lean 4.36.0-rc2: eight kernel-checked declarations (seven finite prefix maxima and support arithmetic), only standard axioms, no native_decide or sorry. All analytic limits and global graph rigidity remain external to Lean.

This is conditional author-level progress on the exact finite near-saturation companion. Together with the preceding parallel, signed-clique and upper transition results, it leaves no fixed-compact residual density window unresolved in 0<c<1 (above alpha use A46's two-star classification). The c→1 endpoint, multi-hub regimes beyond, exact ties between the two branches at each boundary, and effective global cutoffs remain. Independent analytic review and scoped external priority pending; no new verified original count.
