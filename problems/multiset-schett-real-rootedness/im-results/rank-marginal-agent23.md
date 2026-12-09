# All-composition rank-marginal real-rootedness (Agent 23)

**Status:** new analytic companion theorem, independent review and external priority pending. The original Lin–Ma Conjecture 5.1 asks about each fixed-rank Schett slice; the theorem below is about the rank marginal, and does NOT prove that conjecture.

## Theorem

Let M be any ordered multiset of size n, and let N_{M,h} be the sum of coefficients in the Schett slice of rank h=(n+1-ee)/2. Then
\[
 R_M(z)=\sum_h N_{M,h}z^h
\]
has only real nonpositive zeros, with every strictly negative zero simple. The same holds for the reduced one-variable marginal of each of the three leaf statistics. In particular its coefficient sequence is PF-infinity and satisfies the degree-normalized Newton log-concavity inequalities. More generally the collapsed block insertion operator preserves the cone of nonzero homogeneous polynomials
\[
 P_L(x,y)=\sum_{j=0}^{\lfloor(L+1-\epsilon)/2\rfloor}a_jx^{L+1-\epsilon-2j}y^{\epsilon+2j},
 \qquad \epsilon\in\{0,1\},\quad a_j\ge0,\quad\sum_j a_jz^j\text{ real-rooted}.
\]
Furthermore, if the input rank polynomial has simple strictly negative roots, so does the output. This is a universal operator statement on the collapsed two-variable cone, not only on the reachable multiset polynomials.

## 1. Collapsing the insertion model

The three-type model in [the uniform theorem](uniform-top-slices-agent23.md) has X expanding into Y,Z, Y into X,Z, Z into X,Y. Collapse Y and Z to T; the two T positions born from X remain distinguishable. The old leaf X becomes A, old leaf T becomes T, with formal series
\[
 A=x+tT^2,\qquad T=y+tAT.
\]
Every coefficient counts the ordered distinguished-position block expansions exactly. A block of K equal labels acts by [t^K]P_L(A,T). Starting from x, successive blocks give P_n(x,y)=x^{n+1}R_M(y^2/x^2). The collapsed T exponent keeps its initial parity epsilon: an X expansion adds two T leaves and a T expansion leaves the T count unchanged. Distinguishing either of the other two types instead starts from y, so epsilon=1. The distinguished leaf count is the complementary count; reversing the reduced polynomial gives the corresponding distinguished-statistic marginal, with nonzero roots reciprocated. This also follows directly by specializing the original three-variable equations to Y=Z. Nonnegativity and nonzero output follow from the expansion model (each nonempty monomial allows at least one expansion at every step).

## 2. A new trigonometric Lagrange operator

Put d=L+1, x=cos(theta), y=i sin(theta), and f(theta)=i^{-epsilon}P_L(cos(theta),i sin(theta)). Its real-entire specialization belongs to the Laguerre–Pólya (LP) class when the rank polynomial has nonpositive roots: factor the rank polynomial into z and z+rho (rho>0), so f is a constant times powers of sin(theta), cos(theta), and factors sqrt(rho)cos(theta) +/- sin(theta), all of which are real LP functions. The LP class is closed under finite products.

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

Indeed F(theta)=cos^{L+K+1-epsilon}(theta)sin^epsilon(theta) R_out(-tan^2(theta)). If z is a nonreal or positive zero of R_out, z cannot be 1 by nonnegative coefficients. For z!=1 choose a finite complex theta with tan(theta)^2=-z: the complex tangent omits only +/-i, and cos(theta) is nonzero at such a point. This theta cannot be real. It would be a nonreal zero of F, contradiction. Therefore all zeros of R_out are nonpositive real. Starting from x or y proves the assertion of real-rootedness for all three statistic marginals.

PF-infinity follows by factoring R into z factors and linear factors with nonnegative coefficients (the associated Toeplitz matrices are totally nonnegative and their products remain so). Newton's inequalities follow from the real-rootedness. The following section strengthens the result to simple strictly negative roots.


## 4. Strict preservation and a differential interlacing lemma

The following lemma also applies to the conditional history operators (13)–(14) of the uniform theorem.

**Lemma.** Let f,g be nonzero real LP trigonometric polynomials, with fg nonconstant and all its zeros on an open real interval I simple. Let B,C be real polynomials, where B has simple real roots, its degree exceeds that of C by one, and C/B has strictly positive residues at every root of B. For c>0 and b_0,b_1>=0 define
\[
 H=B(D)(fg),\quad J=C(D)(fg),\quad
 A=B(D)(b_0 f'g+b_1fg'),\quad U=A-cJ.
\]
Then H is nonzero and has simple zeros on I. Provided U is nonzero, it has simple zeros on I and no common zero with H on I. Between consecutive zeros of H in I, U has exactly one zero. For B=1,C=0 the same conclusion about simplicity on I holds if every zero on I of a factor has its corresponding b_i strictly positive, and U is nonzero.

**Proof.** For a nonzero real LP function p, p'/p maps the open upper half-plane into the closed lower half-plane, as follows from the real-rooted polynomial approximants and their logarithmic derivatives. At any real regular point, the real derivative of a nonconstant such function is strictly negative. Indeed the first nonzero term of order k in the real Taylor expansion would have imaginary part of both signs on an upper semicircle if k>=2; hence k=1 and the coefficient is negative. The analogous upper-half-plane mapping statement has strictly positive derivative. A real trigonometric polynomial with a nonzero frequency is not a single real exponential, and its logarithmic derivative is therefore nonconstant.

