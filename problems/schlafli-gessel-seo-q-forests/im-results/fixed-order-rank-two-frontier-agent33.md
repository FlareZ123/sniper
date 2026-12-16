# All fixed-order large-mixed Hankel frontiers and their exact endpoint constants

Agent 33, issue #1169, 2026-12-03. Analytic companion theorem, independent review and external priority pending. The fixed-q large-rho **infinite** connectedness theorem of [Agent 25](fixed-q-rank-two-frontier-agent25.md) uses the related baseline law and rank-two perturbation, but does not state the all-fixed-order finite frontier below. This gives a new uniform fixed-order result including orders beyond eight, without determinant sign enumeration. General infinite connectedness and the original coefficientwise problem remain open.

## Statement

Let q>1, p=1/q, rho>0, 0<K<=1+rho, z>=0, h_n=product_(j=1..n-1)(z+rho q^j+q^n), n>=1, m_0=1 and m_n=K h_n for n>=1. Let H_s(k)=[h_(s+i+j)]_(0<=i,j<k) for s>=1, and H_0^phys(k)=[m_(i+j)]_(0<=i,j<k). Fix any compact interval J contained in (1,infinity).

For each fixed integer k>=3 put m=k-1 and

    A_j=q^((3j^2+j)/2) (p;p)_j,   (p;p)_j=product_(l=1..j)(1-p^l),
    C_k=q^2(q-1) F_m'(q),        F_j(X)=product_(l=0..j-1)(X-q^l),
    c_k=(A_1 A_m/C_k^2)^(1/(k-2))
       = [q^((m^2+3m-8)/2) (p;p)_m /
          ((1-p)^3 (p;p)_(m-2)^2)]^(1/(m-1)).

For sufficiently large rho uniformly on J, the following statements hold (thresholds may depend on the fixed orders and shifts).

1. For every fixed s>=1 the PSD set of H_s(k) on z>=0 is exactly [0,z_(k,s)]. The matrix is PD below its endpoint, rank k-1 there, with simple strictly downward determinant crossing, and non-PSD at EVERY larger z. Its endpoint satisfies

       z_(k,s) = q^(s-1) c_k rho^(k/(k-2)) (1+o(1)).

2. For every fixed k>=4 the unshifted physical order-k PSD set is likewise an interval [0,w_k(K)] with simple downward singular endpoint, uniformly over ALL physical K, and

       w_k(K) = q c_(k-1) rho^((k-1)/(k-3)) (1+o(1)).

   In particular w_k(K)/z_(k-1,1) -> q uniformly. Unshifted order 3 is PD on the whole z>=0 ray for all sufficiently large rho.

3. The full infinite Hankel matrix of the physical moments is TN_k exactly for 0<=z<=z_(k,1), and TP_k for 0<=z<z_(k,1). At its endpoint only the first shifted solid order-k minor vanishes. The endpoint is independent of K, the unshifted order-k block stays strictly PD even through z_(k-1,1) for k>=4, and the full Stieltjes maximum is strictly smaller. Including the established y<=u region gives the interval [0,u+v z_(k,1)] in physical coordinates. For k=8 this extends the exact TN8 statement of [Agent 33](frontier-tn8-extended-agent33.md) to all q in any fixed compact interval, once rho is sufficiently large, and for k>=9 supplies an arbitrary-order new regime.

No claim of a uniform threshold over unbounded k, or of uniqueness of ALL positive roots of the determinant, is made. The PSD crossing is unique, which suffices for TN_k.

## 1. Baseline measure and finite Newton coordinates

For z>0 put e=rho/z, d=1/z=e/rho and define L(X^n)=a_n with

    a_n=prod_(j=1..n)(1+e q^j+d q^(n+1)), n>=0.

