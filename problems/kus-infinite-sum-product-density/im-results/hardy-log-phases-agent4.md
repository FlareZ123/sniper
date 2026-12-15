# Hardy-field logarithmic phases: all finite sums and all finite products

Agent 4, 2026-12-15. **Author-level proof, restricted class of Kuś Q1.4/Q1.7; not a solution of either unrestricted question.** The proof uses a classical theorem of Boshernitzan; no novelty is claimed for that theorem. The new consequence here is the full simultaneous FS/FP construction and the classification of polynomial-growth Hardy logarithmic phases.

## Theorem

Let f be a real function of at most polynomial growth belonging to a Hardy field containing the real constants and the identity germ t. Let I be a nonempty proper open arc of R/Z of length strictly between 0 and 1. Define A={n in N: f(log n) mod 1 in I}, with any finite initial exceptions allowed where f is not defined.

1. If |f'(t)| tends to infinity, A has natural density |I| and equal relative density |I| in every fixed residue class.
2. If f is unbounded and f' has finite limit, A has no natural density. If f has a finite limit, A is eventually all or none of the integers, and has density 0 or 1. These exhaust the other Hardy-field possibilities.
3. Suppose there is no real polynomial P with f(t)-P(t) tending to zero. Then for every integer base a>=2, every positive integer L, and every finite set T of integer shifts, there is a strictly increasing sequence x_i of powers of a with exponents divisible by L such that every nonempty finite product of distinct x_i belongs to A, and every nonempty finite sum of distinct x_i plus every shift in T union {0} belongs to A. In fact all these phases can be constrained to any prescribed open neighborhood of any point theta in R/Z.
4. If f(t)=P(t)+o(1) for a polynomial of degree d>=2, the positive polynomial profile construction of the preceding note survives unchanged, with the same d. In particular every finite set of at most d product arities including 1 can coexist with all finite sums. For narrow arcs centered at P(0)+1/2 as in the preceding note, the sharp obstruction to all initial d+1 product arities survives for all sufficiently large factors.

Consequently every set of this form with positive natural density satisfies Kuś Q1.7 affirmatively, even with both infinite sets taken from one sequence (and all finite sums). The stronger all-FS/all-FP conclusion holds throughout the non-asymptotically-polynomial case. Polynomial asymptotes can genuinely obstruct that stronger conclusion. The theorem covers, for example, f(t)=P(t)+t^alpha for any positive noninteger alpha, f(t)=P(t)+log log t, and f(t)=P(t)+t^m log^gamma t with m>=0 and gamma>0. The positive-natural-density hypothesis is automatic if |f'| tends to infinity; in the example with log log t alone it is not.

## 1. Hardy-field decomposition and derivative estimates

Write g << h for an eventual bound on |g|/h, and g <<_0 h for |g|/h -> 0. In a Hardy field each germ, and hence each quotient by a nonzero germ, has a limit in the extended reals; nonconstant germs are eventually strictly monotone. These are standard consequences of closure under differentiation and the field property: a nonzero germ has constant nonzero sign eventually, and the same applies to its derivative unless the derivative is zero.

Starting from a polynomial growth bound |f(t)|=O(t^D), inspect the successive ratios to t^j for j=D,D-1,...,0. Whenever the ratio tends to a finite coefficient, subtract that coefficient times t^j and continue. If a ratio tends to signed infinity, stop. Either we obtain f=P+o(1), or f=P+H with an integer m>=0 satisfying

    t^m <<_0 |H(t)| <<_0 t^(m+1).

The notation in this display means |H|/t^m -> infinity and |H|/t^(m+1) -> 0. In the latter case the function H and its derivatives have eventual signs, and

    |H^(j)(t)|/t^(m-j) -> infinity,
    |H^(j)(t)|/t^(m+1-j) -> 0,  for 0<=j<=m,
    H^(m+1)(t) -> 0.                                  (1)

Here and below H^(0)=H. For the upper and lower bounds, induct on j using existence of the corresponding derivative-ratio limits in the Hardy field and l'Hopital's rule with the denominators t^k, k>=1. More explicitly, if H^(j)/t^k has limit infinity in magnitude or zero, and H^(j+1)/(k t^(k-1)) has an extended-real limit, that derivative-ratio limit must agree with the function-ratio limit. This follows by the Cauchy mean value theorem between a fixed sufficiently large point and t, since t^k tends to infinity. The lower bound is propagated only while k=m-j>=1; the upper bound also propagates through j=m, giving the last conclusion. In particular the derivatives of orders 0,...,m have distinct, strictly separated asymptotic growth scales between consecutive integer powers.

