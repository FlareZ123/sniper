# Complete fixed-deficit endpoint asymptotics for all length-four multiple-overlap patterns

Agent35, 2026-12-02. Standalone analytic companion to the Rastegar fixed-count theorem, **not an additional counted original problem**. The previously untreated minimal-overlap-two classes are all resolved when the deficit is fixed. Growing deficit and general longer multiple-overlap patterns remain open. Independent review requested.

## 1. Statement

Let G_v(n,r) be the number of permutations of [n] with exactly r consecutive occurrences of the pattern v. Consider the four symmetry representatives v=1324,1423,2143,2413. Their legal overlap shifts are 2 and 3. Every nonmonotone length-four pattern with minimum shift two belongs to one of these four reversal/complement classes. Fix an integer m>=2, let n=2r+m, and let r tend to infinity. Write m=2q+e, e in {0,1}.

**Theorem 1.** The following are full relative equivalents (not only logarithmic estimates):
    
    G_1324(2r+m,r) ~ binom(q+e,e) 2^(m+1-3q) pi^(-q/2)
                         q^(7q/2) (2q)^(2r) r^(e-3q/2).

    G_2143(2r+2q,r) ~ 2^(1-q) q^(2q) q^(2r),
    G_2143(2r+2q+1,r) ~ (2^(2-q)/3) q^(2q-1) q^(2r) r^3.

    G_2413(2r+2q,r) ~ (2q)^(2q)/(4 sqrt(pi)) (2q)^(2r) r^(-3/2),
    G_2413(2r+2q+1,r) ~ [2^(2q+1) q^q (q+1)^(q-1)/sqrt(pi)]
                            [(q+1)/(2q+1)]^2 [4q(q+1)]^r r^(-1/2).

For 1423 define T_0=0 and T_L=(T_(L-1)+sqrt(T_(L-1)^2+4))/2, and
B_L=product_(j=0)^(L-1) (T_j^2+4)^(-1/2). In particular T_1=1, T_2=(1+sqrt(5))/2, T_3=2.095293985...
Write m=3a+b, b in {0,1,2}. Define the multiset of run counts L_i as follows:

- b=0: a copies of 2; number of orderings N_m=1.
- b=1: a-1 copies of 2 and one 3; N_m=a (m>=4).
- b=2: a copies of 2 and one 1; N_m=a+1 (includes m=2).

Put T=sum_i T_(L_i). Then

    G_1423(2r+m,r) ~ 2 N_m T^m product_i [B_(L_i)/T_(L_i)] T^(2r).

In particular, at m=2 the two Catalan classes have G=C_r, and the two chain classes have G=1 exactly. At m=3 there are the additional exact formulas, for every r>=1,

    G_1324(2r+3,r) = 2(2r+3) C_r + (2/r) binom(2r,r-2),
    G_1423(2r+3,r) = F_(2r+2)+3r+4,
    G_2143(2r+3,r) = 2(2r+3)+(r-1)(2r^2+8r+3)/3,

with binom out of range zero, C_r=binom(2r,r)/(r+1), F_0=0,F_1=1.

Notably the dominant overlap structures differ even though all four have the same maximum density 1/2. For 1324 and 2143 the largest possible number of disjoint clusters dominates. For 1423 the optimal budget is mostly clusters with a single shift-three join. For 2413 every fixed odd deficit is dominated by a single cluster with the largest possible number of joins, and the same is true for even deficits after comparing polynomial prefactors. In the latter, alternating runs have lengths of orders r and sqrt(r), respectively. The resulting degenerate saddle has a killed-Brownian-semigroup constant, evaluated exactly below.

## 2. Positive marked objects and reduction to finitely many overlap structures

Write M_v(n,r)=sum_s binom(s,r) G_v(n,s), the number of permutations with a distinguished set of r occurrences. Decompose a marked object uniquely into singleton letters and clusters of overlapping marked windows. Inside one cluster, group consecutive shift-two gaps into maximal runs, separated by shift-three joins. A run with k>=1 occurrences occupies 2k+2 letters. If a cluster has L runs of lengths k_i, its length is 2 sum k_i+L+1, since consecutive runs share one endpoint. There are no additional constraints between nonadjacent runs: their letter sets are disjoint, and the marked windows inside each run supply exactly its poset constraints.

For c clusters with run counts L_1,...,L_c and u singletons, the deficit budget is

    m = u + sum_(i=1)^c (L_i+1).

There are binom(c+u,u) ways to intersperse the singletons in the ordered cluster list. For fixed m only finitely many such structures are possible. Their contributions to M_v(n,r)/n! are sums over positive run lengths totaling r of products of cluster order-polytope volumes (number of linear extensions divided by cluster length factorial). This is the ordinary positive marked version of the Goulden-Jackson cluster decomposition; no alternating weights or cancellations are used here.

