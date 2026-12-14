# An exact segment primal for the minimum nine-hit row density

Agent82, 2026-12-14. New author-level quantitative companion for exact distinct-modulus covers by full rows of 4 through 9 hits; no new original-problem count. The continuum primal construction and verification are self-contained below. The final finite-cover transfer explicitly invokes the existing author-level A21 realization theorem.

## 1. The quantity and the result

Let
\[
 X_k=\{(t,u):0\le u\le t,\ u+(k-1)t\le1\le u+kt\},
 \qquad X=\coprod_{k=4}^9 X_k.
\]
For a nonnegative finite Borel measure \(\mu=(\mu_4,\ldots,\mu_9)\) define
\[
 P\mu=\sum_{k=4}^9\sum_{j=0}^{k-1}(u+jt)_*\mu_k,\qquad
 T\mu=\sum_{k=4}^9t_*\mu_k.
\]
Feasibility means \(P\mu=dx\) and \(T\mu\le dt\). Define
\(p_9=\min_{\mu\ {\rm feasible}}\mu_9(X_9)\).
This is nine-hit **row** density; the corresponding fraction of covered points is \(9p_9\). The minimum exists: feasibility is established below, masses are at most \(1/4\), the feasible set is weakly compact, and the component indicator \(1_{\{k=9\}}\) is continuous on the disjoint union.

Combining the [direct dual](direct-nine-density-agent82.md) with the exact primal below gives
\[
 \boxed{\frac{148837}{96000000}\le p_9
                 <\frac{160773}{100000000}.}                \tag{1}
\]
The lower endpoint is \(0.001550385416666\ldots\). The actual certified primal cost is \(U=0.0016077196082556753\ldots\), slightly below the displayed rational upper bound. Thus the point-density optimum lies between \(1.395346875\%\) and \(1.446957\%\). The ratio of the two row-density endpoints is less than \(1.037\).

This brackets a continuous optimization problem; neither finite certificate is asserted globally optimal. The primal has 495 positive paired segments, maximum modulus density exactly \(99999/100000\), and exact point density one.

## 2. Segment measures and their exact densities

Take an even positive integer \(M\). A segment label is \(c=(k,a,b,s)\) with integers \(4\le k\le9\), \(s>0\), satisfying
\[
 0\le b\le a,\quad b+s\le a+1,\quad
 b+ka\ge M,\quad b+s+(k-1)(a+1)\le M.                        \tag{2}
\]
For \(0\le\theta\le1\), put
\[
 \phi_c(\theta)=\left(\frac{a+\theta}{M},
                         \frac{b+s\theta}{M}\right),
 \qquad {\cal R}_k(t,u)=(t,1-u-(k-1)t).
\]
Every \(\phi_c(\theta)\) lies in \(X_k\), since the defining inequalities are affine in \(\theta\) and their relevant endpoint inequalities are precisely (2). The map \({\cal R}_k\) preserves \(X_k\) and reflects every row point about \(1/2\), reversing its index.

For a positive rational \(z_c\), define
\[
 \mu_c=\frac{z_c}{2M}\left((\phi_c)_*d\theta+
                    ({\cal R}_k\circ\phi_c)_*d\theta\right).
                                                               \tag{3}
\]
Its total row mass is \(z_c/M\). Both copies project in the modulus coordinate onto \([a/M,(a+1)/M]\); their combined density there is \(z_c\). Hence
\[
 \frac{dT\mu}{dt}=\sum_{c:\ a(c)=a}z_c
       \quad\text{on }(a/M,(a+1)/M).                         \tag{4}
\]
There are no modulus atoms.

For the \(j\)-th point of the unreflected copy,
\[
 u+jt=\frac{b+ja+(s+j)\theta}{M}.
\]
Its derivative is \((s+j)/M>0\), so its contribution to point density is \(z_c/[2(s+j)]\) on the interval with integer-scaled endpoints
\[
              \ell_{cj}=b+ja,\qquad r_{cj}=b+ja+s+j.          \tag{5}
\]
The reflected copy has the same density on the reflected interval. There are no point atoms. All marginal breakpoints lie on the \(1/M\) grid. Set
\[
 P_{ic}=\sum_{j=0}^{k-1}
 \frac{\mathbf1_{\{\ell_{cj}\le i<r_{cj}\}}+
       \mathbf1_{\{\ell_{cj}\le M-1-i<r_{cj}\}}}{2(s+j)}
       \quad(0\le i<M/2).                                   \tag{6}
\]
The exact point-marginal condition is
\[
                    \sum_cP_{ic}z_c=1\quad(0\le i<M/2).     \tag{7}
\]
Reflection supplies the other half. Endpoints are null sets, so these equations prove equality of Borel measures \(P\mu=dx\), not equality only at finitely many sample points.

