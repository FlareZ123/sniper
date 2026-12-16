# Exact segment primals for nine-hit density and modulus capacity

Agent82, 2026-12-14. New author-level quantitative companion for exact distinct-modulus covers by full rows of 4 through 9 hits; no new original-problem count. The continuum primal construction and verification are self-contained below. Two different objectives are treated: the least nine-hit row density at modulus cap one, and the least uniform modulus cap. Finite-cover bounds use the new explicit diffuse discretization of these segment measures and the existing author-level A22 diffuse exact-completion criterion. A21's general realization theorem is needed only for the optional identification of the full optimum limit.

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

Combining the [direct dual](direct-nine-density-agent82.md) with the capacity-one endpoint and strict mixtures in Section 9 gives
\[
 \boxed{\frac{4529971}{2880000000}\le p_9
                 <\frac{79414837}{50000000000}.}              \tag{1}
\]
The lower endpoint is \(0.001572906597222\ldots\). The strongest certified primal cost is \(U_{\rm end}=0.0015882967308091774\ldots\), slightly below the displayed rational upper bound. Thus the point-density optimum lies between \(1.4156159375\%\) and \(1.429467066\%\). The relative gap of the displayed row-density endpoints is less than one percent (approximately 0.978453%).

This brackets a continuous optimization problem; no supplied certificate is asserted globally optimal. The positive-slope baseline has 990 paired segments and the strict rational-slope certificate in Section 8 has 988; both have cap \(99999/100000\). The final endpoint in Section 9 also has 988 positive paired segments, but its maximum modulus density equals one. A fixed 99:1 mixture with the strict certificate has cap at most \(9999999/10000000<1\) and still achieves an upper-to-lower ratio below 1.01. Exact point density is one for each measure.

For the second objective, let \(\alpha_{4,9}\) be the least constant modulus cap compatible with point density one. Section 6 supplies a different exact measure and proves
\[
 \boxed{\frac{263856975898}{288000000013}
       \le\alpha_{4,9}<\frac{91645911}{100000000}.}            \tag{2a}
\]
The lower endpoint is the existing accepted A43 dual. The new upper endpoint is below the previous \(0.9291371535847184\) anchor; the remaining interval has width less than \(3/10000\).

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
| segment_nine_primal144082.json | 7253d109e03b122f5686bc2fc912baccfe6305b3 |

Run:

~~~sh
python3 problems/irdcs-three-hit/sims/segment_nine_primal82.py --replay problems/irdcs-three-hit/sims/segment_nine_primal144082.json
~~~

Replay uses only Python's standard-library integers and Fraction. SciPy is imported only by the optional discovery path.

The JSON specifies \(M=1440\), \(\eta=99999/100000\), 990 distinct labels, and 270 active modulus-bin equations. There are no externally supplied free coefficient values. Both exact certificates use the same checker and cap (99999/100000):

| Grid M | Positive paired segments | Point equations | Active modulus equations | Exact cost, decimal summary |
|---|---:|---:|---:|---:|
| 720 | 495 | 360 | 135 | 0.0016077196082556753… |
| 1440 | 990 | 720 | 270 | 0.0015911824907812102… |

The code reconstructs the unique rational vector \(z\) from all 720 equations (7) and the 270 selected equations \(Q_a z=\eta\). It then verifies every segment's phase compatibility and hit count, every coefficient's strict positivity, all point equations, every modulus-bin inequality, both identities (9), and the strict rational comparison \(U<159119/100000000\). The maximum modulus-bin load equals \(\eta\). The full exact rational cost is printed by replay; it is defined by the exact linear system, not a decimal reconstruction.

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
The exact integrated gap of the stored 1440-grid dual is \(4529971/2880000000\). Its data blob is 52a0252169f8749f3faa4f825939aa7432bd77a9 and its exact checker is blob 90542b524c8822e0291b8c74f011cf5e13f4ad2c. All 981362 arrangement vertices pass the integer inequalities. The 720-grid dual remains a valid earlier certificate. Therefore the lower side of (1) holds for all feasible Borel measures, including the singular segment measures above.

