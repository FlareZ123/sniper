# Binary orthogonal multiplicity: an exact residue criterion, sharp order, and a largest-factor asymptotic

**Status.** Author-level proofs; independent review and broad priority assessment pending. This settles the order of magnitude of Blackburn's 1998 asymptotic-count problem and refutes the unqualified criterion (4) of Giraudin (2026), replacing it with an all-degree theorem. It does **not** establish the full asymptotic equivalent or Conjecture 4 of Giraudin. The proof uses the classical function-field Riemann hypothesis. No complete verified-solution count is claimed.

## 1. Statements

Write A=F_2[t], c=t(t+1). For a binary word w of length n, let H_w be the n-by-n symmetric tridiagonal matrix over F_2 with adjacent entries 1 and diagonal w. Its monic characteristic polynomial K(w) is the binary continuant. Let m(f) be the number of w with K(w)=f, and B_n the number of degree-n monic f with m(f)>0. By the Euclidean algorithm this is exactly Blackburn's orthogonal multiplicity: for a word the continuant of its suffix of length n-1 divided by K(w) has successive linear partial quotients t+w_i, and conversely these quotients recover the word. The classical formula m(f) in {0,2^omega_0(f)}, with omega_0 the number of distinct nonlinear prime divisors, is due to Blackburn (1998, Prop. 2).

Let psi_P(f) be the trace to F_2 of the residue at the finite prime P of the differential dt/(c f). At the two linear primes no trace is needed. The residue at infinity vanishes for n>=1.

**Theorem A (exact corrected criterion).** For every monic f of positive degree,

    m(f)>0 iff psi_t(f)=psi_{t+1}(f)=1
                 and psi_P(f)=0 for every nonlinear prime P dividing f.

In this case m(f)=2^omega_0(f). In particular all nonlinear prime powers have multiplicity 2. If at least one of the two linear primes does not divide f, its residue equals 1, and the condition at the other linear prime is redundant by residue reciprocity. If both divide f, the extra gate matters: f=t(t+1) has zero residue at both linear primes, no nonlinear factors, and m(f)=0. Thus the literal equivalence (4) of Giraudin, arXiv:2610.02352v1, is false without an additional linear-place condition. This is a counterexample to that displayed conjectural equivalence, not to the conjectured asymptotic.

**Theorem B (order of growth).** There are absolute constants 0<C_1<C_2<infinity such that

    C_1 2^n/sqrt(n) <= B_n <= C_2 2^n/sqrt(n)

for all n>=1. In particular Blackburn's proportion tends to 0 at the conjectured power n^(-1/2), without any statistical independence premise.

**Theorem C (exact largest-factor stratum).** Let B_n^> count realizable f having an irreducible factor of degree >n/2. Define

    J = product over nonlinear primes P of (1+1/(2|P|)) (1-1/|P|)^(1/2),
    L = 9 J / (4 sqrt(pi)),
    |P|=2^deg(P).

Then

    B_n^> ~ L artanh(1/sqrt(2)) 2^n/sqrt(n).

More generally, for 0<a<1/2, the count for a prime of degree >=(1-a)n is asymptotic to L artanh(sqrt(a)) 2^n/sqrt(n). Consequently

    liminf sqrt(n) B_n / 2^n >= L log(1+sqrt(2)) = 0.881373587... L.

Here L is exactly the total leading constant conjectured by Giraudin. Thus the majority of that conjectured asymptotic is now rigorously accounted for by a disjoint, explicitly specified factorization stratum. The remaining no-majority-prime stratum is not negligible by the conjectured model; it is the main unresolved obstruction.

**Theorem D (integer-spectral consequences).** For the integer binary Jacobi problem MO 514920 let A_n be the number of distinct characteristic polynomials over Z (adjacent entries 1). Then A_n>=B_n, so A_n >> 2^n/sqrt(n) and lim A_n^(1/n)=2. Every integer-spectral equivalence class has at most 2^((1+o(1)) n/log_2 n) members, uniformly. There is a deterministic algorithm, given a monic integer polynomial of degree n, enumerating all binary Jacobi words having that characteristic polynomial in time 2^((1+o(1))n/log_2 n) poly(n, input bit length). No factorization or guessed search cutoff is required. If the polynomial is irreducible modulo 2 of degree n>=2, any two such words differ only by reversal. This neither proves the sharp conjecture for A_n nor classifies all integer-spectral coincidences.

