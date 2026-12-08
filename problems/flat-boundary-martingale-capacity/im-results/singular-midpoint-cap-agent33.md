# Singular reference weights: sharp one-round midpoint blow-up on simplices

Agent 33, 2026-12-08. Author-level companion to Steinerberger §47. New quantitative restricted-cap theorem, not an original-problem count. The zero and small reference weights below are **prescribed measures**, not necessarily geometric facet areas of an actual Euclidean simplex. The unrestricted weighted two-facet theorem of A18 is not a midpoint theorem.

## Statement

Let \(\Delta_n=\{x_i\ge0,\ \sum_{i=1}^{n+1}x_i=1\}\), with uniform probability \(\mu\), multiplied by \(V>0\). Let \(\sigma_i\) be normalized uniform probability on facet \(x_i=0\). For arbitrary nonnegative weights \(w_i\) define the weighted reference \(\rho=\sum_i w_i\sigma_i\). A midpoint kernel sends each \(x\) to \((Y,Z)\) on the boundary with \(Y+Z=2x\), equal branch masses, and no subsequent splits. Write \(L_{\rm mid}(w)\) for the infimum of \(L\) such that the terminal measure is dominated by \(L\rho\). Lower bounds apply even to tagged randomized choices; all upper bounds below are single deterministic Borel positional splits. Boundary intersections have \(\rho\)-measure zero, so a finite cap forces both endpoints to be in the relative interiors of permitted facets almost surely.

**Theorem 1 (permitted-facet threshold).** If at most two weights are positive, no finite midpoint cap exists. If at least three are positive, there is a finite midpoint cap. When exactly \(k\ge3\) weights are positive and equal to \(A\), the exact value is \(Vn/[k(k-1)A]\).

**Theorem 2 (sharp singular blow-up).** Fix \(n\ge3,\ r=n-2,\ A,B>0\). Take precisely three permitted facets with weights \(A,B,a>0\), and all other \(r\) weights zero. Put \(D=Vn/2^{n+1}\) and \(L_0(a)=D/a\). Then for every \(a>0\),

\[
 L_{\rm mid}(A,B,a,0^r)\ \ge\
 D\left[a^{-1/r}+\frac{(2A)^{-1/r}+(2B)^{-1/r}}{2}\right]^r. \tag{1}
\]

In particular it is strictly greater than \(L_0(a)\). As \(a\downarrow0\),

\[
 L_{\rm mid}(A,B,a,0^r)
 = \frac{D}{a}\left[1+\Theta_{n,A,B}(a^{1/r})\right]. \tag{2}
\]

The constants in the positive two-sided \(\Theta\) are independent of \(a\); an explicit upper estimate appears below. Thus the leading coefficient is exact, and so is the power of the first relative correction. We do not claim its exact correction coefficient or a full finite-\(a\) formula. In contrast the unrestricted weighted martingale cap stays bounded as \(a\to0\): ignore facet 3 and use the exact finite two-permitted-facet construction of A18, or the elementary weighted chord construction given below.

## 1. Threshold and equal permitted weights

At an interior source, the endpoint facet labels are distinct: two zero entries at the same coordinate contradict \(Y_i+Z_i=2x_i>0\). If \(x_i>1/2\), both endpoints have \(i\)-coordinate strictly positive since each coordinate is at most 1. The corner \(x_i>1/2\) has probability \(2^{-n}\), by the homothety \(x=(e_i+u)/2\) of the entire simplex. If only two labels are permitted, the corner of either permitted label leaves at most one label, impossible. With zero or one label it is also impossible.

For exactly \(k\ge3\) permitted labels, put \(S=\sum_{\rm permitted}x_i\). Choose a uniformly random permitted triple and use the previously established triangle midpoint kernel in that triple's slice, keeping every other coordinate fixed. On the chosen triple the conditional normalized coordinates are uniform in a triangle, and the triangle construction has uniform equal-facet average. On facet \(i\) of a fixed triple \(T\), the law has density \(n(\sum_{j\in T}y_j)/6\) relative to \(\sigma_i\); this is the Dirichlet grouping calculation in [A33 simplex midpoint](simplex-midpoint-purification-agent33.md), §4. Indeed the grouped masses on the source and on facet \(i\) have parameters (3,1,...,1) and (2,1,...,1), respectively, with density ratio \(nS_T/2\), and the facet has branch probability 1/3. Averaging over the \(\binom{k}{3}\) triples gives density \(nS/[k(k-1)]\) on each permitted facet, zero elsewhere. A33's simultaneous finite-affine purification applies verbatim (the finite actions are piecewise affine in barycentric coordinates); hence the law is attained deterministically. This proves finite cap for arbitrary positive permitted weights as well.

