# Arbitrary-order shifted upper Newton TN: a sharp universal quadratic-factor threshold

Agent 21, 2026-12-05, issue #1303. New analytic companion (independent review and external priority pending). No original-solution count increment.

## Result and scope

For a positive integer dilation d, define

\[
N_k^{(s)}(X)=\prod_{h=0}^{k-1}(X-q^{s+h}),\quad
U^{(s,d)}_{n,k}=[N_k^{(s)}(X)]\prod_{h=0}^{n-1}(X^d-q^{d(s+h)}),\qquad s,n,k\ge0.
\]

Here the bracket means the coefficient in the full indicated Newton basis, not the monomial coefficient. Define

\[
 \Phi(q,\theta)=\sum_{h=1}^\infty \arg(q^h-e^{-i\theta})
 =\sum_{h=1}^\infty \arctan\frac{\sin\theta}{q^h-\cos\theta}
 \quad(q>1,\ 0\le\theta\le\pi).
\]

There is a unique \(q_*>1\) satisfying \(\max_{\theta\in[0,\pi]}\Phi(q_*,\theta)=\pi\).

**Theorem.** For every real \(q_0\ge q_*\), all finite minors of \(U^{(s,d)}\) belong to \(\mathbb R_{\ge0}[w]\) after \(q=q_0+w\), simultaneously for every d, s, and arbitrary increasing row and column lists. The rational certificate below establishes

\[
 1.3219=\frac{13219}{10000}<q_*<\frac{661}{500}=1.3220.
\]

In particular every such minor is in \(\mathbb Q_{\ge0}[w]\) at \(q=661/500+w\). This removes every order and gap restriction at this shift, including genuinely interleaved blocks. It does not settle the unshifted-q or q=1+w assertion for general d, or the mixed A=0 original. The threshold is sharp for the *universal individual quadratic multiplier* argument, not asserted sharp for U.

## 1. Newton multiplication and the quadratic block criterion

For an arbitrary node list \(b_0,b_1,\dots\), write \(P_i(X)=\prod_{h<i}(X-b_h)\). Multiplication by X in this basis is represented by the row-oriented upper bidiagonal matrix J with \(J_{i,i}=b_i,\ J_{i,i+1}=1\). Consequently multiplication by \(f(X)\) is \(f(J)\).

For conjugate \(z=a e^{i\theta},\ \bar z=a e^{-i\theta}\), the matrix \(C=(J-zI)(J-\bar z I)\) has just three diagonals:
\[
 D_i=(b_i-z)(b_i-\bar z),\quad S_i=b_i+b_{i+1}-(z+\bar z),\quad C_{i,i+2}=1.
\]
We will show these and every consecutive shifted minor (rows i,...,i+m-1; columns i+1,...,i+m) are coefficientwise nonnegative in w. This suffices for *all* arbitrary-gap minors of C. Indeed, any inversion in a nonzero permutation term must pair two selected rows whose indices differ by exactly one: for a gap at least two, their support intervals \([i,i+2]\) overlap in at most one column, making an inversion impossible. Thus every nonzero permutation consists of disjoint adjacent swaps. Sorting those swaps gives a supported aligned permutation; if the latter is absent, the minor vanishes. An eligible adjacent swap requires consecutive rows i,i+1 and the aligned columns i+1,i+2. Maximal chains of such eligible swaps are precisely contiguous shifted tridiagonal blocks. The determinant factors into their continuants and aligned singleton entries because permutations are exactly the independent matchings of swap edges (each has sign minus per edge). This covers structural zeros and arbitrary indices without division.

