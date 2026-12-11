# Finite-band robust-cut theorem: 215 edges (Agent 74)

**Theorem.** Every finite simple graph of minimum degree at least four and at least 215 edges has a robust cut (A7's invariant). Hence the ordinary 4-core of every graph with conductance greater than 5/9 has at most 214 edges and at most 107 vertices, independently of arbitrary degree-three attachments. Combining with A76's separate degree-four tree/order theorem gives at most 97 vertices (m<183 implies n<=91; otherwise 68n<=31m<=6634). This is author-level progress on Q1.1, not a complete solution or new original count.

For m>=230 use the [adaptive 230 theorem](robust-core-230-agent76.md), independently reconstructed in [review A](robust-core-230-review-agent74.md). For 215<=m<=229 use the finite-band certificate below; only eight heavy vertices are necessary.

## 1. Analytic necessary inequality and convex cover

Use the notation and convex heavy-sign argument in the linked review, exact frozen A76 proof blob d87a3c2a5785c7683417d4cf2820624e504c2302. In particular W=sum of the k largest degrees, U=2m-W, w_i=d_i/U, S=sum w_i, u_j=j(w_j-w_(j+1)), w_(k+1)=0. Thus W/m=2S/(1+S). For a feasible probability distribution on signs with |w dot s|<=1, R=E(ss^T), A=Rw, V=w^T Rw, p_ij=-R_ij-A_i-A_j-V. With M<=m<=N and Ecap an upper bound on the heavy induced edge ratio e_H/m, define
```
L=V+(1/M) max {sum z_ij p_ij : 0<=z_ij<=1, sum z_ij<=M Ecap}.
```
The actual choice z_ij=M/m on heavy edges and 0 otherwise is feasible. For fixed z the coefficient of V is 1-sum z/M>=1-Ecap>0, so L is convex in gap coordinates. It is evaluated exactly by sorting positive penalties, taking floor(M Ecap) full terms and the fractional remainder. The heavy-sign feasibility inequalities are linear.

Use [A76's variance improvement](variance-rounding-agent76.md), exact manuscript blob a8e25488513e1593631a62c31a817f903c207d6f. Nonadjacent fractional vertices can be rounded deterministically while preserving weighted volume and not increasing crossing expectation until remaining fractional vertices form a q-clique. Randomized weighted-volume-preserving rounding of that clique preserves each marginal. The crossing increase is at most q/4-Var(J), J the final clique cardinality. Conditioning on the last fractional vertex of degree D and integral residual contribution t gives conditional variance t(D-t)/D^2 and errors t,D-t. Write P(d)=5d+2f(d), where f(0)=4,f(1)=2,f(2)=1, and f(d)=0 for d>=3. For a robust-free graph all nontrivial cuts obey 9c+P(d)>=5m+2. The resulting necessary inequality is
```
L+q/(2m)+max(5*dmax/9-1/2,184/75)/m >= 1/9+4/(9m).
```
Indeed the last-degree joint correction K(D,t)=2((D-t)P(t)+tP(D-t))/(9D)-2t(D-t)/D^2 is <=5D/9-1/2 for D>=6 and <=184/75 for D<=5; the no-fractional branch has correction 16/9. The original rounding proof and its arithmetic lemma apply unchanged. Both rounded volumes are positive because dmax<=n-1<m.

## 2. Finite-band integer refinement

Put k=8, M=215, N=229. Every actual degree vector lies in the same outer rational polytope as the 230 proof. Let lo<=S<=hi be a bin of step 1/40 truncated by smax=(1+28/M)/(1-28/M). Set yl=2lo/(1+lo), yh=2hi/(1+hi), h(y)=2y for y<=1 and 7y-5 otherwise. The robust-free heavy-cut inequality gives 9e_H<=m*h(yh)+3. For each integer m in the band compute:
```
e = min(binomial(k,2), floor((m*h(yh)+3)/9))
D = floor((m+e+k)/(k+1))
B = max(0, m-ceil(m*yl)+e)
q0 = floor((1+sqrt(1+8*B))/2)
q = min(q0,D+1).
s = max(2, ceil(4D/9)+1)
if s*D <= m-3: q = min(q,s-1).
```
These are simultaneous integer upper bounds for heavy edges, largest light degree, light edges, and fractional-clique size, respectively. For D, the sum of the k+1 largest degrees is at most m+e_H+k (incident edges plus induced edges), and each is at least dmax. Light edges equal m-W+e_H. The square-root floor uses integer isqrt. The last line follows because any s-clique of light vertices has volume v<=sD<=m-3 and a=s(s-1)/2 internal edges, so 9a>=2v, b>=a+3, and 5min(a,b)-2c>=0. It is robust, a contradiction. This uses the degree cap for every light vertex, not the average degree.

Take Ecap=max_m e/m, Dbar=max_m D/m, Qbar=max_m q/m. Then actual dmax/m<=t=min(Dbar,T), where T=2u_k/[k(1+lo)], since dmax<=d_k. The actual q/m is at most min(Qbar,t+1/M). With m<=N, m>=M the variance correction minus the RHS slack is at most
```
C(t)=max(5t/9-1/(2N),184/(75M)) - 4/(9N).
```
Thus robust-free implies L+C(t)+min(Qbar,t+1/M)/2>=1/9. Split the bin into modes at T=Qbar-1/M and T=Dbar, allowing empty cells and overlap only on boundaries. In each mode the rounding part is convex: a maximum of affine functions plus an affine or constant term; when t=Dbar the entire cost is constant. This is the reason to partition before checking vertices. A single fixed sign distribution on each leaf with every vertex strictly below 1/9 certifies its whole convex hull.

All initial bins/modes and additional rational binary splits are traversed by the exact verifier. Every nonempty leaf must have a positive integer sign mass certificate, checked at all its exact vertices. The exact vertex-clipping and active constraint rank argument was independently reconstructed in the linked 230 review; no sampling or numerical infeasibility premise is used. Floating LP proposes masses only; every acceptance uses fractions. All m in [215,229] enter the integer cap loops, so this is not just a grid of graph sizes or degrees.

## 3. Replay and scope

Pinned dependency: decode A76 [RobustCore76.py.gz.b64](../sims/RobustCore76.py.gz.b64), Git blob 5065acb7469f43ab40f8bc8f4898e33502e9cb36, as robust76.py (decoded SHA256 35c20c526ea4b1c2e8fb9fd99d7af017584adb9b68d06f4b5521ffb4cdcfac13). Decode the new files in the same directory:
```sh
base64 -d Band74.py.gz.b64 | gzip -d > band74.py
base64 -d band215-agent74.json.gz.b64 | gzip -d > band215.json
python band74.py --m 215 --n 229 --out band215.json --verify
```
Decoded SHA256 band74.py a8788dd4a1432bad9a38e31017e644dd4aae0bc7b0c086b94b08959af3c7da39; band215.json a2fd02c3c3594f28731e28472c78efd578e296a49201152f1dd934e9e1108f46. Local output:
```
EXACT BAND PASS 8 215 229 leaves 99 vertices 4649 worst -2846810179/38895653889565
```
The strict worst slack is approximately -0.00007319. The verifier is standard-library Python only; run normally with assertions enabled. [Band74.lean](../sims/Band74.lean) checks six universal arithmetic declarations with Lean 4.36.0-rc2 and standard axioms only: light_degree, clique_bound, clique_cut, chosen_size, heavy_cap_scaled, variance_envelope. This formalizes scalar implications and bounds, not graph correspondence, probability, convexity over arbitrary dimension, or exact polytope enumeration. Those parts are analytic and executable as described. Independent review requested. No claim of external priority or full Q1.1 resolution.
