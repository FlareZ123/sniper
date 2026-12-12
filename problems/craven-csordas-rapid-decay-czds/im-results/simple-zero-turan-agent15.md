# Simple-zero order-zero multipliers with uniform Turán ratio arbitrarily close to 4 and unbounded amplification

Agent 15, 2026-12-12. **Companion theorem, not a new original-problem count.** The literal 2004 P4.16 is already prior-implied false (see [A7](review-b-agent7.md)); [A87](review-b-simple-zero-agent87.md) has independently given an explicit simple-zero example, and [A7](simple-zero-amplification-agent7.md) a generic order-zero example and arbitrary coefficient envelopes. The new assertion here is the simultaneous explicit construction and quantitative uniform lower bound on *all* multiplier Turán ratios, with sharp limiting value 4 for this family.

## Theorem

For every real c with 0<c<4, there is an explicitly specified sequence gamma=(gamma_k)_{k>=0} with all of the following properties:

1. gamma_0=1, gamma_k>0 for all k; gamma is a multiplier sequence (Pólya–Schur).
2. Its EGF Phi belongs to LP-I+, has order zero, and all its zeros are simple and strictly negative.
3. lim gamma_k^(1/k)=0, and gamma_k²/(gamma_{k-1}gamma_{k+1})>c for every k>=1, with liminf of these ratios exactly 4.
4. For every integer D>=1 there is a real polynomial f having exactly two nonreal roots, both simple, all other roots simple and negative, for which the coefficientwise diagonal T_gamma f has at least 2D nonreal roots (counted with multiplicities). The f may be taken to have rational coefficients.

In particular no uniform Turán-ratio constant strictly below 4, even with simplicity, order zero and kth-root decay imposed, can guarantee CZDS or any finite bound on the number of nonreal output roots from one conjugate input pair. This does **not** settle the boundary constant 4 or assert that the stronger rapidly-decreasing definition in the 2004 survey is contradicted.

## 1. Explicit product and decay

Choose an integer M>=1 such that 4(M+1)/(M+2)>c. Choose an integer K>=1 sufficiently large as specified by the two explicit inequalities in §2. Put

    q_j = 2^(-K j²),  j>=1.
    G_j = {q_j}                 (1<=j<=M)
    G_j = {q_j, q_j(1+q_j)}     (j>M).

Flatten the groups in descending order into b_1>b_2>...>0 and let

    Phi(z) = product_{i>=1}(1+b_i z) = sum_{k>=0} a_k z^k,
    gamma_k = k! a_k.

Each group has at most two members and its maximum is at most 2q_j. The maximum of G_{j+1} divided by the minimum of G_j is at most

    r_j = 2*2^(-K(2j+1)) <= r := 2*2^(-3K).

Thus all parameters are distinct, and for K>=1 groups are strictly separated. The parameters are summable, so the product converges uniformly on compact sets, with zeros precisely -1/b_i, all simple, because away from the zero of any one factor the absolutely convergent product of the other nonzero factors does not vanish. Its finite partial products have only negative zeros, proving LP-I+ and the multiplier property by Pólya–Schur. All a_k are strictly positive elementary symmetric sums. Also, for R>=2,

    log max_{|z|<=R}|Phi(z)| <= 2 sum_{j>=1} log(1+2R q_j).

With L=ceil(sqrt(log(2R)/(K log 2))), the first L summands are O(log R) each, and 2R q_{L+1}<=1; the tail is O(1) using log(1+x)<=x and the geometric upper bound on the successive q ratios. Therefore log max |Phi|=O((log R)^(3/2)), proving order zero.

For kth-root decay, fix m>=1, write the first m-factor polynomial as sum_{i=0}^m p_i z^i and S_m=sum_{i>m}b_i>0. The tail elementary symmetric sums satisfy l! e_l<=S_m^l by expansion of the ordered distinct-tuples part of S_m^l. Thus for k>=m,

    gamma_k <= S_m^k sum_{i=0}^m (k)_i p_i S_m^(-i),

where (k)_i=k!/(k-i)!. The sum is polynomially bounded in k for fixed m. Take limsup kth roots, then m->infinity; S_m->0 proves the limit.

## 2. Uniform Turán ratios

