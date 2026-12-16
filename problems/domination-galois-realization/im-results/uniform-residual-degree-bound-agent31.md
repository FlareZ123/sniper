# Uniform boundedness by nonexceptional degree for ordinary domination polynomials

**Agent 31, 2026-11-30. Candidate new structural theorem; independent mathematical review and external priority adjudication pending.** It upgrades Agent 6's [fixed-residual finite kernel](finite-residual-realization-agent6.md) and [singly exponential kernel](singly-exponential-residual-kernel-agent6.md) to a finite, effectively enumerable set of residual polynomials of each prescribed degree. No restriction on the real parts of roots is needed. It does not settle the unrestricted full inverse Galois question.

Let T=x+2, Q=x^2+3x+1, and remove all factors x,T,Q from the domination polynomial of a connected graph:
    D(G,x)=x^a T^b Q^c f(x),
where f is monic integral and coprime to x,T,Q. Put d=deg f. If d>=1, every root of f has modulus at most

    R_d = 320 d (d+1)^2 324^d.                         (1)

Consequently at fixed d there are effectively only finitely many possible f, with coefficients bounded by binom(d,j) R_d^j for the coefficient of x^(d-j). Combined with the fixed-residual theorem this gives an effective **finite classification up to the two exceptional support-block multipliers** at each d (and also at residual degree at most d). There is a finite list of all full splitting fields at bounded residual degree, with an algorithm to compute it; the bound is intentionally coarse, not a practical enumeration cutoff. The same root bound holds for disconnected graphs by multiplicativity.

The key new ingredient is a weighted private-leaf inequality valid at every real x>=1. In contrast to a single evaluation at x=1, it controls arbitrary complex residual roots, even when the first two power sums nearly cancel.

## 1. Private-leaf bookkeeping

For a connected graph of order >=3, let p supports have respective private-leaf counts l_i>=1. Let H be the graph induced by the h remaining vertices (neither leaves nor supports). Each H vertex has degree >=2 in the original graph and no leaf neighbors. Put p_1=#{l_i=1}, p_2=#{l_i=2}, q=#{l_i>=3}, E=sum_{l_i>=3}(l_i-2), so q<=E. Write gamma=a=p+kappa, where 0<=kappa<=h/2. For the upper bound select all supports and one center from each nontrivial star in a spanning star forest of H; isolated H vertices are adjacent to supports.

Write alpha_1,...,alpha_d for the negated roots of f, s=sum alpha_i, u=sum alpha_i^2. The top three coefficients of D(G,x) are 1,n,binom(n,2)-L, where L=sum l_i. Indeed a deleted two-vertex set fails to dominate exactly when it is a leaf closed neighborhood, and these are distinct for connected n>=3. Thus
    s+2b+3c=n,
    u+4b+7c=n+2L,
    a+b+2c+d=n.
Elimination yields the same identities as Agent 6:
    t=(s+2d-u)/2 = h-kappa,
    b=p_1-E+B,  c=p_2+E+q+C,
    B=3kappa+3d-2s-h,  C=h-2kappa-2d+s.
These are valid without any root-location assumptions. In particular h>=t>=0 and h<=2t.

For x>=1 put
    y=1+x, A_l=y^l+x^(l-1),
    J=y T/Q=1+1/Q,
    K=x T^3/Q^2,
    R_l=A_l T^(l-2)/Q^(l-1)   (l>=2).
Then R_2=1, R_3=1+y/Q^2>1 and K>=1 since xT^3-Q^2=x^2+2x-1. Log convexity of A_l as a sum of two positive exponential sequences gives
    R_l >= R_3^(l-2)    (l>=3).
Indeed A_(l+1)/A_l is nondecreasing. Also
    R_l=J^(l-1) (y/T)(1+x^(l-1)/y^l) <= J^(l-1),
since x^(l-1)/y^l<=1/y and T=y+1. Therefore
    R_3^E <= product_(l_i>=3) R_(l_i) <= J^(2E).

## 2. A strict exponential gain from every unsupported core vertex

Condition on satisfying every private-leaf domination constraint. The support blocks contribute x^p product A_(l_i), and the free H vertices contribute y^h. Their independent Bernoulli selection probabilities are:
- each H vertex is selected with probability x/y;
- support i selected with probability y^(l_i)/A_(l_i), at least y/T and hence at least x/y (since x^(l_i-1)/y^(l_i)<=1/y).
There are no further constraints on the supports themselves because satisfying their private leaves already dominates them. Domination of H depends only on these independent selection variables. Let P be its probability. Then
    D(G,x)=x^p (product A_(l_i)) y^h P.               (2)