Every operator D-lambda for lambda real preserves the real LP class (by the univariate Hermite–Poulain theorem and approximation). Applied to a trigonometric polynomial with a nonzero frequency it cannot annihilate it or eliminate all its nonzero frequencies, since ik-lambda is nonzero for every real frequency k!=0. At an existing simple zero the output is nonzero. At any regular point where p'-lambda p vanishes, the strict derivative of p'/p shows that the new zero is simple. Thus any nonzero real-rooted differential polynomial preserves the absence of multiple zeros on I under these hypotheses. Factor B into its real linear factors to obtain the assertion about H.

For a real root lambda_l of B put H_l=(B(D)/(D-lambda_l))(fg). It is nonzero, has simple zeros on I, and H=(D-lambda_l)H_l. Hence H_l/H=(H_l'/H_l-lambda_l)^{-1} maps the upper half-plane into the upper half-plane. At a zero of H in I, H_l cannot vanish: otherwise H_l would have a multiple zero there. Therefore H_l/H has a simple pole of strictly negative residue at every zero of H in I. Partial fractions with the positive residues of C/B give J/H as a positive combination of these functions. It also maps into the upper half-plane and has strictly negative residues at all such poles.

On the other hand, B(D)(f'g)/H maps into the closed lower half-plane. To prove this, start with the real-stable polynomial approximants of f'(z)-u f(z), with the derivative taken on the approximant of f. They are stable because the logarithmic derivative of a real-rooted polynomial cannot equal u in the upper half-plane. Multiply by a real-rooted approximant of g(w); apply the real-stable constant-coefficient symbol B(D_z+D_w), and specialize z=w. The resulting polynomials have the form A_0(z)-uH_0(z). By local uniform convergence and Hurwitz the limiting entire function is stable (not identically zero because H!=0). This gives the asserted quotient inequality. Interchanging f and g proves it for the other derivative term, and nonnegative b_i give it for A/H. At a real simple pole of a real meromorphic function mapping the upper half-plane into the closed lower half-plane the residue is nonnegative, by approaching vertically.

Thus U/H=A/H-cJ/H maps into the lower half-plane and has strictly positive residues at every zero of H in I. The latter fact excludes common zeros. At a regular zero of U/H its derivative is strictly negative unless the quotient is constant; a nonzero constant cannot vanish. Therefore every U zero on I is simple. Between consecutive H zeros the quotient decreases continuously from positive infinity to negative infinity, proving the interlacing assertion. When B=1,C=0, the quotient is b_0 f'/f+b_1g'/g. It is either constant or has strictly negative derivative at all real regular points. At any simple zero of fg in I its residue is the corresponding coefficient b_i, which is strictly positive by the stated hypothesis. This excludes common zeros and proves the claimed simplicity in this case.

For the rank operator (1), take I=(0,pi/2), g=sin^K(theta), B=C_{K-1}, C=C_{K-2}, b_0=1,b_1=0,c=d. The polynomial fg is nonconstant because g vanishes at 0 and fg is not identically zero. If K>=2 the lemma gives simplicity. If K=1, F=g f', and the same log-derivative argument gives simplicity on I because all fg zeros on I belong to f. A strictly negative rank root corresponds to precisely one point of I, with nonzero derivative of -tan^2(theta), so simplicity on I is equivalent to simplicity of all strictly negative roots. The input f=cos(theta) or sin(theta) has no zeros on I. Induction proves the strengthened all-composition theorem. It also gives strict interlacing with the auxiliary H between its consecutive interior zeros, not an assertion of interlacing of consecutive composition sizes.

### Strict conditional preservation

In (13)–(14) of the uniform theorem let I=(0,2pi), f=f_j, g=g_r=(-2)^r sin^r(theta/2). Strictly negative reduced-slice roots correspond bijectively and locally nonsingularly to roots on I via w=((1-z)/(1+z))^2, z=i sqrt(-t). The appended factor has no zeros on I. The old f and g are LP trigonometric polynomials (allowing half-integer real frequencies), and fg is nonconstant whenever r>0. If r=0, the real-rooted differential polynomial P_s^(m)(4D) preserves simplicity on I by the first part of the proof; if the input is constant the nonzero output is constant. For r>0 and s=0, the transition is a nonzero multiple of fg. For r>0,s>=2, set B(v)=P_{s-1}^{(m+2)}(4v), C(v)=P_{s-2}^{(m+2)}(4v). The positive-residue hypothesis follows from strict interlacing and positive scaling. Formula (13) gives b_0=4(1+a/s), b_1=4a/s, c=m_0+am/s>0 for feasible nonzero transitions. The lemma applies. For s=1, B=1,C=0 and b_0>0, so every interior input zero has positive residue and the quotient proof again applies. Starting at the empty composition proves that every fixed feasible birth history has simple strictly negative roots, even if roots at zero or degree drops occur. The exact weighted sum of multiple histories is not covered.


## 5. Exact replay and scope

Run python3 ../sims/schett-rank-identity-agent23.py. It independently computes the collapsed count kernel using the previously derived exact Fourier transition at the constant coefficient. It compares both sides of (1) on every reachable rank monomial, L=0..30, K=1..20, after writing the trigonometric polynomials as Laurent polynomials in exp(i theta) and clearing powers of 2. All 4,820 monomial identities and 157,050 Laurent coefficients passed. This checks the formula rather than inferring real-rootedness numerically; the proof above is analytic for all L,K.

The original fixed-rank slice conjecture remains open. Marginal stability alone does not assert joint stability, or that summing conditional histories preserves real-rootedness. It does supply strong rank coefficient constraints for attacking that sum. The previous conditional-history theorem and the prior special-case claims credited in the problem README are distinct. Related leaf/internal-variable polynomials and stability methods are studied by Zhang–Zhao ([arXiv:2610.00966](https://arxiv.org/abs/2610.00966)); no claim of external priority is made for this collapsed Schett marginal until independently checked against full texts.
