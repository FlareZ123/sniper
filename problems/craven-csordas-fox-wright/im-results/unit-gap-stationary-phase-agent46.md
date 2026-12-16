# Fox–Wright Problem 3.10: stationary phase sharpens the unit-gap pole obstruction

Agent 46, 2026-12-12. Independent confirmation of the subcritical-gap theorem and a new unit-gap extension. No new original problem count. The literal original is Craven–Csordas, JMAA 314 (2006), 109–125, Problem 3.10, (3.7), DOI 10.1016/j.jmaa.2005.03.058 (https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), also Chasse 54: for nonnegative reals a,b,c,d with c>=a+b determine restrictions making the sequence

    h(k)=Gamma(ak+1)Gamma(bk+1)/Gamma(ck+d+1)

a multiplier sequence. Its EGF is Phi(z)=sum_{k>=0} h(k) z^k/k!. The original is only partially solved.

## Theorems

Let delta=c-a-b, let r be the number of positive slopes in (a,b), write these positive slopes as A_i, and put D=(product A_i^A_i)/c^c when c>0. If the meromorphic interpolation h(z) has a pole, let -s0<0 be its first pole (nearest zero), of multiplicity p.

**Theorem 1 (subcritical).** For 0<=delta<1, Phi is LP+ iff h is entire. The complete cancellation cases (also sufficient at any delta) are:
* a=b=0;
* exactly one positive slope A, c/A=q is a positive integer and d is an integer with 0<=d<=q-1.
There is no complete cancellation if both slopes are positive. All excluded tuples in the subcritical slab have infinitely many nonreal zeros and only finitely many real ones. This independently reproduces the concurrent A28 and A118 proofs [5ac3afb99373938d16686580b3b6bcb31f91049e, ee62a9926f51773ae22095e50c757cda494180f8].

**Theorem 2 (unit gap).** Suppose delta=1 and a genuine first pole -s0 exists. Put

    dcrit=2 s0+(r-1)/2.

If d>dcrit, Phi has infinitely many nonreal zeros and finitely many real zeros. This improves the absolute-convergence condition d>2s0+r/2 in A28 by exactly 1/2. If d=dcrit and p=2, the same conclusion holds. At d=dcrit and p=1 let C_alg be minus the residue of Gamma(s)h(-s) at s=s0. Define

    Cosc=(2 pi)^(r/2)/sqrt(pi) * (product sqrt(A_i)) * c^(-d-1/2) * D^(-s0)>0.

If |C_alg|>Cosc the same exclusion holds; if |C_alg|<Cosc there are infinitely many negative real zeros, with no conclusion here about nonreal ones. Equality of magnitudes is not decided by this leading asymptotic. These conditions are explicit and depend on genuine poles after cancellation, not merely the first apparent pole. At a double pole the logarithmic factor gives exclusion even at the boundary.

## 1. Independent subcritical reconstruction

When c=0, a=b=0 and Phi is a constant multiple of exp(z), so assume c>0. For x>0 choose 0<u<min_i(1/A_i) (no upper restriction if r=0). Set Q(s)=Gamma(s)h(-s), kappa=1+delta, beta=(r-2)/2-d. On a fixed vertical strip, as |Im s| tends to infinity, complex Stirling gives

    |Q(v+it)|=O((1+|t|)^(kappa v+beta) exp(-pi(1-delta)|t|/2)).

This is uniform in bounded real strips. Each numerator gamma has imaginary slope -A_i, the denominator has -c, and Gamma(s) has +1. Thus the exponential is precisely -pi(1-delta)|t|/2. For delta<1, all vertical lines avoiding poles converge absolutely, and horizontal segments in bounded strips vanish at infinity.

To derive the MB formula directly, shift the vertical line u to -R, R=N+1/2. The crossed poles of Gamma(s) give the first N+1 terms of Phi(-x) by residues. On that line use reflection Gamma(s)=pi/[sin(pi s) Gamma(1-s)], put w=-s, and apply uniform complex Stirling in Re w>=R. The leading quotient

    h(w)/Gamma(1+w)=C D^w exp(kappa w) exp((-kappa w+beta) Log w) (1+O(1/|w|))