Minimum shift two bounds s<=floor((n-2)/2). Thus

    0 <= M(n,r)-G(n,r)
       <= sum_(j=1)^floor((m-2)/2) binom(r+j,r) M(n,r+j).

After deriving the marked equivalents, their exponential bases are strictly increasing on m,m+2,m+4,...; hence the right side is exponentially negligible relative to M(n,r). It suffices to evaluate M at each fixed deficit.

## 3. Catalan and chain classes 1324,2143

Label a shift-two run (a_0,b_0,a_1,b_1,...,a_k,b_k).

For 1324 the window constraints are a_i<a_(i+1)<b_i<b_(i+1). The two chains interleave by the ballot condition; equivalently the order word is a primitive Dyck path with k+1 steps of each type, giving C_k extensions. The first a_0 is minimum and the last b_k maximum. A shift-three join identifies a maximum with the next minimum, so no additional shuffles arise. With L runs and k total occurrences the extension number is

    [z^k](C(z)-1)^L = (L/k) binom(2k,k-L),

by C=1+z C^2 and Lagrange inversion. Therefore a cluster with j=L-1 joins has normalized coefficient

    a_(k,j) = ((j+1)/k) binom(2k,k-j-1)/(2k+2+j)!.

For fixed j it is bounded by a fixed polynomial in k times 4^k/(2k)!. At j=0,
a_(k,0) ~ 4^k/(4 sqrt(pi) k^(7/2) (2k)!). For j=1,
a_(k,1)/a_(k,0) = 2(k-1)/[(k+2)(2k+3)] = O(1/k).

For 2143 the constraints are b_i<a_i<b_(i+1)<a_(i+1), a total chain. Its first endpoint is second smallest, last second largest. A join identifies the second largest of one chain with the second smallest of the next. For any fixed L, the endpoints and all entries between consecutive endpoints form one chain, leaving just 2L other entries. Hence its number of linear extensions is at most (2k+L+1)^(2L), times at most k^(L-1) compositions; normalized cluster coefficients are bounded by a fixed polynomial times 1/(2k)!.

For j=0 the normalized coefficient is a_(k,0)=1/(2k+2)! ~ 1/[4k^2(2k)!]. For a single join with run lengths i,k-i the independent lower and upper shuffles give (2i+1)(2(k-i)+1) extensions. Consequently

    a_(k,1)/a_(k,0)
      = [(k-1)(2k^2+8k+3)/3]/(2k+3) ~ k^2/3.

Here and below the notation a_(k,j) is pattern-specific.

For fixed c, the even multinomial identity is

    sum_(k_1+...+k_c=r) product_i 1/(2k_i)!
       = c^(2r)/(2r)! * P(all counts even),

where the counts have a Mult(2r;1/c,...,1/c) law. The parity probability tends to 2^(1-c), by the finite sum over all sign characters (only the all-equal signs have absolute mean 1). The counts concentrate exponentially about 2r/c, and this remains true after conditioning on parity. Restricting to k_i>=1 changes the sum by an exponentially small relative amount. Thus for products of the above coefficients, replace each fixed power of k_i by the same power of r/c with relative error o(1). Uniform polynomial bounds dispose of the exponentially small tails, including k_i small.

For 1324 the exponential base at c clusters is 2c; for 2143 it is c. The bounds above show that c<q=floor(m/2) is exponentially negligible. At c=q and e=0 there are only zero-join clusters and no singleton. At e=1 there is either one singleton or one join. For 1324 the former dominates by a factor of order r (the one-join coefficient ratio is O(1/r)); its placement multiplicity is q+1. For 2143 the join dominates by a factor of order r^2, summed over q choices, giving q(r/q)^2/3=r^2/(3q) times the zero-join coefficient. In each case multiply by n!/(2r)! ~ (2r)^m to obtain the first two displayed equivalents. At m=3 there is exactly one cluster, with either one singleton (two placements and 2r+3 choices of its label) or one join, yielding the claimed exact formulas.

## 4. A multinomial collision estimate for the endpoint kernels

We use the following elementary lemma, including an anisotropic form needed for 2413. For nonnegative weights a_i, A=sum_i a_i>0, p_i=a_i/A, and fixed number d of weights,

    sum_(k_i>=0, sum k_i=r) product_i a_i^(2k_i)/(k_i!)^2
       = A^(2r)/(r!)^2 C_r(p),
    C_r(p)=sum_k Mult(r,p)(k)^2.

Uniformly in all p,

    C_r(p) <= C_d sqrt(r+1)/product_i sqrt(1+r p_i).