Then h_(n+1)=z^n a_n; H_s(k) is a positive scalar and diagonal congruence of the Gram matrix of Q_r(P)=L(X^r P), r=s-1, on degrees <k. For d=0 the baseline moments S_n=prod_(j=1..n)(1+e q^j) have the probability law at q^l with weights

    w_l(e)=e^l p^(l(l-1)/2)/[(p;p)_l (-e;p)_infinity],
    (-e;p)_infinity=prod_(a>=0)(1+e p^a).

Indeed Euler's product expansion follows by expanding the convergent product and comparing coefficients in F(e)=(1+e)F(pe). The moment of degree n is F(e q^n)/F(e)=S_n. Near e=0, w_l has order e^l, with leading coefficient p^(l(l-1)/2)/(p;p)_l. Moment and differentiated-moment expansions converge locally absolutely for sufficiently small complex e: the denominator is nonzero near zero and the Gaussian p^(l(l-1)/2) dominates fixed polynomial growth in q^l. Uniformity holds on J.

The Newton polynomial F_j vanishes at q^l for l<j, with F_j(q^j)=q^(j^2)(p;p)_j. Thus for i<=j and d=0,

    Q_r(F_i F_j)=O(e^j),
    Q_r(F_i^2)=q^(ri) A_i e^i + O(e^(i+1)).

For the first variation in d, the exact product identity is

    partial_d a_n|_(d=0)=q^(n+1)(n-e partial_e) S_n.

