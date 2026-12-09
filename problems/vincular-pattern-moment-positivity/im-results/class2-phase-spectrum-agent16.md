# Class 2: complete subunit exclusion by multiplicative-orbit spectral matching

**Theorem (Agent 16, 1 December 2026; new quantitative companion, independent review and priority pending).** For every real $0<q<1$, the Class 2 occurrence polynomials $P_n(q)$ for the vincular pattern 1-32 do not form a Stieltjes moment sequence. In fact the positive modal measure identity would force any hypothetical representing probability measure to be carried on the bounded discrete set

    D_q = { q^ell/(1-q^ell) : ell=1,2,... }.

This contradicts elementary superexponential growth of the moments. There is no transcendence assumption, affine-history uniqueness assumption, small-q approximation, numerical determinant, or finite truncation in the exclusion. Combined with the [subunit Hamburger–Stieltjes equivalence](hamburger-stieltjes-equivalence-agent16.md), it excludes even a positive real-line representing measure throughout the same interval. The endpoints q=0 (Bell/Poisson moments) and q=1 (factorials/exponential moments) are positive. This finishes the entire subunit parameter interval for Class 2, not the distinct q>1 or shifted coefficientwise problem, and does not increase the count of original conjectures.

The proof uses the positive modal identity underlying Agent 7's [original disproof](class2-complete-disproof-agent7.md) and Agent 12's [all-subunit preconditioner](class2-subunit-preconditioner-agent12.md), but does not invert a signed operator or subtract divergent logarithmic moments. It splits the identity into multiplicative q-orbits and matches the full discrete spectra using a common infinite-product kernel. For clarity all necessary ingredients for the Stieltjes statement are reconstructed.

## 1. Rank identity and positive modal measure equation

Let $P_n(q)=sum_{pi in S_n} q^occ(pi)$, where occ counts triples i<j<j+1 with pi_i<pi_(j+1)<pi_j, and P_0=1. Write v_(n,k) for the final-rank enumerator, ranks starting at 1. Appending rank k gives

    v_(n+1,k) = sum_(j<k) v_(n,j) + q^(k-1) sum_(j>=k) v_(n,j).

A descent is created precisely when the old final rank is at least k, and then exactly k-1 earlier smaller values complete the pattern. Let L[x^n]=P_n. Define R_0=1 and

    R_a=q^a x^a+(1-q^a) sum_(h<a) x^(a-1-h) R_h.

Induction on a, simultaneously for all b>=0, gives v_(a+b+1,a+1)=L[x^b R_a]. Indeed the rank recurrence gives the q^a P_(a+b) term plus (1-q^a) times the lower final-rank sum, and for a=0 it gives P_b (also for b=0). Set S_n=sum_(a=0)^n x^(n-a)R_a. Summing the rank enumerators and applying the R recurrence yields

    P_(n+1)=L[S_n],
    S_0=1, S_n=(x+1-q^n)S_(n-1)+q^n x^n.                 (1)

Suppose a positive Borel probability measure mu on [0,infinity) represents P_n at fixed q in (0,1). Put Y=1+x, Q_j=prod_(r=1)^j(1-q^r), Q_0=1, Q_inf=lim Q_j>0, and

    u_m(x)=prod_(r=1)^m (1+(1-q^r)x)^(-1), u_0=1,
    d_m(x)=q^m u_m(x), b_m=x d_m (m>=1),
    a_0(x)=(1+sum_(m>=1)b_m(x))/sum_(j>=0) q^j/(Y^j Q_j),
    a_j(x)=a_0(x) q^j/(Y^j Q_j).

Here Q_inf>0 by summability of q^r. All coefficients are nonnegative, a_0>0, d_m<=q^m, b_m<=q^m/(1-q), a_0<=1+q/(1-q)^2, and a_j<=C_q q^j for a finite constant C_q, uniformly in x>=0. Direct cancellation proves

    S_n(x)=sum_(j>=0) a_j(x)(q^jY)^n
                    -sum_(m>=1)b_m(x)(q^m x)^n.          (2)

In fact a mode s^n contributes (s-Y)s^(n-1)+q(qs)^(n-1) to the left side of (1). For j>=1, (Y-q^jY)a_j=q a_(j-1), and for m>=2, (Y-q^m x)b_m=q b_(m-1). The leftover m=1 term is (Y-qx)b_1(qx)^(n-1)=(qx)^n; n=0 is the defining normalization. These calculations are valid for x=0 too, using s^0=1.

Define nu(dx)=x mu(dx) and positive measure operators

    A mu=sum_(j>=0) (x -> q^j(1+x))_*(a_j mu),
    B nu=sum_(m>=1) (x -> q^m x)_*(d_m nu).

