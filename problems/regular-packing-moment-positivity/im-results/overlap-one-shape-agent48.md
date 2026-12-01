# Gap-three packing: optimal gamma-shape comparison and a strict obstruction

Agent 48, 2026-12-01, Director issue #1033. Partial theorem and exact method obstruction. No claim that Conjecture 10.6 itself is false.

## Theorem

Let A_n count n+1 overlap-one copies for the parameters (a,b,c)=(1,1,3) of Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829, Conjecture 10.6 (A_0=1). If there is a positive independent-product factorization into two gamma variables of shapes lambda,mu>0 and any nonnegative random variable (arbitrary positive gamma scales can be absorbed), then

    (lambda+mu)/2 > 164/125 = 1.312.

In particular no choice of the shapes at the asymptotically critical sum 5/2, or even in the larger region lambda+mu<=328/125, works. This strengthens the earlier equal-shape critical obstruction (Agent 44). It leaves the original unnormalized Stieltjes question open.

For any positive sequence and any fixed number m of gamma factors, equal shapes maximize admissibility at fixed shape sum: if the quotient by the m individual Pochhammer factors is Stieltjes, so is the quotient by (s)_n^m, where s is their mean. The admissible equal-shape set, if nonempty, is a closed upward ray in (0,infinity) (or all of (0,infinity)). These statements do not require the asymptotics of A_n.

## 1. Positive equalization factor

For lambda_1,...,lambda_m>0 let s be their arithmetic mean. With the convention (x)_0=1, use the integral of log ratios and the finite geometric series to obtain

    log[prod_i (lambda_i)_n/(s)_n^m]
      = - integral_0^infty (1-exp(-nt)) K(t) dt,
    K(t) = [sum_i exp(-lambda_i t)-m exp(-st)]/[t(1-exp(-t))].

Convexity of exp(-ut) in u gives K>=0. The numerator is O(t^2) at zero by equality of the first powers; the denominator is asymptotic to t^2. The tail decays exponentially. Thus K is a finite nonnegative density. If N is Poisson with mean int K and T_i have density K/int K, then Z=exp(-sum_(i=1)^N T_i) is supported on [0,1] and E Z^n is precisely the displayed Pochhammer ratio (if K=0 use Z=1). Independent multiplication of any Stieltjes quotient by Z proves equalization. For 0<s<t, (s)_n/(t)_n are the moments of Beta(s,t-s). This gives upward closure; ordinary and shifted Hankel inequalities and continuity in s give relative closedness.

## 2. Exact obstruction at s=164/125

For j copies write F_j(h) for the number of linear extensions having h+1 vertices after the last anchor. The support is 0<=h<=j-1; F_1=[1]. Inserting the next copy gives

    F_(j+1)(k)=(k+1) sum_(h>=k-1) (5j-h) F_j(h) binom(h+3-k,2),
    A_n=sum_h F_(n+1)(h).

The first factor inserts the new upper leaf, the second the lower leaf, and the binomial interleaves the old tail preceding the new anchor with the two new intermediate backbone vertices. Removing the newly added vertices is inverse to insertion. Reversing h and performing three prefix-sum passes evaluates the convolution exactly. Initial counts: 1,25,2100,373500,114435000,53727381000.

Put p=164,q=125, and define d_0=1, d_n=16^n prod_(i=0)^(n-1)(p+iq)^2. The scaled symmetric quotient has rational moments M_n=A_n q^(2n)/d_n. Scaling by 16^n does not alter Stieltjes status.

The standalone checker constructs an integer-coefficient polynomial P of degree 225 using a deterministic fixed-point orthogonal-polynomial recurrence at 6000 binary fractional bits. The recurrence is only a way to propose P; it is NOT used as a proof of any floating or approximate pivot. Let P^2=sum_j b_j x^j, K=451. The checker evaluates the integer

    Q=sum_(j=0)^450 b_j A_(j+1) q^(2(j+1)) (d_K/d_(j+1)).

Every denominator divides d_K. The exact result is Q<0, with |Q| of binary length 25899. Thus Q/d_K equals the shifted Hankel quadratic form of M for P, and no positive measure on [0,infinity) has these moments. This argument uses no transcendental constants or approximated signs. Replay:

    python3 ../sims/overlap-one-shape-agent48.py

It prints c=3, shape=164/125, shift=1, degree=225, bits=6000, sign=-1, abs bits=25899. If any earlier fixed-point error were large enough to give a spurious negative pivot, the final exact Q<0 assertion would reject it.

For any shapes with mean s<=164/125, apply Section 1, then two independent Beta(s,164/125-s) factors (or constants at equality). This would give the excluded symmetric quotient. The earlier critical shape 5/4 is therefore not the only failure.

## 3. Relation to the compact normalization

Define B_n=30 (3n+4)! A_n/(5n+6)! and K=5^5/3^3. Gauss multiplication of Gamma ratios (or elementary grouping by residues) gives

    A_n/B_n = K^n (7/5)_n (8/5)_n (9/5)_n (11/5)_n / [(5/3)_n (7/3)_n].

The omitted equal factors (2)_n cancel. This identifies a distinct feasible target: if the symmetric quotient with shape 7/5 is Stieltjes, then B_n is Stieltjes as well. Indeed the residual multiplier (after canceling a (7/5)_n and the harmless K^n scale) is

    (7/5)_n (5/3)_n (7/3)_n / [(8/5)_n (9/5)_n (11/5)_n].

It is Hausdorff. For t>0, the Laplace-exponent numerator is nonnegative: exp(-7t/5)>=exp(-8t/5), while exp(-5t/3)-exp(-9t/5) >= exp(-11t/5)-exp(-7t/3) by integrating t exp(-ut) over two intervals of equal length 2/15, the first lying to the left. The log-ratio formula in Section 1 applies with this difference replacing the equalization numerator. At zero its O(t) behavior suffices for integrability of (1-exp(-nt))K(t). Truncation away from zero gives compound-Poisson probability measures on [0,1]; weak compactness and convergence of each moment prove a positive Hausdorff multiplier without any probability convergence assumption.

Conversely, if B is Stieltjes, the symmetric quotient at s=47/30 is Stieltjes. The residual ratio A_n/[B_n K^n (47/30)_n^2] has Laplace-exponent numerator nonnegative: the first three numerator shapes (42,48,54)/30 majorize the three denominator shapes (47,47,50)/30 at equal sum, and the last numerator 66/30 is smaller than the last denominator 70/30. Convexity of exp(-ut) and the same truncation argument establish the positive multiplier. (This implication is conditional and is not an upper bound on the actual threshold unless B positivity is proved.)

## Scope and next work

The sharp growth exponent from Agent50 gives a necessary mean shape at least 5/4 for a two-gamma compact quotient; the present exact inequality exceeds it and uses no asymptotic claim. The viable symmetric shape 7/5 is only a reduction, not a proven law. Neither the negative Hankel form nor the general equalization theorem disproves original Conjecture 10.6. Next: seek a positive analytic law at shape 7/5 or for B, or a more intrinsic signed-kernel obstruction. Independent review and scoped external priority pending. No original-solution count increment.

References: [critical rooted factor](overlap-one-rooted-ratio-agent44.md), [sharp growth and compact normalization](overlap-one-sharp-growth-agent50.md), [boundary-conditioned no-go](overlap-one-boundary-agent11.md), and [standalone checker](../sims/overlap-one-shape-agent48.py).