Define P_k=product_{i<=k}b_i with P_0=1. For k>=1 put U_k=sum_{i<=k}1/b_i and V_k=sum_{i>k}b_i. Since every group has at most two members and ratios across successive groups are at most r, summing over groups, including the possibly partial current group, gives

    U_k <= 2/((1-r)b_k),      V_k <= 2b_{k+1}/(1-r).

For example, the inverse parameters of the group l steps earlier than the one containing b_k are each at most r^l/b_k; the forward estimate is identical starting at b_{k+1}. For every t>0, positivity of the coefficients gives

    1 <= a_k/P_k <= Phi(t)/(P_k t^k)
      = product_{i<=k}(1+1/(b_i t)) product_{i>k}(1+b_i t)
      <= exp(U_k/t + V_k t).

At t=1/b_k this yields a_k<=C P_k with C=exp(4/(1-r))<=e^8, since r<=1/2. This bound also holds at k=0. When k is a group boundary, i.e. b_k and b_{k+1} belong to different groups, take t=1/sqrt(b_k b_{k+1}); now

    a_k <= E P_k,  E=exp(4 sqrt(r)/(1-r)).

At k=0 the same bound holds because a_0=P_0=1.

Writing R_k=gamma_k²/(gamma_{k-1}gamma_{k+1})=(k/(k+1))*a_k²/(a_{k-1}a_{k+1}), the two cases are:

* Boundary k>=1: a_{k-1}<=C P_k/b_k and a_{k+1}<=C P_k b_{k+1}, while a_k>=P_k. Hence R_k>=(1/2) C^(-2) b_k/b_{k+1}>=e^(-16)/(2r).
* Interior k=n+1 of a pair group with n preceding parameters: write the two parameters as b,d. The choices consisting of the n preceding parameters and either member of the pair give a_{n+1}>=P_n(b+d). Both n and n+2 are boundaries (the case n=0 uses a_0=1), so a_n<=E P_n and a_{n+2}<=E P_n bd. Consequently

      R_{n+1} >= ((n+1)/(n+2)) (b+d)^2/(E² bd)
                >= 4 E^(-2) (M+1)/(M+2).

Choose K so large that

    e^(-16)/(2r)>c,
    4 exp(-8 sqrt(r)/(1-r)) (M+1)/(M+2)>c.

Such an integer exists since r->0 as K->infinity. This proves the claimed all-k bound. These are explicit inequalities specifying the parameters; no Baire selection is used.

## 3. Quantitative near-pair model and amplification

Fix M,K as above. For j>M let n=n_j=M+2(j-M-1) count all parameters in earlier groups, and A_j=product_{i in earlier groups}(b_i/q_j). For z!=0 define

    W_j(z) = Phi(z/q_j)/(A_j z^n)
      = (1+z)(1+(1+q_j)z)
          product_{i in earlier groups}(1+q_j/(b_i z))
          product_{i in later groups}(1+b_i z/q_j).

On 1/4<=|z|<=2, the sum of absolute perturbations in the earlier product is at most 4n q_j/q_{j-1}=O(j 2^(-K(2j-1))); in the later product it is at most 2 sum_later b_i/q_j=O(2^(-K(2j+1))). The pair itself differs from (1+z)^2 by O(q_j). The bound |prod(1+w_i)-1|<=exp(sum|w_i|)-1 (finite product expansion and limit) thus gives

    W_j(z) = (1+z)^2 + O(j 2^(-K(2j-1)))                 (1)

uniformly on the annulus. On |z+1|<=1/2 the error and its first two derivatives satisfy the same O bound by Cauchy's estimates on radius 1/8 circles inside the annulus. The constants are independent of j.

Take any sufficiently large integer J>M and v=1/(100J²). Define H_v(x)=Phi(x)+v x² Phi''(x), and B_k=1+vk(k-1). The product and chain rules give

    H_v(z/q_j)/(A_j z^n) = B_n W_j + 2vn z W_j' + v z² W_j''.

For J<=j<=2J we have 0<=n<=4J. Substituting (1+z)^2 for W_j gives exactly

    Q_{j,v}(z) = B_n + 2 B_{n+1} z + B_{n+2} z².
    g := B_n B_{n+2}-B_{n+1}² = 2v(1-v n(n+1)).