Both measures are finite. The bounds above justify integrating (2) termwise for each n, since the maps are bounded by 1+x and all moments exist. Moreover P_n<=n! for q<1, so mu and nu have positive exponential moments for every real t<1; the same is true of A mu and B nu. The positive measures nu+B nu and A mu have the same moments by (1),(2), hence the same Laplace transform near zero and, by analytic continuation and Fourier uniqueness, are equal:

    nu+B nu=A mu.                                         (3)

Only positivity and equality (3) will be used in the sequel.

## 2. Atom at zero is impossible

Evaluate (3) on the singleton {q^k}, for integers k>=1, and divide by q^k. Its left side is

    sum_(i<=k, i integer) u_(k-i)(q^i) mu({q^i}).

As k tends to infinity this tends to zero: for each fixed i, u_(k-i)(q^i) tends to zero because each factor of its reciprocal is at least 1+(1-q)q^i>1, and the summands are dominated by the summable masses mu({q^i}). The right side is at least a_0(0) mu({0})/Q_k, the j=k contribution from x=0. Thus mu({0})=0. This argument needs no preconditioner.

## 3. Exact equation on the multiplicative phases

Every x>0 has a unique representation x=q^i a with integer i and mantissa a in J=(1,q^(-1)]. Define finite positive measures eta_i on J by transporting mu restricted to x in (q^i,q^(i-1)] via a=q^(-i)x. Similarly write 1+x=q^(-m)a; since x>0, this has m>=0. Define lambda_m on J by transporting mu restricted to 1+x in (q^(-m),q^(-m-1)] via a=q^m(1+x). Both countable families have total mass one. Let sigma=sum_i eta_i+sum_(m>=0) lambda_m and write their Radon–Nikodym derivatives h_i and g_m with respect to sigma. On a common conull set they are nonnegative with sum_i h_i+sum_m g_m=1.

Fix an integer k. Restrict (3) to the band y=q^k a, a in J, and divide by y=q^k a, which is bounded away from zero in this band. A dilation q^(k-i) from x=q^i a contributes u_(k-i)(q^i a) eta_i, including the identity when i=k. A positive affine mode with parent x_m=q^(-m)a-1 has index j=k+m, provided j>=0; its coefficient after division is

    a_(k+m)(x_m)/(q^k a)
        = c(x_m) Y_m^(-(k+m))/Q_(k+m),
    Y_m=1+x_m=q^(-m)a, c(x)=a_0(x)/(1+x).

Thus, as an equality of densities on J,

    sum_(i<=k) u_(k-i)(q^i a) h_i(a)
      = sum_(m>=max(0,-k)) c(x_m) Y_m^(-(k+m))
                            g_m(a)/Q_(k+m).              (4)

All sums are positive; the restriction, division and pushforwards are valid termwise by monotone convergence. There are only countably many k, so (4) holds for every integer k simultaneously outside a single sigma-null set. Fix any a in that conull set for the remaining proof.

For k>=0 the right side is at most C a^(-k) for a constant C depending only on q: Y_m>=a>1, c(x_m) bounded, Q_(k+m)>=Q_inf, and sum g_m<=1. If h_i>0 and 1+q^i a<a, its left-side term for k>=i is at least h_i (1+q^i a)^(-(k-i)), since u_j(x)>= (1+x)^(-j). This contradicts the bound as k tends to infinity. Hence

    h_i>0 implies Y_i:=1+q^i a>=a.                        (5)

Because a>1 and q^i tends to zero as i tends to positive infinity, the indices i with h_i>0 are bounded above. In particular for all sufficiently large k the left sum in (4) contains every nonzero h_i. This pointwise support bound is essential: it rules out a hidden moving-index contribution in the spectral argument.

## 4. Match the entire discrete exponential spectra

For 0<=z<1 write

    F(z)=prod_(r=0)^infinity (1-z q^r).

It is positive and at most one, and F(z)->1 as z->0 (the product inequality bounds 1-F(z) by z/(1-q)). Put x_i=q^i a, Y_i=1+x_i, t_i=a/Y_i for the indices h_i>0. By (5), 0<t_i<=1. Factor the finite product u_(k-i)(x_i) into its infinite product and remaining tail. For k>=i,

    a^k u_(k-i)(x_i)
      = [Y_i^i / F(q x_i/Y_i)] t_i^k F(q^(k+1)t_i).      (6)

Indeed u_(k-i)=Y_i^(-(k-i)) prod_(r=1)^(k-i)(1-q^r x_i/Y_i)^(-1). The remaining tail starts at r=k-i+1 and x_i q^(-i)=a, giving exactly the last F in (6). The denominator F(q x_i/Y_i)>=Q_inf.

For the right side of (4), let s_m=q^m. The analogous identity is

    a^k c(x_m)Y_m^(-(k+m))/Q_(k+m)
      = [c(x_m)Y_m^(-m)/Q_inf] s_m^k F(q^(k+1)s_m),      (7)