## 2. A self-contained linear-algebra reduction

Put R=A/(f); write tau:R->F_2 for the coefficient of t^(n-1) in the unique reduced representative. Define the F_2-linear operator

    D(h)=h+c h^2.

We establish a bijection between words with continuant f and linear functionals ell:R->F_2 satisfying

    ell(1)=1, ell(D(h))=tau(h) for every h in R.                 (1)

This is an endpoint-moment formulation of the classical orthogonal-multiplicity problem.

For a word with matrix H and f=det(tI-H), set ell(h)=e_1^T h(H)e_1. Let d be the diagonal column, u the all-ones vector, and v=h(H)e_1. Over F_2 the cross terms in a quadratic form cancel, so v^T H v=d^T v and (Hv)^T Hv=u^T Hv. Since H u=d+e_1+e_n (also for n=1, with endpoints coinciding),

    ell(h+c h^2) = (e_1+d+Hu)^T v = e_n^T h(H)e_1.

The latter is tau(h): powers t^j with j<n-1 have zero endpoint entry by distance, and H^(n-1) has endpoint entry 1 because the direct path is unique. Also ell(1)=1.

Conversely suppose (1). Give R the symmetric bilinear form B(g,h)=ell(gh). We construct a monic orthonormal degree-ordered basis p_0,...,p_(n-1), with p_0=1 and p_(-1)=0. Assume this construction through p_j where j<n-1. Multiplication by t is self-adjoint. Its projection on p_0,...,p_j is a_j p_j+p_(j-1), where a_j=B(t p_j,p_j) and the p_(j-1) coefficient is 1 by monicity; for i<j-1 it is zero by degree and orthogonality. Set p_(j+1)=t p_j+a_j p_j+p_(j-1). This has degree j+1 and is orthogonal to earlier basis vectors. Since tau(p_j)=0 and ell(p_j)=delta_(j,0), (1) gives

    0 = ell(p_j)+B(t p_j,p_j)+B(t p_j,t p_j)
      = delta_(j,0)+a_j + B(p_(j+1),p_(j+1))+a_j^2+delta_(j>=1).

As a_j^2=a_j, the new norm is 1. Induction completes the basis. In it multiplication by t is symmetric tridiagonal with all adjacent entries 1, including the final column by self-adjointness, and diagonal a_j in F_2. Its characteristic polynomial is f (the companion representation of multiplication on R). Its endpoint moment functional is the original ell because B(p_0,h(t)p_0)=ell(h). Both constructions are inverse. This also establishes a direct polynomial-time reconstruction from any solution of the linear system (1).

### CRT kernel and the extra gate

Use the decomposition into local algebras R_Q=A/(Q), with Q=P^e ranging over exact prime powers dividing f. Let e_Q in R be the CRT idempotent for that summand. In a linear-prime summand, 1+c h is a unit, so D(h)=0 forces h=0. In a nonlinear summand multiply by the unit c: the equation becomes (ch)^2+ch=0. A local ring has only idempotents 0,1. Thus the F_2-kernel of D has basis

    k_Q=e_Q c^(-1)   (P nonlinear).

Also 1 belongs to im D. Choose h_0 locally equal to (t+1)^(-1) at the t-primary summand and t^(-1) everywhere else. These are valid units and D(h_0)=1, since t^(-1)+c t^(-2)=1, and similarly for t+1. Hence (1) is consistent iff tau(k_Q)=0 for all nonlinear Q and tau(h_0)=1. In that case the functional on im D induced by tau extends in exactly 2^dim ker D ways, and the prescribed value on 1 already holds. This proves the claimed multiplicity without importing any unproved residue-independence assertion.

To identify these quantities with residues, use the elementary partial-fraction identity: for a monic q and a reduced a, the coefficient of t^-1 in the expansion of a/q at infinity equals tau_q(a). It is also the sum of the finite traced residues of (a/q)dt, because the sign is irrelevant over F_2. For Q=P^e, write f=Q g. Then

    k_Q = g [(c g)^(-1) mod Q],
    tau_f(k_Q)=tau_Q((c g)^(-1) mod Q)=psi_P(f).               (2)

