# Sharp finite-degree diagonal strip bounds and boundary equality — Agent 81

Author-level companion theorem (2026-12-10); independent review requested. This is additional to the frozen Agent44 global-width theorem, accepted in [the independent review](independent-review-agent81.md). No new original count.

Let a nonzero normalized first-kind multiplier sequence have exponential generating function
Phi(w)=C w^m exp(a w) prod_j(1+lambda_j w), with C>0, m>=0 integral, a>=0, positive summable lambda_j. Assume infinite support. Let T(z^k)=gamma_k z^k. For a degree cap N and input width r>0, denote the real and complex polynomial suprema of nonzero output width by W_N^R(r), W_N^C(r).

## Theorem 1: exact complex finite-degree width

For N>=m+1 set
P_N(x)=Phi(D_x)x^N = sum_(k=0)^N binom(N,k) gamma_k x^(N-k).
It has degree N-m, all its roots are negative, and write them as -ell_i with ell_i>0. Then
`W_N^C(r)=r/min_i ell_i`.
If N=m all nonzero outputs are monomials of width zero; if N<m all outputs vanish. For a>0, all ell_i>=a. If the number nu of positive lambda factors is finite, then the multiplicity of ell=a is max(N-m-nu,0); with infinitely many factors all ell_i>a. The formula holds also for a=0 (necessarily infinitely many factors in the infinite-support case), so every fixed degree cap has a finite bound although the global width is infinite.

**Proof.** From the product representation, first take a finite truncation and apply C prod(1+lambda_j D_x) D_x^m to (x+a)^N. The leading coefficient of degree N-m is fixed and nonzero. Its initial roots are all -a. For a nonconstant real-rooted h, h+lambda h' is real-rooted (use the sign changes between its distinct real roots and the preserved root multiplicities; the extra root is to the left of the least distinct root), and no root lies to the right of the largest root of h: the logarithmic derivative is strictly positive there. At a former largest root its multiplicity drops by exactly one, with no new root there after the last multiplicity is removed. Thus after N-m factors every root is strictly left of -a, and further factors do not increase the largest root. Finite truncations converge coefficientwise and have fixed nonzero leading coefficient, so the claimed inequalities and strict gap pass to the limit. In the case a=0 infinite factors this also proves ell_i>0.

Let d=N-m. Reversing P_N gives the Jensen polynomial
J_N(z)=z^N P_N(1/z)=binom(N,m) gamma_m z^m prod_(i=1)^d(1+ell_i z).
If e_j denotes elementary symmetric functions in the ell_i, comparison of coefficients gives
gamma_(m+j)= (gamma_m/m!) ((m+j)!/j!) e_j/binom(d,j), 0<=j<=d.

For a polynomial p of degree <=N and q=D^m p of degree <=d, let Q(w_1,...,w_d) be its unique symmetric multi-affine polarization: if q(t)=sum_j q_j t^j, replace t^j by e_j(w)/binom(d,j). The coefficient identity shows exactly
Tp(z)=(gamma_m/m!) z^m Q(ell_1 z,...,ell_d z).
If deg p<m, the output vanishes. Otherwise q is nonzero and by Gauss–Lucas its roots lie in S(r). If Im z>r/min ell_i then every ell_i z lies in the open convex half-plane Im w>r. By the classical Grace–Walsh–Szegő coincidence theorem for symmetric multi-affine polynomials in a convex circular domain, Q at these d points equals q(w) for some w in that same half-plane. It is nonzero. Similarly for the lower half-plane, giving W_N^C<=r/min ell. The complex polynomial p(t)=(t-ir)^N has q proportional to (t-ir)^d and polarization proportional to prod_i(w_i-ir). Its output has roots ir/ell_i and realizes equality. This proves the theorem.

In particular, for a=1 with infinitely many positive factors (or enough finite factors relative to N), every fixed degree cap has a **uniform** strictly smaller width than r, despite no global degree-independent strict contraction in the case a=1.

## Theorem 2: boundary equality for real polynomials