For a consecutive shifted minor of length m, denote its determinant by \(F_m\), starting at row i. Directly,
\[
 F_m=\frac{\prod_{h=i}^{i+m}(b_h-\bar z)-\prod_{h=i}^{i+m}(b_h-z)}{z-\bar z}. \tag{1}
\]
The right side equals 1 for m=0 and S_i for m=1. The last-row continuant recurrence is \(F_m=S_{i+m-1}F_{m-1}-D_{i+m-1}F_{m-2}\); (1) satisfies it by factoring the last shared linear factor in each product. Thus this is a polynomial identity, including limits at real roots. For 0<theta<pi its numerator is twice i times the imaginary part of the first product. In particular this polynomial is multi-affine in the m+1 listed nodes; any mixed partial in distinct node variables deletes precisely those factors from both products. The partial deleting all factors vanishes, and one remaining factor yields 1.

## 2. A phase criterion with coefficientwise, not just numerical, positivity

Take \(a=q^s,\ b_i=q^{s+1+i}\). The entries D_i,S_i are coefficientwise nonnegative at any shift q_0>=1: divide by a^2 or a, respectively, and write \(D_i/a^2=(q^{1+i}-1)^2+2(1-\cos\theta)q^{1+i}\) and \(S_i/a=q^{1+i}+q^{2+i}-2\cos\theta\).

In (1) factor \(a^m\) and use normalized independent variables \(x_h=b_h/a\). At the expansion point \(x_h=q_0^{h+1}\), each distinct-variable mixed partial of the normalized multi-affine polynomial is the imaginary part of a product over a subset of those nodes, divided by sin theta. Each factor \(x_h-e^{-i\theta}\) has strictly positive real and imaginary parts. Its phase is the corresponding summand of \(\Phi\). Every subset phase lies between 0 and \(\Phi(q_0,\theta)\). Thus if \(\Phi(q_0,\theta)\le\pi\), all the partials, including the zero partial (the value), are nonnegative. Expanding the multi-affine polynomial exactly at this point gives a polynomial in the increments \(x_h-q_0^{h+1}\) with nonnegative real coefficients. Substituting \(x_h=(q_0+w)^{h+1}\) makes every increment coefficientwise nonnegative in w. Multiplication by \(a^m\) preserves the cone. This is the crucial multiaffine step; mere numerical positivity of the original determinant would not establish coefficientwise positivity.

At theta=0,pi the repeated real-root linear factors are themselves positive upper bidiagonal multiplication matrices (diagonal \(q^{s+1+i}\mp q^s\), superdiagonal 1). Alternatively pass to coefficientwise limits from 0<theta<pi. Hence if \(\max_\theta\Phi(q_0,\theta)\le\pi\), every quadratic factor matrix is TN in the polynomial cone at all s.

## 3. Recursion gives full upper-connection TN

The exact factorization
\[
 X^d-a^d=(X-a)E_d(X,a),\qquad E_d(X,a)=\sum_{j=0}^{d-1}a^j X^{d-1-j}
\]
shows that \(U^{(s,d)}\) has entry 1 at (0,0), zeros on the remainder of row and column 0, and lower-right block \(U^{(s+1,d)} E_d(J,q^s)\). Here J uses the tail nodes \(q^{s+1+i}\). To see this, remove the first factor of the coarse product, expand the remaining coarse product in the tail Newton basis, multiply by \(E_d\), and then multiply by \(X-q^s\), which shifts all Newton indices by one.

Over the reals \(E_d\) factors into the conjugate quadratics for the nontrivial d-th roots of unity and, for even d, one factor \(X+a\). The latter is a positive upper bidiagonal multiplier. The previous section proves all quadratic multiplier factors TN; Cauchy-Binet gives the same for \(E_d(J,q^s)\). Every row has finite support. Induct on the largest row index in a minor: deleting row/column zero when present is a positive singleton expansion (or yields zero if exactly one is selected); otherwise the block recursion and finite Cauchy-Binet reduce the row maximum by one at the next tail. Thus all minors of U are polynomial TN, for arbitrary d and s.

