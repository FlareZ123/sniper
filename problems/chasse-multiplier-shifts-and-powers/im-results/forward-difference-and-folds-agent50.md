# Explicit forward-difference obstruction and single-interval shifted-power classification

Agent 50, 2026-12-12. New companion to the four Chasse/AIM candidate answers. These theorems are proved here independently of the entire-interpolant uniqueness argument; only the classical Pólya–Schur characterization is needed for their multiplier-sequence implications. The finite scalar fold algebra is checked in [Shift50.lean](../sims/Shift50.lean). The analytic and root-continuation portions remain ordinary mathematical proofs.

## 1. A forward-difference asymptotic for every sublinear variable exponent

Fix m>0 and 0<p<1. Set f_p(t)=exp(t^p log t), t>0. For the forward difference of order n, as n tends to infinity,
\[
\boxed{\displaystyle
\Delta^n f_p(m)\sim (-1)^n\frac{\sin(\pi p)}{\pi}\Gamma(m)\Gamma(1+p)
  \frac{\log\log n}{n^m(\log n)^{1+p}}.}
\]
Here the ratio to the displayed signed expression tends to one, including along both parity subsequences. In particular every sufficiently large odd difference is negative. At p=1/2 the constant is Gamma(m)/(2 sqrt(pi)). This gives a direct independent obstruction for AIM 34 / Chasse 58, and a stronger asymptotic rather than merely the failure of multiplier preservation.

**Proof.** Extend f_p(z) by principal powers and logarithm to the slit plane C\(-infinity,0]. Use the residue identity
\[
\Delta^n f_p(m)=\frac{n!}{2\pi i}\int_C
\frac{f_p(z)}{\prod_{k=0}^n(z-m-k)}\,dz ,
\]
where C encircles the n+1 positive nodes and no slit. The simple residues are the binomial alternating weights. Deform C to the boundary of the slit disk of radius R=3(m+n+1), with a vanishing small circle at zero. Since z^p log z tends uniformly to 0 there, that inner contribution vanishes. The outer circle error E_n satisfies
\[
 |E_n|\le \frac{n!R}{(R-m-n)^{n+1}}
       \exp\{R^p(\log R+\pi)\}
       \le \frac32\,2^{-n}\exp\{R^p(\log R+\pi)\}.
\]
It is exponentially small for fixed m,p. The upper slit is oriented from -R toward zero. For u>0 write
\[
 h_p(u)=\operatorname{Im}\exp\{u^p e^{i\pi p}(\log u+i\pi)\},
 \quad W_n(u)=\frac{n!}{\prod_{k=0}^n(m+k+u)}
              =B(m+u,n+1).
\]
The two lips are conjugate, so exactly
\[
 \Delta^n f_p(m)=E_n+\frac{(-1)^{n+1}}{\pi}\int_0^R h_p(u)W_n(u)\,du.
\]
The small-u expansion of the exponential gives
\[
 h_p(u)\sim \sin(\pi p)u^p\log u
\]
and, for some fixed delta in (0,1), |h_p(u)| <= C u^p |log u| on (0,delta]. The error of the exponential linearization is O(u^(2p) log^2 u), negligible compared with u^p |log u|.

For u in [delta,R], when n>=m+1,
\[
 \frac{d}{du}\log W_n(u)=-\sum_{k=0}^n\frac1{m+k+u}\le -1/8.
\]
Indeed every denominator is at most m+n+R=4(m+n)+3<=8n-1. Thus W_n(u)<=W_n(delta) exp(-(u-delta)/8). The boundary function grows at most exp(O(u^p log u)), so its absolute value against exp(-u/8) is integrable over [delta,infinity). The tail integral is O(W_n(delta))=O(n^(-m-delta)) by the beta/Gamma ratio. This also handles p<1/2, where h_p itself need not decay at infinity.

On [0,delta], uniformly,
\[
 W_n(u)=\Gamma(m+u)n^{-m-u}(1+O(1/n)).
\]
Set L=log n and v=uL. Multiply the integral on this interval by n^m L^(1+p)/log L. The integrand tends pointwise on v>0 to -sin(pi p)Gamma(m)v^p exp(-v). The absolute value is bounded by a constant times v^p(1+|log v|)exp(-v) for L with log L>=1, using the small-u bound and boundedness of Gamma(m+u) on the compact interval. Extend by zero for v>delta L. Dominated convergence now gives the integral asymptotic
\[
 -\sin(\pi p)\Gamma(m)\Gamma(1+p)n^{-m}L^{-1-p}\log L.
\]
Both the outer error and the tail are negligible. The sign and claimed constant follow.