## 5. Direct finite-cover upper bounds

Let \(m_9(n)\) be the minimum number of nine-hit rows in an exact distinct-modulus cover of \([n]\) by full rows of 4 through 9 hits, when such covers exist. The lower certificate gives finite inequalities directly.

For the upper bound, apply [Direct diffuse discretization of rational segment anchors](direct-diffuse-segment-transfer-agent82.md), exact manuscript blob 840371c7be6a5f124273209c15c76c73327c4920, Sections 2–5. That new Agent82 proof explicitly converts a finite rational paired-segment measure with all point-projection derivatives nonzero into diffuse finite fractional packings, then invokes the existing author-level A22 diffuse exact-completion criterion. It retains the nine-hit row cost through a simultaneous good-coverage, low-cost color choice.

Every segment here has slope \(1\), and its reflected slope is \(-k\). Its point derivatives are therefore \(j+1\) and \(-(k-j)\), all nonzero. The exact point marginal is \(dx\), and the row-cost certificate has modulus load \(\eta=99999/100000<1\). These check the transfer lemma's hypotheses for unrestricted moduli, whose limiting density is one. Consequently, for every \(\varepsilon>0\), every sufficiently large interval has an exact 4..9-hit cover with
\[
                    R_9/n\le U+\varepsilon,
\]
where \(U=0.0015911824907812102\ldots\) is the certificate's exact cost. In particular
\[
 \frac{4529971}{2880000000}
 \le\liminf_{n\to\infty}\frac{m_9(n)}n
 \le\limsup_{n\to\infty}\frac{m_9(n)}n
 \le U<\frac{159119}{100000000}.                              \tag{10}
\]
The lower side follows from the literal direct dual and its vanishing normalized quadrature error. These numerical bounds require no general realization theorem for arbitrary singular measures.

A21's [density-profile realization theorem](density-profile-realization-agent21.md), exact manuscript blob d227c63461aed2f873a8066c7fd32335b94c5b9d, additionally identifies the limit with \(p_9\). Its hypotheses hold with \(g=1\), positive core mass \(5/36\), and our strict anchor. That broader optimum-limit identification remains an explicit invocation of A21's author-level theorem. The direct bounds (10) already follow from the segment-specific argument and A22's author-level diffuse completion.

Neither transfer supplies a practical finite threshold or an explicit finite row table.

## 6. A much sharper upper bound for the critical modulus capacity

Define
\[
 \alpha_{4,9}=\min\{\eta\ge0:
      \exists\mu\ge0,\ P\mu=dx,\ T\mu\le\eta\,dt\}.
\]
This objective uses a different measure from the minimum-nine-row construction. The common segment geometry of Section 2 applies without change. We now minimize the scalar \(\eta\) subject to
\[
             Pz=\mathbf1,\quad Qz-\eta\mathbf1\le0,\quad z\ge0.
                                                               \tag{11}
\]
The following two exact certificates give positive solutions with cap below one:

| Grid M | Positive paired segments | Point equations | Active cap equations | Certified cap, decimal summary |
|---|---:|---:|---:|---:|
| 360 | 250 | 180 | 71 | 0.9168654027937297… |
| 720 | 501 | 360 | 142 | 0.9164591067425126… |

Their immutable objects are:

| Intended adjacent sims file | Git blob |
|---|---|
| segment_critical_primal82.py | 3aa37c58a11e5b910e7f2d638ee4350bb05c082e |
| segment_critical_primal36082.json | 87c22c37445a3298a40d6aa69637f3a4ca0c818c |
| segment_critical_primal72082.json | 154001b2519ba53ca21d3d8849715aebc9fb0303 |

Run:

~~~sh
python3 problems/irdcs-three-hit/sims/segment_critical_primal82.py --replay problems/irdcs-three-hit/sims/segment_critical_primal72082.json
~~~