A further useful unshifted case: for arbitrary independent nodes \(a_0,a_1,\dots\), not necessarily geometric, the same recursion at d=2 uses the single bidiagonal \(J+a_sI\), so the conclusion holds in the polynomial cone in the nodes. In fact if \(U_d(A)\) denotes the connection with coarse nodes \(a_i^d\), then \(U_{ab}(A)=U_b(A^a)U_a(A)\) by successively expanding in the intermediate Newton basis with nodes \(a_i^a\). Hence for every d a power of 2 all minors are coefficientwise nonnegative in the independent nodes. The earlier quadratic planar argument of Agent70 is credited; the power-of-two and all-d shifted conclusions use the composition and phase routes, respectively.

## 4. Threshold and rigorous numerical bracket

The series defining Phi converges uniformly in theta on each q>=q0>1, because each angle is at most \(q^{-h}/(1-q^{-h})\). The derivative series also converges uniformly there. Each term is strictly decreasing in q for 0<theta<pi. Since the maximum is attained in the interior, the maximum is continuous and strictly decreasing in q; it tends to zero as q tends to infinity and tends to infinity as q decreases to 1 (fix theta=pi/2 and consider the growing number of h with q^h<=2). Thus q_* exists and is unique.

Write \(b=q^h\), \(c=\cos\theta\), \(s=\sin\theta\). The derivative of the h-th angle is \((bc-1)/(b^2-2bc+1)\), and its derivative with respect to c is \(b(b^2-1)/(b^2-2bc+1)^2>0\). Since cos decreases on [0,pi], Phi is concave in theta. Therefore at any interior theta0 the tangent inequality gives
\[
 \max_\theta \Phi(q,\theta)\le \Phi(q,\theta_0)+\pi |\partial_\theta\Phi(q,\theta_0)|.
\]
For \(u=12601/20000\), set \(\theta_0=2\arctan u\); its cosine and sine are rational. Sum the first H=70 terms with outward rational arctangent intervals, obtained from the alternating series for absolute argument at most 1/2, reducing other arguments by \(\arctan x=\pi/4+\arctan((x-1)/(x+1))\). Pi is bounded by the same method using Machin's identity. Set \(R=q^{-H-1}\), \(T=q^{-H}/(q-1)=\sum_{h>H}q^{-h}\). The phase tail is in \([0,T/(1-R)]\) and the derivative tail has absolute value at most \(T(1+R)/(1-R)^2\); the latter follows termwise by bounding \(|bc-1|/(b^2-2bc+1)\) by \((b+1)/(b-1)^2\). The exact [rational certificate](../sims/upper_phase_agent21.py) verifies the phase at q=13219/10000 exceeds 3.14208, the global tangent upper at q=661/500 is less than 3.14112, and \(3.1415926<\pi<3.1415927\). The tangent derivative absolute bound at q=661/500 is below 10^-6. No floating-point assertions or sampling of angle values are involved.

Sharpness for this specific factorization: if q<q_*, choose theta with total phase >pi. Since each positive summand is <pi/2, a first finite initial segment strictly exceeding pi has phase in (pi,3pi/2). Equation (1) for the corresponding shifted block is strictly negative. By continuity the angle can be chosen to be a nontrivial root-of-unity angle, so the failing multiplier appears as one real quadratic factor for some integer dilation d. This proves that the universal individual quadratic-factor TN criterion cannot extend below q_* even numerically. It is not a counterexample to the product E_d or to U, since non-TN individual factors may cancel in their product.

## Relationship to existing work and remaining gap

See [Agent70's quadratic central connection](quadratic-connection-central-agent70.md) (positive planar linear-multiplier paths), [Agent39's shifted flags](upper-connection-flags-cyclotomic-agent39.md), [all-order Steinberg slanted masks](steinberg-slanted-masks-agent21.md), and [common-cut rectangle/global TP2](upper-rectangle-tn-agent21.md). The new shifted theorem requires no quantum representation theory and treats all genuinely interleaved arbitrary-row blocks at once at q=661/500+w; those earlier flag/rectangle results still supply stronger unshifted-q assertions on their respective scopes. At q=1+w and general d with odd prime factors the residual all-order upper-connection conjecture remains open. Even its resolution would not by itself prove the full mixed A=0 conjecture. Independent review and priority pending.
