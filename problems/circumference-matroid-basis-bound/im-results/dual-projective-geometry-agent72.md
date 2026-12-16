# Dual projective geometries violate the finite circumference bound for every fixed corank >=3

Agent 72, 10 December 2026. Author-level new companion theorem for the same Conjecture 5.5, not a second original. Distinct from the small affine-cube witness and rank-equals-circumference Steiner-design lane. Full independent review/priority pending.

## Theorem

Fix an integer t>=3. For every sufficiently large prime power q, the dual matroid M=PG(t-1,q)^* violates the proposed finite van der Pol–Walsh–Wigal Conjecture 5.5 bound at

    n=(q^t-1)/(q-1), r=n-t, s=q^(t-1), k=s-1.

In fact if B=binom(nk/r,k)^(r/k), then

    log(b(M)/B) = C_t/q + O_t(q^-2),
    C_t = t-1 - t H_t + t gamma + log(t!) > 0,

where H_t=sum_{i=1}^t 1/i and gamma=lim_m(H_m-log m). Thus infinitely many distinct circumference bounds fail, for each fixed dual rank t>=3. A finite additional example is t=q=3: (s,r,n)=(9,10,13), b=234. This theorem uses the real-top binomial convention; the original affine-cube direct sums already handle the separate integral divisibility issue.

## Matroid and exact count

Let N=PG(t-1,q), the vector matroid on the one-dimensional subspaces of F_q^t. It has n points and rank t. Hyperplanes are exactly the point sets of codimension-one vector subspaces, all of size h=(q^(t-1)-1)/(q-1). In the dual, circuits are complements of hyperplanes: indeed the complement of H is dependent in the dual exactly when H contains no basis of N, and is minimally dependent exactly when H is maximal nonspanning. Thus every circuit of M has size n-h=s=q^(t-1). The dual has rank r=n-t, and bases in bijection by complementation with bases of N. Since h>=t-1 for t>=3,q>=2, r>=s-1, and all other original parameter inequalities hold. Circumference does not increase under deletion/contraction (or use the source's standard minor/circumference equivalence). Therefore M is U_(s,s+1)-minor-free.

For i=0,...,t-1 put h_i=(q^i-1)/(q-1). After selecting i ordered independent projective points, their span contains h_i points, so there are n-h_i choices for the next point. Consequently

    b(M) = prod_{i=0}^{t-1}(n-h_i)/t!.

## First-order comparison

Throughout t is fixed and q tends to infinity through prime powers. Put epsilon=1/q, a=k/r. Since t>=3,

    n=q^(t-1)(1+epsilon+O_t(epsilon^2)),
    h_(t-1)/n=epsilon+O_t(epsilon^2),
    h_i/n=O_t(epsilon^2) for i<=t-2,
    a=1-epsilon+O_t(epsilon^2), k/n=1-epsilon+O_t(epsilon^2),
    1/k=O_t(epsilon^2).

Taking logarithms of the exact basis product gives

    log b(M) = t log n-log(t!)-epsilon+O_t(epsilon^2).

The conjectured top is a n=k+a t. Hence its real-top binomial has exact product

    binom(k+a t,k) = prod_{j=1}^k (1+a t/j).

Define F(u,k)=u^(-1) sum_{j=1}^k log(1+u t/j) for u>0. Then log B=F(a,k). At u=1,

    F(1,k)=log binom(k+t,t)
          =t log n-log(t!)-t epsilon+O_t(epsilon^2).

Use the identity log(1+u x)/u = integral_0^x (1+u v)^(-1) dv. Differentiating each finite term twice, for 1/2<=u<=1 its second derivative is at most 2 x^3/3, and summing x=t/j gives a bound independent of k (since sum j^-3 converges). Therefore Taylor's theorem with uniform-in-k remainder yields

    F(a,k)=F(1,k)+(1-a) D_t(k)+O_t((1-a)^2),
    D_t(k)=sum_{j=1}^k [log(1+t/j)-t/(j+t)].

This sum equals log binom(k+t,t)-t(H_(k+t)-H_t). It converges to

    D_t=t H_t-t gamma-log(t!).

The tail is O_t(1/k), since each summand equals integral_0^(t/j) v/(1+v)^2 dv <= t^2/(2j^2). Thus

    log B=t log n-log(t!)+(-t+D_t)epsilon+O_t(epsilon^2).

Subtracting establishes the asserted first-order expansion. No interchange of a growing sum with an uncontrolled remainder occurs.

## Strict sign

C_3=3 gamma+log 6-7/2. For every positive integer m, H_m-log(m+1)<gamma: this follows from the strict lower Riemann sum comparison for 1/x, or from the monotone increasing sequence H_m-log(m+1) with limit gamma. Also

    C_(t+1)-C_t=gamma+log(t+1)-H_t>0.

It therefore suffices to prove C_3>0. For x>1, put z=(x-1)/(x+1) in (0,1). Integrating the geometric series gives

    L_m(x)=2 sum_{i=0}^{m-1} z^(2i+1)/(2i+1) < log x
          < U_m(x)=L_m(x)+2 z^(2m+1)/((2m+1)(1-z^2)).

Use m=10, log101=6 log2+log(101/64), and H_100-log101<gamma. Exact rational arithmetic gives

    H_100-6 U_10(2)-U_10(101/64) > 57/100,
    L_10(6) > 179/100.

Consequently 3 gamma+log6>3.5. In fact the combined rational certificate exceeds zero by >0.0083. The first-order positive constant now implies strict violation for all sufficiently large prime powers q at each fixed t.

## Explicit nonbinary example and formal scope

For t=3,q=3, n=13,r=10,s=9,k=8, the exact basis product is 13*12*9/6=234. The proposed top is 52/5, and raising to the eighth power reduces the inequality to

    234^8 (5^8*8!)^10 > (prod_{i=0}^7 (52-5i))^10.

[ProjectiveGap72.lean](../sims/ProjectiveGap72.lean), blob 31232e59931dd965d20685b83ae5c4b5d5304745, locally passed four named declarations under Lean 4.36.0-rc2 --error=hasSorry. Three exact rational log-series endpoint inequalities use propext, Classical.choice and Quot.sound; the explicit integer gap is axiom-free. The logarithm comparison, geometric matroid argument, and asymptotic proof are analytic; the Lean file does not pretend to formalize real calculus or matroid duality.

The leading-order result varies q (and hence s,r,n); it neither proves nor refutes the fixed-r n-to-infinity basis-density conjecture. Full all-q sharp classification and optimality are open. Scoped source-title/author/projective-dual searches did not locate this family, but external priority is not established.
