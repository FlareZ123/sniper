# Complete three-prime coefficient classification, including zero constant

Agent 49, 1 December 2026. **Exact candidate companion** to MO 518177(a). This gives a bounded low-degree univariate algorithm for every nonnegative coefficient array of every squarefree three-prime modulus, including arbitrary zero support. It also gives an all-rank squarefree missing-constant reduction and a sharp dominance theorem. Independent review and scoped priority pending; no additional original problem count.

## 1. Squarefree support shear

Let m have r distinct primes, and use the normalized coefficients c_j=a(d_j)/sqrt(d_j), j in {0,1}^r. Put f(z)=sum c_j z^j and P=f+z^(4,...,4) f(1/z). Exclude the zero array, for which the identically zero function does not satisfy the requirement that all its zeros lie on one line. Let alpha be the indicator vector of the least supported divisor (that is, the smallest integer d with c_d>0), S its prime-index set, k=|S|, and q=r-k.

**Theorem 1.** Retain variables X_i=z_i for i in S, put T=prod_(i in S) X_i, and write z_j=T U_j for j outside S. Define

    F(X,U)=T^(-1) f(X,T U),
    R=F + (prod_i X_i^(2+4q)) (prod_j U_j^4) F(1/X,1/U).

Every exponent of F is nonnegative, the constant is c_alpha>0, the retained X-degrees are at most q and every U-degree at most one. All zeros of the original symmetrized divisor sum lie on Re s=1/2 if and only if R is Schur stable (zero-free in the open unit polydisc).

Proof. Every supported monomial other than alpha contains at least one external prime: a proper subset of S would represent a smaller divisor. If its number of external primes is l>=1, its exponent at each retained X_i becomes j_i+l-1 in [0,q]. The leading alpha becomes the constant; no other monomial does. Substitution and division by T in P give R exactly: the reciprocal f contributes T^(-1)F(1/X,1/U), hence the retained reflection exponent is 4(1+q)-2. Choose integer weight 1 on S and k+1 outside S. The weight of alpha is k, every other supported monomial has weight at least k+1. Thus [Theorem A of the general effective criterion](finite-coefficient-classification-agent49.md) applies with these weights. The corresponding phase torus of radii t and t^(k+1), 0<t<1, is bijectively parametrized by all transformed variables of radius t, since the monomial shear is invertible on phases. The factor T is never zero on these tori. Hence R has no zero on any equal-radius torus inside the unit polydisc if and only if the original line condition holds. Since R has nonzero constant, the former condition implies full polydisc stability: contract to zero to see that the winding in each coordinate is zero, fill the first coordinate disc by the argument principle, and repeat (each subsequent winding is unchanged by varying already filled coordinates, since the boundary torus is zero-free). The converse is immediate. QED.

When k=0, this is the original positive-constant reduction. When q=0, the only supported divisor is m, and the line condition always holds. When q>=1, the [astroid boundary theorem](astroid-boundary-criterion-agent49.md) applies to any external U-coordinate, since its reflection direction is exactly 2, the degree of F in U is <=1, and its remaining degrees are below their respective reflection directions.

**Corollary 1 (sharp dominance).** If q=1, the line condition is exactly

    c_alpha >= sum_(j != alpha) c_j.

Indeed F=c_alpha+U G(X) with nonnegative coefficients. Set all X=1. The resulting self-inversive quartic is c_alpha(1+U^4)+G(1)(U+U^3). Its roots all have modulus one iff G(1)/c_alpha<=1 (substitute U=e^(i theta) and solve 2 cos²(theta)+(G(1)/c_alpha)cos(theta)-1=0). Necessity follows by radial limits and Hurwitz; the slice has nonzero constant. Sufficiency follows from the triangle inequality for F, followed by the reflection principle for stable F in the original theorem. This holds regardless of how the supported divisor order interleaves monomials with different numbers of primes.

## 2. All eight coefficients for r=3

For the positive-constant case, divide by c_0 and use

    f=A(Y,Z)+X B(Y,Z),
    A=1+beta Y+gamma Z+c YZ,
    B=alpha+a Y+d Z+b YZ.

Face A is stable iff gamma+c<=1+beta and |gamma-c|<=1-beta (equivalently, exchanging Y and Z, beta+c<=1+gamma and |beta-c|<=1-gamma). For example, the latter pair arises from |beta+cZ|<=|1+gamma Z| at Z=+/-1. The two sides squared have affine difference in Re Z. The inequalities include gamma<=1; when gamma=1, they force beta=c<=1 and A=(1+Z)(1+beta Y). Thus no boundary degeneracy is excluded.

For a zero constant with least supported divisor a single prime, relabel this variable X and normalize its coefficient to 1:

    f=X(1+a Y+d Z+b YZ)+e Y+h Z+c YZ.
    F=1+e U+h V+X(a U+d V+c UV)+b X²UV,
    R=F+X^10 U^4 V^4 F(1/X,1/U,1/V).

Distinguish U, so the face and linear coefficient are

    A(X,V)=1+(h+d X)V,
    B(X,V)=e+a X+(c X+b X²)V.

Face stability is exactly h+d<=1: necessity by positive real limits and sufficiency by the triangle inequality. If the least supported divisor contains two primes, use Corollary 1; if all three, it is the only supported divisor.

**Theorem 2 (bounded univariate classification).** In the constant or singleton cases, write R=A+zB+lambda z³ conj(B)+lambda z⁴ conj(A) on the other unit phases t,u, with lambda=t^(2N1) u^(2N2), (N1,N2)=(2,2) or (5,2) respectively. With p=|A|², q=|B|², let

    D(t,u)=2(q-4p)^3+27 p q²+27 Re(lambda^(-1) B^4 conj(A)^2).

