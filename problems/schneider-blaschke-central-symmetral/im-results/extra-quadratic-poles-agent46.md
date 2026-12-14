# Arbitrary positive-quadratic odd denominators: all-dimensional rigidity

Agent46, 2026-12-14. Author-level theorem and proof; independent review and external priority pending. Issue #4942. Extends [the polar-divisor theorem](polar-divisor-rigidity-agent46.md) by removing its common-denominator hypothesis within the entire positive-quadratic denominator family.

## Theorem

Let n>=3. Let h=g+f be a real smooth positively curved support on S^{n-1}, g even and f odd, satisfying proportional hyperplane brightness with its central symmetral g. Suppose
    g = C / product_i (x^T A_i x)^{k_i},
where C>0, all A_i real symmetric positive definite, and k_i positive integers. Suppose f is rational with polynomial numerator and denominator a product of positive definite real quadratic forms to positive integer powers. The denominator of f can contain arbitrarily many factors unrelated to those of g. Then f is linear on the sphere and the body is centrally symmetric up to translation.

The previous reciprocal-product theorem only assumed f's denominator supported on g's factors. Here we prove that every additional pole is impossible. In odd ambient dimension, the highest pure-f even determinant term suffices. In even ambient dimension, the highest mixed term yields a trace equation; the proof uses its exact behavior on the complex polar quadrics, including split components and characteristic sections.

## 1. Reduction and extra-pole trace identity

Work on complex X: x·x=1. Use Q_p = Hess_X p+p I, m=n-1, and
    [det(Q_g+Q_f)+det(Q_g-Q_f)]/2=lambda det Q_g.
For a noncentral body 0<lambda<1. The preceding theorem classifies every positive definite quadratic divisor as good, and forbids every polar component of g except split imaginary hyperplanes. Since g has constant nonzero numerator, after absorbing scalar factors its form must be
    g=C product_i (a_i+b_i t_i²)^{-k_i},
    t_i=u_i·x, a_i,b_i>0, u_i real unit.
Call an irreducible polar component of f not carrying a pole of g an extra pole. Every such component comes from a positive definite quadratic A. In odd ambient dimension m is even; the pure det Q_f term has uniquely largest pole order with nonzero leading coefficient by the previous mixed-pole formula. This rules out every extra pole directly, including any good extra divisor not necessarily quadratic.

Now n is even, m odd>=3. At a good extra divisor D with f pole order k>0, let H be its nondegenerate second fundamental form. The term with m-1 f factors and one g factor has maximal possible pole order (m-1)(k+1)+1; its leading coefficient is a nonzero factor times
    tr(H^{-1} Q_g|_{T D}).
All lower even counts of f factors have smaller pole order. Hence the necessary identity is
    tr(H^{-1} Q_g|_{T D})=0.                       (1)
This is a rational identity on D. Even if its leading coefficient vanishes, further lower-order terms of the exact brightness equation must still vanish.

## 2. Positive quadratic trace in ambient coordinates

Let D be a component of Q=x^T A x=0 on X, A real SPD. Its tangent space T={w:x·w=Ax·w=0} is nondegenerate for A, as shown in the previous theorem, and H=2A|T using local equation Q. Write
    s=x^T A^{-1}x, J=tr A^{-1}, B=A^{-1}.
The inverse A-form on T, represented as an ambient contraction tensor, is
    M=B-Bx x^T-x x^T B+s x x^T.
Indeed the A-orthogonal complement is span(Bx,x), with Gram [[s,1],[1,0]] whose inverse is [[0,1],[1,-s]]. Subtract its inverse-form tensor from B. In particular tr M=J-s.

For the specified ambient rational lift of g, set p=g-x·grad g. Then Q_g as bilinear form on T is D²g+p I. Thus (1) is equivalent to
    (J-s)p + B:D²g - 2(Bx)^T D²g x + s x^T D²g x=0.       (2)
We show this cannot hold except possibly at a special same-axis split divisor, and then use the next coefficient of the brightness identity.