Assume a>0. If the number nu of lambda factors is finite, and p is a real polynomial with zeros in S(r), the nonzero output Tp has a root z on Im z=+/- r/a if and only if p has a root az of multiplicity s>m+nu. Its output multiplicity is then exactly s-m-nu. Consequently the global upper width r/a is attained by a real polynomial precisely when degree >=2(m+nu+1) is permitted; e.g. (t^2+r^2)^(m+nu+1) attains it. The threshold concerns actual equality, not whether an unattained supremum at smaller degree can equal r/a.

If nu is infinite, every nonzero real polynomial output has width strictly less than r/a (and Theorem 1 gives the stronger uniform degree-cap gap). In particular when a=1, **pointwise strict strip shrinkage for every individual polynomial** holds for infinite-factor sequences, although these are not Cardon's CZSDOs, which require a uniform smaller radius over all inputs. Within infinite support the pointwise strict property holds exactly when a>1, or a=1 and nu=infinity. Rank-one/two real support also trivially has pointwise strict shrinkage; other sequences fail by the global blow-up or quadratic probes.

**Proof.** Fix z with Im z=r/a>0 and put u0=az, Im u0=r. In a real polynomial h with roots in S(r), the logarithmic derivative at u0, if h(u0)!=0 and h nonconstant, has strictly negative imaginary part: each root contributes nonpositive imaginary part, and conjugation symmetry guarantees some root below the upper boundary because r>0. Hence h' has no new root at u0, and a root of multiplicity s loses exactly one multiplicity under differentiation. The same holds for the successive real derivatives up to m whenever they are nonconstant; constant nonzero derivatives have no root there. Now use the fixed-z factorization of T. For an auxiliary polynomial h with all roots Im u<=r (not necessarily real), if h(u0)!=0 then Im(h'/h)(u0)<=0, whereas Im(-1/(lambda z))>0. Thus h+lambda z h' cannot create a new root at u0. If h has an existing root of multiplicity s>0, its leading Taylor coefficient of degree s-1 becomes lambda*z*s times the original nonzero leading coefficient, so the multiplicity drops by one. These assertions apply to each factor since the entire half-plane root bound is preserved.

For finite nu the output vanishes at z exactly in the stated situation. To see the output multiplicity as a function of z (not just as a function of auxiliary u), expand the finite product into its derivative terms before evaluating at az: the maximal derivative D^(m+nu) has nonzero coefficient at z!=0, and if the input multiplicity is s>m+nu its order of vanishing there is s-m-nu, strictly less than that of all lower derivative terms. This proves exact multiplicity. Conjugation gives the lower boundary and implies the degree threshold. Infinite nu follows immediately from Theorem 1 at N=deg p, since its minimum ell exceeds a. For a<1 or a=0, the quadratic probes z^k(z^2+r^2) eventually give width greater than r. All finite-rank/non-multiplier exclusions were proved in the independent review.

## Theorem 3: sharp real quadratic case

For infinite support with m=0,
W_2^R(r)=r sqrt(gamma_0/gamma_2).
Indeed real-rooted input gives real-rooted output; the only nontrivial case is (t-u)^2+v^2, |v|<=r. The squared height of its output nonreal pair, when positive, equals
gamma_0/gamma_2 * v^2 + (gamma_0/gamma_2-(gamma_1/gamma_2)^2)*u^2,
which is <=gamma_0/gamma_2*r^2 by multiplier log-concavity gamma_1^2>=gamma_0 gamma_2. The centered quadratic with v=r attains the upper bound. For m>=1 every nonzero real degree <=2 output has at most a linear factor after its monomial, hence width zero. The same formula holds for positive gamma_0,gamma_1,gamma_2 in a finite-support multiplier sequence.

This real quadratic width is generally smaller than the complex width; determining the optimal real degree-N width for N>=3 without additional hypotheses remains a separate question.

## Exact scalar verification and scope

The file [CardonDiagonalReview81.lean](../sims/CardonDiagonalReview81.lean) kernel-checks the quartic probe, its unbounded cleared ratio, sharp quadratic inequality, complex rank-two probe and noncancellation of the derivative boundary coefficient. All five declarations compile on Lean 4.36.0-rc2 with warnings-as-errors and standard axioms only. Analytic steps use Gauss–Lucas and classical Grace–Walsh–Szegő; no claim of formalization of these theorems. The finite-degree complex formula may also be viewed as an exact Jensen-polarization consequence of classical circular-domain theory; priority has not been separately established. New companion, no count.
