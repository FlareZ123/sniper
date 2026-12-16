# Analytic four-ball covariance certificate through Walsh radius 1/10

Agent 7, 2026-11-30. Candidate analytic partial theorem, independent review pending. This strengthens the [earlier radius 1/50](uniform-neighborhood-covariance-agent7.md) and overlaps the existing [compact-interior tetrahedral cover](compact-interior-tetra-cover-agent7.md) at its inner boundary.

## Theorem

At q=log_2(3), let lambda be any probability on the four sign triples sigma with product +1, x_j=E_lambda sigma_j, and H_q(lambda) the weighted four-ball constant in [the exact scalar reduction](pair-symmetric-four-ball-agent7.md). If max_j |x_j|<=1/10, then

    H_q(lambda) <= 1 - (x_1^2+x_2^2+x_3^2)/500.

Thus the entire closed polytope 1/20<=lambda_i<=9/20 is covered by valid certificates: if max |x_j|<=1/10 use this theorem, otherwise use the completed tetrahedral cover. Uniform weights have H_q=1; every other profile in that closed polytope has H_q<1. The remaining boundary collars have not been exhausted, notwithstanding the separate existential boundary-neighborhood theorem.

## Proof

Write r=2/q, s=1/q, p=q/(q-1)=1/(1-s). Let e=max |x_j|<=1/10. The covariance of the signs has diagonal d_j=1-x_j^2 and off-diagonal c_ij=x_k-x_i x_j for distinct i,j,k. Set gamma_ij=|c_ij|/sqrt(d_i d_j) and gamma=max gamma_ij. Then

    gamma <= e/(1-e) <= 1/9,
    sum_{i<j} gamma_ij^2 <= (1-e)^(-2) sum_j x_j^2.

The first follows from |c_ij|<=e+e^2 and d_j>=1-e^2. For the second, the vector of off-diagonal numerators has Euclidean norm <=||x||_2+||(x_2 x_3,x_1 x_3,x_1 x_2)||_2 <=(1+e)||x||_2; divide by 1-e^2.

For a scalar row u, the arithmetic mean of the four half-sums is an admissible center. Jensen for q/2<1 bounds the optimized scalar cost F_lambda(u) by 2^(-q) Q^(1/r), where

    a_j=d_j^(q/2)|u_j|^q, A=sum a_j,
    Q=sum a_j^r+2 sum_{i<j} gamma_ij(a_i a_j)^s.

If a_j=a=max a_i>0, write the other two a_i/a=t,v in [0,1]. Define J(t)=(1+t)^r-1-t^r. Convexity yields (1+t+v)^r+1 >= (1+t)^r+(1+v)^r, so the mixing penalty A^r-sum a_i^r is at least a^r(J(t)+J(v)). Also 2(tv)^s<=t^r+v^r. Consequently

    (Q-A^r)/a^r <= sum_{i!=j} [2 gamma_ij t_i^s + gamma t_i^r - J(t_i)].

The essential improvement over the previous uniform mixing bound is to use the stronger penalty at small t_i, and show that intermediate and large ratios cannot produce a positive correction.

Put T=1/24, k=r-(1+gamma)T^(r-1). We claim for every 0<=b<=gamma and 0<=t<=1,

    2 b t^s+gamma t^r-J(t) <= C b^p,
    C=(1-s)2^p(s/k)^(p-1).

For t<=T, convexity gives J(t)>=r t-t^r, and hence the left side is <=2 b t^s-k t. Maximizing over t>=0 yields C b^p (zero at b=0).

For T<=t<=1/2, it suffices to show 2 gamma t^(s-1)+(1+gamma)t^(r-1)<=r, using the same convexity bound. This expression is convex in log t, so check only the two endpoints. The exact bounds below prove both. For 1/2<=t<=1, J(t)>=kappa t with kappa=2^r-2, since J is concave on [0,1] and J(0)=0. Now it suffices to show 2 gamma t^(s-1)+gamma t^(r-1)<=kappa; again the expression is convex in log t and both endpoints satisfy the bound. Thus on the full range t>=T the correction is nonpositive.

We obtain

    Q <= A^r+C a^r sum_{i!=j} gamma_ij^p,
    Q^(1/r) <= A+(C/r)a sum_{i!=j} gamma_ij^p,

using concavity and a<=A. Adding nonnegative corrections for the other two a_i gives the diagonal certificate

    F_lambda(u) <= 2^(-q) sum_j d_j^(q/2)|u_j|^q [1+(C/r) sum_{i!=j} gamma_ij^p].

Summation over rows and the unit-ball constraints, followed by (1-x_j^2)^(q/2)<=1-x_j^2/r, yields

    H_q(lambda) <= 1 - (sum_j x_j^2-2 C sum_{i<j} gamma_ij^p)/(3r).

## Exact constants

Use 19/12<q<27/17, so 17/27<s<12/19, 34/27<r<24/19 and 27/10<p<19/7. In particular:

    T^(s-1) <= 24^(10/27) < 13/4,
    T^(r-1) <= 24^(-7/27) < 4/9,
    (1/2)^(s-1) <= 2^(10/27) < 13/10,
    (1/2)^(r-1) <= 2^(-7/27) < 17/20,
    kappa > 7/18.

For the intermediate ratios the two endpoint bounds are respectively (2/9)(13/4)+(10/9)(4/9) and (2/9)(13/10)+(10/9)(17/20), both <34/27. For large ratios the two bounds are (2/9)(13/10)+(1/9)(17/20) and 1/3, both <7/18.

Also k>=62/81, s/k<5/6, 2^p<20/3, (5/6)^(17/10)<3/4, and 1-s<=10/27. Hence C<=50/27. Because gamma<=1/9 and p-2>7/10, gamma^(p-2)<13/60 (if gamma=0 the correction is zero). Therefore

    2 C sum gamma_ij^p <= (6500/6561) sum x_j^2.

Since r<4/3, the loss coefficient is >=61/(4*6561)>1/500. This completes the proof, with equality at the origin attained by disjoint unit supports.

All numerical comparisons here are rational after raising to the indicated integer powers; [the standard-library check](central-covariance-radius-agent7.py) is only a convenient exact replay. The actual mathematical argument is analytic. No floating-point sample or unchecked proposal is used.

## Remaining sharp-endpoint obligation

The central estimate now meets the inner edge of the previously certified compact-interior tetrahedral cover. All possible counterexamples have min lambda_i<1/20 or max lambda_i>9/20 (and all components positive with max<1/2). The earlier full boundary-neighborhood theorem excludes an unspecified collar of the boundary, but that width is not yet certified to reach these outer limits. A full endpoint proof requires a quantitative overlap or new boundary-scaled certificates. No new internally verified original-problem count.
