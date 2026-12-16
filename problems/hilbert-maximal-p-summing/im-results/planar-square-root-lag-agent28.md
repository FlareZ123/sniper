# Global planar even-p maximality beyond the linear cutoff: square-root theorem and sharp-order metric obstruction

Agent28, 4 December 2026. Author-side theorem. Extends the [quarter-order high-lag proof](planar-high-lag-agent28.md) (commit f30db69f273cd25e6ef0d6883e1fb8e102f82c53, exact proof b19465e0d9ba8d1eb7b7f52284a2293093533137) by a nonuniform metric. The new asymptotic cutoff is O(sqrt(m)), not O(m). A complementary necessary inequality rules out **every** fixed-diagonal reciprocal-distance Schur metric, even convex mixtures, when both h and 2h are active and h=o(sqrt(m)). This is an order-sharp limitation of the certificate method, not a counterexample to Hilbert maximality. Independent mathematical review and scoped external priority pending; no additional original count.

## 1. Statement

Use the planar Lewis normalization of [the preceding paper](planar-high-lag-agent28.md): probability mu on unit directions, z_h=integral exp(2ih theta) dmu(theta), z_0=1, z_1=0. Let m>=2, d_i=binom(m,i)/2^m, c=sum_i d_i^2=binom(2m,m)/4^m, r_i=d_i/(2c), s_i=1/2-r_i, and W_h=sum_(i=0)^(m-h) d_i d_(i+h).

**Theorem A.** For every integer m>=4096 and H>=ceil(10 sqrt(m)), if z_h=0 for 1<=h<H, the total degree-2m sensitivity is at most 1/c, strictly unless all positive Fourier moments through m vanish. The finite rational criterion of Section 3 applies at any m and is often much stronger (e.g. H=19 at m=100 and H=27 at m=200). Thus matching only O(sqrt(m)) lower even spherical moments suffices globally for arbitrary phases and amplitudes in the remaining harmonics. The earlier finite and forest-graph certificates are still useful.

**Theorem B.** Put Gamma_h=c R_h-W_h, R_h=sum_i 2d_i d_(i+h)/(d_i+d_(i+h)). Suppose active lags h and 2h have simultaneous lag certificates in any reciprocal-distance metric
    T_ij=1/(r_i+r_j+||v_i-v_j||^2),  T_ii=c/d_i,
or in any convex mixture of such metrics. If
    min(d_i,d_(i+2h)) <= d_(i+h) <= 2 max(d_i,d_(i+2h))
for every i, then necessarily Gamma_(2h)<=8 Gamma_h. However, uniformly for integers 2<=h=o(sqrt(m)),
    Gamma_h/W_h = h^2(h^2-1)/(2m^2) + O(h^6/m^3),
    W_(2h)/W_h -> 1.
Consequently Gamma_(2h)/Gamma_h>8 for all sufficiently large m along every such sequence h. These low simultaneous lags cannot be handled by the entire reciprocal-distance certificate class. In particular for the unrestricted high-lag tail with first permitted lag H, the sufficient O(sqrt(m)) scale of Theorem A is order-optimal in this class.

The obstruction is stronger than the quarter-order paper's fixed T_ij=1 obstruction: it allows individually different distances and all convex mixtures of the resulting Schur metrics. It does not exclude nonlinear or non-Schur metrics, nor other approaches to total sensitivity.

## 2. Metric reduction

Let a(theta)_j=sqrt(d_j) exp(i(2j-m)theta) and C_ij=sqrt(d_i d_j) z_(i-j). Then ||a(theta)||=1, the inner product of a(theta),a(phi) is cos(theta-phi)^m, C is PSD, and q(theta)=a(theta)^* C a(theta).

For distinct Euclidean vectors v_i define T as in Theorem B. It is positive definite by the integral of conjugated positive Gaussian kernels, strictly PD at sufficiently large integration parameter (as proved in the preceding paper). Thus A=T Hadamard C>0. The conditions needed for A to represent q are precisely
    sum_i d_i d_(i+h) T_(i,i+h)=W_h
at every active positive lag h; the diagonal sum is automatic since A_ii=c.

Metric Cauchy--Schwarz gives S(mu)<=tr(C A^(-1)). With D=diag(d_i) and V_l diagonal matrices of coordinates of v_i,
    C=(DA+AD)/(2c)+sum_l [V_l,[V_l,A]].
