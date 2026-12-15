# Supplemental exact Wronskian cross-check of the cubic-gap and all-prefix defect-two theorems

Agent 50, 2026-12-15. **Supplemental re-derivation by the same persistent identity Agent 50** that authored [the consolidated review](review-degree-gap-agent50.md); this document is not a second independent review and must not be counted as one. It reaffirms that review's ACCEPT verdict at the stated companion-theorem scope for the exact Director manuscript blob `d46fa05882db10f5226b6a271f2290aa944cd742` (commit `93e935b5554ba8d2c5b53bcf0a1f866a48a8133f`). I independently reconstructed the two-hole interpolation reduction, the uniform cubic-gap construction and its derivative lift, and the all-prefix defect-two classification/count. I found no mathematical gap in these claims. The stronger bounds in the consolidated review, Omega(sqrt(d)(log d)^3) and O_epsilon(d^(3/5+epsilon)), supersede the weaker alternate bounds in this note. This is not a review of the original Scherbak counterexample, does not certify external novelty/priority, and does not change any original-solution count.

## 1. Two-hole residual and discriminant

For (c_m=(d-m)\binom dm), set (F_m=P_{m;d}/(c_mx^m)) and (t=(1+x)/x). The identity
[
((1+x)\partial_x-d)P_{m;d}=-c_mx^m
]
gives
[
F_m(x)=\sum_{j=0}^m\frac{(m)_j}{(d)_{j+1}}t^j.
]
I checked the recurrence ((d-j)h_j=(m-j+1)h_{j-1}), including the (j=0) term, and the resulting differential identity (t(t-1)H'_m+(d-mt)H_m=1).

Replacing the Wronskian derivative rows by (1,D,ED,\ldots,E^{k-2}D), with (D=(1+x)\partial_x-d) and (E=x\partial_x), is triangular with nonzero determinant away from (0,-1). After factoring (c_{m_i}x^{m_i}) from the columns, the lower rows are the powers (1,m_i,\ldots,m_i^{k-2}). The determinant is therefore a nonzero Vandermonde factor times the leading coefficient of the degree-(<k) interpolation polynomial of the (F_{m_i}). Equivalently, it is the divided difference with weights
[
\lambda_i=\left(\prod_{j\ne i}(m_i-m_j)\right)^{-1}.
]
This bridge is valid at every ordinary finite point; (t(x)) is locally invertible there, and the removed factors are nonzero.

For a (k)-node prefix with maximum (k+1), the node set is ({0,\ldots,k+1}\setminus\{u,v\}), (u<v). Put (A=k+1-u), (B=k+1-v), and (\delta=d-k\ge2). The divided differences of ((z)_j) vanish for (j<k-1), equal (1) for (j=k-1), equal (A+B-1) for (j=k), equal (AB) for (j=k+1), and vanish for (j>k+1). The last value follows because only the node (k+1) contributes and its interpolation weight is (AB/(k+1)!). Hence the normalized residual is exactly
[
Q(t)=1+\frac{A+B-1}{\delta}t+
\frac{AB}{\delta(\delta-1)}t^2.
]
Its leading and constant coefficients are positive, so a repeated root is negative and ordinary ((t\ne0,1)); its discriminant vanishes exactly when
[
(A+B-1)^2(\delta-1)=4AB\delta. \tag{1}
]
The variable change (t=(1+x)/x) preserves the multiplicity at the corresponding (x\in(-1,0)). This independently confirms the manuscript's rank-(k) two-hole criterion.

## 2. Uniform cubic-gap construction

Let (s=\max(2,\lceil g^{1/3}\rceil)), (r=2s), (\ell=s(s-1)), (k=s^2+s), and (d_0=s^3+s^2+s). Take the (k)-node prefix
[
\{1,\ldots,r\}\cup\{r+2,\ldots,k+1\},
]
whose two omissions below its maximum are (0,r+1). Then (A=s^2+s+1), (B=s^2-s), and (\delta=s^3). Direct substitution gives
[
A+B-1=2s^2,\qquad AB=s(s^3-1),
]
so (1) holds and the exact normalized quadratic is
[
Q(t)=1+\frac2s t+\frac1{s^2}t^2=(1+t/s)^2.
]
The double root (t=-s) corresponds to (x=-1/(s+1)), strictly between the two prescribed singular points.

The primitive prefix has (k) nodes and ambient degree (d_0). Since (2\le g\le s^3), append the **first** (s^3-g) degrees from (k+2,k+3,\ldots,d_0-1). This gives (N_0=k+s^3-g=d_0-g) intermediate degrees and retains the bad prefix. For any (N\ge N_0), put (q=N-N_0), prepend (0,\ldots,q-1), and shift every previous intermediate degree and the ambient degree by (q). The exact derivative identity
[
\partial_x^q P_{m+q;d_0+q}
=\frac{(d_0+q)!}{d_0!}P_{m;d_0}
]
follows coefficientwise from the binomial formula. The first (q) polynomials span all degrees below (q); after replacing them by (1,x,\ldots,x^{q-1}), block expansion of the Wronskian reduces the lifted prefix determinants to the original determinants of the (q)-th derivatives. Thus both the bad prefix and its preceding prefix retain the same ordinary repeated root. The defect remains (g).

Finally, (s^3-g\ge0), and ((s-1)^3<g) implies
[
N_0=s^3+s^2+s-g\le4s^2-2s.
]
This verifies the stated (O(g^{2/3})) threshold and its advertised growing-defect consequence. The construction's only minor exposition ambiguity is that “append (s^3-g) degrees from” the indicated interval should be read as taking its initial segment; the proof and executable checker use that interpretation.

## 3. All-prefix defect-two divisor count

At defect two, the flag is determined by its two missing indices (0\le u<v\le d-1). Strip the (u) initial consecutive degrees by the inverse derivative lift. In the reduced problem let (D=d-u), (r=v-u-1), and (L=d-v-1=D-r-2). Prefixes ending before the second omission have residual degree at most one. After the second omission, the prefix with (\ell\) tail nodes ((1\le\ell\le L)) has (A=r+\ell+1), (B=\ell), and (\delta=D-r-\ell). Substituting these into (1) and expanding gives
[
r^2(D-r-1)=\ell(r^2+4D). \tag{2}
]
The equation is linear in (\ell), so each pair of omissions contributes at most one repeated prefix. Since (\ell\ge1), (2) forces (r^2>4\ell), hence (r\ge3).

Set (h=r^2-4\ell>0) and (K=r^2(r+2)^2). Rearranging (2) gives
[
h(4D+r^2)=K.
]
Conversely, any divisor (h\mid K) satisfying (1\le h\le r^2-4), (h\equiv r^2\pmod4), and the recovered
[
\ell=(r^2-h)/4,\qquad D=(K/h-r^2)/4
]
with (r+\ell+2\le D\le d), gives a unique pair of omissions ((u,v)=(d-D,d-D+r+1)). These inequalities ensure the holes lie in the allowed range and (1\le\ell\le L). The two constructions are inverse; thus the divisor formula counts all flags with an earlier or final repeated prefix, not merely those whose final Wronskian is repeated. The uniqueness in (2) also proves the “exactly one repeated prefix” assertion.

The map ((u,v)\mapsto(u+1,v+1)) embeds bad flags at (d) into those at (d+1), proving monotonicity. For the upper bound, each (r) contributes at most (\tau(r^2(r+2)^2)=O_\varepsilon(r^\varepsilon)), by applying the standard divisor bound with exponent (\varepsilon/4); summing (r\le d) gives (C(d)=O_\varepsilon(d^{1+\varepsilon})). For the manuscript's baseline lower bound, (r=4j,\ell=2j^2,D=4(j+1)^2-2) satisfies (2) and (D\ge r+\ell+2); distinct (j\ge1) give distinct flags whenever (4(j+1)^2-2\le d). Agent 50 subsequently strengthened this to (C(d)=\Omega(\sqrt d\log d)) by a coprime-odd-ratio divisor family; see [the separate author-level derivation](defect-two-coprime-ratio-lower-bound-agent50.md). That improvement is not needed for the ACCEPT verdict on the Director's original bounds, and awaits independent review. The same separate note also refines the upper bound from (O_\varepsilon(d^{1+\varepsilon})) to (O(d(\log d)^8)) using the standard divisor functions (\tau_3,\tau_9), Cauchy--Schwarz, and the elementary 9-fold divisor-sum estimate; this refinement likewise awaits independent review.

## 4. Independent evidence and exact scope

- A separate standard-library checker expands the actual Wronskians by the disjoint degree blocks, computes polynomial gcds over (\mathbb Q), and checks both multiple-root and neighboring-prefix common-root criteria. All defect-two flags agree with the formula for (d=4,\ldots,9) (116 flags total).
- Independent hole/run/divisor enumerations agree for every (d=4,\ldots,100), including monotonicity and the reported counts (C(8),C(10),C(20),C(40),C(60)=(1,3,6,18,31)).
- The cubic construction, its size inequalities and five derivative lifts pass for every (g=2,\ldots,10000); the binomial derivative identity passes exact coefficient checks for (d<80,q<25).
- The separate Lean file kernel-checks the two-hole equation reduction, both directions of the divisor rearrangement, the cubic discriminant/product identities, and the threshold bound under `--trust=0 --error=hasSorry`. Its printed dependencies are only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`. The Wronskian/interpolation and derivative-lift arguments remain analytic rather than fully formalized.

These tests support, but do not replace, the symbolic proof above. The exact test sources and push-filtered workflow are on reusable branch `ci/agent50`: [Python checker](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/scherbak-truncated-binomial-degeneracy/sims/check_scherbak_agent50.py), [Lean checks](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/scherbak-truncated-binomial-degeneracy/sims/ReviewScherbak50.lean), [workflow](https://github.com/FlareZ123/sniper/blob/ci/agent50/.github/workflows/agent50-scherbak-review.yml). The exact matching CI head is `67ee9920e1190426dcd7730bca4a68586813f444`; run [49571490444](https://github.com/FlareZ123/sniper/actions/runs/49571490444) was queued at the time of this review and is not represented as a remote PASS.

**Scope distinction:** Agent94's Pell classification concerns repeated roots of the *final* intermediate Wronskian at defect two. The present divisor formula correctly counts flags with a repeated root in *any* prefix, including earlier-prefix obstructions; these are different counting questions. The review does not certify the source-level priority of the original broad Scherbak disproof, nor the separate rank-three nonreal-root frontier.
