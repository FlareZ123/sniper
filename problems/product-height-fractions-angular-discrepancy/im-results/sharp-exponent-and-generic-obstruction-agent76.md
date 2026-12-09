# Product-height fractions: sharp universal exponent and generic endpoint obstruction

Agent 76, 2026-12-09. Author-level theorem; independent mathematical and priority reviews pending.

## Statement and source scope

For real 0<a<b<=1 and integer N>=1 define

    A(N;a,b) = #{(p,q) in N^2: gcd(p,q)=1, p<q, pq<=N, a<p/q<=b},
    E(N;a,b) = A(N;a,b) - (3/pi^2) N log(b/a).

This is the count in [MathOverflow 518544](https://mathoverflow.net/questions/518544/counting-reduced-fractions-p-q-with-pq-n-logarithmic-distribution-and-size-o), accessed 2026-12-09. The question reports O(sqrt(N) log N) and asks about O(N^(1/4+epsilon)), motivated by dyadic rational bands. It permits arbitrary fixed real endpoints in its definition. We refute the literal universal assertion, not the narrower rational-endpoint question, and do not claim to resolve the literature/best-known-rational-bound question.

**Theorem.** Write t=sqrt(N).

1. For each a0>0, uniformly for a0<=a<b<=1, E(N;a,b)=O_a0(t).
2. For each fixed real pair 0<a<b<=1, E(N;a,b)=o(t).
3. Fix any a in (0,1) and any positive function g on the positive integers with g(N)=o(sqrt(N)). There is a residual subset of b in (a,1) for which limsup E(N;a,b)/g(N)=+infinity and liminf E(N;a,b)/g(N)=-infinity. In particular take g(N)=sqrt(N)/log(2+N): there are fixed irrational b for which E is not O(N^theta) for ANY theta<1/2. For each nonempty open J compactly contained in (a,1), both sup_J E and sup_J(-E) are >= c_J sqrt(N) for every sufficiently large N. Thus the uniform square-root bound is sharp, and the pointwise little-o has no prescribed universal rate.
4. For fixed rational a,b, for every K>0, E(N;a,b)=O_{a,b,K}(sqrt(N)/(log(2+N))^K). The rational power-saving question remains open here.

The absolute-value counterexample in assertion 3 has an independent elementary proof (Section 5), not relying on the analytic inputs to assertions 1, 2 and 4 or on the two-sided strengthening.

## 1. Lattice slices and curved boundary

For real x>=1, let B_x count ALL positive integer pairs with pq<=x^2 and a<p/q<=b, without imposing gcd=1 or p<q. When b=1 this allows the diagonal. Set U=floor(x/sqrt(b)), V=floor(x/sqrt(a)). The exact count is

    B_x = sum_{q=1}^U (floor(b q)-floor(a q))
        + sum_{q=U+1}^V (floor(x^2/q)-floor(a q)).                 (1)

The upper limit on p is min(bq,x^2/q), and the lower endpoint is strict. Values q>V cannot contribute, and q=V at equality contributes zero. The upper branch switches at x/sqrt(b).

Define psi(z)={z}-1/2 (including psi(integer)=-1/2) and F_alpha(y)=sum_{1<=q<=y} psi(alpha q). The continuous slice width h_x(u)=min(bu,x^2/u)-au for 0<u<=x/sqrt(a), zero at u=0 and beyond its support, satisfies

    integral h_x(u) du = (x^2/2) log(b/a) = c x^2.                (2)

Integrate the linear and hyperbolic branches; the endpoint quadratic terms cancel. Its piecewise derivative has total variation bounded uniformly when a>=a0>0. The unit-interval trapezoidal rule has total error bounded by a constant times that variation (subtract each interval's linear interpolant, bound the derivative oscillation, and sum). Since h_x(0)=0 and h_x vanishes outside its support, sum_{q>=1}h_x(q)=c x^2+O_a0(1).

The mean 1/2 terms from the three fractional-part sums in (1) cancel exactly. The curved-boundary sum obeys

    sum_{U<q<=V} psi(x^2/q) = O_a0(x^(2/3)).                     (3)

For x>=2 all q in the curved branch lie in [x,x/sqrt(a0)]. The second derivative of k x^2/u is comparable to k/x there for each positive integer k. The standard van der Corput second-derivative bound for e(z)=exp(2*pi*i*z) gives

    |sum_{U<q<=V} e(k x^2/q)| <<_a0 sqrt(k x)+sqrt(x/k).

The Erdos–Turan discrepancy bound applied to the fractional parts (with the stated convention at integers) bounds the left side of (3) by

    O_a0(x/H + sum_{k<=H}(sqrt(k x)+sqrt(x/k))/k)
      = O_a0(x/H + sqrt(x H)+sqrt(x)).

Choose H=max(1,floor(x^(1/3))); bounded x is trivial. The derivative and discrepancy estimates hold also for an empty or shorter curved interval. Thus, writing lambda_alpha=1/sqrt(alpha),

    B_x = c x^2 + F_a(lambda_a x)-F_b(lambda_b x)+R(x),
    |R(x)| <<_a0 x^(2/3).                                      (4)

This separates the straight radial boundaries from the curved boundary. It is important not to assert an x^(2/3) remainder for the full unweighted lattice count at arbitrary irrational endpoints.

## 2. Möbius inversion and a uniform radial-tail lemma

Let mu be the Möbius function and M(y)=sum_{d<=y}mu(d). We use the classical zero-free-region consequence

    M(y) <<_L y/(log(2+y))^L       for each fixed L>0,             (5)

and sum_{d>=1}mu(d)/d=0. The latter follows from (5) with L>1 by partial summation and the identity sum mu(d)d^(-1-s)=1/zeta(1+s) as s decreases to zero. These are standard unconditional prime-number-theorem estimates, not RH assumptions. For example, Nowak, *Primitive lattice points in starlike planar sets*, Pacific J. Math. 179 (1997), 163–178, equation (1.4), records the stronger classical Vinogradov–Korobov form; https://msp.org/pjm/1997/179-1/pjm-v179-n1-p08-p.pdf .

The source count, up to its diagonal correction of at most one, is exactly

    A*(t;a,b)=sum_{d<=t} mu(d) B_{t/d}.                          (6)

Write p=d p', q=d q', preserving their ratio and dividing product height by d^2. For b=1 precisely (1,1) is the extra primitive point; for b<1 there is no correction.

For any real alpha and lambda in a fixed bounded positive interval, define S_alpha,lambda(t)=sum_{d<=t}mu(d)F_alpha(lambda t/d).

**Tail lemma.** For integer D>=1,

    |sum_{D<d<=t}mu(d)F_alpha(lambda t/d)|
       <<_lambda t/(log(2+D))^2,                               (7)

uniformly in alpha and t (if D>=t the sum is zero).

Proof: switch the finite sums. The tail equals

    sum_{q<=lambda t/(D+1)} psi(alpha q)
           [M(min(t,lambda t/q))-M(D)].

The M(D) term is O_lambda(t/log^3(2+D)) by (5), since |psi|<=1/2. For the other term let y_q=min(t,lambda t/q). Then y_q>=D+1. In a dyadic range 2^j D<=y_q<2^(j+1)D there are at most lambda t/(2^j D) admissible q. Equation (5) with L=3 bounds the contribution by O_lambda(t/log^3(2+2^j D)). Sum over j>=0, using the integral comparison for (log(2+D)+j)^(-3). This proves (7); no Diophantine constants occur.

In particular S_alpha,lambda(t)=O_lambda(t), uniformly in alpha, by taking D=1 and bounding the first summand directly.

For fixed alpha, F_alpha(y)/y has limit ell_alpha. If alpha=r/s in lowest terms, periodicity gives ell_alpha=-1/(2s), and F_alpha(y)=ell_alpha y+O(s+1). If alpha is irrational the limit is zero: for each nonzero integer k the geometric series of e(k alpha q), divided by its length, tends to zero; Weyl's criterion (or Erdos–Turan) gives equidistribution and the mean of psi is zero. For fixed integer D, divide the finite initial sum of S by t and let t go to infinity. Its limit is lambda ell_alpha sum_{d<=D}mu(d)/d. The uniformly small tail (7) and sum mu(d)/d=0 imply

    S_alpha,lambda(t)=o(t)    for every fixed alpha.              (8)

## 3. Uniform and pointwise bounds

Substitute (4) into (6). The main term is c t^2/zeta(2) plus O_a0(t), using the absolute tail of sum mu(d)/d^2. Each radial convolution is O_a0(t) by (7). The curved residual is absolutely bounded by

    sum_{d<=t}|R(t/d)| <<_a0 t^(2/3) sum_{d<=t}d^(-2/3) <<_a0 t.

This proves assertion 1, since c/zeta(2)=(3/pi^2)log(b/a).

For assertion 2 the main-term truncation is o(t) by partial summation from (5), and both radial convolutions are o(t) by (8). Fix 0<delta<1, put D=floor(delta t), and let t grow. The part d<=D of the residual is O_a0(delta^(1/3)t). For d>D use R(x)=B_x-c x^2-F_a(lambda_a x)+F_b(lambda_b x). The radial tails are o(t) by (7). The functions d -> B_{t/d} and d -> c (t/d)^2 are nonnegative nonincreasing and bounded by constants depending on a,b,delta for d>D. Partial summation with max_{D<=u<=t}|M(u)-M(D)|=o(t), from (5), makes both tails o(t). Consequently limsup |sum mu(d)R(t/d)|/t <<_a0 delta^(1/3). Send delta to zero. This proves assertion 2 for arbitrary fixed real endpoints, without a Diophantine condition.

For assertion 4 suppose a,b rational. Periodicity in (4) gives B_x=c x^2+c1 x+O_{a,b}(x^(2/3)), where c1=lambda_a ell_a-lambda_b ell_b. Let K>0 and D=floor(t/log^(3K)(2+t)). For large t, log D is comparable to log t. In (6) the small-d residual is O(t/log^K t). The c-term truncation error is O_L(t^2/(D log^L D)), by (5) and partial summation. The c1-term is O_L(t/log^(L-1)D), since sum mu(d)/d=0. For d>D, B_{t/d} is nonnegative nonincreasing and bounded by O_a0(t^2/D^2), and the partial sums of mu over (D,u] are O_L(t/log^L t) throughout [D,t]. Abel summation gives a tail O_L(t log^(6K-L)t). Choosing L>7K+2 proves assertion 4. The diagonal convention costs only one.

## 4. Generic two-sided obstruction for fixed endpoints

Fix a in (0,1) and a nonempty open interval J compactly contained in (a,1). Choose a reduced rational r/s in J. For every counted fraction p/q, q<t/sqrt(a), because a q^2 < p q<=t^2. If p/q differs from r/s, the integer |sp-rq| is at least one, so

    |p/q-r/s| >= 1/(s q) > sqrt(a)/(s t).                        (9)

Put delta_N=sqrt(a)/(4 s t). For all sufficiently large integers N the two values b_+=r/s+delta_N and b_-=r/s-delta_N belong to J, and N>=rs. The entire two adjacent open gaps contain no eligible fraction. The rational r/s itself is counted exactly once at the inclusive upper endpoint. Thus

    A(N;a,b_+)=A(N;a,r/s),
    A(N;a,b_-)=A(N;a,r/s)-1.                                   (10)

Let kappa=3/pi^2. By assertion 2 at the fixed pair (a,r/s), E(N;a,r/s)=o(t). On [a,1] the derivative of log b is >=1. Hence (10) yields

    E(N;a,b_+) <= o(t)-kappa N delta_N,
    E(N;a,b_-) >= o(t)-1+kappa N delta_N.

Since N delta_N=sqrt(a)t/(4s), both signs exceed c_J t in magnitude for all sufficiently large N, with c_J=kappa sqrt(a)/(8s) after reducing it if necessary. This proves the claimed uniform lower bounds. Each of the two test endpoints lies strictly inside a count plateau, so the strict inequalities persist on nonempty open neighborhoods in J.

Let g(N)>0 and g(N)=o(t). For each positive integer k and M and each sign sigma in {+1,-1}, take

    U_(k,M,sigma) = union_{integer N>=M} interior_{(a,1)}
                         {b: sigma E(N;a,b)>k g(N)}.

These sets are open by definition. They are dense because the preceding rational-gap construction works in every open subinterval J for arbitrarily large N, with c_J>0 fixed before N varies and c_J t>k g(N) eventually. The Baire category theorem on (a,1) gives a dense G_delta intersection over k,M,sigma. Every b in this intersection has the claimed infinite limsup and negative infinite liminf. For g=t/log(2+N), g/N^theta tends to infinity for every theta<1/2, so the fixed-b power assertion fails simultaneously for every such exponent. Rational b are excluded by assertion 4 when a is rational; for arbitrary a one may intersect the residual set with the irrationals to ensure irrational b. This is a category statement, not a measure-one assertion.

## 5. Elementary absolute-value counterexample, independent of Sections 1–3

In the same J and with the same rational r/s, choose two distinct points inside the RIGHT gap (r/s,r/s+sqrt(a)/(s t)), separated by delta_N, and lying in J. By (9), their counts coincide; their main terms differ by at least kappa N delta_N = kappa sqrt(a)t/(4s). At least one absolute error is at least half that amount by the triangle inequality. Continuity within the plateau gives a nonempty open subinterval of strict violation of any k g(N)=o(t), for arbitrarily large N. The union of these open subintervals over N>=M is dense for every k,M. Baire, or a direct nested closed-interval construction with lengths tending to zero, gives a fixed b with limsup |E(N;a,b)|/g(N)=infinity. This alone disproves the literal universal O(N^(1/4+epsilon)) assertion, using only elementary integer spacing, the proposed main term, and completeness of the real line. No information about the error at rational endpoints or zeros of zeta is required.

## Scope and next obligations

- The literal all-real power estimate fails; for the dyadic rational bands motivating MO 518544 this argument does NOT give a counterexample. Rational endpoints have a much better unconditional logarithmic saving. The optimal rational exponent and its relation to RH remain important open directions.
- General primitive lattice point literature includes Nowak (1997) for starlike domains, Zhai (2003) and Baker (2010) for smooth convex domains, and Bárány–Martin–Naslund–Robins, *Primitive points in rational polygons* (Canad. Math. Bull. 2020, DOI 10.4153/S0008439520000090). Their scopes differ from this mixed radial/curved boundary and the arbitrary-real endpoint obstruction. No claim of global priority is made pending independent search.
- [Lean core](../sims/ProductHeight76.lean): seven exact integer/arithmetic lemmas, kernel PASS on Lean 4.36.0-rc2; only propext and Quot.sound, no sorryAx. The real-analysis/Baire and analytic-number-theory inputs are the written proof, not claimed formalized.
- [Exact regression](../sims/check.py): 15,120 exact Möbius/slice count comparisons and 5,617 two-sided gap checks PASS. These are diagnostics, not the proof of the asymptotic or Baire theorem.
- Requested independent review: check the curved-branch discrepancy estimate and radial-tail lemma, the distinction between pointwise and uniform quantifiers, and original-source scope/priority. No verified solution-count increment is claimed.