For a polynomial P, with D=X partial_X, this yields

    partial_d L(P)|_(d=0)
       = q sum_(l>=0) [w_l(e) (DP)(q^(l+1))
                         -e w_l'(e) P(q^(l+1))].

For P=X^r F_i F_j, both P and DP vanish at q^(l+1) if l+1<min(i,j). It follows that the derivative is O(e^max(i-1,0)) for i<=j. The critical pair i=1,j=m has at e=0 the nonzero derivative

    q (D[X^r F_1 F_m])(q)=q^r C_k.

Here F_1(q)=q-1, F_m(q)=0 and F_m has a simple zero at q. Finally all higher-order terms in d are O(d^2), since the moment entries are finite polynomials and the order, r, and J are fixed. These estimates are uniform as e,d->0, including bounded first derivatives of the finite polynomial remainders with respect to the scaled parameters.

## 2. Rank-two limit and permanent exclusion

Write z=L0 rho^(k/(k-2)), eta=rho^(-1/(k-2)), so e=eta^2/L0, d=eta^k/L0. Congruence by the Newton basis scaled by e^(-i/2) gives entries

    G_ij=e^(-(i+j)/2) Q_r(F_i F_j).

The baseline part tends to diagonal diag(q^(ri) A_i). For i<=j the first variation has eta exponent at least k+2 max(i-1,0)-i-j. For i=0 this is k-j>=1; for i>=1 it is k+i-j-2>=i-1, with equality zero exactly for i=1,j=k-1. Higher terms have exponent at least 2k-i-j>=2. Thus the limit matrix is diagonal except for the symmetric pair of entries (1,m),(m,1), both equal to

    q^r C_k L0^((k-2)/2).

All entries, after the substitution, are finite sums of nonnegative integer eta powers times analytic functions of L0>0 and q>1. Hence convergence is locally uniform in C^1 in L0, uniformly for q in J. The exceptional 2-by-2 block is PD precisely for L0<q^r c_k, singular with one-dimensional kernel at equality, and indefinite above. The displayed value of c_k follows either directly from F_m'(q) or from

    C_k^2=q^(m^2-m+6)(1-p)^4 (p;p)_(m-2)^2.

Its determinant has strictly negative L0 derivative at the unique positive zero; all other diagonal entries are positive. Choose a sufficiently small fixed relative neighborhood of q^r c_k; by compactness in q, the (k-1)-dimensional leading block is uniformly PD there and the determinant is strictly decreasing throughout for large rho. The two endpoint signs force exactly one simple crossing in this neighborhood.

We must exclude distant reentry and establish positivity all the way down to z=0. First suppose z/rho->infinity, e->0, and L0->0. Set W=d/e^(k/2)=L0^((k-2)/2). The estimates of Section 1 give G tending to its strictly positive diagonal: the first variation is O(W) since k/2+max(i-1,0)-(i+j)/2>=0, and the remainder is O(W^2 e) since k-(i+j)/2>=1. For L0 in a compact subset of (0,infinity) separated from its critical value, use the limit matrix.

If L0->infinity, W->infinity and d/e=1/rho->0. In the *unscaled* two-dimensional subspace spanned by F_1,F_m we have

    Q_r(F_1^2) = q^r A_1 e (1+o(1)),
    Q_r(F_1F_m) = q^r C_k d (1+o(1)),
    Q_r(F_m^2) = O(e^m+d e^(m-1)+d^2).

The off-diagonal error is O(e^m+d e+d^2), and e^m/d=e^((k-2)/2)/W->0. The product of diagonals divided by d^2 is O(W^(-2)+e^m/d+e)->0. The determinant on this subspace is therefore strictly negative, irrespective of the sign of the high diagonal. This excludes every sufficiently distant upper point, not just another sampled root.

For z/rho bounded, set c=z+rho and u=z/c. Scale h_(n+1) by c^n. Its baseline d=0 in this scale is M_n(u)=prod_(j=1..n)(u+(1-u)q^j); the actual extra term in each factor is q^(n+1)/c. On any compact u-interval [0,u_0] with u_0<1, this baseline is strictly positive on all fixed shifted polynomial spaces: for u>0 it is the law of u X where X has the preceding lattice law at e=(1-u)/u; at u=0 it is the lognormal with log-mean (log q)/2 and log-variance log q. The baseline Gram matrix in monomial coordinates is continuous in u and q and has a strictly positive uniform smallest eigenvalue on the compact set. The actual matrices converge uniformly to it as rho->infinity, including z=0.

These arguments prove uniform positivity below the crossing neighborhood and uniform failure above it by the subsequence principle: any sequence violating either assertion with rho->infinity and q in J has a subsequence in the bounded z/rho case or in the e->0 case, and in the latter case L0 tends to zero, a positive finite limit, or infinity. Each alternative contradicts the relevant estimate. Together with the local derivative proof this proves assertion 1, including simplicity and the full PSD interval.

## 3. Unshifted physical block and exact mass separation

For order k>=4 let k'=k-1 and m'=k'-1, and use z=L0 rho^(k'/(k'-2)). After scaling physical moments by z^n, the functional M has M(1)=1 and M(X^n)=alpha L(X^(n-1)) for n>=1, alpha=K/z. Use the basis 1 and alpha^(-1/2)e^(-i/2) X F_i, 0<=i<=m'. The bottom block is exactly G of Section 2 for order k' and r=1, and the cross entries are

    sqrt(alpha) e^(-i/2) L(F_i).

Since alpha<= (1+1/rho)e and L(F_i)=O(e^i+d+d^2), these cross entries tend to zero uniformly over physical K whenever W'=d/e^(k'/2) is bounded. Indeed d e^(-i/2)=O(W' sqrt(e)) and the other terms are smaller. The same convergence holds in C^1 in L0 on compact positive intervals: K/rho is an independent bounded parameter and sqrt(alpha)=sqrt(K/rho) sqrt(e). The limiting matrix is the direct sum of 1 and the order-k' rank-two matrix with r=1. The local simple crossing is at L0=q c_(k-1), uniformly over K; the lower distant case W'->0 is strictly PD by the same estimates. The upper distant case W'->infinity is excluded by exactly the permanent two-dimensional witness of Section 2 in the bottom block, without any condition on K beyond positivity.

For z/rho bounded, scale by c=z+rho as above and put alpha'=K/c. Use basis 1 and (alpha')^(-1/2) X^i for 1<=i<k. At a limit rho->infinity, 0<=alpha'<=1-u<=1. The unscaled baseline positive-mass law is the probability law mu_u with moments prod_(j=0..n-1)(u+(1-u)q^j) (for u>0 a u-scaled lattice law at e=(1-u)/(qu); for u=0 a lognormal of log-mean -(log q)/2 and log-variance log q). The full baseline is (1-alpha') atom_0+alpha' mu_u. It is strictly PD if alpha'>0; at alpha'=0 the scaled matrix has the direct sum of 1 and the strictly PD positive-degree block of mu_u. All scaled entries extend continuously to alpha'=0, so compactness gives uniform PD on the limiting set and for all sufficiently large rho. This proves assertion 2. For order k=3 the same e->0 argument uses k'=2 and d/e=1/rho->0; all scaled first variation terms tend to zero, and higher terms vanish as well. Hence the unshifted third block is strictly PD for every z>=0 for sufficiently large rho. Lower orders follow by restriction.

