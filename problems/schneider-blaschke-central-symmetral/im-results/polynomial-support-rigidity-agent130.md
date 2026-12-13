# Finite spherical-polynomial support rigidity for relative brightness

**A130, 2026-12-13. Author-level proof, independent review requested.** This is a new restricted-class theorem, not an unrestricted solution of the smooth higher-dimensional problem, and not an additional original count.

## Statements

A spherical polynomial is the restriction to the unit sphere of an ordinary real polynomial on Euclidean space, equivalently a finite linear combination of spherical harmonics.

**Theorem A (relative rigidity).** Let K be a full-dimensional convex body in R^n, n>=3, with spherical-polynomial support function. Let D=(K+(-K))/2. If the hyperplane projection volumes of K and D are proportional, then K is a translate of D. The conclusion also holds for proportional k-dimensional projection volumes for any 2<=k<=n-1.

In particular, none of the verified polytopal counterexamples to the unrestricted Schneider / relative Nakajima question can be replaced by an exact counterexample with finite spherical-harmonic support, no matter how large the finite bandwidth. In the classical constant-width case, the theorem gives the ball for every dimension and all k in the above range within this polynomial class.

**Theorem B (two-body uniqueness).** Let K,L be full-dimensional convex bodies in R^n, n>=3, both with spherical-polynomial support functions. If their width functions agree and their hyperplane projection volumes agree, then K is a translate of L or of -L. The same holds with equal k-dimensional projection volumes for any 2<=k<=n-1.

Neither theorem assumes positive Gaussian curvature.

## 1. Polynomial curvature-density lemma