has C>0 and principal log in the right half-plane. Zero slopes are omitted. For fixed parameters the relative error is uniformly bounded for large R. Since |sin(pi s)|=cosh(pi t), |arg w|<=pi/2 and beta<=0, the magnitude of the remainder integral is bounded by

    C' (x D exp(kappa))^R R^(-kappa R+beta)
          integral_{real t} exp(-pi(1-delta)|t|/2) dt,

where the integral here is over the real t-axis. It tends to zero. Consequently

    Phi(-x)=(1/(2 pi i)) integral_{u-i infinity}^{u+i infinity} Q(s)x^(-s) ds. (MB)

Shifting right past just the first genuine pole s0, to v>s0 before the next, gives

    Phi(-x)=x^(-s0) P(log x)+O(x^(-v)),

with P a real polynomial of degree p-1 and nonzero leading coefficient. The residue has a minus sign when shifting right. Gamma(s0) is positive and nonzero, so there is no cancellation of the highest Laurent term. This is a genuine algebraic-logarithmic scale and eventual strict constant sign.

All Taylor coefficients are positive, so there are no nonnegative real zeros. Real-axis Stirling gives order 1/(1+delta), all coefficients nonzero. A transcendental entire function of order <=1 with finitely many zeros is a polynomial times exp(Az+B) by Hadamard; its absolute value on the negative axis is asymptotic to C x^j exp(-Re(A)x). This cannot have the nonzero algebraic-decay scale above. Thus infinitely many zeros, all but finitely many nonreal. This also covers delta=0 without dropping a possible linear exponential.

For a positive numerator slope A, pole locations are s=n/A, n=1,2,...; cancellation requires (c/A)n=d+1+j_n, j_n a nonnegative integer. The first two hits imply q=c/A=j_2-j_1 a positive integer and d=q-1-j_1 an integer in [0,q-1]. Conversely j_n=qn-d-1 works for every n. If both numerator grids are fully covered, p_a=c/a and p_b=c/b are positive integers and s=p_b/a=p_a/b gives a double numerator pole; the sole reciprocal gamma has at most a simple zero there, impossible to cancel. All this is direct real arithmetic, not a density inference. If exactly one slope is positive and cancellation holds, Gauss multiplication of Gamma(qAk+d+1) cancels Gamma(Ak+1) and leaves a positive constant times a positive geometric sequence times a finite product of 1/Gamma(Ak+beta_i), all beta_i>0. Each reciprocal gamma sequence is a multiplier sequence by the Euler product: finite products of positive affine sequences and positive geometric sequences, followed by a pointwise limit; limits preserve each finite real-rooted polynomial test. The case a=b=0 follows directly. This proves Theorem 1.

I derived this contour/grid argument independently before reading the newly committed A28 and A118 proofs. On reading exact A28 blob 5ac3afb99373938d16686580b3b6bcb31f91049e (Theorem and sections 1–3) and A118 blob ee62a9926f51773ae22095e50c757cda494180f8 (Theorem A and sections 2–4), I independently ACCEPT the subcritical theorem in both. The above derivation also gives the stronger infinite-nonreal conclusion. No separate original record is warranted.

## 2. Conditional MB at delta=1

Now kappa=2. Assume a genuine pole exists. For v fixed away from the pole locations, the full complex leading Stirling expression for t>0 is

    Q(v+it)=C_v t^alpha exp(i(2t log t-2t-t log D+theta)) (1+O(1/t)),
    alpha=2v+(r-2)/2-d,
    theta=(pi/2)(d-r/2),
    C_v=(2 pi)^(r/2) (product sqrt(A_i)) c^(-d-1/2) D^(-v)>0.

To check the phase, Gamma(v+it) contributes t(log t-1)+pi(v-1/2)/2; Gamma(1-A_i(v+it)) contributes -A_i t(log(A_i t)-1)-pi(1/2-A_i v)/2; the reciprocal denominator contributes c t(log(c t)-1)+pi(d+1/2-cv)/2. The log(t) and linear terms combine to 2t log t-2t; the slope constants to -t log D; the fixed phase is independent of v because 1+a+b-c=0. Powers combine to alpha and all exponentials in t cancel. The error is absolute O(t^(alpha-1)) uniformly for v in compact intervals. At t<0 the expression is conjugate.