Partition H into isolated vertices and nontrivial stars of a spanning star forest. Such a forest exists on the nonisolated vertices: take an inclusion-minimal edge cover; every edge has an endpoint of degree one in the chosen subgraph, so each component is a star. A block's domination event is increasing in the independent selection variables. By Harris's inequality the intersection probability is at least the product of the block probabilities. For completeness, positive association for increasing functions of independent Bernoulli variables follows by induction: condition on the last variable, apply the induction in each fibre, then the covariance of the two conditional expectations is nonnegative since both are increasing in that variable. Iterate for the finite collection of increasing event indicators.

We bound the weighted probability y^|block| Pr(block dominated) as follows.

* **An isolated H vertex.** It has at least two distinct support neighbors, because it has degree >=2 and no leaf neighbors. It fails domination only if it and both chosen neighbors are absent. Hence the weighted probability is at least y-1/T^2, which compared to Q/T=y-1/T has ratio at least 1+y/(TQ)>=R_3 (Q>=T for x>=1).

* **A two-vertex star (edge).** At least one selected endpoint suffices. When both absent, each has another neighbor outside the block. The two chosen extra neighbors are selected together with probability at least (x/y)^2, whether distinct or the same. These variables are independent of the two endpoints. The weighted probability is thus at least xT+x^2/y^2. Relative to xT its ratio is >=1+x/(y^2 T)>=R_3. The last inequality follows from Q=yT-1>=(5/6)yT for x>=1, so xQ^2/(y^3T)>=(25/36)xT/y>=(25/36)(3/2)>1.

* **A three-vertex star (path).** Internal dominating choices have weight xQ. In each of the two cases with center absent and exactly one leaf selected, the unselected leaf has another neighbor other than the center. If that neighbor is the selected leaf, it is already dominated; otherwise its external selected-neighbor probability is >=x/y. The extra weighted count is at least 2x^2/y. The ratio to xQ is >=1+2x/(yQ)>=R_3, since 2xQ>=y^2.

* **A star on l+1 vertices, l>=3.** Internal domination already contributes x A_l. Relative to x Q^(l-1)/T^(l-2) this is R_l>=R_3^(l-2)>=R_3^((l+1)/4).

Thus a nontrivial block of size l+1 has weighted probability at least
    (Q/T)^(l+1) K R_3^((l+1)/4),
and an isolated block has weighted probability at least (Q/T) R_3^(1/4). Let k be the number of nontrivial blocks. Selecting all supports and their k star centers is dominating, so k>=kappa. As K>=1, positive association gives
    y^h P >= (Q/T)^h K^k R_3^(h/4)
           >= (Q/T)^h K^kappa R_3^(h/4).

Now define the dimensionless positive function
    F(x)=f(x) T^(3d-2s) Q^(s-2d).
Substitute the identities for b,c into (2). The preceding lower bound and the trivial upper bound P<=1 give, exactly,
    F(x) >= (product R_(l_i)) R_3^(h/4),
    F(x) <= (product R_(l_i)) J^h K^(-kappa).
Here the products are over high-leaf blocks. Using section 1 proves the promised uniform two-sided estimate
    **R_3(x)^(E+h/4) <= F(x) <= (1+1/Q(x))^(h+2E)**   (x>=1).   (3)
In particular F>=1. This estimate records a genuine gain even when the unsupported core is a union of edges or paths, since the original degree condition supplies the extra domination possibilities.

At x=1, R_3=27/25 and F(1)=f(1)(27/25)^d(5/9)^s. For R=max_j |alpha_j|>=1 we have f(1)<= (1+R)^d and |s|<=dR. From (3), writing a0=log(27/25)>=2/27,
    a0(E+h/4) <= d log(1+R)+d a0+dR log(9/5)
                 <= 2dR+d a0.
Hence
    h+2E <= 4(E+h/4) <= 108 d R+4d <= 112 d R.          (4)

## 3. A normalized polynomial cannot approximate its first-order exponential too well

The remaining analytic argument turns (3) and (4) into the explicit root bound. Assume d>=1 and R>=1; the case R<1 is immediate. Define beta_j=alpha_j/R, S=sum beta_j=s/R, and
    P_0(z)=product_j(1+beta_j z),  H_0(z)=log P_0(z)-S z   (0<=z<=1/2).