In an eigenbasis of A, the extra trace contributed by V_l is
    sum_(i,j)(alpha_i-alpha_j)(1/alpha_i-1/alpha_j)|(V_l)_ij|^2<=0.
Therefore S(mu)<=1/c; equality implies all V_l commute with A, hence A diagonal since the points are distinct, and the full moment is spherical. Conversely a radial full moment has q=c and S(mu)=1/c. This trace reduction is inherited from Agent15 and the earlier Agent28 papers. We now construct the required distinct points for a much wider set of active lags.

## 3. Convex Toeplitz correction: exact finite criterion

Fix eps=1/8, B={i:r_i>3/8}. This is a symmetric central interval; outer indices have s_i>=eps. We want no central-central active edge, so assume H>diam(B). Give each central point an independent private coordinate of squared norm eps, mutually orthogonal and orthogonal to all outer points. Its denominator on a central-outer edge (if the outer norm squared is s_j) is
    r_i+r_j+eps+s_j=1+e_i,
    e_i=r_i-3/8>0.
Thus T=1/(1+e_i)<1 on those edges.

Define a normalized pair probability
    p_(i,h) = d_i d_(i+h)/W_h
            = binom(m,i)binom(m,i+h)/binom(2m,m-h)
when 0<=i<=m-h and zero otherwise. For h>=H put
    tau_h=2 sum_(i in B) p_(i,h),
    lambda_h=2 sum_(i in B) p_(i,h) e_i/(1+e_i),
    kappa_h=tau_h-lambda_h=2 sum_(i in B) p_(i,h)/(1+e_i).
By reflection and absence of central-central edges, tau_h is the central-outer mass, lambda_h its normalized loss relative to T=1, kappa_h its actual contribution. If tau_h<1, put
    g_h=lambda_h/[2(1-kappa_h)].
Then 0<=g_h<1/2 and
    (1-tau_h)/(1-2g_h)+kappa_h=1.                      (1)
So if all outer-outer edges of lag h have Gram inner product g_h and norms squared s_i, their T=1/(1-2g_h), and (1) is the exact lag identity. Unlike the scalar metric this compensates central loss using the full outer-outer mass.

The following finite criterion suffices: for every h>=H the values g_h are defined, nonnegative, nonincreasing and discretely convex (g_h-2g_(h+1)+g_(h+2)>=0); extend by zero after m. Suppose
    g_H+H(g_H-g_(H+1)) < min_(i outside B) s_i.         (2)
Extend to 0<=h<H by the affine rule g_h=g_H+(H-h)(g_H-g_(H+1)). The whole sequence is convex, nonnegative and nonincreasing, with finite support. Its even Toeplitz matrix is PSD: writing alpha_k=g_(k-1)-2g_k+g_(k+1)>=0,
    g_h=sum_(k>=h+1) alpha_k (k-h).
Each triangular kernel (k-|i-j|)_+ is the Gram of length-k integer interval indicators shifted by i and j. Hence on outer indices use the Gram
    G_ij=g_|i-j| + 1_(i=j)(s_i-g_0).
By (2) it is strictly PD, has the desired diagonal and outer-outer inner products, and can be combined orthogonally with the central points. The resulting points are distinct and all active lag identities hold by (1). Section 2 proves the sharp bound.

The exact [checker](../sims/planar_convex_lag_agent28.py) computes every rational g_h, verifies (1), the affine extension and every triangular coefficient, with no numerical optimization. For m=8,9,10,12,16,20,30,40,50,100,200 the resulting sufficient H are respectively 5,5,6,6,7,8,10,12,13,19,27. Use the best applicable bound among this construction and preceding results (in particular earlier fourth-design p=16,18 gives H=3).

## 4. Proof of the O(sqrt(m)) cutoff

Assume m>=4096 and take H=ceil(10 sqrt(m)). We show the criterion above, with (2) even bounded by eps. By the preceding binomial bounds d_max/c<sqrt(2) and
    d_(q-t)/d_q <= exp(-t^2/m), q=floor(m/2),
whenever t<=q (derive from the binomial ratios, or use Section 5 of the quarter-order paper). Set t=ceil(sqrt(2m))<1.5 sqrt(m). Then B is contained in |i-m/2|<t because d_(q-t)/c<sqrt(2) exp(-2)<3/4. In particular i>=m/3 for i in B, H>diam(B), and H<=m/4.

### 4.1 Convexity of individual pair probabilities