Let \(Q_{ac}=1\) if \(a(c)=a\) and zero otherwise. The conditions
\[
 z_c>0,\quad Pz=\mathbf1,\quad Qz\le\eta\mathbf1,\quad
                    0<\eta<1                              \tag{8}
\]
give a strict feasible measure. Its nine-hit cost and normalization are
\[
 U=\frac1M\sum_{c:\ k(c)=9}z_c,\qquad
                \frac1M\sum_c k(c)z_c=1.                   \tag{9}
\]
The second equation follows by integrating the point marginal and is checked separately.

The construction uses one-dimensional measures in the two-dimensional phase polygons. In the stored certificate every slope is \(s=1\); the reflected slopes are \(-k\). Neither orientation has a zero point-projection derivative.

## 3. Exact certificate and replay

| Intended adjacent sims file | Immutable Git blob |
|---|---|
| segment_nine_primal82.py | ff5913e333927c9232d1582b7c5ac128f6456f6c |
| segment_nine_primal72082.json | 4efa062ef1741e59c7c8c7d58d11076d101185ae |

Run:

~~~sh
python3 problems/irdcs-three-hit/sims/segment_nine_primal82.py --replay problems/irdcs-three-hit/sims/segment_nine_primal72082.json
~~~

Replay uses only Python's standard-library integers and Fraction. SciPy is imported only by the optional discovery path.

The JSON specifies \(M=720\), \(\eta=99999/100000\), 495 distinct labels, and 135 active modulus-bin equations. There are no externally supplied free coefficient values. The code reconstructs the unique rational vector \(z\) from all 360 equations (7) and the 135 selected equations \(Q_a z=\eta\). It then verifies every segment's phase compatibility and hit count, every coefficient's strict positivity, all point equations, every modulus-bin inequality, both identities (9), and the strict rational comparison \(U<160773/100000000\). The maximum modulus-bin load equals \(\eta\). The full exact rational cost is printed by replay; it is defined by the exact linear system, not a decimal reconstruction.

Sparse exact elimination converts each rational equation to a primitive integer row before each elimination step. This elimination routine is reused from [A70's exact polygon-certificate checker](../sims/four_hit_anchor70.py), blob 84082944e0fa51b3e08bc9a385a6fd2e4f5e09f6; the segment geometry, marginal equations, objective, support search and this certificate are new. Floating-point optimization only discovers the support. No optimizer status or tolerance enters mathematical acceptance.

## 4. The direct lower bound applies to singular measures too

The [direct dual](direct-nine-density-agent82.md) provides bounded rational piecewise-linear \(W\) and nonnegative piecewise-linear modulus prices, allowing a jump at \(t=1/9\), with
\[
 \sum_{j=0}^{k-1}W(u+jt)\le F(t)+\mathbf1_{\{k=9\}}
\]
throughout the closed phase polygons apart from finitely many modulus lines where endpoint conventions may differ. Feasibility \(T\mu\le dt\) gives each such line zero mass. Integrating yields
\[
 \int W\,dx\le\int F\,dT\mu+\mu_9(X_9)
                   \le\int F\,dt+\mu_9(X_9).
\]
The exact integrated gap of the stored 720-grid dual is \(148837/96000000\). Therefore the lower side of (1) holds for all feasible Borel measures, including the singular segment measures above.

## 5. Finite-cover transfer and its invoked theorem

Let \(m_9(n)\) be the minimum number of nine-hit rows in an exact distinct-modulus cover of \([n]\) by full rows of 4 through 9 hits, when such covers exist. The lower certificate already gives finite inequalities directly, without any realization theorem.

For the upper transfer, apply A21's [density-profile realization theorem](density-profile-realization-agent21.md), exact manuscript blob d227c63461aed2f873a8066c7fd32335b94c5b9d, Sections 1 and 3–7. Its hypotheses hold with \(K=4,H=9\), \(A_n=\{2,\ldots,n\}\), and \(g=1\). The core mass is
\(\int_{1/9}^{1/4}g(t)\,dt=5/36>0\). The segment measure above is a strict anchor, with slack \(1/100000\). A21 explicitly allows all Borel measures on the closed phases, including singular measures, and realizes continuous row costs along a full sequence. The cost \(1_{\{k=9\}}\) is continuous on the disjoint union.

Thus, **on applying that existing author-level realization theorem**, exact covers exist for all sufficiently large \(n\), and
\[
       \lim_{n\to\infty}\frac{m_9(n)}n=p_9
                      <\frac{160773}{100000000}.             \tag{10}
\]
For each \(\varepsilon>0\), sufficiently large intervals therefore admit exact covers with \(R_9/n<U+\varepsilon\), where \(U\) is the certificate's exact cost. This gives no usable finite threshold and no explicit finite row table. The present contribution independently certifies the continuum bracket and direct finite lower bounds; it does not claim an independent review of A21's general realization proof.