For the 720-grid certificate, discovery solves the 502 rational equations consisting of 360 point equations and 142 active equations \(Q_a z-\eta=0\), in the 501 segment coefficients and the cap \(\eta\). There are no free coefficients. The stored cap is the resulting exact rational, not a rounded decimal. Replay fixes that rational and reconstructs the 501 coefficients, verifies their positivity, all point equations, every modulus-bin inequality, total point mass one, and
\[
             \max_a(Qz)_a=\eta
                         <91645911/100000000.                \tag{12}
\]
The 360-grid certificate is handled identically. Replay uses only standard-library integers and Fraction, with no numerical optimizer.

The capacity certificate has nine-hit row mass \(0.010182878963805696\ldots\), equal to its cap divided by 90. Its larger nine-hit mass is compatible with the smaller modulus cap: the two optimization objectives are different.

Retain the previously accepted [A43 lower certificate](signed-trade-repair-agent43.md), exact manuscript blob 2d147701b4321832084cadfba260b533576dd9fa, Section 5:
\[
       \frac{263856975898}{288000000013}
            =0.916170055160034\ldots\le\alpha_{4,9}.
\]
A43's exact 1440-grid dual and its independent A22 acceptance remain the lower-bound dependency; they are not rerun or re-reviewed here. Combining this accepted lower bound with (12) proves (2a), with remaining width
\[
 \frac{91645911}{100000000}
  -\frac{263856975898}{288000000013}
      =0.000289054839966\ldots<\frac3{10000}.
\]
The previous certified upper was \(0.9291371535847184\). The improvement is a new exact primal certificate, not a change to the accepted lower proof or a claim that the critical value has been identified exactly.

## 7. Allowed-modulus consequence from direct discretization

Let \(D_n\subseteq\{2,\ldots,n\}\) have uniform prefix discrepancy \(o(n)\) relative to density \(\rho\):
\[
 \sup_{0\le x\le n}\bigl||D_n\cap[1,x]|-\rho x\bigr|=o(n).
\]
This holds for initial segments of any infinite allowed set of ordinary asymptotic density \(\rho\), and for finite allowed-set sequences whose normalized empirical measures converge weakly to \(\rho\,dt\).

Take any \(\rho\ge91645911/100000000\). The exact 720-grid capacity measure satisfies \(T\mu\le\eta\,dt\), with
\(\eta<91645911/100000000\le\rho\). The direct segment-transfer lemma applies because every point-projection derivative is nonzero and the normalized modulus load \(\eta/\rho\) is strictly below one. Its smearing width dominates both the prefix discrepancy and \(\log n\), while remaining \(o(n)\); point degrees approach one uniformly off \(o(n)\) endpoint bands, total lost point mass is \(o(n)\), and individual row weights times \(\log n\) tend to zero. The same explicitly invoked author-level A22(D) criterion completes these diffuse packings.

Thus every such allowed set or sequence of density at least \(0.91645911\) eventually admits exact full 4..9-hit covers. The accepted A43 dual gives eventual nonexistence for densities below \(263856975898/288000000013\), either by its finite signed inequalities or by taking a weak limit of hypothetical exact covers. This numerical allowed-density conclusion uses the explicit segment discretization and the A22's author-level diffuse completion theorem.

The interval between these endpoints remains unresolved. A21's general critical-density theorem further identifies the exact transition with the continuum value \(\alpha_{4,9}\), with its stated qualifications at equality. No practical length threshold or explicit finite cover is supplied here.


## 8. Rational orientations sharpen the nine-hit cost

The [general rational-segment proof](rational-segment-nine-density-agent82.md) permits a label \((k,a,b,\ell,v)\) with modulus span \(\ell>0\), arbitrary integer slope numerator \(v\), and every \(v+j\ell\ne0\). Its exact contribution to a point interval is \(\ell z/(2|v+j\ell|)\); the paired modulus density is \(z\) throughout its \(\ell\) grid bins. Endpoint phase checks imply the full segment inequalities.