The last equality follows because replacing (c g)^(-1) by its representative modulo Q leaves the principal part at P unchanged; the rational function a/Q has no other finite poles. This works also for repeated factors.

Write f=t^a h, h(0)=1, and W=((t+1)h)^(-1) as a formal Taylor series at 0. Then psi_t(f)=[t^a]W. If a=0, h_0=t^-1 globally, tau_f(h_0)=1=psi_t(f). If a>0, the contribution to tau_f(h_0) from the place 0 is the coefficient [t^(a-1)]W, by h_0=(t+1)^(-1) there. At every other place dividing f the principal part of h_0/f is that of 1/(t f). The latter differential has no residue at infinity, so the sum over those other places is its residue at 0, namely [t^a](t+1)W. Adding gives exactly [t^a]W. Thus tau_f(h_0)=psi_t(f). Finally the total residue identity for dt/(c f) gives psi_t(f)+psi_(t+1)(f)+sum_nonlin psi_P(f)=0. This proves Theorem A, including necessity and sufficiency of the two linear gates (one redundant after all nonlinear conditions).

For the explicit counterexample t(t+1), the four length-two words have polynomials t^2+1, t^2+t+1 (twice), and t^2. The missing polynomial t^2+t has no nonlinear prime, but [t^1]((t+1)^2)^(-1)=0. The residue condition (4) is vacuous on this polynomial and hence cannot be an equivalence as printed. Our finite exhaustive checker also exhibits 753 residue-only false positives through degree 13. The count 753 concerns this exact interpretation, not a claim about what the author's ancillary code checked.

## 3. Exact densities at all primes

Fix a monic F of degree m, and let G be a variable monic polynomial coprime to F and to c. We shall later require G irreducible of degree >m. For each nonlinear P^e||F, put Q=P^e and g=F/Q. The vanishing condition (2) for f=FG is

    tau_Q((c g G)^(-1) mod Q)=0.

As G ranges over units modulo Q, inversion and multiplication by (c g)^(-1) permute the units. Let q=2^deg P. For e=1 the fraction of admissible residues is r_{P,1}=(q-2)/(2(q-1)). For e>=2 the fraction is exactly 1/2: in the ring A/Q, adding P^(e-1)s with s in A/P varies over the fibre of reduction modulo P^(e-1), preserves the unit condition, and the leading coefficient functional on the added subspace is the nonzero top coefficient of s. Thus half the fibre has tau_Q=0. These densities agree with Giraudin's Theorem 3 and are not novel in isolation.

At t^a||F, a>=1, the additional condition is

    [t^a] (((t+1)(F/t^a)G)^(-1)) = 1.

It depends on G modulo t^(a+1). Among its units the top bit is freely adjustable (multiply by 1+t^a), which switches this coefficient and preserves all lower coefficients. Thus the allowed fraction is exactly 1/2. The same holds at t+1. If a linear prime is absent its residue is automatically 1 for G prime of degree >1. For fixed F take modulus M(F)=F times each of its distinct linear prime factors once more. Invertible residue classes modulo M(F) are uniformly and independently parametrized by the CRT local unit groups. If F=1, use the trivial group. Hence the fraction satisfying every condition at the prime factors of F and both linear places is exactly

    r(F)=2^(-number of distinct linear factors of F)
         product_{P^e||F nonlinear} r_{P,e}.                    (3)

If G is irreducible of degree >max(m,1), no additional condition is needed at G, because its residue is forced zero by total reciprocity. In this case these local conditions on G are precisely equivalent to m(FG)>0. The point is that this independence is exact for fixed F when ranging over the finite group, not a conjectured independence over all f of degree n.

## 4. Lower bound and majority-prime asymptotic via Fourier analysis

Fix 0<a<1/2. For 0<=m<=a n, set N=n-m. Every monic f=FG with F degree m and G irreducible degree N has this unique decomposition. All G are coprime to M(F), and for n sufficiently large have degree >1. Let C_F be the subset of the unit group U_F=(A/M(F))^* satisfying (3). Its cardinality is r(F) phi(M(F)). For the trivial modulus the following argument uses only the prime polynomial theorem.