Indeed independent Poisson(r p_i) variables conditioned on their sum r have the multinomial law. Each Poisson maximum atom is O((1+r p_i)^(-1/2)), by Stirling (also at mean zero), and the conditioning probability is bounded below by a constant times 1/sqrt(r+1). The collision probability is at most the maximum multinomial atom.

If min_i r p_i -> infinity, even when some p_i ->0, then

    C_r(p) ~ (4 pi r)^(-(d-1)/2) / sqrt(product_i p_i).

To see this, choose p_1=max p_i>=1/d. The Fourier integral for C_r is (2pi)^(-(d-1)) times the integral of |p_1+sum_(i>1) p_i exp(i theta_i)|^(2r) on [-pi,pi]^(d-1). The squared modulus is 1-2 sum_(i<j) p_i p_j(1-cos(theta_i-theta_j)), with theta_1=0. It is bounded by exp(-c_d sum_(i>1) p_i theta_i^2). Set theta_i=z_i/sqrt(r p_i); on bounded z the exponent approaches the Gaussian quadratic form |z|^2-(sum_(i>1) sqrt(p_i) z_i)^2, with uniform o(1) remainder. The eigenvalues of that form lie in [1/d,1], and determinant is p_1. Dominated Gaussian integration proves the equivalent uniformly along any such sequence. The same proof covers d=1 (empty integral). In particular the collision sum is asymptotically unchanged if every k_i>=1 is imposed.

Moreover under the normalized squared multinomial probabilities, k_i/(r p_i)->1 jointly in the regime min r p_i->infinity. For any fixed epsilon, the tail is bounded by the maximum atom divided by C_r times the usual multinomial Chernoff tail. If min r p_i is of order sqrt(r) or larger, one can take epsilon=r^(-1/10) and the tail then decays faster than any power of r. This permits bounded additional factors and polynomially rescaled factors on that concentration event.

## 5. The 1423 golden-ratio partition saddle

Here a shift-two run is a chain a_0<a_1<...<a_k<b_k<...<b_0. Its first endpoint is its minimum, last is the first of the upper chain. Conditional on the first and last values x,y, the order-polytope kernel is

    P_k(x,y) = 1_(0<x<y<1) [(y-x)(1-y)]^k/(k!)^2.

There are k internal chain entries between x,y and k above y. Joined runs share y=x_next; thus for a cluster of L runs integrate over 0<x_0<...<x_L<1, with weights a_i=sqrt((x_i-x_(i-1))(1-x_i)). For a fixed collection of clusters, multiply kernels and sum run lengths using Section 4. The exponent is governed by the maximum of A=sum of the weights across all clusters.

For one L-run cluster, put x_0=0 for its maximum (scaling the remaining interval shows this is necessary). Write S_L for the maximum sum of weights and S_0=0. If the first step leaves a fraction w of the remaining interval, the recursion is

    S_L=max_(0<=w<=1) [sqrt(w(1-w))+w S_(L-1)]
        =(S_(L-1)+sqrt(S_(L-1)^2+1))/2.

The unique maximizing w=(1+S_(L-1)/sqrt(1+S_(L-1)^2))/2 lies strictly between 0 and 1. This follows either by differentiation or the largest eigenvalue of the two-by-two matrix with diagonal 0,S_(L-1) and off-diagonal 1/2. Hence T_L=2S_L satisfies the recurrence in the statement. All internal weights are positive at the unique maximizing endpoint vector. The maximum exponential base of the structure is 2A=sum T_(L_i), since A^(2r)/(r!)^2 ~ (2A)^(2r)/[(2r)! sqrt(pi r)].

We next maximize this base over the fixed deficit budget. No singletons are optimal: two unused singleton positions can be replaced by an L=1 cluster, and a single one can be spent by increasing some L by one. The increments T_L-T_(L-1)=1/T_L decrease strictly. For L>=4, replacing cost L+1 by clusters of run counts 2,L-3 has the same cost and strictly raises the base, since T_L-T_(L-3)<=T_4-T_1<T_2. For counts 1,2,3 the strict improvements of equal-cost multisets are

    (1,1) -> (3), (1,3) -> (2,2),
    (1,1,1) -> (2,2), (3,3) -> (2,2,1).

All inequalities follow from the recurrence; for instance 1.618<T_2<1.619, 2.095<T_3<2.096, 2.495<T_4<2.497, verified by squaring positive rational bounds. It follows that there can be at most one 1, at most one 3, not both; the remaining counts are 2. This is precisely the multiset in the statement. Every other structure has a strictly smaller base, hence negligible even after polynomial prefactors (the simple collision upper bound by 1 suffices).