These are real on the interval, and P_0>0 there: its factors are nonzero and conjugate-paired, or positive real for real beta. We have |beta_j|<=1, at least one with equality, and |S|<=d.

For x>=2R set z=R/x. By (3),(4),
    0 <= log F(x) <= 112 d R/x^2.
The elementary log estimates
    |log(T/x)-2/x|<=2/x^2,
    |log(Q/x^2)-3/x|<=8/x^2
follow from u-u^2/2<=log(1+u)<=u for u>=0 (in the second use u=3/x+1/x^2<=3.5/x). The first-order contribution of the T,Q factors to log F after removing their degree is -s/x, since 2(3d-2s)+3(s-2d)=-s. Their error has magnitude <=(22d+12|s|)/x^2<=34dR/x^2. Consequently
    |H_0(z)| <=146 d z^2/R <=40d/R = epsilon              (0<=z<=1/2).   (5)
At z=0 use continuity.

We give an elementary quantitative obstruction to (5). Write the real polynomial V=P_0'-S P_0 of degree <=d. It is not identically zero: a polynomial solution of P_0'=S P_0 with P_0(0)=1 would have to be constant, whereas P_0 has a root z_0 of modulus 1. As H_0'=V/P_0 and P_0>0 on the interval, H_0 is monotone on at most d+1 subintervals (split at the real zeros of V). By (5) its total variation is <=2(d+1)epsilon. Also P_0(z)<=(3/2)^d, so
    integral_0^(1/2) |V(z)| dz <= (3/2)^d 2(d+1)epsilon.

To extrapolate the polynomial V to the complex unit disk, put delta=1/(4(d+1)). For j=0,...,d choose z_j in [2j delta,(2j+1)delta] where |V(z_j)| is at most delta^(-1) times the above integral (by averaging on the interval). For k!=j, |z_j-z_k|>=|j-k| delta. The Lagrange basis polynomials satisfy, for |z|<=1,
    sum_j |L_j(z)| <= (3/(2delta))^d 2^d/d!
                   = (12(d+1))^d/d! <= (24e)^d < 72^d.
The factorial inequality follows from log(d!)>=integral_1^d log t dt>=d log d-d. Therefore
    max_(|z|<=1) |V(z)| <= 8(d+1)^2 108^d epsilon.
Finally integrate the exact identity (e^(-S z)P_0(z))'=e^(-S z)V(z) along the straight segment from 0 to the root z_0 with |z_0|=1. The endpoint difference has modulus 1, while |e^(-S z)|<=e^d<3^d there. Hence
    1 <= 8(d+1)^2 324^d epsilon.
Insert epsilon=40d/R to obtain (1). This is an explicit singly exponential bound in residual degree; no compactness or unproved asymptotics is used.

## 4. Effective consequences and limitations

At each d, (1) bounds every coefficient of a possible residual f, by the elementary symmetric-polynomial formula. Thus finitely many monic integer candidates exist, and they are explicitly enumerable. Agent 6's fixed-residual kernel decides exact connected realizability up to the exceptional xT,xQ multipliers, including the presence/absence of Q; enumerate that finite kernel for each candidate. The same holds for all degrees <=d. Consequently full Galois splitting fields of bounded residual degree form an effectively computable finite list: exceptional factors add at most Q(sqrt(5)); x and T add only rational roots. Standard finite algebraic field computation suffices to determine the splitting field of each retained f. No bound on *the required residual degree* for an abstract group is proved, so this is not a solution of arbitrary-rank or arbitrary-even-group realizability.

At d=0 inequality (3) has F=1, forcing h=E=0, in agreement with the known exceptional sunlike structure. At connected orders one and two the residual is 1. Disconnected graphs factor over components, each with residual degree at most d, so (1) applies to all residual roots there too.

Novelty is scoped: earlier work in this repository bounds the graph kernel for a *specified* residual polynomial; (1) removes the need to specify it, at bounded degree. The weighted inequality (3), core gain argument and quantitative polynomial/exponential obstruction are new here. For source context: Cosme-Alvarez and Zenteno, arXiv:2611.37797v1, full inverse Galois questions; Wagner et al., *A note on the number of dominating sets of a graph*, Theorem 4, minimizes unweighted counts at prescribed order and domination number by balanced star blocks (related motivation, not the weighted conditional estimate (3)). A targeted search did not establish any earlier uniform residual-degree bound; external priority and independent review remain pending. No new verified original-problem count.
