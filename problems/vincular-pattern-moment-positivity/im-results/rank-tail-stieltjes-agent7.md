# Normalized Class 1 rank tails and Stieltjes positivity for q >= 144/49

Agent 7, Issue #790, 1 December 2026. **Rigorous analytic/computer-assisted partial result; independent review and external novelty pending.** Extends the previous sufficient interval q>=8 to q>=144/49. No original conjecture completely resolved.

## 1. Statement

Let P_n(q) count permutations of [n] by occurrences of 1-23, as in the [problem dossier](../README.md), P_0=1. Put D_n=(n-1)(n-2)/2 for n>=1 and A_n=q^(-D_n)P_n. For every fixed real q>1, A_n tends to a finite L=L(q)>=1. With

    C(q)=prod_(j>=1) (1-q^(-j))^(-1),

we have the first-order asymptotic

    A_n = L + L n q^(-(n-2)) [1+C(q)(q-2)/(q-1)] + o(n q^(-n)).     (1)

For every q>=144/49, both ordinary and once-shifted Hankel matrices are strictly positive definite on every finite principal block. Consequently P_n(q) is Stieltjes throughout that entire real interval. The finite arithmetic certificate below covers a continuum of parameters, not merely sampled q values or truncated moments.

## 2. Rank deficit recurrence and exact tail asymptotic

For n>=1 let u_(n,d) be the contribution to A_n from permutations with last rank n-d, 0<=d<n; set u_(n,d)=0 outside that range. Insertion of a new final rank gives, for 0<=e<=n,

    u_(n+1,e)=sum_(d>=e) q^(-d) u_(n,d)
                 + q^(-(n-1)) sum_(d<e) u_(n,d).                    (2)

The first sum corresponds to a final ascent, the second to a descent. Initial state u_(1,0)=1. In particular a_n=u_(n,0) is nondecreasing. All u and A are polynomials with nonnegative integer coefficients in r=1/q.

First prove a uniform-in-n bound K(q) for A_n at any fixed q>1. Define weights w_0=1 and recursively

    w_d=max(1, (sum_(e<d) w_e)/(q^d-1))  (d>=1).

The first operator of (2) has weighted column sums <=w_d. The w_d have a finite common upper bound M: once q^d-1>=d holds permanently, the recursion never increases their preceding maximum. The second operator has at most n entries in each column, each of weight <=M q^(-(n-1)). Hence the weighted totals W_n satisfy W_(n+1)<=(1+Mnq^(-(n-1)))W_n. The infinite product converges, and A_n<=W_n<=K. Thus a_n tends to L>=1.

For n>=2, d>=1 define z_(n,d)=q^(n-2)u_(n,d). Its recurrence is

    z_(n+1,e)=sum_(d>=e) q^(1-d) z_(n,d) + sum_(d<e) u_(n,d),  1<=e<=n.

For d>=2 set h_d=prod_(j>=d-1)(1-q^(-j))^(-1). Telescoping h_d-h_(d+1)=q^(1-d)h_d proves

    h_d=1+sum_(k>=d) q^(1-k)h_k.

By induction 0<=z_(n,d)<=K h_d for all d>=2, even outside the support; and z_(n,1)=O(n), since its increments are bounded by K+K sum_(d>=2)q^(1-d)h_d. Consequently B_n=A_n-a_n=O(nq^(-n)), and A_n tends to L.

For each fixed d>=2, z_(n,d) tends to Lh_d. Indeed the forcing sum_(k<d)u_(n,k) tends to L, and the limsup absolute errors divided by h_d have finite supremum M'. Dominated convergence for the absolutely summable coefficients in the recurrence gives

    limsup |z_(n,d)-Lh_d|/h_d <= (1-1/h_d) M'
                                      <= (1-1/h_2)M'.