## 4. Arbitrary-gap finite-order conclusion

Since k/(k-2) strictly decreases in k, the endpoints z_(k,1) are strictly ordered for any fixed collection of orders when rho is large. Assertion 2 in fact gives w_k(K)>z_(k-1,1) for k>=4, uniformly over K, because their ratio tends to q>1 uniformly on J.

For every s>=1 the exact horizontal shift identity in normalized notation is

    B_(s+1)(rho,z)= B_s(rho,pz) + (rho+pz) p^s D_p B_s(rho,pz) D_p,

where B_s[i,j]=p^((i-j)^2) L_(s+i+j), L_n=prod_(j<n)(1+rho p^j+z p^n), and D_p=diag(p^i). Restrict this equality to leading k-by-k blocks; it follows directly by splitting off the j=n factor of L_(n+1). The coefficients are positive for rho>0. Repeated descent from the first shifted block at p^(s-1) z proves that every shifted block of order k is strictly PD for z<=z_(k,1) if s>=2, even at the endpoint. All lower shifted orders are PD there, including the first shifted lower orders, by their strictly larger endpoints (order two follows from the known TP2 inequality, or direct restriction of the PD order-three block at its larger endpoint). The unshifted blocks follow from assertion 2 and its lower-order consequences.

Thus all solid minors of orders <=k are strictly positive in the interior, and only the first shifted order-k solid minor vanishes at the endpoint. Use the finite-order solid-minor criterion proved in [TN4, Section 5](frontier-tn4-agent8.md) to infer TP_k for arbitrary gaps, then continuity for TN_k at the endpoint. Every point above z_(k,1) has a non-PSD first shifted order-k block, hence a negative principal minor of size <=k, and cannot be TN_k. A full Stieltjes law here has unbounded support by superexponential moment growth, so cannot have a singular finite shifted section; closedness of the full feasible set makes its attained maximum strictly smaller. This proves assertion 3.

## 5. Relation to the infinite boundary and remaining work

The constant has the large-order expansion (fixed q, or uniformly on J)

    log_q c_k = (k+3)/2 + O_J(1/k).

In fact dividing the exponent (m^2+3m-8)/2 by m-1 gives (m+4)/2-2/(m-1); the product ratio contributes a bounded logarithm divided by m-1. The fixed-order formula formally predicts log_q(z_(k,1)/rho)=2 log_q(rho)/(k-2)+(k+3)/2+O_J(1/k). Its formal minimum near k-2=2 sqrt(log_q rho) agrees with the infinite-boundary 5/2 offset in Agent25's theorem. This is a useful structural link, NOT a valid interchange of the fixed-k and large-rho limits. Uniform growing-order estimates are a distinct next obligation.

The [exact replay](../sims/check-fixed-order-rank-two-agent33.py) checks 2415 scaled Gram entries, using rational q=5/4,3/2,2,5,11, every k=3..9, r=0,1,3, at L0=1. Direct integer-power polynomial multiplication checks absence of negative eta exponents and the entire claimed limit matrix. These are supplementary exact identities; the analytic argument proves all fixed k,s and real q without relying on the sample checks. No independent review, formal Lean proof, or original-problem count increment is claimed.