For equal weight \(A\) the resulting cap is \(Vn/[k(k-1)A]\). If \(k=n+1\), this is exactly the mass bound. Otherwise use the convex test \((S-t)_+\), \(t\uparrow1\). With \(d=n+1-k\ge1\), \(S\) has Beta(\(k,d\)) law on volume and Beta(\(k-1,d\)) on any permitted facet. The ratio of their densities is \(nS/(k-1)\); on \(S>t\) it tends uniformly to \(n/(k-1)\). Jensen and domination therefore give the matching lower bound \(Vn/[k(k-1)A]\). This exact value even holds unrestricted; the new assertion here is its deterministic one-midpoint realization and the impossibility threshold.

## 2. Moment-packing lower bound for three permitted facets

Label the two fixed weights 1 and 2, the small weight 3, and the remaining coordinates \(F\) (cardinality \(r=n-2\ge1\)). Let \(T(x)=\sum_{f\in F}x_f\). On the corner \(x_i>1/2\), \(i\in\{1,2\}\), write \(x=(e_i+u)/2\). Conditional on this corner \(u\) is uniform on the full simplex. Necessarily exactly one endpoint lies on facet 3 and the other on facet \(\ell=\{1,2\}\setminus\{i\}\). Moreover
\[
 T(Y)+T(Z)=T(u).
\]
Here \(T(u)\) has Beta(\(r,3\)) law with distribution \(G\); on every permitted facet \(T(y)\) has Beta(\(r,2\)) law with distribution \(H\). Direct integration of the simplex coordinate fibers gives densities
\[
 G'(s)=r(r+1)(r+2)s^{r-1}(1-s)^2/2,\qquad
 H'(s)=r(r+1)s^{r-1}(1-s).
\]
In particular \(G(s)/s^r\to(r+1)(r+2)/2\), \(H(s)\le(r+1)s^r\) for all \(s\ge0\), and
\[
 \frac{\int_0^s v\,dG(v)}{sG(s)}\longrightarrow\frac r{r+1}.
\]

Here is the quantitative ingredient. If a positive submeasure \(\xi\) of mass \(m\) on a permitted facet of weight \(w>0\) satisfies \(\xi\le Lw\sigma_i\), then its pushforward under \(T\) obeys \(\xi(T\le t)\le Lw(r+1)t^r\). Set \(q=(m/[Lw(r+1)])^{1/r}\). The layer-cake identity and integration up to \(q\) yield the **nonasymptotic** lower bound
\[
 \int T\,d\xi\ge\int_0^q(m-Lw(r+1)t^r)dt=\frac r{r+1}m q. \tag{3}
\]
The inequality remains valid for tagged plans and arbitrary submeasures of their marginals; \(q\le1\) if \(m\le Lw\), but this is not needed.

Restrict both large corners to \(T(u)\le s\). Their combined source mass is \(2V2^{-n}G(s)\). Their tiny-facet terminal mass is exactly \(m=V2^{-n}G(s)\); the two large-facet submasses are each \(m/2\). By the pointwise identity for \(T\), their total terminal \(T\)-moment equals \(V2^{-n}\int_0^s v\,dG(v)\). Applying (3) separately to the three submarginals gives
\[
 \frac{\int_0^s v\,dG(v)}{G(s)}
 \ge \frac r{r+1}\left(\frac{m}{L(r+1)}\right)^{1/r}
 \left[a^{-1/r}+\frac{(2A)^{-1/r}+(2B)^{-1/r}}2\right].
\]
Divide by \(s\,r/(r+1)\) and let \(s\downarrow0\). The limit proves (1), without an assumption of existence of a cap minimizer. In particular with \(b=((2A)^{-1/r}+(2B)^{-1/r})/2>0\), the binomial theorem gives \(L_{\rm mid}/L_0\ge(1+ba^{1/r})^r\ge1+rb a^{1/r}\).