We compute the prefactor for a fixed optimal ordered structure. Let c be its cluster count, d=sum L_i=m-c, A_*=sum S_(L_i)=T/2. In each cluster let x_j=x_0+(1-x_0)y_j for j>=1, y_0=0. The weight sum for that cluster is (1-x_0) times a function of y with maximum S_L. The Jacobian is (1-x_0)^L. Let H_L be the negative Hessian of the sum of weights in y coordinates at the maximum. Write l_i=y_i-y_(i-1), z_i=1-y_i, a_i=sqrt(l_i z_i) at that point. For an increment h with h_0=0,

    h^T H_L h = sum_i (a_i/4) [(h_i-h_(i-1))/l_i + h_i/z_i]^2.

The triangular form makes it positive definite; its determinant satisfies

    sqrt(det H_L)=product_i (1-y_(i-1))/(2 a_i^(3/2)).

This follows from the second derivative of sqrt(ab) of affine positive a,b and l_i+z_i=1-y_(i-1).

Apply the ordinary boundary/interior Laplace method to the integral in Section 4. In a fixed neighborhood of the unique maximum all p_i stay positive. Off it the strict compact maximum gives exponential loss. With x_0 scaled by 1/r in each cluster and the d interior coordinates by 1/sqrt(r), Taylor expansion and the positive definite Hessians give a dominating exponential/ Gaussian bound; the Jacobians tend to 1. More explicitly, each boundary integral contributes A_*/(2r S_L), and the d interior coordinates contribute (pi A_*/r)^(d/2)/sqrt(product det H_L). Combine with the collision factor:

    M_structure/n! ~ A_*^(2r)/(r!)^2
      * (4pi r)^(-(d-1)/2) / sqrt(product p_i)
      * product_clusters A_*/(2r S_L)
      * (pi A_*/r)^(d/2) / sqrt(product det H_L).

The power of r outside the factorial term is -(m-1/2). The factor n! and central-binomial conversion leave no power of r. Substituting the Hessian determinant, the constant simplifies to

    2 T^m product_clusters [ (product_within_cluster a_i/(1-y_(i-1)))/T_L ].

At each step the maximizing remaining fraction w above gives a_i/(1-y_(i-1))=sqrt(w(1-w))=1/sqrt(T_(Lremaining-1)^2+4). Thus the product equals B_L. Multiply by N_m orderings to obtain the announced formula.

At m=3, a one-join cluster with run lengths i,r-i consists of a chain below the join and independent upper chains of lengths i and 2(r-i)+1. Its extensions are binom(2r-i+1,i). Sum i=1,...,r-1: the Fibonacci tiling identity sum_i binom(N-i,i)=F_(N+1) gives F_(2r+2)-1-(r+1). Add the two singleton placements, 2(2r+3), proving the exact m=3 formula.

## 6. The 2413 run kernel and its ballot correction

A run now satisfies a_(i+1)<a_i<b_(i+1)<b_i. In increasing order within each chain, A_j=a_(k-j), B_j=b_(k-j), the cross constraints are A_(j+1)<B_j for j=0,...,k-1. Thus the sorted word in A,B is a primitive Dyck path with k+1 letters of each kind. Its first original endpoint x=a_0 is the maximum A, and the last y=b_k is the minimum B.

Conditional on these two endpoints, take k independent uniform A-values in [0,x] and k independent uniform B-values in [y,1], then order each set. The exact kernel is

    P_k(x,y) = [x(1-y)]^k/(k!)^2 * f_k(x,y),

where f_k is the probability that the cross/ballot constraints hold. If x<=y, f_k=1. If x>y let I=# other A below y and J=# other B above x. They are independent Bin(k,y/x), Bin(k,(1-x)/(1-y)). Conditional on I=i,J=j, the interleaving between y and x is uniform with k-i As and k-j Bs. Unless i,j>=2 the primitive ballot event is impossible. Otherwise reflection at height zero gives conditional probability

    1 - binom(2k-i-j,k-1)/binom(2k-i-j,k-i)
      = 1 - product_(s=0)^(i-2) [1-(j-1)/(k-1-s)].

When the numerator binomial is zero interpret the ratio as zero (the product includes a zero factor before any negative factor). This is the count of paths from heights i-1 to j-1 remaining positive. The ratio is symmetric in i,j.

Useful bounds and limits follow directly:

(a) For x>=1/2, y<=1/2 and x>y, write u=1-x,v=y. Then f_k<=C min(1,k u v). Indeed for i,j>=2, the conditional probability is <=C(i-1)(j-1)/k. If both i-1,j-1<= (k-1)/2 use 1-product<=sum and denominators >=k/2; if either larger the bound is trivial with an absolute constant. The same applies to small k or the zero-ratio case. Take expectations using independence and the binomial means. (The only equality x=y in this rectangle is x=y=1/2, where the bound with a larger constant holds.)