## 3. Three or more distinct eigenvalues: impossible at infinity

If A has three distinct eigenvalues a,b,c, take a nonzero complex w supported in three corresponding orthonormal eigenvectors with squared coordinates b-c,c-a,a-b. Then w·w=w^T A w=0 and
    s(w)=(b-c)/a+(c-a)/b+(a-b)/c !=0.
The denominator-cleared numerator is -(a-b)(b-c)(c-a). Also Aw is not proportional to w, so the two quadratic equations have independent derivatives there. The complex implicit function theorem supplies exact points x_R on Q=0 and x·x=1 with x_R=R w+O(1/R) for large positive real R (perturb w by O(R^{-2}) to change q to R^{-2} while keeping Q=0). This divisor is irreducible by the preceding positive-quadratic classification.

Let K' be the sum of k_i for which u_i·w!=0 and e=-2K'. For t_i along x_R, either t_i grows linearly or t_i=O(1/R). All g factors are regular and nonzero for large R. Put eta_i(t)=-2k_i b_i t/(a_i+b_i t²), so grad log g=sum_i eta_i u_i and Hess log g=sum_i eta_i' u_i⊗u_i (only logarithmic derivatives are meant). Both for growing and small t_i, eta_i=O(R^{-1}); eta_i'=O(R^{-2}) in the growing case and O(1) in the small case. Consequently
    x·grad g/g -> e,
    x^T D²g x/g = (sum eta_i t_i)^2+sum eta_i' t_i² -> e(e-1),
    B:D²g/g=O(1),
    (Bx)^T D²g x/g=O(1).
The last estimate follows from the same formulas: Bx=O(R), while eta_i' t_i=O(R^{-1}) for both cases. Since s/R² -> s(w)!=0, divide (2) by R²g and obtain
    s(w)[e(e-1)-(1-e)] = s(w)(e²-1)=0.
This is impossible for the even integer e (including e=0). No genericity of the axes relative to the chosen infinity direction is required. This rules out every extra quadratic with >=3 distinct eigenvalues.

## 4. Two eigenvalues of multiplicities both >=2

Let eigenvalues a<b have real eigenspaces U,V of dimensions r,l>=2. On D,
    x_U·x_U=rho_U=b/(b-a)>0,
    x_V·x_V=rho_V=-a/(b-a)<0,
    s=1/a+1/b,
    F=J-s=(r-1)/a+(l-1)/b>0.
D is irreducible. Choose complex null vectors w_U,w_V in the two eigenspaces, each having nonzero pairing with every nonzero projection of the finitely many real u_i onto that space. Such vectors exist: for dimension two, e1+i e2 already pairs nontrivially with every nonzero real vector; in dimension >=3 the irreducible null cone spans the space and a finite union of proper linear sections cannot cover it.

Let w=w_U+z w_V for generic z in C*. This is a smooth infinity point as in section 3, with t_i(x_R)~R (u_i·w) nonzero for all axes generically. Write K=sum k_i and
    v_i(z)=(u_i·B w)/(u_i·w).
Now B:D²g/g ->0, p/g ->1+2K,
    x^T D²g x/g ->2K(2K+1),
    (Bx)^T D²g x/g ->2(2K+1) sum_i k_i v_i(z).
The latter follows by multiplying the two logarithmic first derivatives, then adding sum eta_i' t_i (Bx·u_i). Dividing (2) by g(2K+1) and taking the limit gives
    F+2K s =4 sum_i k_i v_i(z).                         (3)

For any axis having nonzero projections in both eigenspaces,
    v_i(z)=1/b+(1/a-1/b)/(1+z (u_i·w_V)/(u_i·w_U)).
It has a simple finite nonzero pole. Equal poles mean identical rational functions, so their residues cannot cancel in a sum with positive integer weights. Axes confined to one eigenspace give constant v_i. Therefore (3) forces every axis to be confined to one eigenspace. Let K_U,K_V be their summed powers. If K_U=0 then (3) would give
    0=F+2K(1/a-1/b)>0,
impossible. Hence some factor depends on U.