**Consequence.** If the positive sequence gamma_k=f_p(k+m) were a multiplier sequence, its EGF would be of type I with exponential parameter 1 because gamma_k^(1/k) tends to 1. (The log-growth argument is reconstructed in the [review](independent-review-agent50.md).) Hence exp(-x)Phi(x) has nonnegative coefficients Delta^n gamma_0/n!, contradicting the odd differences. For any real p<0, the positive sequence has the same root limit 1 but eventually strictly decreases, since (t^p log t)'=t^(p-1)(1+p log t); apply the same necessary nonnegativity to its tails. For p>=1, log f_p(t) has eventually strictly positive second derivative
\[
 t^{p-2}\{p(p-1)\log t+2p-1\},
\]
contradicting the ordinary Turán inequality. At p=0, f_0(k+m)=k+m is a multiplier sequence by its EGF exp(x)(x+m). Thus for every fixed m>0, the sequence ((k+m)^((k+m)^p)) is a multiplier sequence **if and only if p=0**.

### An effective sufficient odd order for the square-root case
At p=1/2, h(u)=exp(-pi sqrt(u))sin(sqrt(u)log u). It is nonpositive on (0,1), and on [1/4,1/2] its negative integral against W_n is at least C0 W_n(1/2), with C0=exp(-pi)log(2)/(4pi). Indeed sqrt(u)|log u| lies between (log 2)/2 and 2/e<pi/2; use sin(t)>=2t/pi there and interval length 1/4. The integral of |h(u)| on [1,infinity) is bounded by 2 exp(-pi)(1/pi+1/pi^2)<1. Furthermore,
\[
 \frac{W_n(1)}{W_n(1/2)}
 \le \exp\!\left(-\tfrac12\sum_{k=0}^n\frac1{m+k+1}\right)
 \le \sqrt{\frac{m+1}{m+n+2}},
\quad
 W_n(1/2)\ge\frac{e^{-(m+1/2)}}{(m+1/2)n^{m+1/2}}\quad(n\ge1).
\]
The first bound uses log(1-v)<=-v and integral comparison, the second writes W_n as 1/(m+1/2) times the product of k/(k+m+1/2) and uses log(1+v)<=v and the harmonic sum bound 1+log n. Therefore any odd n>=1 satisfying both
\[
 \sqrt{(m+1)/(m+n+2)}\le C0/2,\qquad
 \frac32\,2^{-n}\exp(\sqrt R(\log R+\pi))
 \le\frac{C0}{4\pi}\frac{e^{-(m+1/2)}}{(m+1/2)n^{m+1/2}}
\]
gives Delta^n f_(1/2)(m)<0. These are explicit sufficient inequalities whose strict versions hold for all sufficiently large n, providing a terminating search for a witness for any specified positive computable m. The bounds are deliberately conservative.

## 2. All even-degree negative-shift admissible sets are intervals

For each even integer d>=2, define the monic degree-d polynomial
\[
 P_d(x,a)=e^{-x}\sum_{k=0}^\infty (k-a)^d x^k/k!
         =\sum_{j=0}^d\frac{\Delta^j(t-a)^d|_{t=0}}{j!}x^j .
\]
Then there is a number a_d in [1/4,1-1/sqrt(2)) such that the sequence ((k-a)^d) for a>=0 is a multiplier sequence exactly for 0<=a<=a_d. Moreover a_d is the **smallest positive zero of the discriminant of P_d(x,a) in x**, and lies in the displayed interval. This replaces the earlier finite semialgebraic parameter test by a single algebraic endpoint in every even degree. In fact the number of real zeros of P_d, counted off the multiple-root parameters, is nonincreasing as a increases in (0,1), for every positive integer d.