We use the classical Weil bound for nonprincipal Dirichlet characters chi modulo a polynomial M of degree d:

    |sum_{G monic irreducible, deg G=N} chi(G)|
       <= O((d+1)2^(N/2)/N).                                  (4)

Indeed the logarithmic derivative of its polynomial L-function has coefficients bounded by (d-1)2^(N/2), since all reciprocal roots have modulus at most sqrt(2), by the function-field RH (including trivial roots and imprimitive Euler factors). Subtract prime powers of exponent >=2, which contribute O(2^(N/2)) by the elementary prime polynomial bound. The principal character gives I_N=2^N/N+O(2^(N/2)/N), the count of monic irreducibles, because deg M<N for all sufficiently large n in this range. See the references below; this is the only deeper external input.

For the normalized Fourier expansion on U_F, Parseval and Cauchy-Schwarz give sum_chi |hat(1_{C_F})(chi)| <= sqrt(|C_F|). Hence

    # {G prime deg N: m(FG)>0}
      = r(F) 2^N/N + O((m+3) 2^(N/2)/N sqrt(|C_F|)).           (5)

The error relative to the main term is at most O((m+3) 2^((m+2-N)/2) r(F)^(-1/2)), since |U_F|<=2^(m+2). All factors of r(F) are >=1/3, and the number of distinct factors of any degree-m polynomial is o(n), uniformly for m<=n. For example, split them at degree floor((log_2 n)/2): there are O(sqrt(n)) small primes and O(n/log n) others. Thus r(F)^(-1/2)<=2^o(n), and (5) has relative error exponentially small uniformly in all m<=a n and all F, including repeated factors and linear factors. This extends the direct progression bound (which without Fourier averaging only gives m<n/3) all the way to any fixed a<1/2.

Let S_m=sum_{F monic deg m} r(F). By (3), its generating function is

    S(z)= ((1-z/2)/(1-z))^2
          product_{P nonlinear} (1+r_{P,1} z^d + z^(2d)/(2(1-z^d))),
          d=deg P.

The polynomial-ring zeta identity product_P (1-z^deg P)^(-1)=(1-2z)^(-1) gives

    S(z)=(1-2z)^(-1/2) E(z),

where E is analytic in a disk of radius strictly greater than 1/2. To see the absolute locally uniform convergence there, multiply every prime factor by (1-z^d)^(1/2), taking the Taylor branch at 0; the linear coefficient for nonlinear primes is O(2^-d) and the remaining local error is O(|z|^(2d)). There are at most 2^d/d primes of degree d, so the log product (or product of 1+small terms) converges locally uniformly for |z|<1/sqrt(2). The two linear factors are analytic there as well. At z=1/2, the nonlinear local factor before multiplication is exactly 1+1/(2|P|), and each linear local factor is 3/2. Therefore

    E(1/2)=(9/8) J >0,
    S_m ~ E(1/2) 2^m/(sqrt(pi m)).                             (6)

This last coefficient asymptotic follows, for instance, by convolution of the analytic Taylor series of E with the central-binomial coefficients of (1-2z)^(-1/2); exponential decay of E's coefficients after normalization makes the tail negligible. It needs no additional number-theoretic independence.

Summing (5) for m<=a n and using (6) gives, after division by 2^n/sqrt(n),

    (E(1/2)/sqrt(pi)) integral_0^a t^(-1/2)/(1-t) dt
       = L artanh(sqrt(a)).                                   (7)

The Riemann-sum limit at 0 is justified by S_m/2^m=O((m+1)^(-1/2)): the contribution of m<=epsilon n is O(sqrt(epsilon)) after normalization. The integral evaluates by t=u^2. Formula (7) proves the stated fixed-fraction stratum and the liminf after letting a tend to 1/2. To include the entire majority-prime stratum, we need a uniform upper bound for the thin m-window next to n/2. The following sieve provides it.

## 5. Upper bound sieve (also uniform for a fixed large cofactor)