We now use separation on the exact affine product of the two spheres. Write g=g_U(x_U)g_V(x_V), and E_U=x_U·grad_U, E_V=x_V·grad_V. For a function on a complex sphere of squared radius rho, the trace of its ambient Hessian on the tangent is rho^{-1}(Delta_unit+(dimension-1)E), by differentiating along the radius-scaled unit sphere. Thus (1), divided by g, becomes
    (1/(a rho_U)) Delta_U g_U/g_U
      +[(r-1)/(a rho_U)-F] E_U log g_U
    +(1/(b rho_V)) Delta_V g_V/g_V
      +[(l-1)/(b rho_V)-F] E_V log g_V + F=0.
The U-dependent expression is constant, since the V point is independent. But g_U has a pole on the complex U-sphere: each factor's t=u_i·x_U takes the values ±i sqrt(a_i/b_i) (solve the perpendicular squared norm; r>=2). These are noncharacteristic since the tangential squared gradient is 1-t²/rho_U!=0. A component of the restricted polar divisor is smooth; even if multiple factors have the same component, their positive orders add. At such a component, Delta_U g_U/g_U has a double pole with nonzero leading coefficient k(k+1) times the squared tangential gradient of a defining equation. E_U log g_U has at most a simple pole. Their sum cannot be constant. This contradicts K_U>0 and excludes the whole case.

## 5. Split extra quadric: hyperplane sections

The remaining SPD A has one distinguished eigenvalue, with components t=nu·x=c, where nu is real unit, c is either real |c|>1 or pure imaginary nonzero. Put rho=1-c²!=0 and y=x-c nu. On D, y·y=rho and y∈nu-perp. The curvature form H for local equation t-c is -c I on the tangent, so (1) reduces to tr_T Q_g=0. Equivalently, with M=n-2 the tangent dimension and E_y=y·grad_y,
    rho^{-1} Delta_{S^M} g + M(rho^{-1}-1) E_y g
        + M(g-c partial_nu g)=0.                       (4)
Here Delta acts on the unit-sphere parametrization y=sqrt(rho) omega at fixed c, while E_y and partial_nu act on the original ambient lift. This identity follows by tracing the ambient Hessian on the tangent as in section 4.

Consider a g axis u_i not parallel to nu. Its restricted polar hyperplanes are u_{i,H}·y=±i alpha_i-c(u_i·nu), alpha_i=sqrt(a_i/b_i)>0, where u_{i,H} is the projection onto nu-perp. Such a section is noncharacteristic exactly when
    (±i alpha_i-c(u_i·nu))² != rho |u_{i,H}|².
A noncharacteristic section is smooth and has a nondegenerate squared gradient on the sphere; here ambient n>=4 ensures its nonzero-radius affine sphere is irreducible. On any such component the Laplacian term in (4), divided by g, has a double pole of nonzero coefficient, and the first-derivative terms have at most simple poles. Coincident restricted polar factors add their positive orders; no numerator cancels them. Thus no noncharacteristic section can occur.

If c is pure imaginary, rho>0 and the left-hand side of the characteristic equality is nonpositive real, while the right is strictly positive. All nonparallel g axes are therefore impossible. If c is real, rho<0, and a nonparallel axis can be characteristic only when u_i·nu=0 (otherwise the squared expression has nonzero imaginary part) and alpha_i²=-rho. Hence all nonparallel g axes in this case must be perpendicular with the same alpha_i=sqrt(-rho).

We exclude even this latter characteristic possibility. Set r0=sqrt(-rho)>0 and parametrize y=i r0 omega, omega on the real unit sphere S^M. Every perpendicular factor becomes a nonzero scalar times (1-(u_i·omega)²)^{-k_i}; parallel factors are constant on D and regular because this is an extra pole. Pick any perpendicular axis u and sum the powers k>0 of its coincident ±u factors. Near omega=u let theta be its spherical distance. Then g restricted to D is a nonzero smooth regular factor times sin(theta)^{-2k}, because all distinct remaining axes are nonsingular there. Along a real radial geodesic toward u,
    Delta g/g = 2k(2k-M+2) theta^{-2}+O(theta^{-1}),
    E_y g/g = 2k theta^{-2}+O(1),
    partial_nu g/g = O(1).