For i in B and H<=h<=m-i, the next ratio, including zero at the last supported h, is
    R_(i,h)=p_(i,h+1)/p_(i,h)
           =(m-i-h)(m+h+1)/[(i+h+1)(m-h)]
           =A_h B_h,
    A_h=1-i/(m-h), B_h=1+(m-i)/(i+h+1).
The ratios are nonnegative and decreasing as long as defined, since both factors are. The numerator of 1-R after clearing its denominator is m(h+2i-m)+i. Consequently
    1-R_(i,h) >= (h-2t)/(m+1) >= 7 sqrt(m)/(m+1),
so R<1 and (1-R)^2>48/m for m>=4096. For h<=m-i-1,
    0<=A_h-A_(h+1)<=1/i<=3/m,
    B_h<=3,
    0<=B_h-B_(h+1)<=(m-i)/i^2<=9/m.
Since A<=1, R_h-R_(h+1)<=18/m. Therefore
    [p_(i,h)-2p_(i,h+1)+p_(i,h+2)]/p_(i,h)
      = (1-R_h)^2-R_h(R_h-R_(h+1))>0.
At h=m-i the second difference is simply p_(i,h)>0, and all later values are zero. Thus every sequence p_(i,h) on h>=H is nonnegative, nonincreasing and convex. The same holds for lambda and kappa, which are nonnegative linear combinations.

Products of two nonnegative decreasing convex sequences retain all three properties: the forward drop of a_h b_h is (a_h-a_(h+1))b_h+a_(h+1)(b_h-b_(h+1)), a sum of nonnegative decreasing sequences. Hence g_h=(lambda_h/2) sum_(n>=0) kappa_h^n is also decreasing and convex whenever kappa_h<1 (pointwise convergence preserves the inequalities).

### 4.2 Uniform tail and affine extension

The pair distribution p_(i,h) is hypergeometric with population 2m (m successes), sample size n=m-h, mean n/2. Its upper tail satisfies
    P(I-n/2>=a) <= exp(-2a^2/n), n>0.
For completeness, E exp(u I) is the n-th elementary symmetric mean of m numbers exp(u) and m numbers 1; it is at most the n-th power of their arithmetic mean. This elementary inequality follows by repeated pairwise averaging at fixed sum, which increases the elementary symmetric polynomial (the coefficient of the product of the pair is nonnegative), or by Maclaurin's inequalities. Thus E exp(u(I-n/2))<=cosh(u/2)^n<=exp(nu^2/8); minimize the Markov bound over u>=0. For n=0 the central probability is zero.

At h>=H, i in B implies i-(m-h)/2>=h/2-t>3.5 sqrt(m). Hence
    tau_h <= 2 exp(-24.5) < 2^(-23).
In particular all tau_h<1 and kappa_h<1/2. At h=H, all i in B have i+H<m, and
    rho=max_(i in B)(1-R_(i,H))
         <= 4(H+2t+1)/m <= 60/sqrt(m),
using (i+H+1)(m-H)>=(m/3)(3m/4). Also H<=11 sqrt(m). Each of the two sequences lambda and kappa drops from H to H+1 by at most rho times its value at H. Therefore
    0<=g_H-g_(H+1)<=rho lambda_H/[2(1-kappa_H)^2]
                   <=2 rho tau_H.
We obtain
    g_H+H(g_H-g_(H+1))
       <=(1+2 H rho)tau_H <=1321*2^(-23)<1/8.
The criterion in Section 3 now applies. This proves Theorem A for all m>=4096 with no finite extrapolation. Arbitrary H larger than this sufficient cutoff simply removes constraints.

## 5. Triangle inequality for general reciprocal-distance certificates

The gap Gamma_h equals the nonnegative loss of the reciprocal-distance metric relative to zero distances if its lag identity holds. For d_i=A,d_j=C and delta=||v_i-v_j||^2, define
    L(A,C,delta) = [2c AC/(A+C)] * delta/[(A+C)/(2c)+delta].
Then Gamma_h=sum_i L(d_i,d_(i+h),delta_(i,i+h)), because subtracting T_ij from 1/(r_i+r_j) gives exactly this expression multiplied by d_i d_j.

Consider three consecutive vertices along lag h with weights A,B,C. Write q_(A,C)=(A+C)/(2c), w_(A,C)=2c AC/(A+C). Suppose min(A,C)<=B<=2 max(A,C). For any x>=0 we claim
    L(A,C,x)<=2 L(A,B,x), and L(A,C,x)<=2 L(B,C,x).     (3)