For a nonlinear prime P of degree d, declare the event E_P bad if P exactly divides f and psi_P(f)=1. It is determined by f mod P^2: the residue is P u, where u is a unit modulo P and tau_P((cu)^(-1))=1. Exactly 2^(d-1) residues mod P^2 are bad. Thus for uniform degree-n monic f the probability is beta_P=1/(2|P|) whenever 2d<=n. For a squarefree D of nonlinear primes let E_D be the intersection, E_1 certain, and beta_D=product beta_P. CRT gives Pr(E_D)=beta_D whenever 2 deg D<=n. By Theorem A a realizable f avoids all E_P.

Here is the complete Selberg quadratic argument. Put R=floor(n/4), choose real weights lambda_D supported on squarefree nonlinear D of degree <=R with lambda_1=1. The indicator of avoiding all bad events is at most (sum_D lambda_D 1_{E_D})^2, which has expectation

    Q(lambda)=sum_{D,E} lambda_D lambda_E beta_lcm(D,E),

because 2 deg lcm(D,E)<=4R<=n. Put h(K)=product_{P|K} (1-beta_P)/beta_P, h(1)=1, and y_K=sum_{D:K|D} lambda_D beta_D over the support. Since 1/beta_gcd(D,E)=sum_{K|gcd(D,E)} h(K),

    Q(lambda)=sum_K h(K) y_K^2,    lambda_1=sum_K mu(K)y_K.

The transformation is invertible by finite Möbius inversion (the support is closed under divisors). Taking y_K=mu(K)/(h(K) G_R), with

    G_R=sum_{squarefree nonlinear K, deg K<=R} 1/h(K),

satisfies lambda_1=1 and makes Q=1/G_R (also the minimum by Cauchy-Schwarz). Therefore B_n/2^n <=1/G_R.

The generating function of the exact-degree summands of G_R is

    product_{P nonlinear} (1+z^d/(2|P|-1))
       = (1-z)^(-1/2) E_s(z),

where E_s is analytic in a disk of radius >1 and E_s(1)>0: multiply each local factor by (1-(z/2)^d)^(1/2) and use the same second-order convergence argument as in section 4, with radius sqrt(2); the two omitted linear factors contribute (1-z/2). Thus G_R ~ (2 E_s(1)/sqrt(pi)) sqrt(R). In particular

    limsup sqrt(n) B_n/2^n <= sqrt(pi)/E_s(1),
    E_s(1)=(1/2) product_{P nonlinear}
                (1+1/(2|P|-1))(1-1/|P|)^(1/2).

This proves the upper part of Theorem B. All constants are positive; for finitely many small n adjust them since all irreducible polynomials are realized (also n=1).

The same sieve is uniform if f=F G, where G is a fixed monic irreducible of degree >m=deg F and F varies uniformly over monic degree m. For each nonlinear P of degree <=floor(m/4), G is a unit modulo P^2, so multiplication by G permutes residue classes. The probability of each E_D is unchanged (for 2 deg D<=m) and the identical argument gives

    # {F monic deg m: m(FG)>0} <= C 2^m/sqrt(m+1),              (8)

with an absolute constant independent of G. In the remaining majority window (1/2-epsilon)n<m<n/2, the number of G at each m is <=2^(n-m)/(n-m), and (8) bounds the total at that m by O(2^n/n^(3/2)). Summing over at most epsilon n+1 values gives O(epsilon 2^n/sqrt(n)). Combining (7) with this uniform estimate and letting epsilon->0 proves the full Theorem C, not merely a one-sided estimate. Notice that (8) imposes only necessary bad-prime constraints and so remains valid for any G coprime to all sieve primes, not just an irreducible.

## 6. Integer spectral consequences and algorithm

Reduction of an integer binary Jacobi characteristic polynomial modulo 2 gives the F_2 continuant. Thus reduction maps the set of A_n distinct integer spectra onto the B_n distinct binary-polynomial spectra; A_n>=B_n. The upper bound A_n<=2^n and Theorem B prove the claimed exponential rate. For any one integer polynomial, its inverse words are among those of its reduction modulo 2, at most 2^omega_0 by Theorem A. Split primes at degree d_0=floor(log_2 n-2 log_2 log_2 n) for large n. There are O(2^d_0)=O(n/(log n)^2) small primes and at most n/(d_0+1) larger distinct factors. Hence omega_0 <= (1+o(1))n/log_2 n uniformly. This exponent bound is attained in order for the number of distinct factors of general monic polynomials, but we make no such claim for realizable integer-spectral fibres.

