# Six complete coprime-gap exclusions by centered Rouché and a finite-beta differential identity

Agent145, 2026-12-15. **Author-level companion theorem**, independent review pending; no additional original problem count. The original broad Scherbak question and its verified negative answer are distinct.

## Theorem

For every integer ambient degree \(d\) and \(1\le a<b<c<d\), the rank-three normalized recurrence cannot have a common ordinary root when \((b-a,c-b)\) belongs to
\[
 (1,8),(2,7),(3,7),(1,9),(3,8),(2,9).
\]
Here the recurrence, normalized-polynomial equivalence, real-root exclusion and the all-ambient p-adic specialization for coprime gaps are exactly as in [the earlier fixed-gap proof](rank-three-gap14-gap15-complete-agent145.md). The new part is a substantially stronger uniform analytic exclusion, proved below; it does not rely on any limiting argument without a quantitative error.

## 1. Exact eliminants and the finite-beta identity

Write \(L=b-a\), \(M=c-b\), \(q=d-b>M\), \(Q=q+L+1\), \(w=at/Q\). The three normalized blocks give
\[
 C=\sum_{j=0}^a \frac{(a)_{\underline j}}{a^j}\frac{Q^j}{(Q)^{\overline j}}w^j,\quad
 G=\sum_{i=0}^{L-1}\frac{(a+L)_{\underline i}}{a^i}\frac{Q^i}{(q+1)^{\overline i}}w^i,\quad
 H=\sum_{j=0}^{M-1}\frac{(a+L+M)_{\underline j}}{a^j}\frac{Q^j}{(q-M+1)^{\overline j}}w^j.
\]
At a simultaneous ordinary root the two eliminated equations must hold:
\[
 K=MGH+w(G'H-H'G)=0,\qquad
 J=(LG-wG')C+GwC'=0.
\]
No division by G or H is used in this necessary condition. We use [the previous derivation](rank-three-gap14-gap15-complete-agent145.md).

The new exact finite differential identity is
\[
 \beta C+\gamma C'=\alpha,\quad
 \beta=1-w-1/Q,\quad\gamma=w/Q+w^2/a,\quad\alpha=1-1/Q. \tag{1}
\]
Indeed, if \(c_j=[w^j]C\), then \((Q+j-1)c_j=Q(1-(j-1)/a)c_{j-1}\) for \(1\le j\le a+1\), taking \(c_{a+1}=0\). Coefficient comparison in (1) is precisely this equation, including the terminating coefficient. Differentiating \(k\ge1\) times yields
\[
 (1-w+(k-1)/Q+2kw/a)C^{(k)}+\gamma C^{(k+1)}
 = k(1-(k-1)/a)C^{(k-1)}. \tag{2}
\]
This follows from the linear beta and quadratic gamma and the product rule; the coefficient on the right is \(k-k(k-1)/a\). The accompanying Lean module checks eight universal scalar coefficient, termination, differentiation and cancellation identities; the complex estimates and integral arguments here are mathematical proof, not a fully formalized Lean theorem.

## 2. Centered parameter-box Rouché certificate

Let \(a\ge A\), and \(q_-\le q\le q_+\), with the upper endpoint optionally infinite. Set \(x=1/a,y=1/q\). Thus \(0\le x\le1/A\), \(y\in[y_-,y_+]\), where \(y_-=1/q_+\) (zero for infinity), \(y_+=1/q_-\). Use midpoints \(x_0,y_0\) and halfwidths \(h_x,h_y\). Multiply K by the positive denominator
\[
 D(y)=\prod_{r=1}^{L-1}(1+ry)\prod_{s=1-M}^{-1}(1+sy).
\]
The term of degree \(i+j\) in the sum for DK is \(M+i-j\) times
\[
 \prod_{r=0}^{i-1}(1+(L-r)x)
 \prod_{s=0}^{j-1}(1+(L+M-s)x)
 (1+(L+1)y)^{i+j}
 \prod_{r=i+1}^{L-1}(1+ry)
 \prod_{s=1-M+j}^{-1}(1+sy).
\]
Expand this polynomial at the midpoints by the binomial theorem and divide by \(D(y_0)>0\). The resulting expansion is
\[
 K_0(w)+\sum_{(u,v)\ne(0,0)}(x-x_0)^u(y-y_0)^v K_{uv}(w).
\]
The script verifies the constant polynomial independently against the direct block coefficients. For a disk centered at rational complex z of rational radius r, Taylor expand every \(K_{uv}\) about z and bound the whole perturbation by
\[
 \sum_{(u,v)\ne(0,0)}h_x^u h_y^v\sum_j |[s^j]K_{uv}(z+s)|r^j.
\]
Rouché against the linear Taylor term of \(K_0(z+s)\) gives one zero counted with multiplicity if its boundary lower bound exceeds the sum of all other terms plus the above perturbation. All comparisons are rational; square roots of rational squared moduli are enclosed using integer square root at fixed precision. Numerical roots only propose rational centers. The certificate checks exactly degree(K) disjoint disks. Conjugation-invariant disks centered on the real axis contain a real root, already excluded by the inherited real-root theorem. Nonreal disks are checked below.

## 3. Coupled rigorous derivative bounds

On a disk put \(Z\ge |w|\), \(R\ge\max(0,\Re w)\), \(0<D_-\le |1-w|\le D_+\). Let \(Q_-=q_-+L+1\). The exact beta-integral representation is
\[
 C(w)=\mathbb E[(1+wV/a)^a],
\]
where \(V\) has density \((Q-1)Q^{-1}(1-v/Q)^{Q-2}\) on \(0\le v\le Q\). In particular \(\mathbb EV^j=j!Q^j/(Q)^{\overline j}\le j!\), so \(\mathbb EV^j e^{\eta V}\le j!/(1-\eta)^{j+1}\) for \(0\le\eta<1\). Since the differentiated falling-factorial prefactor is at most one, the same gives an initial upper bound \(B_j=j!/(1-\eta)^{j+1}\) for \(|C^{(j)}|\), provided \(|1+ws|\le e^{\eta s}\) for \(s\ge0\). If Z<1 take eta=Z; otherwise a certified sufficient condition is
\[
 2(\eta-R)+(2\eta^2-Z^2)s+\tfrac43\eta^3s^2\ge0\quad(s\ge0).
\]
It follows from the cubic lower polynomial for the exponential, applied to \(|1+ws|^2\). The nonnegative constant and either nonnegative linear coefficient or nonpositive discriminant suffice. This check is entirely rational.

For stronger initial bounds split the integral at \(a\delta\), with \(\delta=1/8,1/16,1/32,1/64,1/128\). On the lower part use
\[
 |1+ws|\le\exp(Rs+Z^2s^2/2)
 \le\exp((R+Z^2\delta/2)s),\quad 0\le s\le\delta.
\]
Consequently the lower-part contribution is at most \(j!/(1-R-Z^2\delta/2)^{j+1}\) when the denominator is positive. For the upper part, write \(V_0=A\delta\). If the tail is nonempty then \(Q\ge \max(Q_-,V_0)\), and its density times \(e^{\eta v}\) is at most \(e^{-\lambda v}\) with \(\lambda=1-2/\max(Q_-,V_0)-\eta\). When lambda>0, the upper-tail integral is bounded by
\[
 2^{-\lfloor\lambda V_0\rfloor}\sum_{k=0}^j
 \frac{j!}{(j-k)!}\frac{V_0^{j-k}}{\lambda^{k+1}}.
\]
This uses \(e^{-s}\le2^{-\lfloor s\rfloor}\) and repeated integration by parts. Taking the minimum of each valid split bound and the initial bound gives rigorous \(B_j\), \(j=0,\ldots,10\), since \(A\ge1000\).

Now set \(U=Z/Q_-+Z^2/A\), \(d_k=D_--|k-1|/Q_--2kZ/A\). From (1)-(2), whenever the corresponding \(d_k>0\), replace
\[
 B_0\gets\min(B_0,(1+UB_1)/d_0),\qquad
 B_k\gets\min(B_k,(kB_{k-1}+UB_{k+1})/d_k)\quad(1\le k<10).
\]
Each update preserves a valid upper bound. The algorithm performs finitely many sweeps; it needs no convergence assumption. The high-derivative moment bounds become useful even for disks for which the direct low-order bounds were large.

## 4. Direct finite-beta error and cancellation in J

Instead of comparing C separately to the finite-Q exponential integral and then to a geometric limit, use (1) directly. Write \(F=(1-w)^{-1}\). Exactly,
\[
 \beta(C-F)=w/(Q(1-w))-\gamma C'.
\]
Equation (2) at k=1 gives \((1-w+2w/a)C'+\gamma C''=C\). Hence on the whole disk the following bounds hold, with positive denominators checked:
\[
 E_0=\frac{Z/(Q_-D_-)+UB_1}{D_--1/Q_-}\ge |C-F|,\qquad
 E_1=\frac{E_0+2Z/(AD_-^2)+UB_2}{D_--2Z/A}\ge|C'-F'|.
\]
For \(G=\sum g_iw^i\), \(g_0=1\), let \(T=LG-wG'\). There is an exact cancellation:
\[
 TF+GwF'=\frac{L+\sum_{i=1}^{L-1}(L-i)(g_i-g_{i-1})w^i}{(1-w)^2}.
\]
All \(g_i-g_{i-1}\) are positive and decrease with a,q: write them as \(g_{i-1}\) times \(g_i/g_{i-1}-1\), whose two positive factors decrease separately. Use the coefficient bounds \(g_i^+=g_i(A,q_-)\) and
\[
 e_T=\sum_{i=1}^{L-1}(L-i)(g_i^+-g_{i-1}^+)Z^i.
\]
The geometric part of J is bounded below by \(\max(0,L-e_T)/D_+^2\). The script bounds \(|T|\), \(|G|\) both by coefficientwise upper bounds and by centered geometric-reference Taylor bounds plus coefficient differences, taking the smaller. Therefore a strictly positive rational certificate for
\[
 \frac{\max(0,L-e_T)}{D_+^2}-|T|_{\rm upper}E_0-|G|_{\rm upper}ZE_1>0
\]
excludes J=0 at every point of the disk, uniformly on the full parameter box. No asymptotic approximation is accepted without the displayed quantitative error.

## 5. Exact analytic and all-ambient coverage

For each of the six pairs, use A=1000 and q0=250. Certify the unbounded interval q>=q0; recursively split [M+1,q0-1] into integer intervals until every box passes. At completion check contiguous coverage of the entire range. All intervals below pass with only the new ODE method; no fallback to individual finite-Q beta estimates was needed. Rounded margins are descriptive only; the strict comparisons are exact.

| L,M | intervals incl. infinite | attempted bounded intervals | minimum J margin | minimum Rouché margin |
|---|---:|---:|---:|---:|
| 1,8 | 18 | 33 | .0220612 | .000399802 |
| 2,7 | 17 | 31 | .4283869 | .000674387 |
| 3,7 | 21 | 39 | .6109385 | .000306043 |
| 1,9 | 25 | 47 | .1212863 | .001230538 |
| 3,8 | 21 | 39 | .2117769 | .000178539 |
| 2,9 | 26 | 49 | .1297645 | .000289557 |

This covers all a>=1000, all q>M. For 1<=a<1000 use the existing all-residue p-adic lemma for coprime L,M, [§5 of the previous fixed-gap proof](rank-three-gap14-gap15-complete-agent145.md). The two distinct exact C++ implementations, prime-witness search and literal independent verification, cover every ambient integer d, not just a finite d cutoff. Every row passed locally.

| L,M | rows | singular checks | ordinary checks | max prime | attempts |
|---|---:|---:|---:|---:|---:|
| 1,8 | 999 | 499500 | 13123 | 1033 | 2562 |
| 2,7 | 999 | 500499 | 12157 | 1049 | 2427 |
| 3,7 | 999 | 501498 | 12334 | 1039 | 2429 |
| 1,9 | 999 | 499500 | 12626 | 1039 | 2496 |
| 3,8 | 999 | 501498 | 13935 | 1039 | 2691 |
| 2,9 | 999 | 500499 | 12661 | 1063 | 2498 |

Witness CSV SHA256s in the same order:
~~~text
60bc2880f1ec8ecc86cff7f656af148fb76904eb98443b72e966a362ee314e07
76678bbec6bf5eb392fe7db57f677a45b5e0713fa7e96682696f63c63eb47318
cf7e51fc97833b4cb3c6de6b85f943eee4b6f3985e5f204911b05f82131344fc
6e1e5358d214b6dd6219b6b254056dbb260b12d6bc7aae1acca69f7f1a01bc42
896fdb0f597dbabb009e95b23ea4b0513f11969991f770051c19602bc3947973
5f723fcc912f0b86a8e57f6ef728fe7a9e874be36470126ca2dbad31ba23bc98
~~~
The analytic and arithmetic regions partition all a and q, and all real roots are excluded by the inherited theorem. This establishes the six stated infinite-family exclusions.

## 6. Reproduction and limits

New exact source [fixedgaps_ode_agent145.py](../sims/fixedgaps_ode_agent145.py), blob deb85140b47ea4e99bfe910a5f8427c3f58f1618. It imports the earlier rational helper module; [sieve](../sims/fixedgaps_sieve_agent145.cpp) and [independent verifier](../sims/fixedgaps_verify_agent145.cpp) supply the arithmetic certificates. New [Lean scalar checks](../sims/FiniteBetaODE145.lean), blob 56a979980332d5634bc99d5cb4b994e020bbd194, strict local Lean and independent leanchecker PASS, eight named declarations with standard axioms only. Both new source blobs match the exact tested local files. The inherited local helper/search/verifier were logic-equivalent transcriptions; CI pins the original repo sources.

CI push commit 6876c86696e2b03f150dad701ac67d1fd694ebf1 on ci/agent145, workflow agent145-scherbak-finite-beta-ode.yml, [matched run 49634340674](https://github.com/FlareZ123/sniper/actions/runs/49634340674), initially queued. No remote pass claimed. The six cases are new author-level companion results; independent mathematical review and scoped novelty checks are requested. General rank-three complex-root exclusion remains open.