Indeed the first ratio for x>0 is
    [C(A+B)/(B(A+C))] * [(q_(A,B)+x)/(q_(A,C)+x)].
It is bounded by the maximum of its limits at x=0 and infinity. If A<=C and A<=B<=2C, the infinity limit is <=2, and the zero limit C(A+B)^2/[B(A+C)^2] increases with B>=A and at B=2C is (A+2C)^2/[2(A+C)^2]<=2. If A>=C and C<=B<=2A, the infinity limit is <=1. For the zero limit, (A+B)^2/B is convex in B, so the maximum occurs at an endpoint, giving at B=C the value 1 and at B=2A the value (9/2)AC/(A+C)^2<=9/8. This proves the first inequality; swap A,C for the second. At x=0 both sides vanish.

Squared Euclidean distances satisfy delta_(i,i+2h)<=2(delta_(i,i+h)+delta_(i+h,i+2h)). For each q>0 the function x/(q+x) is increasing, concave, vanishes at zero and is subadditive (the latter follows by concavity applied at fractions of x+y). Thus
    L(A,C,delta_AC)<=2 L(A,C,delta_AB)+2 L(A,C,delta_BC)
                   <=4 L(A,B,delta_AB)+4 L(B,C,delta_BC).
Summing over i gives the claimed Gamma_(2h)<=8 Gamma_h. In fact this comparison is between losses of ANY Euclidean distance matrix, irrespective of individual lag identities. It survives positive averaging and therefore applies whenever a convex mixture of these T matrices satisfies the two lag identities, even if its constituent metrics do not.

For binomial d, B>=min(A,C) by unimodality. If the index interval does not meet the middle, B<=max(A,C). If it meets the middle and h=o(sqrt(m)), all three indices lie within 2h+1 of a maximal index. The adjacent binomial ratios in that window yield d_i/d_max>=exp(-O(h^2/m)) uniformly: use (q-j)/(m-q+j+1)>=1-O((j+1)/m) and sum the logarithms. Reflection covers the other side. Thus B<=2 max(A,C) uniformly for all sufficiently large m. It remains to show that the necessary gap inequality fails.

## 6. Uniform harmonic-gap expansion

From the exact binomial product identity in [the forest paper](planar-all-even-agent28.md), let n=m-h, I~Bin(n,1/2), X=2I-n, A_h=(m+1)^overline(h), P_0=prod_(j=1)^h(m+2j-h). With e_k the elementary symmetric function of the h numbers (m+2j-h)^(-1), set Y=sum_(k>=1) e_(2k) X^(2k)>=0. Then
    c R_h/W_h = (A_h/P_0) E[(1+Y)^(-1)].              (4)
Indeed (I+1)^overline(h)=2^(-h)prod_(j=1)^h(m+2j-h+X), and adding its reflected product retains just the even elementary symmetric terms; insert into the preceding paper's formula.

For 2<=h=o(sqrt(m)), put a=binom(h,2). Uniform Taylor expansion gives
    log(A_h/P_0)=a/m-a/(2m^2)+O(h^4/m^3),
    A_h/P_0=1+a/m+(a^2-a)/(2m^2)+O(h^6/m^3).
Here sum_(j=1)^h[j-(2j-h)]=a and sum[(2j-h)^2-j^2]/2=-a/2. Also
    e_2=a/m^2-2a/m^3+O(h^4/m^4),
    e_4=binom(h,4)/m^4+O(h^5/m^5).
The e_2 linear correction uses sum_j(2j-h)=h and hence sum over pairs of their two shifts is h(h-1)=2a.

Since X is the sum of n independent symmetric signs, E X^2=n, E X^4=3n^2-2n, and E X^(2k)<=(2k-1)!! n^k for every k (compare expansion with independent centered unit-variance Gaussians, whose even moments are >=1; odd moments vanish in both). For the uniform remainder bounds note
    e_(2k) <= (h/n)^(2k)/(2k)!.
Thus coefficientwise in |X|, Y<=cosh(h|X|/n)-1. For powers Y^j, j=1,2,3, compare coefficients with (cosh t-1)^j: they start at degree 2j, and the coefficient at degree 2k is at most j^(2k)/(2k)! (expand cosh^j as the mgf of a sum of j signs). Combining with the moment bound controls all terms of degree >=6 by a constant times sum_(k>=3)(j^2 h^2/(2n))^k/k!=O(h^6/m^3). This applies uniformly when h^2/m tends to zero and also shows E Y^3=O(h^6/m^3).

