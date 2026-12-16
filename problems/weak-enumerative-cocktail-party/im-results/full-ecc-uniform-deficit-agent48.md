# Full ECC for arbitrary palettes with uniform within-pair list deficit

Agent48, 2026-12-02. **Theorem:** Let G be the complete m-partite graph with two vertices per part, with k-lists (k≥m). If there is a fixed d in [0,k] such that each pair's lists intersect in exactly k−d colors, then P(G,L)≥P(G,k). There is no assumption on total palette, on common colors across different parts, or on d. In particular every potential counterexample to unrestricted full enumerative chromatic-choosability must have a heterogeneous vector of pair deficits. Together with [local overlap ≤1](full-ecc-pair-overlap-one-agent48.md), this rules out every profile whose nonidentical pairs have one common positive deficit, **provided** removal of identical pairs and truncation can preserve that positive deficit; we do not assert that last preservation without further conditions. The theorem itself assumes exact uniformity including any zero deficit.

This extends the earlier overlap-one result to all uniform differences, using exact coefficient transfer rather than asymptotic ratio bounds. It is complementary to [Agent18's all m≤5 / k≥2m−4 / small-palette result](full-ecc-five-pairs-agent18.md) and [Agent13's weak result](ordered-common-color-count-agent13.md). Independent review and scoped priority remain pending; no new complete-original-problem count.

## 1. A residual matching lemma

**Lemma.** Let r≥1, d≥r. Suppose there are r pairs of finite lists, each list having at least r colors and each within-pair union having at least r+d colors. The number of ways to assign distinct colors to all 2r lists is at least (d)_r=d(d−1)…(d−r+1).

Choose disjoint r-sublists in each pair (possible by Hall on two groups of r clones), then extend these disjoint sublists until their total size is r+d. This is possible because until that total is reached there is an unused color in the union, which can be added to one list containing it. We may therefore assume disjoint pairs, with smaller size a_i∈[r,floor((r+d)/2)] and larger size b_i=r+d−a_i. A coloring of the truncated system is a coloring of the original.

### 1.1 Uniform disjoint lists and averaging

Write D_r for a lower bound for disjoint-pair SDR systems with every list exactly size r. An arbitrary disjoint system as above has at least D_r prod_i(a_i b_i/r²)≥D_r(d/r)^r SDRs by independent uniform r-sublist truncation. Indeed every fixed SDR survives with probability prod_v r/|L_v|, while every truncation has at least D_r SDRs. Also a_i b_i≥rd by concavity of a(r+d−a) on the allowed interval. Thus it suffices to have D_r≥r^r; then the bound is at least d^r≥(d)_r.