The Laplacian formula follows from f''+(M-1)cot(theta)f' for the radial singular factor; derivatives of the other smooth factors contribute at most O(theta^{-1}). The Euler coefficient follows from t eta(t)=2k cos²(theta)/sin²(theta) for the singular group. Thus (4)/g has leading theta^{-2} coefficient
    2k[(2k+2)/rho-M],
strictly negative because rho<0. Contradiction. Consequently every g axis must be parallel to nu in both cases.

## 6. Same-axis split extra pole: the next coefficient

When all axes are parallel to nu, write g=g(t)=C product_i(a_i+b_i t²)^{-k_i}; the scalar parallel-factor case also covers constant g. Let p(t)=g-tg' be the tangential curvature eigenvalue of Q_g, repeated m-1 times, and q(t)=p+(1-t²)g'' the normal-meridional eigenvalue. Equation (1) implies p(c)=0. If c is real, g(c)>0 and
    p/g = 1+2 sum_i k_i b_i t²/(a_i+b_i t²)>0,
contradiction. For imaginary c at a regular point of g, every zero of p is simple: the derivative of p/g with respect to Y=t² is
    2 sum_i k_i a_i b_i/(a_i+b_i Y)²>0
at real Y=c² away from the poles. (If g is constant there are no zeros.) Since c!=0, p'(c)!=0, and p'=-t g'' gives g''(c)!=0.

Let z=t-c and let f have pole order k>0 with nonzero leading coefficient U on D. In a local orthonormal frame with one meridional direction, dz(N)=sqrt(1-t²), and m-1 orthogonal latitude directions, the leading f curvature entries are
    Q_f(N,N)=k(k+1)(1-c²) U z^{-k-2}+O(z^{-k-1}),
    Q_f(tangent,tangent)=k c U I z^{-k-1}+O(z^{-k}),
    Q_f(N,tangent)=O(z^{-k-1}).
The highest even-f correction (m-1 f factors, one g) is cof(Q_f):Q_g. Its normal cofactor term, times q(c)=(1-c²)g''(c), and its m-1 tangent cofactor terms, times p'(c)z=-c g''(c)z, now have the same order -(m-1)(k+1). Their combined leading coefficient is
    (1-c²)g''(c) (k c U)^{m-1} [1-(m-1)(k+1)] !=0.
Terms involving f's off-diagonal entries are lower at this order, since the g tangent coefficient vanishes to first order. All lower even counts r<=m-3 have pole order at most r(k+1)+1 < (m-1)(k+1), and the pure-g term is regular. This contradicts the exact brightness identity even though its first trace obstruction vanished. The same-axis case is therefore impossible.

## 7. Conclusion and scope

Every positive quadratic polar component of f outside the poles of g has been excluded, in every dimension n>=3. All factors of the assumed denominator are prime divisors or products of two prime affine factors by the preceding classification. Cancel nonpoles and excess powers using prime divisibility in C[X]. The odd part then has a denominator supported on exactly the g factors, so the previous reciprocal-product theorem proves f linear.

The result includes arbitrary numerator of f and unrelated SPD factors, with any multiplicities. It does NOT treat arbitrary rational numerator of g, arbitrary nonquadratic extra poles, or the general smooth question. In odd ambient dimensions the first extra-pole argument works for every good extra divisor, but degenerate divisors remain. No original-solution count change.

The arithmetic companion ../sims/SchneiderExtraPole46.lean was run using Lean 4.36.0-rc2 --error=hasSorry. Eleven named declarations pass using only standard axioms (pole infinity factor, inverse eigenvalue identity, one-side inequality, same-axis coefficient, characteristic-section coefficient). The differential-geometric, complex-algebraic, and limit arguments are complete mathematical derivations above, not claimed formalized in Lean.
