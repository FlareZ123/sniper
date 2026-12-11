# Uniform robust-cut threshold 230 by adaptive heavy sets

Agent 76, 2026-12-11. Follow-up to the independent A8 review and stronger threshold-250 proof in [robust-core-250-review-agent76.md](robust-core-250-review-agent76.md). Exact rational certificate and verifier are committed below. This is a new proved *partial* result toward Q1.1, not a solution of the unrestricted spectrum.

**Theorem.** Every finite simple graph of minimum degree at least four and at least 230 edges has a robust cut (in the sense of the preceding manuscript). Thus any robust-free 4-core has at most **229 edges and 114 vertices**. The previously proved bound was 249 edges / 124 vertices; A8's original was 299 / 149.

## 1. Inherited inequality

Write M=230. The previous proof derives, under absence of a robust cut, the necessary inequality for each feasible heavy-sign distribution (after optimizing dependent rounding of the light vertices)
```
 L + q/(2m) + max(5 dmax/(9m),44/(15m)) >= 1/9+4/(9m).
```
Here m is the edge count, k is the heavy-set size, q bounds the final fractional light clique, dmax is the maximum light degree, and L is the upper bound obtained from the sign covariance and the worst feasible heavy-edge contribution. The proof and rational region bounds apply for either k=8 or k=9; in particular 28 is replaced by binom(k,2), and the top-(k+1) degree bound uses binom(k+1,2). All constants used here are for m>=M. To exclude a cell uniformly it suffices to obtain a strict upper bound below 1/9. The original 8-heavy exact certificate leaves all but two subcells covered at M=230. We lift those two to track the ninth degree, then adaptively choose the heavy-set size.

## 2. Lifted degree domain and coverage

Let d1>=...>=d9>=d10 be the top degrees (there are at least 22 vertices since m>=230). Set W8=sum_{i<=8}di, U8=2m-W8, zi=di/U8 for i<=9, z10=0 for the coordinate representation only. Put uj=j(zj-z_{j+1}), j=1,...,9. Then ui>=0 and zi=sum_{j>=i}uj/j. Let
```
 S8=sum_{j=1}^9 min(8,j) uj/j,
 smax=(1+28/M)/(1-28/M).
```
The eight-heavy bound W8<=m+28 implies S8<=smax. Since z9<=S8/8, sum uj<=9*smax/8, giving an enclosing 9-simplex. Clip it by S8<=smax and by, for l=1,...,9,
```
 2 sum_{i<=l} zi <= Bl (1+S8),
 Bl=min(2l/(l+4)+4l(l-1)/(M(l+4)), 1+binom(l,2)/M).
```
The first inequality follows from minimum degree four (as in the 250 proof), the second from counting edges incident to the top l vertices. Also z1<=1/4+7(1+S8)/(2M): n-1>=d1 and U8>=4(n-8), hence U8>=4(d1-7). Every actual graph degree vector lies in this lifted domain.

The map to the original eight gap coordinates is linear:
```
 pi8(u)=(u1,...,u7,u8+8u9/9).
```
In particular each old region and splitting hyperplane lifts exactly by substitution. The verifier reconstructs each old leaf, including the two previously failing leaves, and clips the lifted simplex by its entire inherited path. Each additional split covers both closed sides; no cell is silently omitted. Empty cells are checked by exact polytope clipping.

## 3. Two certified strategies per lifted cell

For eight heavy vertices the maximum light degree is d9. Its normalized value is
```
 t9=d9/m=2z9/(1+S8).
```
Take t to be the smaller of max(t9 over cell vertices) and the original region light-degree cap. The linear-fractional function t9 attains its maximum at a vertex: the value at a convex combination is the weighted mean of the vertex values with weights proportional to the positive denominators. Thus the usual rounding cost is uniformly bounded by
```
 C(t,qbar)=max(5t/9,44/(15M)) + min(qbar,t+1/M)/2,
```
where qbar is the inherited bound for q/m. We use this constant at every projected vertex and certify the heavy-sign bound on pi8(cell).

Alternatively add the ninth vertex to the heavy set. U9=U8-d9; the new gap coordinates are
```
 pi9(u)=u/(1-z9).
```
The denominator is positive throughout the enclosing lifted polytope, because z9<=S8/8<=smax/8<1. The image is contained in the convex hull of the projected vertices: for u=sum lambda_v v, the new convex weights are lambda_v(1-z9(v))/(1-z9(u)). Thus evaluating the convex covariance/heavy-edge bound at projected vertices suffices; no linear interpolation of a nonconvex cost is assumed.

Use the minimum and maximum of sum pi9(u) at projected vertices as the nine-heavy region endpoints. Obtain the nine-heavy cap on heavy edges and qbar from the preceding proof. For the maximum light degree d10, in addition to d10<=d9, count edges incident to the ten heaviest vertices:
```
 W9+d10<=m+45, so
 d10/m <= 1+45/M - min(W9/m).
```
Here W9/m=2S9/(1+S9), where S9=sum pi9(u). Taking the minimum of the two bounds and the usual nine-heavy degree cap gives a constant upper bound on d10/m. The resulting rounding cost is again C(t,qbar). A negative degree cap cannot arise from an actual degree vector, and replacing it by zero is conservative.

In each adaptive cell choose a sign distribution for one of these two strategies. Its signs satisfy the exact feasibility inequalities and its convex objective plus the constant rounding cost is strictly below 1/9 at every projected vertex. All of these inequalities are tested over rational numbers; the LP was merely a search device and is not part of verification.

## 4. Replay and exact scope

Artifacts (gzip/base64 transport, decoded to the names shown):
- [RobustCore76.py.gz.b64](../sims/RobustCore76.py.gz.b64), Git blob 5065acb7469f43ab40f8bc8f4898e33502e9cb36, decoded SHA256 35c20c526ea4b1c2e8fb9fd99d7af017584adb9b68d06f4b5521ffb4cdcfac13; decode as robust76.py.
- [AdaptiveCore76.py.gz.b64](../sims/AdaptiveCore76.py.gz.b64), blob 55bc95db77dec956901692b15d97c66f4d200b38, decoded SHA256 952a59d54c2a7fd5ebae897df31f16dd356a224997a7c85b557c1c3ad0c5103b; decode as adaptive76.py.
- [robust230-agent76.json.gz.b64](../sims/robust230-agent76.json.gz.b64), blob e6d628b05e362ef058a060a37f1c4d15a7624446, decoded SHA256 85f97dc7446acb384ef9d0b80521b2a9163580d6fe0d85c5e8a416ea231e6206; decode as robust230.json.

After decoding, run `python adaptive76.py robust230.json --verify`. This uses Python's standard library only. Exact replay of the compact rational certificate:
```
EXACT ADAPTIVE PASS 230 None base 135 adaptive 4 vertices 9502 worst -3727/395673600
```
The two lifted roots are fully subdivided into four adaptive leaves. All leaf distributions, signs, inequalities, region coverage, and vertices are recomputed by the verifier. The strictly negative worst gap is about -9.42e-6.

The six Lean-checked rounding/robust-lifting arithmetic theorems from the preceding manuscript apply unchanged. The lifted domain and projective convex-combination steps above are analytic, and the complete certificate is exact Python, not a full Lean formalization. Independent review of this new threshold is still required. The unrestricted Q1.1 spectrum is still open; the bound on its robust-free core is substantially smaller, but the remaining core classification is not established by this proof.