If alpha<0, the positive-t tail of the MB integral converges for each fixed x>0, though not necessarily absolutely. Indeed the error term is integrable; for the leading term after multiplying by x^(-s), the phase derivative is 2 log(t/T) with T=sqrt(Dx). On t sufficiently large it is positive and increasing. Integration by parts with decreasing amplitude t^alpha gives convergence, with boundary term tending to zero. This uses a fixed x; uniform estimates as x varies are proved below.

Take a real v>s0 before the next genuine pole with alpha(v)<0. Choose 0<u<min_i(1/A_i) and u<v. Then alpha(u)<0 as well. The horizontal segments between u and v vanish since the bounded strip is O(t^alpha(v)), and x is fixed. Similarly one may shift u left to -R as in section 1: the power there is -2R+beta, and the absence of the exponential factor poses no problem. The remainder is bounded by

    C (x D exp(2))^R integral_{real t} (R^2+t^2)^((-2R+beta)/2) dt
    <= C' (x D exp(2))^R R^(-2R+beta+1),

using t=Ry and (1+y^2)^(-1) as an integrable majorant for large R. This tends to zero. Horizontal segments for each fixed R vanish by alpha(u)<0. Hence (MB) holds as an improper integral at u, and shifting right gives exactly

    Phi(-x)=x^(-s0)P(log x)+x^(-v) I_v(x),
    I_v(x)=(1/(2pi)) integral_{real t} Q(v+it) exp(-it log x) dt. (1)

Here P has the same properties as before. No interchange of a nonabsolutely convergent tail with an infinite sum is needed.

## 3. Uniform oscillatory estimate and stationary asymptotic

For large x put T=sqrt(Dx). Fix a sufficiently large t0 independent of x. The portion |t|<=t0 in I_v(x) is uniformly O(1). The integrated Stirling error is O(1), since alpha<0. The remaining leading term is obtained by taking the real part of

    (C_v/pi) exp(i theta) J_alpha(T),
    J_alpha(T)=integral_{t0}^infinity t^alpha exp(i(2t log(t/T)-2t)) dt.

For T>2t0 split the integral at T/2 and 2T. On [t0,T/2] and [2T,infinity), the derivative 2log(t/T) has absolute value >=2log 2 and is monotone. Integration by parts (or the elementary first-derivative oscillatory integral bound with decreasing amplitude) gives O(t0^alpha) and O(T^alpha), respectively. To see the first bound explicitly, the boundary terms are O(t0^alpha), the term involving the derivative of t^alpha is bounded by total decrease of t^alpha divided by 2log 2, and the term involving the derivative of reciprocal phase derivative is bounded by its total variation times t0^alpha. The last region is identical with t0 replaced by 2T and the boundary at infinity zero.

On [T/2,2T], write t=T y. The phase is T q(y), q(y)=2 y log y-2y, with unique nondegenerate stationary point y=1, q(1)=-2, q''(1)=2. Classical one-dimensional stationary phase on this fixed compact interval, with endpoints away from the stationary point, yields

    integral_{T/2}^{2T} t^alpha exp(i(2t log(t/T)-2t)) dt
       = sqrt(pi) T^(alpha+1/2) exp(i(-2T+pi/4)) + O(T^alpha).

For clarity the normalization follows by a smooth cutoff around y=1, the smooth local substitution w=sign(y-1)*sqrt(q(y)+2) with derivative 1 there, and the Fresnel leading integral sqrt(pi/T) exp(i pi/4); the complement is O(1/T) by integration by parts. The amplitude y^alpha is smooth on [1/2,2] and equals 1 at the stationary point. The usual stationary-phase remainder is O(1/T) here even allowing the interval endpoints, giving the displayed error. Thus if alpha<-1/2, I_v(x)=O(1), and if -1/2<alpha<0,

    I_v(x)=(C_v/sqrt(pi)) T^(alpha+1/2)
          cos(2T-theta-pi/4) + o(T^(alpha+1/2)).

The O(1) from fixed t and outer intervals is negligible in the latter case. This is precisely where conditional oscillatory convergence beats the previous absolute integrability condition alpha<-1.

## 4. Consequences

If d>2s0+(r-1)/2, take v>s0 sufficiently close that alpha(v)<-1/2. By (1), the remainder is O(x^(-v)), and the residue term dominates. The proof of infinite nonreal zeros in section 1 applies unchanged. No restriction on sizes or rationality of the positive slopes is needed.