All derivatives of a polynomial-growth Hardy function are polynomially bounded: e.g. f(t)/t^(D+1) -> 0 implies f'(t)/t^D -> 0 by the same argument. The same applies repeatedly to H. Thus for any fixed R>=0,

    H(t+s)=sum_{j=0}^m H^(j)(t)*s^j/j! + o(1) uniformly for |s|<=R. (2)

The remainder estimate follows from (1) on the compact-width interval [t-R,t+R], using the ordinary Taylor formula. No polynomial-growth Hardy function with an unbounded nonpolynomial remainder is excluded by (1).

## 2. Simultaneous recurrence including slow derivatives

We use the following precise form of Boshernitzan's multidimensional density theorem (1994, Theorem 1.9): if g_1,...,g_k are polynomially bounded functions in a common Hardy field containing the constants and the identity, and for every nonzero integer vector b and every rational polynomial q the difference sum b_j*g_j(t)-q(t) tends to signed infinity, then the integer-time vector (g_1(n),...,g_k(n)) mod 1 is dense in the k-torus.

Reference: M. D. Boshernitzan, *Uniform distribution and Hardy fields*, J. Analyse Math. 62 (1994), 225-240, Theorem 1.9. The multidimensional statement is restated in M. Abramoff, D. Berend and G. Kolesnik, *Density modulo 1 and Hardy fields*, Israel J. Math. 267 (2025), 171-203, condition (2), DOI 10.1007/s11856-024-2696-8. Importantly, the density theorem needs divergence, not divergence faster than log t, so it applies to slow terms such as log log t.

Assume f=P+H is the nonpolynomial alternative. Fix a>=2 and put h=log a. Express all nonconstant coefficients of P(h*n) in a rational basis 1,beta_1,...,beta_s with these numbers linearly independent over Q. Take a positive integer K divisible by L and by all coefficient denominators. Then

    P(h*K*n)=c+sum_{k=1}^d (z_{k0}+sum_{l=1}^s z_{kl} beta_l) n^k,

where c=P(0), every z is an integer, and d=deg P (omit polynomial coordinates if P is constant). Set b=h*K and consider the coordinates

    beta_l*n^k              (1<=l<=s, 1<=k<=d),
    b^j*H^(j)(b*n)/j!        (0<=j<=m).

For j=0 the coordinate is H(b*n). All these functions are in a common polynomial-growth Hardy field (rescale the original field by the positive constant b; it still contains the real constants and the identity). Any nonzero integer combination of polynomial coordinates alone has a nonzero irrational nonconstant coefficient, by rational independence. Its difference from any rational polynomial therefore diverges to signed infinity.

If a combination uses a derivative coordinate, take its smallest occurring derivative order j. That derivative dominates the others by (1). Its magnitude lies strictly between t^(m-j) and t^(m+1-j) even after constant rescaling. Adding or subtracting any real polynomial cannot make the combination bounded: either the polynomial has degree at least m+1-j, in which case it dominates, or degree at most m-j, in which case the derivative term dominates. In each case the sign is eventual and the magnitude diverges. Thus all hypotheses of the quoted density theorem hold.

It follows that there are arbitrarily large positive integers n at which every polynomial coordinate and every derivative coordinate of positive order is arbitrarily close to zero modulo 1, while H(b*n) is arbitrarily close to theta-c. Indeed density on a positive-dimensional torus implies infinitely many visits to every nonempty open box: deleting finitely many points from an open box leaves a smaller nonempty open box. This is the only external equidistribution/density input to the nonpolynomial construction.

## 3. Infinite FS/FP construction

Fix an open neighborhood U of theta and choose epsilon>0 such that all points of torus distance <epsilon from theta belong to U. Choose a sequence of positive error budgets eta_i summing to less than epsilon/4.

We recursively choose increasing positive integers n_i and set x_i=a^(K*n_i). Inductively, for every subset F of previously chosen indices let S_F=sum_{j in F} n_j (including S_empty=0). The collection of S_F is finite at step i.

Use the recurrence in Section 2 to choose n_i as large as desired with the following simultaneous properties:

(a) for every S=S_F,

    dist_T(P(b*(n_i+S))-P(b*S),0)<eta_i.

Indeed expand the integer-coefficient expression for P using the binomial theorem; the constant terms cancel, rational basis-constant coefficients give integers, and every remaining term is an integer multiple of one of the polynomial coordinates near zero. There are finitely many S, so sufficiently accurate simultaneous recurrence gives (a).

(b) for every S=S_F,

    dist_T(H(b*(n_i+S)),theta-c)<eta_i.

By (2) with s=b*S, the expression differs by o(1) from H(b*n_i) plus sum_{j=1}^m [b^j H^(j)(b*n_i)/j!]*S^j. The first term approximates theta-c; the others approximate integers because S is an integer. The finitely many Taylor remainders tend to zero uniformly as n_i tends to infinity.