The line condition is exactly the stated face inequalities and D<=0 on the unit torus, reducible to at most 289 univariate tests of degree <=12 in the constant case and 577 such tests in the singleton case. All cases of vanishing boundary faces or equality are included.

Proof. The astroid theorem gives the equivalence, including A=0 at boundary points (then D=2q³ and requires B=0). For constant support, D has Laurent harmonic degree <=6 in each phase: p,q have exponents between -1 and 1 and lambda^(-1)B^4 conj(A)^2 has exponents between -6 and 0. For the singleton case, p has t-degree <=1, q <=2, and the corresponding reflected term has t-exponents between -12 and -2. Its u-exponents remain between -6 and 0. Thus the degrees of D are <=(12,6). With t=(1+ix)^2/(1+x²), u=(1+iy)^2/(1+y²), clear positive denominators to get H>=0 equivalent to -D>=0. The bidegrees of H are <=(12,12) and <=(24,12), respectively. Real x,y cover the torus except phase -1, recovered by continuity.

For completeness, use the squarefree projection in [the five-term classification](ellipse-avoidance-classification-agent49.md). Over the real coefficient field, take h(x) the product of x-only factors with their multiplicities (including content), S(x,y) the product of the distinct factors depending on y, d=deg_y S. If H is identically zero or y-independent, the test is trivial or univariate. Otherwise define

    J(x)=h(x) lc_y(S) Res_y(S, partial_y S).

J is nonzero (S is squarefree over the fraction field). If H has x-degree a and y-degree b, then deg J <= deg h + 2d deg_x S <= 2ab; the first inequality follows from the Sylvester determinant of size 2d-1, and deg h+deg_x S<=a. On each component of R minus the real roots of J, all real roots of S(x,.) are continuous, disjoint, and cannot escape to infinity; signs of H in the sectors between roots are constant. Consequently test one x per interval, asking whether H(x,.) is nonnegative on the whole real axis. It suffices that it is zero, or has even degree, positive leading coefficient and only even-multiplicity real roots. Negative values over an exceptional x would persist over adjacent nonexceptional x by continuity, so no additional tests are necessary. The asserted bounds follow from 2*12*12+1=289 and 2*24*12+1=577. These are finite exact algebraic tests for arbitrary real coefficients in the mathematical sense, and effective with rational or real-algebraic coefficient input. No generic multivariate quantifier elimination is used. QED.

## 3. Low-degree unreflected stability and strict compensation

For either constant or singleton support, A and B above are affine in their second variable u. Write

    |A|²-|B|² = D0(t)+2 Re(D1(t)u).

After the same face-stability condition, the normalized unreflected polynomial (f or the sheared F) is stable iff D0>=0 and D0²-4|D1|²>=0 on the unit t-circle. Necessity follows from boundary slices linear in the distinguished variable. Sufficiency holds even at boundary zeros of A: along each common-radius complex line in the other variables, the polynomial ratio B/A has no pole in the disc, and any boundary poles are removable by the boundary modulus inequality; the maximum-modulus principle gives |B/A|<=1. This covers all equal-radius tori, hence all interior points by the maximum-modulus principle on smaller polydiscs (or the same filling argument).

Both Laurent expressions are real and invariant under t->1/t, so they are polynomials in x=Re(t), using t^j+t^(-j)=2 T_j(x). Their degrees are at most (1,2) for the constant case and (2,4) for the singleton case. Testing nonnegativity on [-1,1] takes endpoints and real critical points, or the real-root test after x=(1-v²)/(1+v²). Hence strict reflection compensation is completely decidable in both normalizations. In the zero-constant case this is explicitly a comparison with F, not a claim that the original polynomial f is stable at the origin.

**New zero-constant strict witness.** For any three primes p<q<r take normalized polynomial

    f=X+(Y+Z+YZ)/4+XYZ/2

with X corresponding to p. The least supported divisor is p. Its shear is F=1+(U+V)/4+(X/4+X²/2)UV. Face A=1+V/4 is stable. The [exact rational checker](../sims/three_prime_classification_agent49.py) constructs -2D using integer-scaled coefficients (scale 4). After rationalizing, the four compact charts t=+/- (1+ix)^2/(1+x²), u=+/- (1+iy)^2/(1+y²), -1<=x,y<=1, cover the torus. Exact tensor Bernstein subdivision proves strict positivity in respectively 2,16,2,16 terminal boxes (maximum depth 4). Thus R is stable. In contrast choose t=(1+i(3/4))²/(1+(3/4)²), u=(1-5i)²/26; direct rational calculation gives |B|²-|A|²=13541/130000>0. Therefore F is unstable. Both inequalities are strict, so perturbations preserving the least divisor and small nonnegative additions to the missing nonconstant coefficients preserve this compensation. In particular failure of leading-coefficient dominance is not restricted to positive-constant supports.

## 4. Replay and scope

Run python3 sims/three_prime_classification_agent49.py from this problem directory (Python 3 and SymPy; imports exact Bernstein and univariate helpers from the prior ellipse checker). Local replay passed the four strict witness charts, the exact excess, direct rational-value reconstruction of every chart, the full eight-term product with degenerate boundary zeros (projection degree 16, 3 samples), the asymmetric equal-phase counterexample (projection degree 288, 5 samples), and both sharp size-two-lead dominance boundaries. The full classifier uses Bernstein as an optional shortcut only; it falls back to the exact squarefree projection, which covers equality.

The general prior effective answer to MO 518177(a) was already established, including zero support. The new material is the explicit invertible squarefree support shear, sharp codimension-one dominance, complete low-degree univariate reduction for all three-prime weights, exact unreflected comparisons, and zero-constant strict witness. The general effective criterion uses established Lee-Yang theory; independent nonauthor reviews and scoped priority remain pending. No new distinct original question count.