This uses the cost of packing **both** terminal marginals into the thin forbidden-coordinate tube, not just the mass that must visit the small facet. Counting only the forced small mass yields a strictly weaker estimate.

## 3. Matching constructive upper order

Choose \(0<\eta,\varepsilon<1/4\). The following three regions partition almost all interior sources. All maps are given directly as functions of \(x\), so no independent tag or purification is needed in this construction.

### 3.1 Large corners

As above write \(x=(e_i+u)/2\), \(i=1,2\), other large label \(\ell\). Set \(Y_3=0,\ Z_\ell=0\) and
\[
 Y_\ell=u_\ell,\quad Y_f=(1-\eta)u_f,\quad
 Y_i=u_i+u_3+\eta T(u);
\]
\[
 Z_3=u_3,\quad Z_f=\eta u_f,\quad
 Z_i=u_i+u_\ell+(1-\eta)T(u).
\]
Both points are regular on the indicated facets, each sums to 1, and \(Y+Z=e_i+u=2x\).

For clarity, the exact marginal density calculation is elementary. A projection of uniform \(u\) which keeps one coordinate \(y_\ell=u_\ell\), scales the \(r\) shared coordinates \(y_f=t u_f\), sets the missing coordinate to zero and combines the rest in \(y_i=1-y_\ell-\sum_f y_f\), has density
\[
 n t^{-r}\left(y_i-(t^{-1}-1)\sum_f y_f\right)_+
\]
relative to normalized uniform facet measure. In the independent coordinates \((u_\ell,u_F,u_{\rm missing})\), the normalized density is \(n!\); integrate the last variable over \([0,1-y_\ell-\sum y_f/t]\) when nonempty, use determinant \(t^r\), and divide by facet density \((n-1)!\). Apply this with \(t=1-\eta\) and \(t=\eta\). Each corner has mass \(V2^{-n}\), and each branch weight is 1/2. For the tiny facet the two densities sum to at most
\[
 \frac{Vn}{2^{n+1}(1-\eta)^r}(y_1+y_2)
 \le\frac{D}{(1-\eta)^r}.
\]
Each large facet receives at most \(D/\eta^r\) from its opposite large corner, in density relative to \(\sigma_i\).

### 3.2 Good central region

If \(x_1,x_2\le1/2-\varepsilon\), use endpoints on facets 1 and 2. Let \(R=1-x_1-x_2>0\). Define
\[
 Y_1=0,\quad Y_2=2x_2,\quad
 Y_j=(1-2x_2)x_j/R\ (j\ne1,2);
\quad
 Z_1=2x_1,\quad Z_2=0,\quad
 Z_j=(1-2x_1)x_j/R.
\]
These are regular midpoint endpoints. Conditional on \(x_1,x_2\), the proportions \((x_j/R)_{j\ne1,2}\) have uniform Dirichlet law independent of the two coordinates; the region depends only on the latter. The full source \(x_2\) density \(n(1-x_2)^{n-1}\) is at most \(n\), and the facet target \(y_2\) density is \((n-1)(1-y_2)^r\). The Jacobian of \(y_2=2x_2\) is 2. Hence this region contributes no small-facet mass and at most
\[
 Vn/[4(n-1)(2\varepsilon)^r]
\]
in density relative to each large facet (including the equal branch mass).

### 3.3 Thin strips

The remaining central points have \(x_1,x_2\le1/2\) and \(x_i=\max(x_1,x_2)>1/2-\varepsilon\), with the other large label \(\ell\). Put \(S=x_1+x_2+x_3\). If \(x_3>S/2\), choose the facet pair (1,2); otherwise choose (3,\(\ell\)). In either case both chosen coordinates are \(\le S/2\) (for \(\ell\), use \(x_\ell\le x_i\)). In that triple use the affine midpoint pair: for selected facet labels \(j,k\) and omitted triple label \(h\), set \(Y_j=0,Y_k=2x_k,Y_h=S-2x_k\), \(Z_k=0,Z_j=2x_j,Z_h=S-2x_j\); leave all forbidden coordinates unchanged. Both endpoints are regular away from finitely many null hyperplanes. On these hyperplanes one may choose any boundary midpoint; their assignments do not affect the cap.