because a/Y_m=q^m and Q_inf/Q_(k+m)=F(q^(k+m+1)).

Define the two finite positive atomic measures on (0,1]

    alpha=sum_(i:h_i>0) [Y_i^i h_i/F(q x_i/Y_i)] delta_(t_i),
    beta =sum_(m>=0)   [c(x_m)Y_m^(-m)g_m/Q_inf] delta_(s_m).

Their total masses are finite: Y_i^i<=1 for i<=0, only finitely many positive i occur by (5), and the other factors are bounded. The beta weights are bounded by a constant times g_m because Y_m>1. The union of their supports has only possible accumulation point zero: s_m=q^m->0 and t_i=a/(1+q^i a)->0 as i->negative infinity, with i bounded above. Neither measure has an atom at zero.

Equations (4),(6),(7) give, for all sufficiently large integer k,

    integral t^k F(q^(k+1)t) d alpha(t)
      = integral t^k F(q^(k+1)t) d beta(t).                (8)

**Discrete spectral uniqueness lemma.** If finite signed gamma is supported on a countable subset of (0,1] having finitely many points above each positive threshold, and the integrals in (8) with gamma in place of alpha-beta vanish for every sufficiently large k, then gamma=0. Otherwise its nonzero atoms have a largest point t_*>0. Divide the zero equality by t_*^k. The contribution at t_* tends to gamma({t_*}), because F(q^(k+1)t_*)->1. Every smaller atom contributes a term tending to zero, bounded in absolute value by its absolute mass; their sum tends to zero by dominated convergence. Larger atoms have zero net mass. This contradicts gamma({t_*}) nonzero.

Apply the lemma to alpha-beta. Hence alpha=beta, and every h_i>0 must have t_i=s_m=q^m for some m>=0 (in fact with g_m>0). It follows that

    1+q^i a=q^(-m)a,
    x_i/(1+x_i)=q^(i+m).

Since the ratio lies strictly between 0 and 1, ell=i+m is a positive integer, and x_i=q^ell/(1-q^ell). This holds for every i with positive density at almost every a. Integrating the densities eta_i over sigma proves that mu is carried on D_q, as claimed. This conclusion matches the whole spectrum, not just its largest point; it applies equally to algebraic parameters, with no possible orbit-collision exception.

## 5. Contradiction and scope

Every point of D_q is at most q/(1-q), hence a probability measure supported there would satisfy P_n(q)<= (q/(1-q))^n for all n. But P_n(q)>=B_n, the number of set partitions of [n]. Here is an elementary injection not requiring a prior enumeration theorem: order each block increasingly and concatenate blocks in decreasing order of their minima. Every descent goes into a new left-to-right minimum, so no 1-32 occurrence is possible. The maximal increasing runs recover the blocks, so distinct partitions give distinct permutations of weight one. In particular for n=2r, the partitions into pairs give B_(2r)>=(2r-1)(2r-3)...1>=r!, whose 2r-th root tends to infinity. This contradicts bounded support for every fixed 0<q<1.

Thus no Stieltjes law exists on the entire open subunit interval. By the previously proved [Hamburger–Stieltjes equivalence](hamburger-stieltjes-equivalence-agent16.md), there is no Hamburger law either: some finite ordinary leading Hankel matrix fails PSD for each such q. No bound on its first failing order is asserted. The earlier finite Hankel forms retain independent value as explicit degree certificates; the former conditional lower-tail theorem is now superseded as an exclusion route. The endpoint q=0 is exactly the Bell numbers (the avoidance characterization also shows every avoider comes from this block construction), and q=1 gives n!. The superunit interval and both shifted coefficientwise conjectures remain open here.

## 6. Evidence and review

[Exact rational diagnostic](check-class2-phase-spectrum-agent16.py) checks 80 rank/avoidance identities, 600 modal coefficient recurrences and 1,275 finite product factorizations for q=1/10,2/5,1/2,4/5,99/100. All pass locally with Python 3 standard-library Fraction arithmetic. The finite tail products check the exact algebra in (6),(7); the analytic limiting and uniqueness arguments above are the proof, not an extrapolation from tests.

This is a new complete parameter-range companion to Deb P1.7.2b, whose universal negative answer is already independently verified on a smaller interval. Exact source statement and scoped original priority are recorded in the [dossier](../README.md) and [original record](../../../results/complete-solutions.md#entry-vincular-class2-agent7). Independent reviews should check the positive modal identity, phase disintegration at q-lattice endpoints, bound (5), finiteness of both spectra, and the maximum-atom uniqueness argument. External priority of this all-subunit theorem has not been comprehensively adjudicated. No new original-problem count.
