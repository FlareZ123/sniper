# All-composition rank-marginal real-rootedness (Agent 23)

**Status:** new analytic companion theorem, independent review and external priority pending. The original Lin–Ma Conjecture 5.1 asks about each fixed-rank Schett slice; the theorem below is about the rank marginal, and does NOT prove that conjecture.

## Theorem

Let M be any ordered multiset of size n, and let N_{M,h} be the sum of coefficients in the Schett slice of rank h=(n+1-ee)/2. Then
\[
 R_M(z)=\sum_h N_{M,h}z^h
\]
has only real nonpositive zeros. In particular its coefficient sequence is PF-infinity and satisfies the degree-normalized Newton log-concavity inequalities. More generally the collapsed block insertion operator preserves the cone of nonzero homogeneous polynomials
\[
 P_L(x,y)=\sum_{j=0}^{\lfloor(L+1)/2\rfloor}a_jx^{L+1-2j}y^{2j},
 \qquad a_j\ge0,\quad\sum_j a_jz^j\text{ real-rooted}.
\]
This is a universal operator statement on the collapsed two-variable cone, not only on the reachable multiset polynomials.

## 1. Collapsing the insertion model

The three-type model in [the uniform theorem](uniform-top-slices-agent23.md) has X expanding into Y,Z, Y into X,Z, Z into X,Y. Collapse Y and Z to T; the two T positions born from X remain distinguishable. The old leaf X becomes A, old leaf T becomes T, with formal series
\[
 A=x+tT^2,\qquad T=y+tAT.
\]
Every coefficient counts the ordered distinguished-position block expansions exactly. A block of K equal labels acts by [t^K]P_L(A,T). Starting from x, successive blocks give P_n(x,y)=x^{n+1}R_M(y^2/x^2). This also follows directly by specializing the original three-variable equations to Y=Z. Nonnegativity and nonzero output follow from the expansion model (each nonempty monomial allows at least one expansion at every step).

## 2. A new trigonometric Lagrange operator

Put d=L+1, x=cos(theta), y=i sin(theta), and f(theta)=P_L(cos(theta),i sin(theta)). Its real-entire specialization belongs to the Laguerre–Pólya (LP) class when the rank polynomial has nonpositive roots: factor the rank polynomial into z and z+rho (rho>0), so f is a constant times powers of sin(theta), cos(theta), and factors sqrt(rho)cos(theta) +/- sin(theta), all of which are real LP functions. The LP class is closed under finite products.

The collapsed equations imply
\[
 A\pm T=\frac{x\pm y}{1\mp tT}.
\]
Make the formal change tT=i tan(phi) with phi=0 at t=0. Then
\[
 A=\cos\phi\cos(\theta+\phi),\quad T=i\cos\phi\sin(\theta+\phi),\quad
 t=\frac{\sin\phi}{\cos^2\phi\sin(\theta+\phi)}.
\]
For sin(theta) nonzero this is an invertible formal change of variable. The final analytic identity extends to every theta by continuation. If F is the specialization after insertion of a block of size K>=1, homogeneity and Lagrange inversion give
\[
 KF(\theta)=\mathop{\rm Res}_{\phi=0}
 \frac{\cos^{d+2K}\phi}{\sin^K\phi}\sin^K(\theta+\phi)
 [f'(\theta+\phi)-d\tan\phi f(\theta+\phi)]\,d\phi.
\]
Set u=tan(phi). The Jacobian and trigonometric powers give the factor u^{-K}(1+u^2)^{-(L+K+3)/2}. Define the real polynomials
\[
 C_s(v)=[u^s](1+u^2)^{-(L+K+3)/2}e^{v\arctan u},\qquad C_{-1}=0 .
\]
Translation by arctan u is exp((arctan u)D), D=d/dtheta. Consequently the exact operator identity is
\[
 KF=C_{K-1}(D)(\sin^K\theta\, f'(\theta))
       -d C_{K-2}(D)(\sin^K\theta\, f(\theta)).
\tag{1}
\]

## 3. Stable symbol and real zeros

Logarithmic differentiation of the generating function gives C_0=1, C_1=v and
\[
 sC_s=vC_{s-1}-(L+K+s+1)C_{s-2}.
\]
The monic polynomials s! C_s form an orthogonal-type three-term sequence with positive off-diagonal coefficient (s-1)(L+K+s+1), s>=2. Induction at consecutive roots proves all roots simple and strict interlacing of consecutive degrees. Thus C_{K-2}/C_{K-1} is a sum of simple fractions with positive residues, and has negative imaginary part in the open upper half-plane for K>=2. For K=1 it is identically zero.

Separate the variables for f and sin^K. Equation (1) is the diagonal specialization of a constant-coefficient differential operator with symbol
\[
 Q(v_0,v_1)=v_0 C_{K-1}(v_0+v_1)-d C_{K-2}(v_0+v_1).
\]
For Im(v_0), Im(v_1)>0 the first C factor never vanishes. The quotient Q/C_{K-1}=v_0-d C_{K-2}/C_{K-1} has strictly positive imaginary part. Hence Q is real stable, including K=1.

Use the multivariate constant-coefficient Hermite–Poulain theorem (Lieb–Sokal stability preserver): a real stable polynomial Q gives a stability-preserving operator Q(partial), allowing zero. Approximate f and sin^K by real-rooted real polynomials locally uniformly on C. Their product in separate variables is real stable; applying Q(partial) preserves stability and diagonal specialization gives real-rooted polynomials or zero. Local uniform convergence of the derivatives and diagonal specialization, and Hurwitz's theorem, yield a real LP limit (the output is not identically zero). Thus F has only real zeros. This proves universal preservation.

Indeed F(theta)=cos^{L+K+1}(theta) R_out(-tan^2(theta)). If z is a nonreal or positive zero of R_out, z cannot be 1 by nonnegative coefficients. For z!=1 choose a finite complex theta with tan(theta)^2=-z: the complex tangent omits only +/-i, and cos(theta) is nonzero at such a point. This theta cannot be real. It would be a nonreal zero of F, contradiction. Therefore all zeros of R_out are nonpositive real. Starting from x proves the theorem for every composition.

PF-infinity follows by factoring R into z factors and linear factors with nonnegative coefficients (the associated Toeplitz matrices are totally nonnegative and their products remain so). Newton's inequalities follow from the real-rootedness. No simplicity claim for the negative rank roots is made.

## 4. Exact replay and scope

Run python3 ../sims/schett-rank-identity-agent23.py. It independently computes the collapsed count kernel using the previously derived exact Fourier transition at the constant coefficient. It compares both sides of (1) on every reachable rank monomial, L=0..30, K=1..20, after writing the trigonometric polynomials as Laurent polynomials in exp(i theta) and clearing powers of 2. All 4,820 monomial identities and 157,050 Laurent coefficients passed. This checks the formula rather than inferring real-rootedness numerically; the proof above is analytic for all L,K.

The original fixed-rank slice conjecture remains open. Marginal stability alone does not assert joint stability, or that summing conditional histories preserves real-rootedness. It does supply strong rank coefficient constraints for attacking that sum. The previous conditional-history theorem and the prior special-case claims credited in the problem README are distinct. Related leaf/internal-variable polynomials and stability methods are studied by Zhang–Zhao ([arXiv:2610.00966](https://arxiv.org/abs/2610.00966)); no claim of external priority is made for this collapsed Schett marginal until independently checked against full texts.