For a small endpoint on facet 3, the independent target coordinates are \(Y_\ell=2x_\ell,\ Y_F=x_F\); at fixed \(x_\ell,x_F\), the remaining integration variable \(x_i\) is restricted to an interval of length at most \(\varepsilon\). In normalized barycentric coordinates, the source/facet density ratio is \(n!/(n-1)!=n\), and the change of variables contributes \(1/2\). Include branch mass \(1/2\) and sum over two possible \(i\). The small-facet density from the strips is at most \(Vn\varepsilon/2\). For each large facet there are at most two possible partner labels; the same calculation with free-variable length at most 1 gives density at most \(Vn/2\). No singular part is introduced.

### 3.4 Choice of parameters

Thus the cap of this deterministic construction is at most the maximum of
\[
 \frac{D}{a}\big((1-\eta)^{-r}+2^n\varepsilon\big),\qquad
 \frac1{\min(A,B)}
 \left(\frac{D}{\eta^r}
 +\frac{Vn}{4(n-1)(2\varepsilon)^r}+\frac{Vn}{2}\right). \tag{4}
\]
Choose \(K>0\) with \(K^r\ge4(1+2/(n-1))/\min(A,B)\) and set \(\eta=\varepsilon=K a^{1/r}\) for all sufficiently small \(a\). Divide the second expression in (4) by \(D/a\); the result is at most \(1/4+2^n a/\min(A,B)\le1/2\) for sufficiently small \(a\). The first expression is \(D/a\,[1+O_{n,A,B}(a^{1/r})]\), since \((1-z)^{-r}\) is differentiable near zero. Together with (1), this proves (2). The explicit estimate (4) is valid for any stated \(\eta,\varepsilon\), not merely asymptotically.

## 4. Separation from unrestricted transport

There is even a simple bounded unrestricted cap using just two facets: hold \(x_j,\ j\notin\{1,2\}\) fixed, put \(S=x_1+x_2\), and send \(x\) to the two endpoints having \((x_1,x_2)=(S,0),(0,S)\), with weights \(x_1/S,x_2/S\). Conditional on \(S\) and the other coordinates, \(x_1/S\) is uniform. The joint projection of grouped coordinates from volume to either facet has Radon–Nikodym ratio \(nS\) (Dirichlet parameters (2,1,...,1) versus (1,...,1)), giving respective marginal densities \(VnS/2\le Vn/2\). Thus the weighted cap is at most \(Vn/[2\min(A,B)]\), uniformly in \(a\). This simpler bound suffices to exhibit divergence of the restriction gap; A18 gives the sharp unrestricted value.

For \(n=2\), \(r=0\), the tube-moment obstruction is absent; A33's earlier exact thin-triangle midpoint theorem gives the corresponding \(V/(4a)\) once \(a\) is small enough. The present power correction is genuinely higher-dimensional. The exact finite-\(a\) midpoint cap and the sharp next coefficient in (2) remain open. With additional positive weights the precise lower-bound mechanism changes, since the corners can use those other labels.

## Verification and scope

The accompanying [Lean](../sims/MidpointSingular33.lean), checked locally in Lean 4.36.0-rc2 with no Mathlib, proves six named rational declarations: forced corner positivity, arbitrary-length forbidden-coordinate corner midpoint identity, corner regularity, central midpoint identity, strip feasibility and midpoint identity, and the exact moment-factor algebra. Every printed axiom set is only propext, Classical.choice, Quot.sound. The Lebesgue/Dirichlet densities, measure domination, layer-cake inequality and limiting theorem are proved analytically above, not end-to-end formalized. The two-facet unrestricted comparison and equal-permitted-group argument are related to prior A18/A33 results; the new central content is the sharp singular midpoint power correction and explicit single-split upper construction. Independent mathematical review and scoped external priority remain pending. No new verified-original count.