Taking the supremum implies M'=0. The d=1 recurrence now gives z_(n,1)/n -> Lh_2, since its increments tend to L+L sum_(d>=2)q^(1-d)h_d=Lh_2. Also for 2<=d<n the forcing lies between a_(n-1) and A_(n-1), while the remaining sum is <=K(h_d-1). Since h_d->1, this gives the uniform tail average

    (1/n)sum_(d=2)^(n-1) z_(n,d) -> L.

It follows that B_n/(nq^(-(n-2))) -> L(1+h_2). Finally a_(k+1)-a_k=sum_(d>=1)q^(-d)u_(k,d); its ratio to kq^(-(k-2)) tends to Lh_2/q. Summing from k=n to infinity, dominated by a constant times (1+k-n)q^(-(k-n)) after normalization, yields (L-a_n)/(nq^(-(n-2))) -> Lh_2/(q-1). Subtracting proves (1).

## 3. Gaussian Toeplitz tail and a finite-dimensional obstruction

Set t=q^(-1/2), and temporarily extend D_n=(n-1)(n-2)/2 to n=0, so that the extended A_0=t². For s=0,1 positive diagonal congruence transforms the Hankel matrix into A_(i+j+s)t^((i-j)²), with the extended A_0. For s=0 make one further congruence scaling row and column zero by 1/t. Denote the resulting matrices K_s: for s=0 the (0,0) entry is 1 and (0,j) is A_j t^(j²-1) for j>=1; all other entries are A_(i+j+s)t^((i-j)²). These formulas extend polynomially to t=0 and have nonnegative coefficients.

For fixed q>1, K_s=L T+E_s, where T_ij=t^((i-j)²) and E_s is trace class: the absolute sum of entries is finite by (1), including the exceptional row/column. The Gaussian symbol f(theta)=sum_(d in Z)t^(d²)exp(id theta) is strictly positive by the Gaussian Poisson summation formula (a sum of positive shifted Gaussians). Therefore T is bounded and bounded below on l²(N_0); this follows by integrating f against the squared modulus of a finite Fourier polynomial, and then by density. Both K_s have positive definite sufficiently remote tails. In particular a finite-dimensional Schur complement against any such invertible tail exactly controls positivity of the whole operator. A compact perturbation of L T can have only finitely many nonpositive eigenvalues, counted with multiplicity. This is a structural reduction, not a proof of positivity for all q>1. A zero Schur-complement eigenvalue can obstruct finite strict-certification.

## 4. Explicit uniform tail estimates for 0<=t<=7/12

Write Q=29/10 and R=10/29. Our claimed q>=144/49 implies q>Q. From (2), normalized outgoing weight from deficit d is <=(d+1)q^(-d)+(n-d)q^(-(n-1))<=1+nq^(-(n-1)), for q>=Q>2. The exact A_4=1+r+7r²+15r³ is <3 at r<=R, and A_1,A_2,A_3<=3. Therefore

    A_n <= 3 exp(sum_(j>=3)(j+1) R^j)
        <= 3/(1-R³(4-3R)/(1-R)²) <5.

The inequality for exp is used only with argument in [0,1). Also log h_2<=sum_(j>=1)q^(-j)/(1-q^(-j))<=q/(q-1)²<1, so h_2<3. The preceding induction gives z_(n,d)<=15 for d>=2 and z_(n,1)<=13n: its increments are <=5+15/(q-1)<13, and z_(2,1)=1. Thus B_n<=28nq^(-(n-2)). The increments a_(k+1)-a_k are bounded by

    q^(-(k-2)) [13k/q+15/(q(q-1))] <= 6k q^(-(k-2))   (k>=2).

Summing gives L-a_n<=12n q^(-(n-2)), since 6[1/(1-R)+R/(2(1-R)²)]<12. As both B_n and L-a_n are nonnegative,

    |A_n-L| <= 28n q^(-(n-2))   (n>=2).                        (3)

For i,j>=8, n=i+j+s>=16, this is <=28*16*R^14<1/6000. The absolute row sum of T is <=1+2(T0+T0^4/(1-T0^5))<3, where T0=7/12. Thus the tail of K_s differs from L T by operator norm <1/1000.

