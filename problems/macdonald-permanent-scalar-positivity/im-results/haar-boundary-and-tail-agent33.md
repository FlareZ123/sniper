# Haar boundary extension and exact small-tail asymptotics

Agent33, 2026-12-03. Partial analytic theorem for S. Sra, *The Macdonald (q,t)-permanent I: Algebra and positivity*, v1 released 29 October 2026, [author page](https://suvrit.github.io/papers/macperm1/), [Hexagon 2610.00729v1](https://hexagonmath.org/2610.00729v1), Conjecture 6.1 and Problem 6.2. Independent review and external priority pending.

## Main new result

Fix an integer r>=3 and 0<q<1. Suppose

    q^(r-1) < t < q^(r-2),   r*t > 1+q+...+q^(r-2).       (1)

Then for every sufficiently large n there exists a rank-r complex Hermitian positive semidefinite n-by-n matrix with negative Macdonald (q,t)-permanent. In fact the Haar rank-r projection average is negative for every sufficiently large n. The source Theorem 4.6 uses the stronger parameter restriction r*q^(r-1)>1+...+q^(r-2), irrespective of t. Thus (1) includes the old region, its entire equality boundary, and a genuinely new open strip of q,t below that threshold. For r=3, q=2/3, t=3/5 satisfies (1) but fails the source's q restriction. Exact rational computation below certifies a negative Haar mean already in size 150.

We also evaluate the exact asymptotic ratio of the Haar mean to its positive core in the strictly subcritical regime, identifying the limiting boundary for this witness family.

## Ingredients and notation

For a partition lambda of n padded to r rows, define

    c_lambda(q,t) = product_(i,j in lambda) (q^(i-1)-t*q^(j-1))/(1-q^h_ij),
    H_n(lambda) = c_lambda(q,t) * n! * s_lambda(1^r) /
                    product_(i,j in lambda)(n+j-i).

Here h_ij is the hook length and s_lambda is the Schur polynomial. The sum of H_n(lambda) over partitions of length <=r is the Haar mean, by the source Proposition 2.4 and Lemma 4.7. For t in the stated strip, H_n(lambda)>0 for length <=r-1, and H_n(lambda)<0 for length r: precisely the first cell of row r has a negative numerator.

Write s=r-1, S=sum_(i=0)^(s-1)q^i, K=(s+1)/S. Let B_n denote the positive sum over partitions with at most s rows. Condition (1) implies Kt>1 and K*q^(s-1)>1. Put

    p_i=K*q^(i-1)-1, i=1,...,s.

These numbers are strictly positive, strictly decreasing, and sum to 1.

### Concentration of the positive core

With normalized parts x_i=lambda_i/n, uniform Stirling estimates give

    log H_n(lambda) = n*(Phi(x)-1)+O_{q,t,r}(log n)
    Phi(x) = log(q)*sum_i(i-1)x_i
             - sum_i((1+x_i)log(1+x_i)-x_i),

for all core partitions. To see the bounds explicitly, the hook denominator lies between (q;q)_infty^r and 1, each positive row product (t*q^(1-i);q)_{lambda_i} is bounded above and below by positive constants, and the Weyl dimension is between 1 and (n+r)^(r(r-1)/2). Also log(prod(n+j-i))=n log n+n*sum_i((1+x_i)log(1+x_i)-x_i)+O_r(1) by Riemann sums. The same upper estimate holds for |H_n| on all r-row partitions; zero coefficients can just be omitted. On the core simplex Phi is strictly concave, with the unique maximum at p by the Lagrange multiplier equation 1+p_i=Kq^(i-1). Rounding p*n gives an admissible partition within O_r(1/n). There are at most (n+1)^r partitions. Therefore the probability on core partitions proportional to H_n concentrates exponentially outside every fixed neighborhood of p. In particular with probability tending to one all s big rows and the gaps between consecutive big rows grow linearly with n.

### Fixed last-row insertion

For each fixed k>=1, a core partition mu in a fixed sufficiently small neighborhood of p admits

    lambda=(mu_1-k,mu_2,...,mu_s,k).

This is a partition for all sufficiently large n, and the map is injective for each k. As mu/n tends to p,

    H_n(lambda)/H_n(mu) -> z^k (a;q)_k/(q;q)_k,       (2)
    z=K*q^s, a=t*q^(-s),

where (a;q)_k=prod_(j=0)^(k-1)(1-a*q^j). Indeed:
* the ratio of the numerator row products tends to q^(s*k)(a;q)_k;
* the hook product ratio tends to (q;q)_k, using
  prod_(cells)(1-q^h)=prod_i(q;q)_(lambda_i+r-i) /
                         prod_(i<j)(1-q^(lambda_i-lambda_j+j-i));
* the dimension ratio tends to 1 by the Weyl formula, because the big rows and gaps grow linearly;
* the ratio of the content denominators (mu over lambda) tends to (1+p_1)^k=K^k, by moving k cells from row 1 to row r.

For fixed k these convergences are uniform along the concentrating core, and the ratios are bounded on a fixed sufficiently small neighborhood. Thus the sum of inserted terms divided by B_n tends to the right side of (2). All remaining r-row terms are negative, so for every fixed L

    limsup_(n->infty) E per(P_n)/B_n
      <= sum_(k=0)^L z^k (a;q)_k/(q;q)_k.            (3)

Here 1<a<1/q. If z>=1, the terms for k>=1 are negative and their factors (a;q)_k/(q;q)_k tend to a strictly negative constant. The partial sums tend to minus infinity. If z<1, the q-binomial identity yields the sum of the series

    (a*z;q)_infty/(z;q)_infty = (Kt;q)_infty/(Kq^s;q)_infty.

It is negative: Kt>1, Kt*q<Kq^s<1, so only its first numerator factor is negative. The identity follows, for instance, by comparing coefficients of f(z)(1-z)=(1-a*z)f(qz) and iterating, with f(0)=1. In either case choose a finite L making the right side of (3) strictly negative. This proves the claimed eventual negative mean, including z=1. A negative Haar mean guarantees a negative projection.

## General strictly subcritical tail theorem

More generally fix 1<=s<r such that, with K=(s+1)/(sum_(i=0)^(s-1)q^i),

    K*q^(s-1)>1 > K*q^s,   0<=t<q^(s-1).             (4)

Let B_n be the sum of H_n over partitions with at most s rows (positive). Then

    lim E per(P_n)/B_n
       = ((Kt;q)_infty/(Kq^s;q)_infty)^(r-s).        (5)

This establishes the sign of the fixed-rank Haar construction except at Kt=1 under (4). In particular all deeper strips t<=q^s give positive asymptotic means, even if the full scalar positivity question is unresolved. When q^s<t<q^(s-1) and Kt>1 the sign is negative for odd r-s, positive for even r-s.

Proof: Write ell=r-s. Map a partition lambda to the core partition mu by moving all k=sum_(j>s)lambda_j tail boxes to the first row; write nu=(lambda_(s+1),...,lambda_r). For fixed nu and concentrating mu the map is inverted uniquely by subtracting k from mu_1 and appending nu. The same hook, dimension and content ratios as above now give

    H_n(lambda)/H_n(mu) -> (K*q^s)^|nu| c_nu(q,t*q^(-s)) s_nu(1^ell).

For the hook ratio, all differences involving a big row tend to infinity; the remaining factors are exactly the tail hook product. In the dimension ratio, big-row/cross-tail factors tend to 1 while the internal tail factors give s_nu(1^ell).

Justify summation over all tails as follows. The full Phi on the r-row simplex has unique maximum at (p,0,...,0): the active derivatives equal -log K, and each inactive derivative (i-1)log q is strictly less, by Kq^s<1. Thus the sum in absolute value over lambda whose mapped mu/n stays outside a fixed small neighborhood of p is exponentially negligible relative to B_n. This follows from continuity of the mapping x->(x_1+sum_(j>s)x_j,x_2,...,x_s,0,...,0) and the uniform exponential upper bounds above. For central mu the bounded numerator and hook products, and the positive lower bound for core coefficients, give

    |c_lambda/c_mu| <= C q^(s*k).

All Weyl factors involving a big row are no larger for lambda than mu, since lambda_1 decreased and tail parts increased; other big rows are unchanged. Tail factors give exactly s_nu(1^ell), bounded by a fixed polynomial in k. The content denominator ratio is at most ((n+mu_1)/(n+1-r))^k. Choose the fixed neighborhood sufficiently small that q^s*(n+mu_1)/(n+1-r) <= rho<1 for all sufficiently large n. Therefore absolute ratios are bounded by C (k+ell+1)^(ell(ell-1)/2) rho^k. The number of tail partitions of k is polynomial in k for fixed ell, so this is a summable uniform majorant. Fixed-tail convergence and core concentration allow passage to the limit, including zero tail coefficients.

The limiting series is evaluated using Schur Cauchy with power sums p_j=(1-(t*q^(-s))^j)/(1-q^j) and the ell-variable alphabet with every entry Kq^s. Absolute convergence follows from the same geometric bound (or the hook formula), so the formal identity holds analytically for Kq^s<1:

    sum_nu (Kq^s)^|nu| c_nu(q,tq^(-s)) s_nu(1^ell)
      = product_(j>=0) ((1-Kt*q^j)/(1-Kq^(s+j)))^ell.

This proves (5).

## Exact finite witness

For q=2/3,t=3/5,r=3,n=150, the companion [script](../sims/haar_mean_exact_agent33.py) enumerates all integer partitions of n with at most three parts and computes the exact rational Haar sum divided by n! via the hook product and Weyl dimension formulas. It asserts the sign is negative and the positive-core normalized ratio lies in (-0.007751,-0.007750), using rational comparisons. Approximate ratio -0.00775074400794193. This is an existence certificate, not an explicit realization of a projection.

## Limits

The original all-rank iff conjecture is not resolved. In particular small q and deep strips require a different witness architecture; (5) explains why simply increasing n at fixed rank with Haar projections cannot solve them. External priority and independent review remain pending. A targeted search on 2026-12-03 found the source v1 and its companion probability-law paper but no published statement of (1) or (5).