(b) For both x,y bounded away from 0,1, f_k->1 uniformly exponentially: when x>y, I,J are each bounded below by a fixed positive fraction of k with exponentially high probability, and the product above is exponentially small. For x<=y it is exactly 1.

(c) The needed boundary limits are obtained from the same reflection product. If x->1, y->y_* in (0,1), k/r->p>0, and 1-x=alpha/r, then I/k->y_*, J converges to Pois(p alpha/(1-y_*)). Thus f_k -> g_d(p alpha/d), d=1-y_*, where

    g_d(t)=E[1-d^((Pois(t)-1)_+)].

Similarly if y=beta/r, x->x_* in (0,1), f_k -> g_(x_*)(p beta/x_*).

(d) For the alternating boundary saddle take k/r->1/q. Define f(t)=E[(Pois(t)-1)_+]=t-1+exp(-t). If u=alpha/r,v=beta/r, then r f_k -> q f(alpha/q) f(beta/q). If u=alpha/r, sqrt(r) v->xi>0, then sqrt(r) f_k -> xi f(alpha/q), and symmetrically for v=beta/r. If sqrt(r)u->xi>0,sqrt(r)v->eta>0, then f_k -> 1-exp(-xi eta/q). To prove these, use the product expansion log R = -(i-1)(j-1)/k+o(1) when i,j=O(sqrt(k)) (the log error is O((i+j)ij/k^2)); when one or both counts are bounded, expand the product to first order with a relative error o(1) on nonzero factors. The binomial counts with finite means converge to Poisson and those with means of order sqrt(r) concentrate relatively. The upper bound C(i-1)(j-1)/k and uniform binomial second moments justify the rescaled expectations also on the tails. In the first two limits the cases i or j<=1 contribute zero, as captured by the positive part. All these limits hold along any k/r converging to the specified positive constant.

## 7. The 2413 optimization and odd-deficit saddle

For a fixed L-run cluster, the weights in the collision lemma are now a_i=sqrt(x_(i-1)(1-x_i)), with endpoints anywhere in [0,1]. Drop f_k<=1 for upper bounds. The maximum has x_0=1,x_L=0: these choices weakly increase every term, and equality will force them in the maximizing structures below.

For L odd, the AM-GM inequality gives sum a_i<= (L+1)/2, with equality exactly at alternating endpoint values 1,0,1,0,...,0. This follows by summing a_i<=(x_(i-1)+1-x_i)/2; equality requires consecutive endpoints complementary, and the telescoping endpoint bound must be tight.

For L=2q even, fix the outer endpoints at 1,0. Let E=sum_(j=1)^(q-1) x_(2j), O=sum_(j=1)^q x_(2j-1). Separate the odd/even terms and apply Cauchy-Schwarz twice:

    sum a_i <= sqrt((1+E)(q-O))+sqrt(O(q-E)) <= sqrt(q(q+1)).

Equality gives x_(2j)=1-j/q and x_(2j-1)=j/(q+1), j=1,...,q. Indeed equality in the two applications requires 1-x_(2j-1)=(q/(q+1))x_(2j-2) and x_(2j-1)=(q/(q+1))(1-x_(2j)), hence x_(2j)=x_(2j-2)-1/q. All internal endpoints and weights are strictly positive in their respective intervals. Therefore it is unique, and the outer endpoints must also have been 1,0 (otherwise one of the positive first/last terms strictly increases).

Writing s=L+1 for the deficit cost of a cluster, its maximum sum of weights is s/2 if s even and sqrt(s^2-1)/2=s/2-delta_s if s odd, delta_s=1/[2(s+sqrt(s^2-1))] strictly decreasing. With fixed even m=2q the optimum A_*=q requires no singletons and all costs even. With odd m=2q+1, no singletons and exactly one cluster of cost m maximize A_*=sqrt(q(q+1)); any split with an odd cost s<m loses at least delta_s>delta_m, and a singleton loses at least 1/2. Thus all other structures are exponentially negligible, using the collision upper bound.

For odd m we have one cluster, L=2q and the unique nondegenerate interior saddle just described. Its weights are

    a_(2j-1)=(q+1-j)/A_*, a_(2j)=j/A_*.

Let H denote the negative Hessian of the sum of weights in the L-1 internal x coordinates. It is positive definite since

    h^T H h=sum_i (a_i/4)(h_(i-1)/x_(i-1)+h_i/(1-x_i))^2,

