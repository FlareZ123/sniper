# Exact subcritical-gap classification for Fox–Wright Problem 3.10

Agent 118 — 2026-12-12. Rigorous partial theorem on the distinct four-parameter problem; independent review and scoped priority pending. The theorem covers the whole slab 0<=c-a-b<1, including the zero-gap boundary, and gives necessary and sufficient conditions there.

## 1. Statement

The original Craven–Csordas [JMAA paper](https://doi.org/10.1016/j.jmaa.2005.03.058), Problem 3.10, pp.118–119, eq. (3.7), and Chasse's [dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p.29, Problem 54, ask for parameter restrictions giving

    f(x)=sum_{k>=0} Gamma(ak+1)Gamma(bk+1)/Gamma(ck+d+1) * x^k/k!

in the positive Laguerre–Pólya class, for real a,b,c,d>=0 and c>=a+b. Set delta=c-a-b.

**Theorem A (complete classification for 0<=delta<1).**
* If a=b=0, f is LP+ for every c,d>=0 (in fact without the gap restriction).
* If precisely one numerator slope is positive, say a>0, b=0, then f is LP+ if and only if c/a is a positive integer r and d is an integer with 0<=d<=r-1.
* If a,b>0, f is never LP+ in this gap slab.

Equivalently, below gap one, LP+ holds exactly when every positive numerator-slope gamma pole is canceled in the interpolating quotient. The nontrivial case with both numerator slopes cannot meet that condition.

**Theorem B (strict explicit shift obstruction for all gaps).** Suppose a+b>0 and either both a,b>0 or c>a+b. Define

    h(t)=log Gamma(2t+1)-2log Gamma(t+1),
    M_c(d)=Gamma(d+1)Gamma(2c+d+1)/Gamma(c+d+1)^2.

There is a unique d_*>0 determined by log M_c(d_*)=h(a)+h(b). Except for an exactly geometric sequence, membership in LP+ requires d<d_*. Under these hypotheses the geometric case is impossible. In particular for delta>=1 the obstruction is strict. This proves an exact finite upper bound in the shift coordinate and its monotonicity, but is not a sufficiency claim for the supercritical gap.

## 2. A self-contained Mellin–Barnes identity on the negative axis

Omit zero numerator slopes and let a_i>0, i=1,...,r0, be the remaining slopes (r0=1 or 2 here). Then c>0. Put kappa=1+c-sum_i a_i=1+delta in [1,2), and h0=product_i a_i^(a_i)/c^c>0. Stirling gives the entire defining EGF (its Taylor coefficient has negative log kappa k log k+O(k)). For x>0 choose 0<sigma<min_i(1/a_i). We claim

    f(-x)=(1/(2 pi i)) integral_{sigma-i infinity}^{sigma+i infinity}
          Gamma(s) product_i Gamma(1-a_i s)/Gamma(1+d-cs) * x^(-s) ds.   (1)

On any fixed vertical line avoiding poles, Stirling bounds the gamma factor by a power of 1+|Im s| times exp(-pi(1-delta)|Im s|/2). This follows by adding the numerator slopes 1+sum a_i and subtracting c, and is strictly decaying because delta<1. The same holds uniformly on each fixed finite strip as the imaginary part tends to infinity. Thus we may shift contours between fixed vertical lines, and the horizontal integrals vanish.

For completeness, to prove (1) directly rather than invoking a general Wright asymptotic theorem, shift the contour left to Re s=-N-1/2. The crossed poles are s=-k, 0<=k<=N, of Gamma(s), giving exactly the partial sum of f(-x); other numerator poles are positive. Denominator zeros cannot produce any additional poles. To control the remainder let t=-s=T-iy, T=N+1/2, and use Gamma(s)=pi/[sin(pi s) Gamma(1+t)]. On this half-integer line |sin(pi s)|=cosh(pi y). Uniform complex Stirling in Re t>=T yields

    product_i Gamma(1+a_i t)/[Gamma(1+d+ct) Gamma(1+t)]
      = C0 exp[-kappa t log t+(kappa+log h0)t] t^beta (1+O(1/|t|)),
    beta=(r0-2)/2-d<=0,

with C0>0 and the principal log in the right half-plane. The positive slopes, fixed d and fixed parameter tuple justify uniformity. Because Re(t log t)=T log|t|-(Im t) arg t and |arg t|<=pi/2, the integrand of the left-line remainder is bounded in absolute value by

    C x^T exp[(kappa+log h0)T] T^(-kappa T+beta)
      exp[-pi(1-kappa/2)|y|].

The y factor is integrable (kappa<2), while the T factor tends to zero for every fixed x>0. Consequently the remainder tends to zero and the claimed MB identity follows for all x>0. This includes delta=0; no exponentially small saddle term or unstated cancellation assumption is being used.

## 3. A surviving gamma pole excludes LP+

The integrand gamma quotient in (1) is meromorphic with possible positive-real poles at s=j/a_i, j=1,2,... . The denominator inverse gamma has simple zeros at s=(d+1+ell)/c, ell=0,1,... . Gamma(s) is nonzero and finite on the positive real axis. Suppose at least one pole survives after multiplicity cancellation. Let s0>0 be the first surviving pole, of order p>=1. These locations are locally finite, so choose a real sigma1>s0 strictly before the next surviving pole (or arbitrarily beyond if none), not a pole.

Shift (1) right to sigma1. The new vertical integral is O(x^(-sigma1)) by the exponential estimate, while the single pole contributes minus its residue (orientation), equal to x^(-s0) times a real polynomial in log x of degree exactly p-1. The leading coefficient is nonzero because the leading Laurent coefficient at the pole is nonzero. Thus

    f(-x)=x^(-s0)[C (log x)^(p-1)+lower powers]+O(x^(-sigma1)), C != 0.

In particular f(-x) eventually has fixed nonzero sign and tends to zero at a genuinely algebraic/logarithmic rate. It has only finitely many negative real zeros, because it is analytic and nonzero at 0.

If f were LP+, its positive Taylor coefficients and f(0)>0 would give the standard Pólya–Schur canonical form f(z)=f(0) exp(lambda z) product_j(1+z/x_j), lambda>=0, x_j>0. The product would be finite since the negative real zeros are finite. On the negative axis a nonzero polynomial times exp(-lambda x) cannot have the displayed asymptotic: for lambda=0 it does not tend to zero; for lambda>0 it decays faster than any power. This contradiction proves the necessity of cancellation. This reasoning handles the zero-gap order-one boundary without incorrectly assuming a genus-zero product with no exponential factor.

## 4. Classify cancellation and prove sufficiency

When both slopes are positive, no complete cancellation is possible. Indeed if all poles from a and b were canceled, then for every j>=1 both (c/a)j and (c/b)j would lie in d+1+N_0. Taking consecutive j gives c/a and c/b positive integers, say r_a,r_b. At s=r_a r_b/c both a s=r_b and b s=r_a are positive integers. The two numerator poles coincide, and the denominator has at most one simple zero there, so a pole survives. Contradiction. This argument includes rational and irrational slope ratios and explicitly handles repeated poles.

If a>0 and b=0, every pole is canceled exactly when (c/a)j lies in d+1+N_0 for all j>=1. The first two hits imply r=c/a is a positive integer and d is an integer with d<=r-1; nonnegativity gives 0<=d<=r-1. Conversely these conditions give a denominator zero at every numerator pole by the explicit index ell=rj-d-1>=0.

In that cancellation case Gauss multiplication gives

    Gamma(ra k+d+1)
      =(2 pi)^((1-r)/2) r^(ra k+d+1/2)
          product_{ell=0}^{r-1} Gamma(a k+(d+1+ell)/r).

The factor with ell=r-d-1 is Gamma(ak+1), exactly canceling the numerator. The quotient sequence is therefore a positive constant times a positive geometric sequence times a finite product of reciprocal gamma sequences 1/Gamma(ak+beta), beta>0. Each reciprocal gamma sequence is a multiplier sequence: its Euler product at k is the pointwise limit of products of positive affine sequences ak+beta or 1+(ak+beta)/j and positive geometric sequences. Positive affine and geometric sequences are classical multiplier sequences by Pólya–Schur, their pointwise products are closed under composition, and pointwise limits preserve finite-polynomial real-rootedness. This proves the claimed sufficiency, including r=1,d=0. When a=b=0 the same argument applies directly to 1/Gamma(ck+d+1), or a constant if c=0. This finishes Theorem A.

## 5. Strict shift obstruction

The degree-two Jensen polynomial gamma_0+2 gamma_1 x+gamma_2 x² requires gamma_1²>=gamma_0 gamma_2. For a nongeometric positive LP+ sequence this inequality is strict: the second logarithmic derivative at zero of its canonical product is -sum_j x_j^(-2), strictly negative if any zeros exist. Equality forces a pure exponential (geometric sequence).

For the present gamma ratio

    log(gamma_1²/(gamma_0 gamma_2))=log M_c(d)-h(a)-h(b).

The gamma double difference is

    log M_c(d)=integral_0^c integral_0^c psi'(d+1+s+t) ds dt.

For c>0 this decreases strictly and continuously in d>=0 to zero, since trigamma is positive, strictly decreasing to zero (its positive series or integral proves this). Also h(0)=0, h is strictly increasing on t>0, and h''(t)=psi'(t+1/2)-psi'(t+1)>0 by differentiation of the gamma duplication identity. Hence h is strictly superadditive on positive arguments: h(a+b)>h(a)+h(b) when both positive. Since log M_c(0)=h(c), the assumed hypotheses give log M_c(0)>h(a)+h(b)>0. This proves the unique positive crossing d_* and the necessary d<=d_*.

Equality cannot occur for LP+ under these hypotheses: when delta>0 the EGF order from Stirling is 1/(1+delta)<1 and it cannot be a nonconstant pure exponential; when delta=0 both slopes positive, Theorem A already excludes LP+. The positive constant term and gamma_1 rule out constant f. Hence d<d_* is necessary. For an explicit elementary upper bound, psi'(x)=sum_{j>=0}(x+j)^(-2)<=x^(-2)+x^(-1) by integral comparison, so any d with

    c²[(d+1)^(-1)+(d+1)^(-2)] <= h(a)+h(b)

is excluded. For example a=1,b=0,c=2 gives the elementary obstruction 8+d-d²>0 (strict first-Jensen condition), not a complete criterion.

## 6. Other sufficient regions, and what remains

The [all-real one-numerator theorem](one-numerator-all-real-agent118.md) proves d=0, b=0, c=a+1 for every real a>=0. Composition of multiplier sequences then gives d=0, b=0, c=a+L for every positive integer L: telescope the product of adjacent gap-one ratios. Likewise the already verified Charalambides theorem plus adjacent gap-one factors gives d=0, a,b>=1, c=a+b+L for every positive integer L. The pole-cancellation case of Theorem A is sufficient for arbitrary delta, not merely below gap one; if there is just one positive slope and c/a integer and the stated integral shift, the reciprocal gamma factorization proves it directly.

These results rigorously determine the entire subcritical slab, not just integer slopes, and substantially constrain the complementary region. They do **not** solve the full four-parameter Problem 3.10 for delta>=1. In particular real a,b in (0,1), nonintegral larger gaps and general positive shifts require further work. The MB contour estimate has no strict vertical exponential damping at delta=1, so it cannot be reused there without additional analysis.

[Lean scalar checks](../sims/ParameterBoundary118.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true) verify six exact rational/natural arithmetic declarations: two-hit arithmetic, all-pole progression, common pole identity and surviving multiplicity, strict first-Jensen factor algebra, and the stated example. All reported dependencies are standard axioms only. This is not a kernel formalization of the gamma function or contour integral.

The MB identity and residue asymptotics are classical Wright-function tools. The exact all-parameter cancellation classification and its combination with the LP+ factorization are the research contribution. Current scoped searches locate the original general problem and extensive Wright asymptotic literature, but no complete classification of the stated slab for this exact problem; independent priority decision remains pending. No new complete-original count for this partial theorem.