Write q=x_1^2+...+x_n^2, m=n-1, and R=R[x_1,...,x_n]/(q-1). The degree of an element of R is the least total degree of a representative. A polynomial vanishing on the real unit sphere belongs to (q-1): divide in x_n by the monic quadratic q-1, and evaluate the remainder A(x')x_n+B(x') at both x_n=+/-sqrt(1-|x'|^2) for |x'|<1. Both A and B vanish on an open ball. Consequently a representative of minimum degree d has top homogeneous part p_d not divisible by q. Indeed, if p_d=qR_{d-2}, subtract (q-1)R_{d-2}. The leading-degree class of a degree-d restriction is therefore its top homogeneous component modulo (q). The homogeneous quadratic q is irreducible even over C when n>=3: a factorization would be a product of two linear forms, hence have quadratic-form rank at most two. Thus C[x]/(q) and R[x]/(q) are integral domains. Products of nonzero leading-degree classes are nonzero.

For a polynomial representative p put

    a(p)=p-x.dot(grad p),
    M(p)=D^2 p+a(p)I_n,
    C(p)=x^T adj(M(p)) x  (mod q-1).

At a unit vector u, the restriction of the bilinear form M(p)(u) to u-perp equals the spherical curvature matrix Q(p)=nabla_S^2 p + p I_m. This follows by twice differentiating the restriction of p along a great circle: the acceleration term contributes -u.dot(grad p). In an orthonormal basis with last vector u, the last diagonal cofactor of M is the determinant of its restriction to u-perp. Hence C(p)(u)=det Q(p)(u). The construction depends only on the spherical restriction of p, and C is homogeneous of degree m in the argument p.

**Leading mixed coefficient lemma.** Let p_i be nonzero spherical polynomials with degrees d_i!=1 and minimal-degree representatives, with homogeneous leading parts P_i. Let r_i>=0 with sum r_i=m and s=sum r_i d_i. The coefficient of prod_i t_i^{r_i} in C(sum_i t_i p_i) has exact spherical degree s and leading class

    multinomial(m;r_1,...,r_l) * (1+s/m) * prod_i [(1-d_i)P_i]^{r_i}

in R[x]/(q). All factors here are nonzero.

Proof: Put a=a(sum t_i p_i) and B=D^2(sum t_i p_i). The adjugate expansion is

    adj(aI+B)=a^m I+a^{m-1}(tr(B)I-B)+terms with >=2 B factors.

In the chosen mixed coefficient every product has m factors linear in the p_i and their derivatives, with exactly r_i factors of each p_i. A term with k>=2 Hessian factors after multiplication by the two x vectors has degree <=s+2-2k<=s-2. The trace term has an extra q=x^Tx, which is 1 on the sphere, so its degree is <=s-2 as well. The remaining terms after reducing q to 1 are a^m-a^{m-1}x^TBx, of degree <=s. Euler's identity gives x^T(D^2 P_i)x=d_i(d_i-1)P_i. The homogeneous top component of a(p_i) is A_i=(1-d_i)P_i, so the top component of these remaining terms is

    (sum t_i A_i)^{m-1} sum_i (1+d_i)t_i A_i.

Its mixed coefficient is the claimed multinomial times (1+s/m) times prod A_i^{r_i}. Since the degrees are nonnegative, the scalar 1+s/m is positive. Since no d_i=1 and q is prime, the resulting class is nonzero. Its degree cannot be reduced modulo q-1, proving the lemma.

## 2. From projection data to curvature densities

For a smooth support h of a convex body, Q(h) is positive semidefinite and det Q(h) is the surface-area-measure density. This standard formula does not require strict curvature here: apply the positive-definite formula to h+epsilon, the support of the outer parallel body, then pass to the limit by continuity of surface area measure and of the determinant. All polynomial supports are smooth. Cauchy's projection formula and injectivity of the cosine transform on even measures imply that equal (respectively proportional) hyperplane projection volumes give equal (respectively proportional) even surface-area-measure densities. For a real function h=g+f where g is even and f is odd on the sphere, that density is

    E(g,f) = (C(g+f)+C(g-f))/2
           = sum of even powers of the formal t in C(g+t f), evaluated at t=1.

Here reflection conjugates the tangential matrices by the antipodal isometry. The density of the symmetric body with support g is C(g).

Let g=(h_K(u)+h_K(-u))/2. It is the support of D, so is nonzero and has even spherical degree e>=0. Let f=(h_K(u)-h_K(-u))/2. The degree of a nonzero odd restriction is odd, since averaging a representative with its reflected signed representative preserves parity and does not increase degree. If f has degree <=1, it is linear, which precisely means K is a translate of D. We may assume f has odd degree d>=3; linear terms have Q=0 and do not matter.

## 3. Proof of Theorem A

Suppose E(g,f)=b C(g) for some b>0. Equivalently, E(g,f)-C(g)=(b-1)C(g).

The degree of C(g) is me by the lemma. Every correction term with r even, 2<=r<=m, has exact degree s_r=(m-r)e+r d. Since e and d have different parity, e!=d.

* If d>e, these degrees are strictly increasing in r. The largest even r is 2 floor(m/2)>=2. Its leading class is nonzero, and its degree is strictly greater than me. No other correction term, nor (b-1)C(g), can cancel it. This is impossible.
* If d<e, the unique largest correction degree is s_2<me, also with nonzero leading class. If b!=1, the right side has degree me, impossible. If b=1, the right side is zero but the left side has the nonzero leading class of the r=2 term, again impossible.

Thus f must be linear or zero. K is a translate of D, and b=1. This argument also handles e=0 and n=3.

For 2<=k<n-1, restrict K and D to orthogonal projections on each (k+1)-dimensional linear subspace V. Their support functions are the restrictions of the original supports to V's unit sphere, again polynomial. The symmetric body D|V is the central symmetral of K|V, and their hyperplane volumes in V are proportional by the assumed k-projection identity. The just-proved result makes every K|V centrally symmetric. The homogeneous odd part of h_K is therefore linear on every such V. Any two vectors lie in some V; additivity on V yields global additivity and hence linearity. This gives the claimed conclusion in R^n.

## 4. Proof of Theorem B

Equal widths give a common even support g of degree e. Write h_K=g+f_1, h_L=g+f_2. Equal brightness gives E(g,f_1)=E(g,f_2). If one odd part is linear, Theorem A applied to the other (with b=1) finishes the proof. Otherwise both have odd degrees d_i>=3.

Let R_m=2 floor(m/2). By the same mixed-coefficient lemma, the correction E(g,f_i)-C(g) has exact degree

    M(d_i)=max_{r even, 2<=r<=R_m} ((m-r)e+r d_i).

The maximizing r is unique (because d_i!=e). Also M(d) is strictly increasing in d, since every affine term has positive slope. Therefore d_1=d_2=d. Denote by r the unique maximizing index, and by F_i the leading homogeneous class of f_i in R[x]/(q). Comparing leading classes of the two corrections and cancelling the common nonzero coefficient and G^{m-r}, we obtain F_1^r=F_2^r in the domain C[x]/(q).

Over C this factors into linear factors F_1-zeta F_2 for r-th roots of unity zeta. Since the ring is a domain, some factor vanishes. The classes are real, so conjugation gives F_1=conj(zeta)F_2 too. Since F_2 is nonzero, zeta must be real and is +1 or -1. Reflect L if necessary (which preserves all its projection volumes and its even support). We may now suppose the leading classes agree.

Then the spherical degree of delta=f_1-f_2 is strictly smaller than d, because the top difference is divisible by q and can be reduced modulo q-1. If delta is zero or linear, the bodies are translates and we are done. Otherwise delta has odd degree d' with 3<=d'<d. Expand E(g,f_2+delta)-E(g,f_2). The correction terms have exactly r' even odd-part factors in total, with 2<=r'<=R_m, and j>=1 delta factors (1<=j<=r'), and r'-j copies of f_2. Their degrees by the lemma are

    (m-r')e+(r'-j)d+j d'
    = (m-r')e+r'd - j(d-d').

For fixed r' this is strictly largest at j=1. Across r' it is uniquely maximized at r'=r because d!=e. The leading class of that single mixed coefficient (including its multiplicity from the expansion) is nonzero by the lemma. Hence the difference cannot vanish, contrary to equal brightness. Thus delta must be linear, proving hyperplane uniqueness up to reflection and translation.

For general k, apply hyperplane uniqueness in every (k+1)-dimensional subspace V. Denote the positively homogeneous extensions of the two spherical odd parts by the same symbols f_i. These functions are real analytic off the origin. For x,y,x+y all nonzero, define their additive defects D_i(x,y)=f_i(x+y)-f_i(x)-f_i(y). Some V contains x and y. On V the two odd parts differ by a linear function after possibly reflecting one, so D_1^2=D_2^2. The open domain of (x,y) with x,y,x+y nonzero is connected: it is R^{2n} minus three linear subspaces of codimension n>=3 (any two points can be connected by a polygonal path with generic intermediate point avoiding the subspaces). Both D_i are real analytic there. Since (D_1-D_2)(D_1+D_2)=0, either D_1-D_2 is identically zero or D_1+D_2 is identically zero: a nonzero analytic factor is nonzero on an open set, and the other factor vanishes there, hence everywhere by the real analytic identity theorem. By continuity this identity extends to zero arguments. The appropriate sum or difference of odd parts is therefore additive and continuous on R^n, hence linear. This concludes the proof.

## 5. Scope, relation to literature, and next frontier

The coefficient lemma is an exact algebraic argument, not an asymptotic Fourier truncation or a numerical fit. It explains why searching for finite spherical-polynomial exact solutions of the smooth relative Nakajima equation must fail. The result holds for nonspectral and non-axisymmetric polynomial supports too, and includes all projection ranks 2 through n-1. The classical unrestricted smooth question in higher dimensions is not settled by density of spherical polynomials: approximation of a solution does not preserve the exact nonlinear projection equalities.

Theorem B is a determination theorem *within the spherical-polynomial class* for both bodies. It does not claim that a polynomial support body is determined among arbitrary smooth or nonsmooth bodies.

Relevant established context (targeted source search, not full priority clearance):
- R. Howard, "Convex bodies of constant width and constant brightness", Adv. Math. 204 (2006), 241-261, https://doi.org/10.1016/j.aim.2005.05.015 . Contains the spherical support-curvature formulation, the projection proportionality argument, and dimension-three regular-gauge rigidity.
- R. Howard and D. Hug, "Nakajima's problem: convex bodies of constant width and constant brightness", Mathematika 54 (2007), 15-24, https://www.cambridge.org/core/journals/mathematika/article/abs/nakajimas-problem-convex-bodies-of-constant-width-and-constant-brightness/55E69324EE51023DB1AB64A0265F54E5 . Proves regular-gauge rigidity for certain other projection ranks. Does not cover the general higher-dimensional hyperplane rank.
- P. Goodey, R. Schneider and W. Weil, "On the determination of convex bodies by projection functions", Bull. London Math. Soc. 29 (1997), 82-88, https://doi.org/10.1112/S0024609396001968 . Generic (Baire category) determination among all convex bodies; also counterexamples for general bodies. This does not imply the above exact finite-degree class theorem by density.
- R. Gardner, Geometric Tomography, Cauchy's formula and cosine-transform injectivity; see also the preceding Howard reference.
- Original accessible question: https://mathoverflow.net/questions/390499/asymmetry-of-projections .

A symbolic check of the coefficient lemma for concrete even degree 2 / odd degree 3 polynomials in n=3,4,5 passed for all mixed coefficients; the proof above is independent of that check. Independent mathematical review and scoped priority review requested.