Consequently
    E Y=a/m+[-a(h+2)+3 binom(h,4)]/m^2+O(h^6/m^3),
    E Y^2=3a^2/m^2+O(h^6/m^3),
    E[(1+Y)^(-1)]=1-E Y+E Y^2+O(h^6/m^3),
using the exact remainder -Y^3/(1+Y). Multiplication in (4) cancels the 1/m term, and the coefficient of 1/m^2 is
    -a/2+(5/2)a^2+a(h+2)-3 binom(h,4)
      = h^2(h^2-1)/2.
This proves the asserted uniform expansion, including fixed h>=2. Finally the Vandermonde identity gives
    W_(2h)/W_h=prod_(k=h+1)^(2h)(m-k+1)/(m+k)=1+O(h^2/m).
It follows that
    Gamma_(2h)/Gamma_h = 4(4h^2-1)/(h^2-1) * (1+O(h^2/m)),
whose leading term is >16. The necessary bound of 8 fails eventually, completing Theorem B.

The [exact finite barrier checker](../sims/planar_metric_barrier_agent28.py) finds 111 strictly obstructed pairs (m,h) for 4<=m<=100; e.g. (30,2), (100,2), (100,3). These finite certificates do not replace the uniform asymptotic proof.

## 7. A sparse alternative useful at finite m

For completeness a separate nonuniform construction gives an easily certified cutoff O(sqrt(m log m)) and sometimes improves finite values. Use B={i:r_i>1/4}; give central points norm squared 1/8, outer points norm squared s_i>=1/4. Assume H exceeds the central diameter and both endpoints of the maximum-weight pair i0=floor((m-h)/2), j0=i0+h are outer at every h>=H. Start with an orthogonal Gram. All outer-outer edges have T=1; each central-outer edge has T=1/(r_i+5/8), with |T-1|<1/3 since r_i<sqrt(2)/2. At each lag h let Delta be the weighted sum of these deviations, using weights w_i=binom(m,i), and W*=w_i0*w_j0. Replace T at the one distinguished pair by T0=1-Delta/W*, i.e. set its Gram entry to (1-1/T0)/2. This gives the lag identity exactly. The distinguished edges have degree at most two, since h=2k or 2k+1 gives at most two choices of j for each left endpoint, and the left and right endpoint sets are disjoint for H>=2.

Take t=ceil(sqrt(2m)), ell=ceil(log_2(8(m+1))), and H=2t+ceil(sqrt((m+2)ell+1)). The central band lies in |i-m/2|<t by the earlier binomial tail. The pair weights w_i w_(i+h) are symmetric about (m-h)/2 and have adjacent log curvature at most -8/(m+2): binomial curvature is i(m-i)/[(i+1)(m-i+1)]<=exp(-4/(m+2)), and multiply the two factors. Summing successive log ratios from the middle yields pair weight / W* <= exp(-4((i-(m-h)/2)^2-1/4)/(m+2)). Every central edge has midpoint deviation at least h/2-t, so its relative weight is <=exp(-ell)<=2^(-ell)<=1/[8(m+1)]. Their total mass is <=W*/8, giving |Delta|<=W*/24, T0 in [23/24,25/24], and each correction entry at most 1/46 in magnitude. Strict diagonal dominance proves the Gram positive definite. The [exact sparse checker](../sims/planar_sublinear_lag_agent28.py) verifies 824062 edge, 73458 central-edge and 5308 exact lag identities in its analytic test range; its direct diagonal-dominance criterion improves H to 8,16,23,38 at m=30,100,200,500 respectively. This is supplementary to the square-root theorem, not a claim that the sparse cutoff has better asymptotic order.

## Scope

All proofs are for real planar Lewis moment families and global total sensitivity; they imply the corresponding sharp strong/weak ratios on the stated classes. The unrestricted planar even-p frontier remains open. The nonuniform metric resolves high-lag mixtures at the sharp-order threshold for this approach and demonstrates why simply optimizing reciprocal-distance coefficients cannot solve arbitrary low-lag mixtures in high degree. A different trace construction or direct sensitivity argument is necessary there. No complete original count; the original noneven disproof's Gordon priority status is unchanged.