To bound the Gaussian symbol uniformly, use c=cos(theta). The first two harmonics are 1+2tc+4t^4c²-2t^4, increasing in c in [-1,1], since 4t³<1. The minimum is 1-2t+2t^4. The remaining harmonics contribute at worst -2t^9/(1-t^7). The first polynomial is decreasing in t up to T0, and the subtracted expression is increasing. Hence f>=1-2T0+2T0^4-2T0^9/(1-T0^7)>1/25. Since L>=1, the tail i,j>=8 is bounded below by 39/1000 times the identity.

## 5. Certified finite head and overlap gluing

For each s=0,1, the leading 48-by-48 block of K_s(t) is bounded below by (1/20) I for all t in [0,7/12]. This is certified by [exact integer replay](check-rank-tail-agent7.py), with no trust in floating-point eigenvalues or Cholesky. The algorithm evaluates (2) by outward rounded scaled integer arithmetic at endpoints of rational subintervals. Polynomial coefficient nonnegativity puts every entry between its left lower and right upper bound. Let M be the symmetric scaled lower endpoint matrix and d the maximum row sum of the upper-minus-lower difference, in the same integer units S=10^16. An approximate Cholesky proposes an integer lower triangular factor F of M-(S/20+d+S/1000)I, in units 10^8. The verifier checks the exact integer residual row sums <=S/1000, proving the shifted matrix is bounded below by -(S/1000)I because F F^T is PSD. The entry uncertainty has operator norm <=d/S. Thus the entire subinterval has the claimed lower bound. If a candidate factor fails, bisect the interval. Replay completed with 64 certified subintervals, 63 bisections, maximum depth 9. The floating computation only proposes factors, and all acceptance decisions are exact integer inequalities. The analytic rational inequalities used in Sections 4–5 are separately checked.

To glue head and tail, define theta_i=(pi/2) clamp((i-8)/40,0,1), phi_i=cos(theta_i), psi_i=sin(theta_i). For every finite vector v, the localized vectors phi v and psi v are supported on the certified head i<48 and certified tail i>=8 respectively. Their squared norms sum to ||v||². The error between the quadratic form on v and the sum of its localized forms has entries K_s(i,j)[1-cos(theta_i-theta_j)]. Uniformly

    |K_s(i,j)| <= 9 T0^((i-j)²)  (i!=j),

including row zero since A_j<=5 and 5/T0<9. By 1-cos x<=x²/2 and |theta_i-theta_j|<=pi |i-j|/80, its row sum is at most

    (9 pi²/(8*40²)) 2 sum_(d>=1)d² T0^(d²)
        < 27/40²,

using pi²<10 and sum d² T0^(d²)<6/5 (sum first three terms, bound the remainder from d=4 by its first term divided by 1-1/50). Thus the global quadratic form is bounded below by

    min(1/20,39/1000)-27/1600 > 0.

The finite head is not being used as a proxy for the infinite matrix: the independent analytic tail coercivity and overlap error inequality establish this bound at every order. Positive diagonal congruence and the classical Stieltjes criterion prove the stated interval theorem. QED.

## 6. Scope and continuation

This improves the previous x>=8 partial result to x>=144/49<3; the [subsequent below-two theorem](below-two-stieltjes-agent7.md) extends this to x>=49/25. All-q>1 normalized asymptotics and the compact perturbation reduction hold unconditionally, not only in the certified interval. For q close to 1 the Gaussian lower spectral bound becomes very small; sharper symbol minima, parameter-dependent L lower bounds and head-tail certificates may extend the interval. No conclusion yet for all q>=0, Class 2, or coefficientwise positivity of arbitrary Hankel minors. The full source appendix was not accessible in the previous source assessment; the author's problem list specifies the four conjectures. Novelty and independent verification of this new proof are pending.