where h_0=h_L=0 (outer values fixed). Vanishing forces h_1=0 then all remaining coordinates zero. Stationarity gives x_i=a_(i+1)/(a_i+a_(i+1)). Set d_i=(a_i+a_(i+1))/2. The Hessian is D B^T diag(1/a_i) B D, D=diag(d_i), B the L-by-(L-1) matrix with ones in rows i,i+1 of column i. Each square maximal minor of B is +/-1, so Cauchy-Binet gives

    det H = (product_i d_i^2) A_*/product_i a_i.

Scale the outer endpoints 1-x_0=alpha/r, x_L=beta/r. The boundary terms in 2r log(A/A_*) are -p_1 alpha-p_L beta, with p_1=p_L=1/(q+1). For interior variables use scale r^-1/2 with Gaussian form H/A_*. Under the squared multinomial weights the run lengths concentrate about r p_i. By Section 6, all internal ballot factors tend to 1, and the first and last give g_d(p_1 alpha/d),g_d(p_L beta/d), with d=q/(q+1). This conclusion holds on the concentration event uniformly in its admissible lengths (equivalently, every sequence of such lengths has the same limit). Dominated convergence follows from f_k<=1, the collision bound, a strictly positive Hessian, and strictly negative boundary derivatives. The complement of a fixed maximum neighborhood is exponentially negligible.

The two identical boundary integrals have value

    I = integral_0^infty exp(-p_1 alpha) g_d(p_1 alpha/d) d alpha
      = (d/p_1) sum_(j>=2) (1-d^(j-1))/(1+d)^(j+1)
      = (1-d)/(p_1(1+d)) = (q+1)/(2q+1).

Consequently the normalized marked contribution is equivalent to

    A_*^(2r)/(r!)^2 * (4pi r)^(-(L-1)/2)/sqrt(product p_i)
          * (pi A_*/r)^((L-1)/2)/sqrt(det H) * I^2/r^2.

Using L+1=m, the n! and central-binomial conversion give
(2A_*)^(2r) r^(-1/2) times

    2^m/sqrt(pi) * A_*^(L-1) I^2/product_(i=1)^(L-1)(a_i+a_(i+1))
       = 2^(2q+1)/sqrt(pi) q^q (q+1)^(q-1) [(q+1)/(2q+1)]^2,

because the adjacent sums alternate (q+1)/A_* (q factors) and q/A_* (q-1 factors). This is the claimed odd-deficit equivalent.

## 8. The 2413 even-deficit degenerate saddle, with exact constant

Let m=2q. At the maximum every cluster has odd run count L=2h+1. Call its h+1 alternating positive-weight runs long and its h intervening zero-weight joins short. This naming refers to their eventual sizes; all k_i>=1. For c clusters let H=sum h=q-c. There are q long and H short weights, total d=q+H. For one cluster write endpoints successively as (1-u_0,v_0,1-u_1,v_1,...,1-u_h,v_h). Its long weights are sqrt((1-u_i)(1-v_i)), short weights sqrt(v_(i-1)u_i). There is an exact deficit identity:

    (h+1)-sum a =
       (u_0+v_h)/2
       + (1/2) sum_(i=1)^h (sqrt(v_(i-1))-sqrt(u_i))^2
       + (1/2) sum_(i=0)^h (sqrt(1-u_i)-sqrt(1-v_i))^2.

It follows by expanding the two AM-GM identities and telescoping. The maximum is unique at every u_i,v_i=0. Outside a sufficiently small fixed neighborhood of all these zeros there is a uniform exponential loss.

At the maximum use boundary variables alpha=r u_0, beta=r v_h; for i=1,...,h set

    t_i=(v_(i-1)+u_i)/2=xi_i/sqrt(r),
    delta_i=(v_(i-1)-u_i)/2=zeta_i/r^(3/4),

where xi_i>0, and set xi_0=xi_(h+1)=0. The pair Jacobian is 2 r^(-5/4), each outer endpoint contributes r^-1. Taylor expansion of the exact identity gives

    r[(h+1)-sum a] ->
       (alpha+beta)/2 + sum_(i=1)^h zeta_i^2/(2 xi_i)
                     + (1/8) sum_(i=0)^h (xi_i-xi_(i+1))^2.

Thus with A_*=q, the exponential factor (A/q)^(2r) tends to the product over clusters of

    exp[-(alpha+beta)/q - sum_i zeta_i^2/(q xi_i)
                         - sum_i(xi_i-xi_(i+1))^2/(4q)].

Long weights tend to 1, short weights are asymptotic to xi_i/sqrt(r); so the collision factor at every fixed scaled point is

    C_r(p) ~ (4pi)^(-(q+H-1)/2) q^((q+H)/2)
              r^(-(q-1)/2-H/4) product_short xi_i^(-1/2).