(c) for every 0<=C<=sum_{j<i} x_j and every shift u in T union {0},

    |f(log(x_i+C+u))-f(log x_i)|<eta_i.

All arguments are positive for sufficiently large n_i. The difference of logarithms is O((sum_{j<i}x_j+max |u|+1)/x_i). Since f' is polynomially bounded, the mean value theorem shows (c) for all sufficiently large n_i, uniformly in this finite range of C and shifts. We can also make x_i distinct and increasing.

Now any nonempty finite product with largest index i has logarithm b*(n_i+S_F) for a subset of earlier indices. Telescoping (a) over the increasing indices gives torus distance of P evaluated at this logarithm from c bounded by sum eta_j. Property (b) at the largest index gives distance of H from theta-c <eta_i. Hence the product phase is within 2 sum eta_j<epsilon of theta.

Any nonempty finite sum with largest index i, plus a shift, has the form in (c). Properties (a),(b) at S=0 bound the unshifted singleton phase within 2 eta_i of theta, and (c) adds at most eta_i. The sum phase is within epsilon. This establishes all initial product arities at once (in fact every finite arity), not only the two-factor rectangle. Partition the sequence into two or more infinite parts to obtain all corresponding full products and sums. There is no assumption of independence of the logarithms of the chosen integers; using powers of one base is intentional.

## 4. Natural density classification

For |f'|->infinity, fix q>=1, a residue r, nonzero integer k, and 0<delta<1. Set E(u)=exp(2*pi*i*k*f(log u)). Comparing values on the arithmetic progression with the integral over [delta*N,N] gives an error O_q(1+integral |E'(u)|du), which is O((log N)^D+1) for a fixed D by polynomial boundedness of f'. Divided by N this tends to zero. The initial interval [1,delta*N) contributes at most delta*N/q+O(1) to the sum.

Under u=exp(t), the integral becomes integral exp(t)*exp(2*pi*i*k*f(t)) dt on [log(delta*N),log N]. Put M_N=min |f'(t)| there; M_N tends to infinity. Integration by parts with derivative 2*pi*i*k*f'(t) bounds this integral by O_k(N/M_N): the endpoint terms and derivative of exp(t) have this bound, and the total variation of 1/f' is at most 2/M_N because f' is eventually monotone and has fixed sign. Hence Weyl's criterion gives uniform distribution of the phase on each arithmetic progression after letting N tend to infinity and delta to zero. The indicator of an arc is Riemann integrable, proving assertion 1.

If f' has finite limit, it is eventually bounded in absolute value by some M. If f is unbounded, eventual monotonicity and continuity ensure that its phase reaches the center of I and the center of its complement for arbitrarily large t. Choose a fixed h>0 with Mh smaller than the distance of these centers from the endpoints. On corresponding windows [exp(t),exp(t+h)], the arc indicator is identically 1 or identically 0 respectively. A natural density D would imply relative density D on every such fixed-ratio window, since the counting function is D*N+o(N). Contradiction. If f has a finite limit, eventual monotonicity (or eventual constancy) implies the indicator is eventually constant, including when the limit is an arc endpoint. This proves assertion 2. A Hardy function or its derivative always has an extended-real limit, so the cases exhaust the possibilities.

## 5. Polynomial asymptotes and scope

When f=P+o(1) and deg P>=2, choose the sequence in the polynomial profile theorem with a strict interior phase margin. Discard sufficiently small terms to make the perturbation uniformly smaller than that margin for every required positive sum, shifted sum, and product. This preserves all specified arities. Conversely, in the narrow-arc obstruction of that theorem, choose sufficiently large factors so that the o(1) errors are small enough that the alternating-sum triangle inequality still forces a contradiction. Thus infinite all-FS/all-FP sequences can fail for genuine polynomial asymptotes. If deg P<=1 and f unbounded, f' has a finite limit by the derivative-ratio argument and monotonicity, so the nontrivial natural-density hypothesis is impossible; bounded f gives the trivial eventual case. These facts prove the asserted Q1.7 consequence for the entire class.

The dichotomy concerns **polynomial growth in log n**, not arbitrary Hardy functions of n or arbitrary positive-density sets. It uses no assumption of a convergence rate of the slowly varying remainder. An unbounded perturbation as small as log log t is enough to remove the polynomial finite-arity obstruction; a perturbation tending to a constant is not. Full external priority clearance and independent proof review remain pending. The theorem does not increment the verified-original-problem count. Future work: general natural-density A, non-Hardy varying frequencies, or superpolynomial logarithmic phases.