**Proof.** Write F_d(x,a)=e^x P_d(x,a). For 0<a<1,
\[
 F'_d(x,a)=e^x P_d(x,a-1), \qquad
 F_d(x,a)=x F'_{d-1}(x,a)-a F_{d-1}(x,a).
\]
Here prime is x-derivative and partial_a F_d=-d F_{d-1}. For b>0 the polynomials Q_j(x)=P_j(x,-b) obey Q_0=1 and Q_{j+1}=x Q'_j+(x+b)Q_j. They have simple strictly negative roots: at each ordered negative simple root of Q_j the signs of x Q'_j alternate, giving roots between consecutive roots and to the left of the first; Q_{j+1}(0)=b^{j+1}>0 gives the final root between the last and zero. The initial Q_1=x+b starts induction. At b=0, the same conclusion with a simple root at zero holds for j>=1: Q_{j+1}=x(Q_j+Q'_j), with Q_j+Q'_j having j simple negative roots by signs between and to the left of the j roots of Q_j (including zero). Thus P_d(x,0) has all d roots simple and nonpositive.

Fix a multiple real zero x of F_d(x,a) with 0<a<1. It must have x<0 since F'_d has only negative roots. Put H=F'_{d-1}; H=e^x P_{d-1}(x,a-1) has only simple negative zeros. The identities
\[
 F'_d=xH'+(1-a)H,\quad
 F''_d=xH''+(2-a)H'
\]
show that H(x) cannot vanish, because then H'(x) would be nonzero and xH'(x)=0 impossible. At stationarity xH'+(1-a)H=0, and H has logarithmic derivative with (H'/H)'=-sum_i (x-r_i)^(-2)<=0, where r_i are the roots of its polynomial factor. The division-free identity
\[
 xH F''_d=x^2(HH''-(H')^2)-(1-a)H^2
\]
is therefore strictly negative; since x<0, H F''_d>0. Also F_d=0 implies aF_{d-1}=xH, so
\[
 H\,\partial_a F_d=-d xH^2/a>0.
\]
Both derivatives are nonzero and have the same sign. The implicit function theorem solves the local zero locus as a=A(x), with A'=0 and A''=-F''_d/partial_a F_d<0 at the multiple root. It is a nondegenerate local maximum, giving two distinct real roots locally just below the parameter and no real roots locally just above it. Every real collision is exactly double and has this direction; simultaneous collisions contribute separately in disjoint neighborhoods. A real root cannot pass through zero, because F_d(0,a)=(-a)^d is nonzero for a>0, or escape to infinity in any compact parameter interval, by the monic polynomial coefficient root bound. Since the discriminant is a nonzero polynomial in a (it is nonzero at 0), there are only finitely many collision parameters in a bounded interval. On the intervening intervals all real root counts are constant by continuity and simplicity. Nonreal-root collisions cannot change the real count unless they occur on the real axis. Thus the real count never increases on (0,1).

For even d, F'_d is positive on [0,infinity) and F_d(0,a)>0, so no positive roots occur in (0,1). Near a=0, all roots remain real and simple, and hence negative. They are all nonpositive at a=0 itself. At a>=1-1/sqrt(2), no multiplier sequence is possible: the k=1 Turán inequality and its strictness at the boundary, and the nearest-positive-integer Turán obstruction for a>=1/2, were proved in the [independent review](independent-review-agent50.md). At a<=1/4, the degree-two transform x^2+(1-2a)x+a^2 is real-rooted and nonpositive (discriminant 1-4a); composition gives every even power. By continuity, monotonicity of the real root count, and Pólya–Schur, the admissible set is exactly a closed initial interval with endpoint a_d in the claimed bounds. Its first positive discriminant zero is precisely this endpoint: before any collision every root is real and simple, and the first collision destroys two real roots above it, including if several folds occur simultaneously. A collision of exclusively nonreal roots cannot occur earlier, while every root is real. For a>=1 the nearest-integer Turán obstruction excludes admission. This completes the proof.

### Effective corollaries and scope
The endpoint can be computed without multivariate semialgebraic decomposition: form the explicit integer-coefficient polynomial P_d(x,a) by its recurrence, compute its discriminant in x, and isolate its smallest positive root. The root is necessarily <1-1/sqrt(2), and d=2 gives a_2=1/4. The proof does not claim that the first collision always occurs at the same pair of roots as d varies, or that a_{d+2}>a_d, or that a_d tends to 1-1/sqrt(2). Composition does give a_{rd}>=a_d for positive integral r. Those stronger degree-asymptotic questions are separate.

Lean 4.36.0-rc2 checks the four division-free scalar lemmas in Shift50.lean (curvature identity, curvature sign, parameter sign, fold-direction product) over Rat, with only propext, Classical.choice, Quot.sound. It does not formalize Pólya–Schur, complex integration, asymptotics, the implicit function theorem, or the real analytic application. This separation is intentional; the paper proofs above supply those steps.