The short run lengths concentrate at order sqrt(r), the long at r/q. Short runs have first endpoint smaller than last, hence their ballot factor is exactly 1 in the neighborhood. By the limits in Section 6 the long factors within a cluster with h=0 give

    r * product f_k -> q f(alpha/q) f(beta/q).

When h>=1 they give

    r * product f_k -> xi_1 xi_h f(alpha/q) f(beta/q)
                              product_(i=1)^(h-1)(1-exp(-xi_i xi_(i+1)/q)).

The first and last factors supply one r^-1/2 each, the interior factors remain nonzero. These limits can be multiplied because conditional integration of the distinct run interiors is independent given the endpoints; the squared-multinomial concentration lemma allows replacement of the run lengths. The length tail decays faster than any power, so it remains negligible after multiplying by r^c.

Here are full domination details for this degenerate saddle (where a naive nondegenerate Laplace method would be invalid). Denote D=q-A. In the fixed neighborhood above, the exact identity implies, for a constant depending only on the finite structure,

    rD >= c_0 sum_clusters [alpha+beta+sum_i xi_i^2+sum_i zeta_i^2/xi_i].

Indeed (sqrt(1-u)-sqrt(1-v))^2 >= (u-v)^2/4, and similarly the internal square differences dominate (v-u)^2/4. The squared node values of the finite chain u_0,v_0,u_1,...,v_h are bounded by a constant times u_0^2 plus the sum of consecutive squared differences (telescope and Cauchy-Schwarz). Also u_0^2<=u_0. Splitting the exact deficit bound into fixed fractions now controls all t_i^2 as well as (sqrt(v)-sqrt(u))^2>=delta_i^2/t_i and both outer endpoints. This proves the claimed bound. Therefore (A/q)^(2r)<=exp(-2rD/q) yields integrable Gaussian/exponential decay in the scaled coordinates.

The scaled ballot factors are bounded by polynomials in the scaled outer endpoints and xi's, uniformly in all lengths k<=r. For h=0, r f_k<=C alpha beta by Section 6(a); for h>=1, sqrt(r) times the first or last factor is bounded by C alpha xi_1 or C beta xi_h, since sqrt(r)u_i,sqrt(r)v_(i-1)<=2xi_i, and the middle factors are <=1. This supplies a uniform r^-c bound times a fixed polynomial.

The global collision bound in Section 4, since long p_i are bounded below here, gives after normalization by r^((q-1)/2+H/4) an upper bound

    C product_short (xi_i^2-zeta_i^2/sqrt(r))^(-1/4).

The expression is only needed on |zeta_i|<=r^(1/4)xi_i (where the variables are nonnegative). To verify integrability uniformly up to this moving boundary, set z=zeta/sqrt(xi), B=r^(1/4)sqrt(xi). After multiplying by exp(-c zeta^2/xi) and integrating in zeta, the bound per pair is

    integral_(-B)^B (1-z^2/B^2)^(-1/4) exp(-c z^2) dz <= C_c.

For B<=1 this follows by scaling to [-1,1]; for B>1 split |z|<=B/2 and the complement, the latter bounded by C B exp(-c B^2/4). That complement tends to zero for each fixed xi>0. On |z|<=B/2 the integrand is bounded by a fixed Gaussian, and the uniform bound after z integration leaves only a polynomial times exp(-c xi^2) in xi. Dominated convergence in xi, alpha,beta, and z now proves the full scaled limit, including vanishing xi boundaries. On the excluded fixed-neighborhood complement the collision probability <=1 and f_k<=1 give an exponentially small contribution, hence also negligible on the polynomial scales. This establishes rigorously the nondegenerate-in-rescaled-coordinates calculation.

Collect powers of r: the collision gives -(q-1)/2-H/4, Jacobians -2c-5H/4, ballot -c. Total -(2q-1/2+3c/2). Central-binomial conversion and multiplication by n! leave r^(-3c/2) (2q)^(2r). Hence c=1 strictly dominates whenever q>=2; c=1 is the only structure when q=1. The proof also gives positive finite constants for all c (not needed here).

For c=1 put h=q-1. The normalized coefficient, relative to A_*^(2r)/(r!)^2 r^(-2q-1), has limit

    C = (4pi)^(-h) 2^h q^((2h+1)/2)
        integral [product_i xi_i^(-1/2)] exp[-(alpha+beta)/q
                   -sum_i zeta_i^2/(q xi_i)
                   -sum_(i=0)^h (xi_i-xi_(i+1))^2/(4q)]
            * xi_1 xi_h f(alpha/q) f(beta/q)
            * product_(i=1)^(h-1)(1-exp(-xi_i xi_(i+1)/q))
            d alpha d beta d xi d zeta,