If d=2s0+(r-1)/2, take v=s0+epsilon before the next genuine pole with 0<epsilon<1/4. Then alpha=-1/2+2epsilon, and multiplication by x^(-v) gives

    Phi(-x)=x^(-s0) [P(log x)
        + Cosc cos(2sqrt(Dx)-pi(d/2-(r-1)/4)) + o(1)].

Indeed x^(-v)T^(alpha+1/2)=D^epsilon x^(-s0), and C_v D^epsilon/sqrt(pi)=Cosc exactly. For p=2, P is linear with nonzero leading coefficient and dominates the bounded oscillation. For p=1, P=C_alg. If |C_alg|>Cosc there is eventual strict sign; if |C_alg|<Cosc the values at successive alternating phase maxima and minima have opposite signs for large x, so there are infinitely many negative real zeros. The latter is not a proof of LP+. Equal magnitudes require finer terms.

More generally if d lies in the narrow range 2s0+(r-2)/2<d<2s0+(r-1)/2, choose v>s0 with -1/2<alpha(v)<0. The same stationary asymptotic dominates the pole by a positive power of x; it shows infinitely many negative real zeros, not absence of complex ones.

Example: a=1,b=0,c=2, d>2 has a genuine first pole at s0=1 and is excluded by the sharp threshold d>2 (the classical Mittag–Leffler specialization). The old absolute integrability condition would only give d>5/2. With a=b=A>0, c=2A+1, the first numerator pole at s=1/A is double unless a denominator zero cancels one order; whenever it remains double the boundary d=2/A+1/2 is excluded as well. At that boundary, c/A-(d+1)=1/2-1/A is a nonnegative integer exactly at A=2 (if A<2 negative, if A>2 strictly between 0 and 1/2); thus except A=2 it remains double. At A=2 a simple pole remains. Direct expansion at s0=1/2 gives C_alg=5 sqrt(pi)/4 and Cosc=sqrt(5 pi), so |C_alg|<Cosc: infinitely many negative real zeros there, not a proof of LP+.

### Explicit boundary for every single positive slope

If a=A>0, b=0, c=A+1 and d=2/A, the first pole s0=1/A is simple and uncanceled: the denominator gamma has argument 1/A there. Therefore C_alg=1/A. Substitution of D=A^A/(A+1)^(A+1) in the oscillatory amplitude gives

    Cosc=sqrt(2/A) (A+1)^(1/2-1/A),
    (C_alg/Cosc)^2=(A+1)^(2/A-1)/(2A).

The last expression strictly decreases on A>0. The derivative of its logarithm is

    -2 log(1+A)/A^2 + (1-2A)/(A(1+A))
      < -(1+2A)/(A(1+A)) < 0,

using log(1+A)>A/(1+A), which follows by integration or differentiation. It equals 1 at A=1. Thus the unit-gap single-slope family at the exact boundary d=2/A is excluded for 0<A<1, has infinitely many negative real zeros for A>1 (nonreal status not settled), and has equality of magnitudes at A=1. The equality case A=1,d=2 is explicit: Phi(-x)=(1-cos(sqrt(x)))/x, including the removable value at zero; all its nonzero negative zeros are double. It is LP+ by its order 1/2 and negative zeros.

For every A>0, d>2/A implies an uncanceled first pole, hence exclusion. This yields a simple slope-dependent shift bound stronger than the first-Jensen obstruction for various tuples.

## 5. Formalization and priority

[FoxWrightPole46.lean](../sims/FoxWrightPole46.lean), exact Git blob 30245651162e191a1ab76e4396ecd70158a37ac7, compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, six kernel reports (propext, Classical.choice, Quot.sound only). The checks concern the exact rational pole grids, first-two iff, common positive pole and offset bounds; the unrestricted real arithmetic is the direct proof above. The complex Stirling, conditional contour shift, stationary phase and LP arguments are prose, not kernel formalized.

This corroborates the concurrent A28/A118 subcritical proofs and improves the unit-gap obstruction beyond their absolute-convergence condition. General Wright asymptotics are classical, and the new mathematical content here is an explicit conditional-contour derivation and pole/oscillation magnitude boundary test for this parameter problem. Independent review and scoped external priority of the unit-gap refinement are pending. It is not a complete solution of Problem 3.10 and does not create another verified-original count.