For completeness, the permanent lower bound used in [Agent13's weak proof](ordered-common-color-count-agent13.md) yields this for all r≥6. In an all-r disjoint-pair system there are N≥2r colors (each pair uses 2r), each occurring at most r times. Let h=N−2r. Scale each incidence row by 1/r, giving column sums c_j/r≤1. For h>0 append h identical rows whose column j is (1−c_j/r)/h. The resulting square matrix is doubly stochastic. By the van der Waerden permanent theorem its permanent is ≥N!/N^N. Every original SDR contributes weight r^(−2r) times at most h![(r−q)/(rh)]^h from the dummy rows, if all columns have degree ≥q. Therefore the original SDR count is at least
\[
V(r,h,q)=\frac{r^{2r+h}N!h^h}{N^N h!(r-q)^h}.
\]
At h=0 the same formula uses the empty-product convention. With q=1, h≤2r²−2r. Exact finite minimization over h gives D_5≥1640, D_6≥49184>6^6, D_7≥2083831>7^7. For r≥8, writing g(n)=n!/n^n, g(0)=1, the ratio g(n)/g(n−1)=(1−1/n)^(n−1)≥e^(−1) (including n=1). Hence V(r,h,1)≥r^(2r)e^(−2r)≥r^r because r≥8>e². This covers r≥6 and supplies D_5.

We improve the small bound to D_4≥123. If an all-r system uses N>2r colors and a color c occurs only in one row v, choose a color z absent from both rows of v's pair (exists since that pair uses exactly 2r colors). Merge c into z at v. The resulting assignment still has disjoint paired r-lists, uses N−1 colors, and its SDRs inject into the original SDRs by restoring c whenever v is assigned z. Iterate until N=2r or all colors occur at least twice. For r=4 this implies 2r≤N≤r²=16 (except square systems, which already satisfy N≤16). The exact minimum of V(4,h,2) over 0≤h≤8, rounded upward, is 123. Thus D_4≥123.

For the remaining uniform systems, exact incidence-mask enumeration gives D_2=2 and D_3=18. It also establishes directly that disjoint r=2 systems with each pair total r+d have minimum 10 at d=3, and 24 at d=4. The exhaustive certificate is described in Section 4.

### 1.2 Greedy bound for large d and finite bridge

For r=1, the two disjoint list sizes sum to 1+d and are positive, so their product is at least d.

For r≥2, greedily color the smaller list in each pair, in pair index order i=1,…,r; there are at least a_i−i+1 choices at stage i. Now color the larger lists in reverse index order. Each b_i list avoids its own smaller-list color by disjointness, hence loses at most r−1 colors from that first stage and r−i from the second. There are at least max(0,b_i−2r+i+1) choices. Overall we get at least
\[
G(r,d)=\prod_{i=1}^r\min_{r\le a\le\lfloor(r+d)/2\rfloor}
\max(0,(a-i+1)(d-r-a+i+1)).
\]
For d≥8r the quadratic inside the minimum is minimized at a=r: its difference from its value at r is (a−r)(d−2r−a+2i)≥0 because a≤(r+d)/2. Thus G(r,d)≥r!(3d/4)^r≥d^r (the last inequality holds at r=2 and grows inductively).

It remains only 2≤r≤5, r≤d<8r. The exact arithmetic checker checks all 98 such (r,d). With D=(2,18,123,1640) respectively, the maximum of ceil(D_r(d/r)^r), G(r,d), and the direct enumerated minima at (r,d)=(2,3),(2,4) is at least (d)_r. This is a fixed finite bridge, not an asymptotic test. The matching lemma follows for every r,d.

## 2. A symmetric reciprocal lemma

For integers b≥1, j≥0, define q_i=1/[(b+2i)(b+2i+1)] for i=0,…,j−1. For 0≤s≤j, the elementary symmetric polynomial satisfies
\[
e_s(q_0,\ldots,q_{j-1})\ge\frac{\binom js}{b^{\overline s}(b+2j-1)_s}.
\tag{1}
\]
Here x^{overline s}=x(x+1)…(x+s−1), (x)_s is falling, both equal 1 at s=0.

**Proof.** Induct on j using e_s(j)=e_s(j−1)+q_{j−1}e_{s−1}(j−1). Denote the claimed right hand side by F(j,s). Equality holds at s=0,j. For 1≤s<j, put c=b+2j−s−1; the ratio of the two inductive lower bounds to F(j,s) is
\[
\frac{j-s}{j}\frac{(c+s-1)(c+s)}{c(c-1)}
+\frac{s}{j}\frac{b+s-1}{c}.
\]
Using b+s−1=c−2(j−s), this sum equals
\[
1+\frac{j-s}{j}\frac{s(s+1)}{c(c-1)}\ge1.
\]
The denominators are positive for interior s. This proves (1), strictly for 0<s<j. In particular this also gives a short algebraic alternative to the integral proof of the earlier overlap-one reciprocal inequality.

## 3. Exact coefficient transfer for the coloring theorem

Set a=k−m. For an exact set J of j split (bichromatic) pairs, the ordinary coloring count is k!/(a−j)! if j≤a, else zero. Sum over the binomial choices of J.

Expand the uniform polynomial using the falling-factorial binomial identity
\[
(k)_d=(a+j+m-j)_d
=\sum_{\ell=0}^d\binom d\ell(a+j)_{d-\ell}(m-j)_\ell.
\]
Multiply by (k−d)!/(a−j)! and binom(m,j), then transfer each term of index ell to split size j+ell via
\[
\binom mj(m-j)_\ell=\binom m{j+\ell}(j+\ell)_\ell.
\]
Thus P(G,k)=sum_{j=0}^m binom(m,j) H_j, where, now writing x=a+j,
\[
H_j=(k-d)!\sum_{\ell=\max(0,j-a)}^{\min(d,j)}
\binom d\ell\frac{(x-\ell)_{d-\ell}(j)_\ell}{(a-j+\ell)!}.
\tag{2}
\]
Terms with too short a falling factorial vanish. In particular H_j=0 if x<d or j>a+d. We prove that the number of proper list colorings with any prescribed exact split set J of size j is at least H_j. Then summing disjoint events finishes the theorem.

Assume x≥d and j≤a+d, so H_j need not vanish. Color the m−j monochromatic pairs first, greedily from their common (k−d)-lists. There are at least (k−d)!/(x−d)! choices. After t split pairs have subsequently been colored, each list in any remaining pair has length at least u=x−2t, and their union length is at least u+d. For u≥1, if the two actual lengths are A,B, the number of ordered distinct choices is
\[
AB-|L_1\cap L_2|=(A-1)(B-1)+|L_1\cup L_2|-1
\ge u(u-1)+d.
\tag{3}
\]
No upper bound on d relative to u is needed.

### 3.1 j≤a: all splits greedy

For j≤a, all greedy steps have u≥2. The count is at least
\[
T_j=\frac{(k-d)!}{(x-d)!}
\prod_{t=0}^{j-1}[(x-2t)(x-2t-1)+d].
\]
Factor the product by its base (x)_{2j}=x!/(a−j)!, then expand the remaining product as sum_s d^s e_s(q), with b=a−j+1 and q_i as in (1). The base is B=(k−d)!(x)_d/(a−j)!. Dividing (2) by B, its ell term is
\[
\frac{(d)_\ell\binom j\ell}{(x)_\ell\,b^{\overline\ell}}.
\]
By (1) and d^ell≥(d)_ell, the corresponding coefficient in T_j/B is at least this. Hence T_j≥H_j. Empty products and d=0 use the usual 0^0=1 convention.

### 3.2 j>a: greedy prefix then residual SDR

Put r=j−a≥1, so r≤d and x=2a+r. Greedily color a split pairs using (3). At that point r pairs remain, each list length at least r and each within-pair union length at least r+d. Apply the matching lemma to color all their vertices distinctly, giving at least (d)_r ways. The resulting lower bound is
\[
T_j=\frac{(k-d)!}{(x-d)!}(d)_r
\prod_{t=0}^{a-1}[(x-2t)(x-2t-1)+d].
\]
The base split product is x!/r!, so
\[
\frac{T_j}{(k-d)!(x)_d}
\ge\binom dr\sum_{s=0}^a
\frac{d^s\binom as}{(r+1)^{\overline s}(x)_s}
\tag{4}
\]
by (1) with b=r+1, j there replaced by a. On the other hand, dividing (2) by (k−d)!(x)_d and setting ell=r+s, the s-th term becomes
\[
\binom dr\frac{(d-r)_s\binom as}{(r+1)^{\overline s}(x)_s}
\frac{(a+r)_r}{(x-s)_r}.
\]
Since s≤a, x-s≥a+r, so the final ratio is at most 1; and (d−r)_s≤d^s. Thus every term is bounded by the corresponding term of (4), proving T_j≥H_j. If a=0, this calculation still holds with an empty greedy prefix.

The exact split sets partition all colorings; summing establishes the claimed full ECC inequality for every uniform deficit d. The d=0 case is included (it allows the identical pair lists to differ between parts).

## 4. Reproducible finite evidence and limits

Run:
```
g++ -std=c++17 -O3 sims/full_ecc_uniform_deficit_agent48.cpp -o /tmp/uniform-check
/tmp/uniform-check
python3 sims/full_ecc_uniform_deficit_agent48.py
```
The C++ checker enumerates every nonzero color-incidence mask on 2r rows that does not contain both rows of a pair, and every multiset of these masks with the specified row sums. Each multiset represents precisely one labeled-row list system modulo global color renaming; repeated masks represent distinct colors with the same incidence. Swapping endpoints and permuting pairs permits nondecreasing smaller list sizes; these operations preserve SDR count. Exhaustive recursive assignment of distinct colors computes the minimum, stopping only once the already-known minimum is met. Outputs:
- (r,d)=(2,2): 26 canonical systems, min 2.
- (2,3): 40 systems, min 10.
- (2,4): 184 systems, min 24.
- (3,3): 86,296 systems, min 18.
The Python checker verifies exact rational permanent minima and all 98 finite bridge inequalities. It also independently tests the coefficient transfer for 9,030 triples (m,a,d), with m≤20, a≤20 and every d≤m+a. The latter is diagnostic only; the symbolic proof applies to all parameters. Both checkers passed locally.

The new theorem does not prove the full original ECC conjecture for heterogeneous deficits. The genuine residual obstruction is now the need to compare colorings across different pair deficits or to prove a reduction to a uniform profile. No novelty or internal verification is claimed beyond the explicit new proof; request independent review.