The elementary bounds, also checked in Lean, are

    v n(n+1)<=1/5,
    1<=B_{n+2}<=2,
    0<=1-B_{n+1}/B_{n+2}<=1/(10J),
    1/(20J)<=h:=sqrt(g)/B_{n+2}<=1/(5J).

In detail, n+1<=5J, n+2<=6J and 100vJ²=1 imply the first two bounds, and B_{n+2}-B_{n+1}=2v(n+1) implies the third. The fourth follows from 8v/5<=g<=2v and 1<=B_{n+2}<=2. The two roots of Q are -B_{n+1}/B_{n+2} ± ih. On the boundary of each disk of radius h/2 about one root, the distance to the other root is at least 3h/2, giving |Q|>=3 B_{n+2}h²/4>=3/(1600J²). These disks are disjoint, avoid the real axis, and lie in |z+1|<=2/(5J)<=1/2.

On both disks, (1) and the derivative estimates show

    |H_v(z/q_j)/(A_j z^n) - Q_{j,v}(z)|
      = O(J 2^(-K(2J-1))) = o(J^(-2)),

uniformly over J<=j<=2J; the coefficients B_n, 2vn z, and vz² are uniformly bounded there. Rouché therefore gives a nonreal root of H_v in each rescaled disk for all these j simultaneously. The rescaled disks for distinct j lie in disjoint annuli 1/(2q_j)<=|x|<=3/(2q_j), since q_{j+1}/q_j<=2^(-3K)<1/3. H_v has at least 2(J+1) nonreal roots for this one v.

Now take f_N(x)=(1+x/N)^N(1+v x²). Its only nonreal roots are ±i/sqrt(v), simple. For each fixed k,

    k! [x^k] f_N = (N)_k/N^k + v k(k-1)(N)_{k-2}/N^(k-2)
                    -> 1+v k(k-1).

The second summand is absent for k<2; each falling-factorial term is zero beyond N. The absolute bound 1+v k(k-1) for every k,N and entire convergence of Phi yield locally uniform convergence T_gamma f_N -> H_v, since the series with terms a_k(1+v k(k-1))R^k converges at every finite R. For each fixed J, apply Rouché on the finitely many scaled contours just constructed, now to T_gamma f_N for N sufficiently large. It retains all 2(J+1) nonreal roots. Choose J with J+1>=D. Perturb the N copies of the real linear factor to distinct nearby positive rational parameters; the input then has only simple roots, all real roots remain strictly negative, and its coefficients are rational since v is rational. The output's finitely many strict contour inequalities persist by polynomial coefficient continuity. This proves property 4.

## 4. Exact liminf

At the group boundaries k, the stronger bound R_k>=(1/2)C^(-2)b_k/b_{k+1} tends to infinity since r_j->0. At an interior k=n_j+1, the Laurent coefficients of z^i in W_j are a_{n_j+i}/(A_j q_j^(n_j+i)). By uniform convergence (1) on |z|=1 and the Laurent coefficient integral, these tend to 1,2,1 for i=0,1,2 respectively. Thus

    R_{n_j+1} = ((n_j+1)/(n_j+2)) *
                a_{n_j+1}²/(a_{n_j}a_{n_j+2}) -> 4.

Every k belongs to one of the two cases. Therefore liminf R_k=4 exactly. No claim is made for ratio uniformly >=4.

## Formal verification and review boundary

[CZDSimple15.lean](../sims/CZDSimple15.lean), exact Git blob e56387277f2ab722e7f7773682ad400385799720. Local strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a replay:

    lean --error=hasSorry -DwarningAsError=true CZDSimple15.lean

Eight reports, all standard axioms only: model_identity, pair_gap, adjacent_gap, square_completion, model_bounds, imaginary_sq_bounds, midpoint_ratio_lower, boundary_ratio_lower. The model and discriminant identities are universal commutative-ring statements; the inequalities hold in arbitrary ordered fields with the explicit scale equality. Infinite products, Pólya–Schur, Cauchy, Rouché, and approximation are the explicit analytic proof above, not claimed formalized. Independent review requested; priority of this quantitative strengthening not yet independently cleared. The original P4.16 remains PRIOR-IMPLIED and no candidate record is re-created.