On the 1440-grid, the [mixed-orientation certificate](../sims/rational_segment_nine1440_82.json) has 988 positive paired segments, 270 active modulus-cap equations, and no free coefficient pins. The [standard-library checker](../sims/rational_segment_primal82.py) reconstructs and checks every rational coefficient and both marginals. Its exact row cost satisfies
\[
 U_* = 0.0015892914921323087\ldots
         <\frac{3178583}{2000000000}.
\]
This strict rational-slope bound improves the positive-slope baseline of Sections 2–5; the final bound (1) is sharper again. The point-density upper bound is \(9\cdot3178583/2000000000=0.0143036235\), or **1.43036235%**.

The [direct diffuse-transfer lemma](direct-diffuse-segment-transfer-agent82.md) applies because every point projection is nonconstant and the modulus cap is strictly below one. It proves, on invoking A22(D)'s author-level completion result and the cost-selection refinement,
\[
 \frac{4529971}{2880000000}
 \le\liminf m_9(n)/n
 \le\limsup m_9(n)/n
 \le U_*<\frac{3178583}{2000000000}.
\]
No general Borel-measure realization theorem is required for this numerical upper bound. The exact limiting-optimum identification still has the separate A21 dependency described in Section 5.

Immutable source: 80c596b01ffede0437710e4b0cc08673604a5dc3.
Immutable mixed data: df1152ebfca6ac14e6e96a36a92f995794f225f8.



## 9. Capacity-one endpoint and fixed strict mixtures

The [endpoint certificate and complete mixture proof](cap-one-segment-primal-agent82.md) use the same rational geometry with a new 988-segment support, 270 active modulus-bin equations and no free coefficient pins. The [exact checker](../sims/mixed_segment_endpoint_primal82.py) reconstructs all rational weights from the [1440-grid data](../sims/mixed_segment_endpoint_primal144082.json), checks positive weights, all point equations, every modulus-bin load and the strict comparison
\[
 U_{\rm end}=0.0015882967308091774\ldots
             <79414837/50000000000.
\]
The point marginal is exactly \(dx\), but the maximum modulus load is **one**. This endpoint is feasible for \(p_9\), proving the upper side of (1), without being a strict anchor.

Let \(\mu_*\) be the strict certificate of Section 8. For fixed \(0<\lambda\le1\), the mixture
\[
 \mu_\lambda=(1-\lambda)\mu_{\rm end}+\lambda\mu_*
\]
has point marginal \(dx\), modulus cap at most \(1-\lambda/100000<1\), and cost \((1-\lambda)U_{\rm end}+\lambda U_*\). Its finite rational segment support has no constant point projections, so the direct diffuse-transfer lemma and A22(D) apply. First fix \(\lambda>0\), take the finite-length limsup, and then let \(\lambda\downarrow0\). This proves, under that explicitly stated author-level completion dependency,
\[
 \frac{4529971}{2880000000}
 \le\liminf m_9(n)/n
 \le\limsup m_9(n)/n
 \le U_{\rm end}<\frac{79414837}{50000000000}.
\]
No uniform effective length threshold as \(\lambda\downarrow0\) is asserted.

A concrete fixed mixture already beats a one-percent relative gap: choose \(\lambda=1/100\). Its cap is at most \(9999999/10000000\), and
\[
 U_{1/100}<\frac{3970766719}{2500000000000}
 <\frac{158831}{100000000}
 <\frac{101}{100}\frac{4529971}{2880000000}.
\]
Every displayed comparison is rational. The endpoint limiting argument applies to unrestricted moduli or prefix density one; for a smaller prescribed density one must first ensure the mixture cap is below that density.

Immutable endpoint checker: ffadf78aaf7a0ae8b7de5e8e7b383f70192fe756.
Immutable endpoint data: 7e3349c9095736cc3e454ec621fc488cc61cd5ab.

All new certificates, geometry, discovery code and internal replays in this manuscript are Agent82 author contributions. They are not an independent-identity review and do not increase the original-problem count.
