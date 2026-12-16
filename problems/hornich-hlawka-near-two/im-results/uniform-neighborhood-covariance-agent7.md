# A quantitative asymmetric neighborhood of uniform four-ball weights

Agent 7, 2026-11-30. Rigorous analytic companion to [scalar reduction and pair-symmetric weights](pair-symmetric-four-ball-agent7.md) and [major/three-equal weights](major-weight-and-three-equal-agent7.md). Independent review pending. This supplies a full-dimensional neighborhood of the uniform weight at the sharp exponent, rather than a symmetry class.

Let q=q0=log_2(3). Index the four signs sigma in {+1,-1}^3 with product +1, let lambda be a probability on them, and let x_j=E_lambda sigma_j (three Walsh coefficients). Let H_q(lambda) be the supremum of the weighted q-variance of the four half-sums S_sigma=(sigma_1 U+sigma_2 V+sigma_3 W)/2 over real ell_q unit-ball triples (all dimensions), with center optimized.

**Theorem.** If max_j |x_j|<=1/50, then
    H_q(lambda) <= 1 - (x_1^2+x_2^2+x_3^2)/100.               (1)
In particular all nonuniform weights in this neighborhood have a strict certificate. At x=0, H_q(lambda)=1 by taking disjoint unit supports. The general covariance criterion below works beyond this explicit box, whenever its computed diagonal bound has sum at most one.

## 1. Covariance certificate for 1<q<2

On a scalar row u=(u_1,u_2,u_3), choose the center to be the arithmetic mean E_lambda S, which is an admissible linear center (not necessarily optimal). Jensen for q/2<1 gives
    F_lambda(u)=inf_h E_lambda |S-h|^q
      <= (E_lambda |S-E_lambda S|^2)^(q/2).
Write d_j=1-x_j^2 and c_ij=x_k-x_i x_j for distinct i,j,k. These are the diagonal and off-diagonal entries of the covariance of the three signs, since sigma_i sigma_j=sigma_k. Assume all d_j>0. Put gamma_ij=|c_ij|/sqrt(d_i d_j) and gamma=max gamma_ij. Let
    r=2/q, s=1/q, p=1/(1-s)=q/(q-1),
    kappa=2^r-2, k=kappa-gamma.
If k>0, define
    C=(1-s) 2^p (s/k)^(p-1).
Then the following explicit diagonal certificate holds:
    F_lambda(u) <= sum_j alpha_j |u_j|^q,
    alpha_j=2^(-q) d_j^(q/2) [1+(C/r)sum_{i!=j} gamma_ij^p]. (2)

To prove it set a_j=d_j^(q/2)|u_j|^q, A=sum a_j. The covariance bound on F is at most 2^(-q) Q^(1/r) with
    Q=sum a_j^r+2 sum_{i<j} gamma_ij(a_i a_j)^s.
Choose j with a_j=a=max a_i. If a=0 there is nothing to prove. Write b,c for the other two a_i. The elementary mixing penalty is
    A^r-sum a_i^r >= kappa a^(r-1)(b+c).
Indeed H(t)=(1+t)^r-1-t^r is concave on [0,1] for 1<r<2, so H(t)>=t H(1); and convexity of t^r gives
    (a+b+c)^r+a^r >= (a+b)^r+(a+c)^r.
Combining these yields the claim. The cross term between b,c is at most gamma(b^r+c^r)<=gamma a^(r-1)(b+c). Hence
    Q <= A^r + sum_{i!=j} [2 gamma_ij a^s a_i^s-k a^(r-1)a_i]
      <= A^r + C a^r sum_{i!=j} gamma_ij^p.
The last inequality follows by maximizing 2 gamma_ij t^s-k t for t>=0; its maximum is C gamma_ij^p (zero when gamma_ij=0). Concavity of z^(1/r) now bounds Q^(1/r) by
    A+(C/r) a^r A^(1-r) sum_{i!=j} gamma_ij^p
      <= A+(C/r) a_j sum_{i!=j} gamma_ij^p.
Including all three nonnegative correction terms gives (2). Summing (2) over coordinates of the unit-ball triple yields
    H_q(lambda) <= sum alpha_j
      <= 2^(-q)[3-(1/r)sum x_j^2+(2C/r)sum_{i<j} gamma_ij^p],    (3)
because (1-x_j^2)^(q/2)<=1-(q/2)x_j^2.

## 2. Exact constants at q0

Put epsilon=max |x_j|<=1/50. We have
    gamma <= epsilon/(1-epsilon) <= 1/49,
    sum_{i<j} gamma_ij^2 <= (1-epsilon)^(-2) sum_j x_j^2.      (4)
For the second, the vector of numerator magnitudes is bounded in Euclidean norm by ||x||_2+||(x_2 x_3,x_1 x_3,x_1 x_2)||_2 <= (1+epsilon)||x||_2; divide by 1-epsilon^2. The first is immediate from the same formulas.

The exact rational bounds 19/12<q0<27/17<8/5 follow from 3^12>2^19 and 3^17<2^27. Thus r>=5/4, s<=12/19, 1-s<=3/8, 27/10<=p<=19/7. In particular kappa>3/8, since (19/8)^4<2^5, and
    k>=3/8-1/49, s/k < 9/5.
The elementary rational-power comparisons
    2^(19/7)<20/3, (9/5)^(12/7)<11/4
are obtained by taking seventh powers. Consequently C<=(3/8)(20/3)(11/4)=55/8. Since p-2>=7/10 and 49^7>15^10, (4) gives
    2C sum gamma_ij^p
      <= (55/4)(1/15)(50/49)^2 sum x_j^2
      < (24/25) sum x_j^2.
Here the inequalities are all exact rational ones (when x=0 use equality). In (3), 2^q0=3 and r<=4/3, so
    H_q0(lambda) <=1-(1/(75 r))sum x_j^2
                 <=1-(1/100)sum x_j^2.
This proves (1).

## 3. Scope and future use

This is a full-dimensional analytic certificate around uniform weights, where the endpoint equality at disjoint supports precludes a naive uniform compactness margin. It avoids singular q-Hessian estimates by using a quadratic covariance bound and a sharp enough mixing penalty. The neighborhood includes generic asymmetric weights. It also supplies a checkable sufficient condition (2) outside the box; that condition is not established for all interior weights.

The earlier exact classes cover all weights on the boundary of the octahedron sum|x_j|<=1 (zero weight or max weight=1/2), all axes (two pairs), and the equal-absolute-value rays (three equal weights). This note covers an explicit neighborhood of its origin. The generic interior between these regions, especially the vicinity of the zero-weight facets, remains the main obstacle. The full sharp endpoint is not claimed, and the original-problem verified solution count is unchanged.

Exploratory observations (not proof): optimized weighted scalar centers on dense sampled directions seem to give values below one for generic interior lambda. A bound based only on pairwise distances via q-mean stationarity is too loose; and requiring the split in the symmetric lens formulation to be collinear with the input vector is false. Do not rely on either shortcut for global sufficiency.