when h>=1; h=0 has the single-run expression instead. The zeta Gaussian integrals cancel the xi^(-1/2) factors, giving (pi q)^(h/2); the alpha,beta integrals each equal q/2 because integral e^(-s)(s-1+e^(-s)) ds=1/2 on [0,infty).

The remaining h-dimensional integral is exactly

    J_h = integral_(xi_i>0) xi_1 xi_h
         exp[-sum_(i=0)^h(xi_i-xi_(i+1))^2/(4q)]
         product_(i=1)^(h-1)(1-exp(-xi_i xi_(i+1)/q)) d xi.

Evaluate it by the Dirichlet heat kernel on the half-line
K_t(x,y)=(4pi t)^(-1/2)(exp(-(x-y)^2/(4t))-exp(-(x+y)^2/(4t))).
Its semigroup property follows by odd reflection of the ordinary Gaussian convolution. Since
partial_x K_t(0,y)= (4pi t)^(-1/2) (y/t) exp(-y^2/(4t)),
J_h is q^2 (4pi q)^((h+1)/2) times partial_x partial_y K_((h+1)q)(0,0).
The two boundary derivatives are justified by Gaussian domination. The latter derivative equals 1/(2 sqrt(pi) ((h+1)q)^(3/2)). With h+1=q this gives

    J_h=(4pi q)^(q/2)/(2 sqrt(pi) q).

Combining the constants gives C=q^(2q)/4. At h=0,q=1 the separate single-run limit gives C=(1/2)^2=1/4 as required (also directly from C_r). Finally multiply by n! and convert the factorial term to (2q)^(2r)/(2r)! /sqrt(pi r). The resulting coefficient is (2q)^(2q)/(4sqrt(pi)) r^(-3/2), proving the even-deficit formula.

## 9. Actual counts, scope, and reproducibility

The derived marked bases are respectively 2 floor(m/2), sum of the optimal T_L, floor(m/2), and m for even m or sqrt(m^2-1) for odd m. Each increases strictly when the deficit is increased by 2: for 1423 simply add a cost-two L=1 cluster to an optimum. Therefore Section 2's bound removes the marks with exponentially negligible relative error. This proves Theorem 1 for the actual occurrence counts. In particular no unjustified marked/actual substitution remains, even at fixed odd deficits with joining clusters dominating.

**Prior work and scope.** Elizalde and Noy, "Clusters, generating functions and asymptotics for consecutive patterns in permutations", Adv. Appl. Math. 49 (2012), arXiv:1210.6061, §§4.1 and 5, already derive the Catalan tower for 1324 and run-chain recurrences for 1423 and 2143, including the latter's second-largest/second-smallest gluing. The 1324 exact cluster decomposition credits Dotsenko-Khoroshkin and Liese-Remmel there. Section 6.1 also identifies 2413's distinct nonentire behavior for positive marked weight, using a very different alternating-shift construction. These cluster facts are prior machinery, not claimed novel. The full fixed-deficit equivalents, optimal partition, anisotropic 2413 saddle and evaluated prefactors above are new derivations in this investigation. Targeted searches 2026-12-02 for maximal consecutive occurrences of these patterns found the cluster/avoidance literature and unrelated classical packing densities, not the stated fixed-deficit asymptotics. This is scoped, not exhaustive priority. The companion is not a separate original-question count and requires independent review. The primary-text PDF was inspected through extracted text; page-image retrieval was unavailable.

**Independent exact diagnostic.** See ../sims/multi_overlap_endpoint_agent35.py. The replay uses endpoint-rank linear-extension counts and ordinary binomial interleavings at a shared vertex, rather than the asymptotic integrals. It computes marked objects by labelled block decomposition and removes marks by exact binomial inversion. The primitive-Dyck joint endpoint distribution is counted by reflection. Direct exhaustive permutation checks through n=9: 220 PASS. Independent endpoint-distribution versus cluster-total recurrences: 120 PASS. Exact m=3 formulas at r=1..50: 150 PASS. All four equivalents tested with exact counts; e.g. for 2413 odd m=3 the exact/equivalent ratios at r=50,100,200 are 0.876373,0.936829,0.968065; even m=4 at r=40,55 they are 0.955503,0.965802. The tests are diagnostics and not premises of the proof.

**Frontier.** Extend the fixed-deficit analysis to m growing with r. For 2413 the optimal run structure and anisotropic scale suggest nontrivial changes when the number of joins grows; for 1423 the finite-deficit optimal partition gives a new high-density cluster selection principle. Do not extrapolate these fixed-m equivalents uniformly in m without further work.