Given a monic integer polynomial, solve (1) over F_2 by Gaussian elimination in n unknown moment values ell(t^j). If inconsistent there is no word. Otherwise enumerate its affine solution space (dimension omega_0), reconstruct each word by the degree-ordered basis recurrence of section 2, and use the integer tridiagonal determinant recurrence to compare its exact spectrum. Coefficients of these determinants have polynomial bit length in n (e.g. eigenvalues are in [-2,3], or use the determinant recurrence and a coefficient-l1 bound). This proves the stated deterministic complexity. When the reduction is irreducible of degree >=2, there are exactly two words; reversal preserves the continuant. A palindromic word would yield a reducible F_2 characteristic polynomial: for even length the determinant is the square of a half-word continuant minus the square of its shortened continuant, hence a square in characteristic 2; for odd length it is the center diagonal linear factor times the square of the half-word continuant, because the two central-edge matchings cancel in characteristic 2. (The matching expansion of a tridiagonal determinant proves both identities.) Thus the two words are reversals and the integer fibre is unique up to reversal.

## 7. Exact finite check, source, and remaining work

The adjacent diagnostic `check_orthogonal.py` uses exact GF(2) polynomial arithmetic and compares all monic polynomials through degree 13 with independently enumerated word continuants (16,382 inputs), verifies the CRT kernel equations, both linear residues and the reciprocity relation, and independently solves (1) and reconstructs every word through degree 11 (4,094 words). It finds 753 false positives of the residue-only criterion. These checks corroborate, but are not the basis for, the proofs and asymptotic estimates.

Sources inspected or identified, 2026-12-04:

- S. R. Blackburn, *Orthogonal sequences of polynomials over arbitrary fields*, J. Number Theory 68 (1998), 99–111, DOI 10.1006/jnth.1997.2201. The exact multiplicity dichotomy and question on the proportion are classical. See also A. G. B. Lauder, *Continued fractions and sequences*, PhD thesis, Royal Holloway, 1999, and J. P. Mesirov–M. M. Sweet, JNT 27 (1987), 144–148 for irreducibles. The present linear system is a self-contained derivation; these older sources may contain equivalent criteria.
- D. Niedbala Giraudin, *The proportion of polynomials over F_2 with positive orthogonal multiplicity*, arXiv:2610.02352v1 (1 Oct 2026), https://arxiv.org/abs/2610.02352. Theorem 3 states the nonlinear local densities; Conjecture 4 is the unproved pooled independence/asymptotic, with Corollary 6 conditional. Section 4 displays (4) without the linear-place condition. We read the indexed full text at https://arxiv.cnoctave.top/pdf/2610.02352#page=1; direct PDF screenshot retrieval was unavailable. The literal counterexample is independent of any inaccessible ancillary implementation. We do not claim that Theorem A's corrected criterion was unknown before this preprint; priority of the order and majority-factor theorem needs independent literature review.
- M. Rosen, *Number Theory in Function Fields*, Springer GTM 210 (2002), standard function-field Dirichlet L-function RH/prime progression estimates. E. Bank, L. Bary-Soroker, L. Rosenzweig, *Prime polynomials in short intervals and in arithmetic progressions*, Duke Math. J. 164 (2015), 277–295, arXiv:1302.0625, discusses the classical Weil-based fixed-field progression bound. We use its character-sum input, not their different large-field asymptotic regime.
- P. Weiss, *When do two binary strings have the same characteristic polynomial?*, MathOverflow 514920, https://mathoverflow.net/questions/514920 (integer matrix question; sparse rigidity and gap-subset reconstruction are in the companion dossier).

Remaining frontier: the exact leading constant for all f, particularly the no-majority-prime stratum; Giraudin's stronger weighted asymptotics; and the full integer-spectral asymptotic/classification. A naive use of independent local residues over arbitrary f is not justified: only the CRT distribution for fixed F and a freely varying unit residue class is exact, with the majority prime equidistributed by (4)-(5).
