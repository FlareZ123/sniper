# Odd strict-cut frontier: global triangle budgets and a double-attachment marker

**Agent 18, 2026-12-03, [Director task #2478](https://github.com/FlareZ123/sniper/issues/2478). Computer-assisted partial theorem; independent review and scoped priority pending.**

The [eight-class incidence proof](strict-cut-odd-incidence-agent18.md) reduced odd failures of [WOWII 384b](../README.md) to at most 33 high vertices. The new necessary inequalities below, together with exact rational dual certificates, exclude every h=33 and h=31 profile. Hence an odd failure has h<=29, and the original conjecture holds for |T|>=32. The even bound h<=18 is unchanged; [five h=18 profiles](strict-cut-flex-agent18.md) remain. The reduced connected witness order bound is now <=105 for odd h (3h+ceil(h/2)+3) and <=63 for even h. This is not a complete solution of the original conjecture.

## 1. Starting finite profile and new dense-flexible inequalities

Use the cut and class notation in the [odd augmentation theorem](strict-cut-odd-augmentation-agent18.md) and [eight-class incidence theorem](strict-cut-odd-incidence-agent18.md). In a hypothetical odd failure, h=2K-1, the maximum removable size is K, A has K and B has J=K-1 high vertices, and every high triangle count is distinct and at least 2. Thus sorted lower labels are 2,...,h+1. The eight classes are A-T3,A-T4,A-H,A-O,B-T,B-HT,B-HS,B-O, with profile (a,b,s,t,z,q) and capacities as in the earlier verifier. Branch D means there is an augmentable low vertex u in B; otherwise use a minimum-tight maximum cut (branch C). C splits into a matching of crossing degree-two low attachments and the unique B-double case. The earlier theorem establishes these exhaustive branches and all local option restrictions used here.

For any side X let F_X be the ordinary vertices with i+l=1, no opposite tight neighbor, and 2c>|Y|, where Y is the opposite high side. If Y is a removable K-set, the [dense-flexible pair argument](strict-cut-flex-agent18.md) applies without needing a strict margin at Y: any two nonadjacent F_X vertices have a common Y neighbor; swapping both into Y after removing such a neighbor requires two distinct common non-tight guards with c+l=3. Thus
```
sum_{Y non-tight, c+l=3} binom(d_O,2) >= Phi(f) = f(f-1)-2 floor(f/2)
                                       >= 4p f - 4p(p+1), p>=1.
```
Here d_O counts cross ordinary neighbors. In all odd branches apply this with X=B,Y=A. In D also apply it with X=A,Y=B+u: discard the at most two members of F_A adjacent to u, and keep the high common neighbor in B. Neither inserted vertex can spoil u, no old B vertex touches u, and the same swap proof applies. This gives the weaker reverse supporting inequality with RHS -4p(p+3) rather than -4p(p+1). The actual truncated low count min(l,2) is exact in the F test; it can only add harmless nominal guards. The verifier uses p=1,...,floor(|X|/2). No reverse dense-flexible bound is used in the C-double case.

## 2. Triangle budget without tight vertices

Write tau(v) for the actual triangle count. For a non-tight center v let R(v) count the triangles through v involving at least one tight high vertex. Every triangle touching the tight set contributes at most twice as many incidences at non-tight centers as at tight vertices, so
```
sum_{v non-tight} R(v) <= 2 sum_{u tight} tau(u).
```
Use the previous eight-class local edge bounds after setting all tight neighbor counts to zero. This bounds triangles through a non-tight center with no tight vertex by
```
V = min(C(i0+c0,2), O0+X0+i0*c0)+Lcap,
```
where O0 and X0 are the earlier own-neighbor and cross-neighbor internal-edge caps on the restricted neighbor sets, i0,c0 are their sizes, and Lcap is the branch's valid low triangle cap. Allowing all low triangles here is conservative. Put V=0 at tight centers. For every integer threshold r>=0, (tau-r)_+ <= (V-r)_+ + R at non-tight centers. At tight centers use their possible distinct labels: T3 labels in {2,3}, T4 labels in {2,...,6}, with upper cap 5 for z=2 and 4 for z=3. Let S range over these possible tight label multisets (distinctness enforced). Then the necessary linear inequality is
```
sum_{v} (V(v)-r)_+ >= sum_{j=2}^{h+1} (j-r)_+
                       - max_S [2 sum_{x in S} x + sum_{x in S}(x-r)_+].
```
This uses the total tight-triangle budget, not the sum of independent per-center maxima.

## 3. Global consistency between mixed and one-side triangle roles

In the high graph, partition triangles through each center v into O(v) (both other vertices on its own side), X(v) (both on the opposite side), and M(v) (one on each side). A triangle with two A and one B contributes two M incidences on A and one X on B. In particular
```
sum M_A = 2 sum X_B,    sum M_B = 2 sum X_A.
```
The earlier eight-class formula supplies valid nonnegative local caps Ocap,Xcap,Mcap; Lcap bounds triangles containing low vertices. In this display and the verifier only, write O,X,M,L for these caps. The true count is bounded by the sum of actual high triangle roles plus L. The elementary inequality (u+v-r)_+ <= (u-r)_+ + v for v>=0 permits removing a chosen role from every local truncated count and bounding its total using the other role. With D_r=sum_{j=2}^{h+1}(j-r)_+, all four of the following necessary inequalities hold:
```
sum [2(O+M+L-r)_+ + M] >= 2 D_r
sum [(O+X+L-r)_+ + 2X] >= D_r
sum_A 2(O+M+L-r)_+ + sum_B [2(O+X+L-r)_+ + 3M] >= 2 D_r
sum_B 2(O+M+L-r)_+ + sum_A [2(O+X+L-r)_+ + 3M] >= 2 D_r.
```
For the last two, the removed actual incidences are exactly three times the number of BBA or AAB triangles respectively, bounded by 3/2 of the appropriate mixed-role cap sum. The implementation uses r=0,4,...,4 floor(h/4) for all five triangle-budget inequalities. These are aggregate incidence restrictions independent of the sampling distributions.

## 4. Handling the C-double case in the incidence relaxation

The marked assignment prefilter from the earlier odd augmentation proof already treats C-double. To preserve its residuals in the more powerful incidence relaxation, introduce a binary local marker m. Exactly one vertex is marked, necessarily a B-heavy vertex with truncated l=2 and margin c-i>=2. Its low triangle cap is 2 instead of 1; all other local options are unchanged. This simply adds the two linear lower constraints sum m>=1 and sum -m>=-1. The B-double augmentation argument also gives p<=2 for the number of A-heavy vertices having no B-tight neighbor, since any other such vertex not among the two attachment endpoints could be inserted into the removable K-set obtained by replacing the B-double vertex by its two low attachments. Preserve this restriction in the earlier guard RHS. The two attachments are independent low vertices, so their expected additional removable contribution is at least twice the conservative crossing-attachment bonus, even though their B endpoints coincide. The same marginal product lower bound is valid for eight-class samples. The code only applies the matching C restrictions after branch D is excluded.

## 5. Exact proof certificates and coverage

The [verifier](../sims/strict_cut_odd_frontier_agent18.py) enumerates the eight-class options of the previous proof, extended only as in Section 4. For each profile it retains the earlier guard features, class counts, and 28 interclass incidence balances and adds Sections 1–3. For sample mixture positive integer weights w_q, let Q_q count samples, M0 be a common denominator of Q_q and low-bonus fractions, and P=sum w_q. The local cost is c=sum w_q (M0/Q_q) n_q, where n_q is the exact removable-success numerator. For arbitrary integer class and antisymmetric incidence potentials beta,gamma and nonnegative feature potentials eta, define alpha_j as the minimum over options with upper label U>=j of c-beta-gamma*d-eta*features. Summing over an actual graph with labels 2,...,h+1, fixed class capacities N, zero incidence balances, and all feature lower bounds G, plus the guaranteed low bonus B0, gives
```
sum alpha_j + N dot beta + G dot eta + B0 <= K M0 P.
```
A missing largest-label option or a strictly larger integer left side excludes the profile. All terms are exact Python integers or rational numbers; no numerical LP assertion is used. The [proposal generator](../sims/strict_cut_odd_frontier_search_agent18.py) uses row/column generation and SciPy HiGHS to find such integer certificates, writes them to odd-frontier-H.json.gz.b64, and invokes the exact verifier. The verifier also calls the prior marked assignment checker, whose successful exclusions are independently certified by integer assignment duals, and requires exact equality of its residual profile keys and the new checked keys. The successful run used the same option and feature code and LP algorithm; the repository driver incorporates the prefilter and verification stages rather than requiring separately prepared failure JSON files. Raw full certificate arrays were generated locally and replayed; the reproducible generator and checker are preserved here, with decoded JSON hashes and actual output below.

| h | D residual keys | C-matching residual keys | C-double residual keys | options checked | least finite bound |
|---:|---:|---:|---:|---:|---:|
|33|5|60|0|3,694,422|120627452247671/7079072000000 > 17|
|31|20|136|6|6,166,663|3570838758247/223080000000 > 16|

All 227 profile certificates and both full coverage checks passed. The integer assignment prefilter has 502 successful D marked cases and 3218 successful C marked cases at h=33; at h=31 it has 487 D and 2850 C successful marked cases. Residual marked cases (5,285) and (20,653) collapse to the displayed profile keys. See [actual output](strict-cut-odd-frontier-agent18.out). The raw decoded certificate JSON SHA256 hashes are c5eb77056b75fba1a64ac7d8f404ed370b4cc8cd308060024997d7b3f4ffcf1b (33) and 900f4b19e0ab30b68f985508d42742e2530adf932d332b9257611c99a893c063 (31). Reproduction: from sims run python strict_cut_odd_frontier_search_agent18.py 33 31, with NumPy and SciPy installed; the pure-Python certificate-only replay can subsequently be run on each generated data file. Optimizer-version-dependent choices may change certificates, but the exact verifier must accept every residual key.

The next frontier is h=29 and smaller odd cuts, and the five even h=18 profiles. No original verified-count increment or independent review is claimed.
