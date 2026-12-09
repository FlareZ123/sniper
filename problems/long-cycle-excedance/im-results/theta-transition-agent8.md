# Theta-transition extreme zeros, uniformly in the minimum cycle length

Agent 8, 1 December 2026. Companion to the [occupancy-edge theorem](occupancy-edge-agent36.md) and [uniform bulk phase theorem](uniform-bulk-phase-agent8.md). Issue #1164. Independent review and priority pending; no claim to a complete solution of the original global real-rootedness conjecture.

## Theorem

Let E_{n,k}(t) enumerate excedances on permutations of [n] with all cycle lengths at least k, where 2 <= k <= n. Put a_{n,r}=[t^r]E_{n,k}, q_j=j/(j+1). For every fixed C>0 and all sufficiently large n (depending on C but not on k), the first floor(C sqrt(n)) nonzero zeros nearest the origin among ALL complex zeros are distinct, simple and negative. Write their magnitudes R_{n,k,j} in increasing order.

For every fixed 0<c<C, uniformly for c sqrt(n)<=j<=C sqrt(n),
$$
 R_{n,k,j}=q_j^n(1+O_{c,C}(n^{-1/10})).
$$
For all 1<=j<=C sqrt(n), the same-cutoff consecutive-row ratio satisfies
$$
 \frac{R_{n+1,k,j}}{R_{n,k,j}}=q_j(1+O_C((nj)^{-1/2})).
$$
Consequently the extreme zeros of rows n and n+1 strictly interlace throughout this region, including their reciprocal partners at the far end. For j<=c_0 sqrt(n) with a sufficiently small absolute c_0>0, the more detailed localization is
$$
 R_{n,k,j}=\frac{a_{n,j}}{a_{n,j+1}}\left(1+O(e^{-n/(j+1)^2})\right).
$$
The main new phenomenon at j comparable to sqrt(n) is a genuinely multivariate (many-term) cancellation: the local normalized polynomial converges to a bilateral theta function. The theorem does not follow from the preceding two-term edge estimate, whose range was sqrt(n/(100 log n)), and does not assume global real-rootedness.

## 1. Occupancy probabilities and comparability

Use the exact representation and error proved in the occupancy-edge theorem:
$$
 B_{n,r}:=a_{n,r}/r^n,\qquad
 0\le S_r(n,k)-B_{n,r}\le 2nr(1-1/r)^n.
 \tag{1}
$$
Here S_r(n,k) is the probability that every cycle of a uniformly random permutation of r receives at least k balls, when n independent balls are assigned to independent uniform labels from [r]. A cycle of size s has marginal occupancy Bin(n,s/r). This representation follows by the labelled exponential formula and Worpitzky's inequality, as in the cited proof. In particular S_r>=1/r for n>=k, B_{n,1}=1, and B_{n,r}<=1 for every r>=1, including coefficients beyond the degree.

Let P_r(m) be the probability that a uniform permutation of r has all cycles of size at least m, with P_0(m)=1 and P_r(m)=0 for 1<=r<m. The cycle containing label 1 gives
$$
 rP_r(m)=\sum_{h=0}^{r-m}P_h(m),\qquad
 \frac1{2m-1}\le P_r(m)\le\frac1m\quad(r\ge m).
 \tag{2}
$$
Both bounds follow by induction, first noting P_r=1/r for m<=r<2m. For r>=2m, the sum is between 1+(r-2m+1)/(2m-1) and 1+(r-2m+1)/m.

**Lemma 1.** For every fixed L>0, uniformly for 1<=r<=L sqrt(n) and 2<=k<=n, for all sufficiently large n,
$$
 \frac{1}{8(1+x)}\le B_{n,r}\le S_r(n,k)\le \frac5{1+x},\qquad x=rk/n.
 \tag{3}
$$

Proof. If x<=1/2, every cycle has mean occupancy at least n/r>=2k. The usual binomial Chernoff lower-tail bound and union bound give failure probability <=r exp(-n/(8r)), hence S>=3/4. If x>1/2 and 2k<=n, condition on all cycle lengths being >=m=ceil(2x)<=r. Again all means are >=2k and >=n/r; the conditional success probability is >=3/4. By (2), S>=3/[4(4x+1)]. If 2k>n, only the one-cycle permutation can succeed, so S=1/r, and x>r/2. The relative error in (1), using S>=1/r, is at most 2nr^2 exp(-n/r), uniformly smaller than any power of n on the indicated range. These lower bounds imply (3).

For the upper bound, x<=4 is immediate. If x>4, take m'=ceil(x/2). Whenever some cycle has size <m', its mean occupancy is <k/2; conditional on the permutation, the chance of success is <=exp(-c k) by the binomial upper-tail Chernoff bound (choose any such cycle deterministically). Otherwise the probability of the permutation event is <=1/m'<=2/x. Since k=x n/r>4n/r, the exponential remainder is negligible compared with 1/x. This gives S<=5/(1+x). QED.

## 2. A sharper exact row increment

**Lemma 2.** For each fixed L>0,
$$
 B_{n+1,r}/B_{n,r}=1+O_L((nr)^{-1/2})
 \tag{4}
$$
uniformly for 1<=r<=L sqrt(n) and 2<=k<=n.

Proof. Append a single independent ball. Success can be newly obtained only when precisely one cycle has occupancy k-1 and all the other cycles have occupancy >=k; the new ball must hit that cycle. The expected number of cycles of size s is 1/s. Conditional on such a distinguished cycle, the remaining permutation is uniform; conditional on its occupancy k-1, the other n-k+1 balls have independent uniform labels in the complement. Thus there is the **exact** identity
$$
 S_r(n+1,k)-S_r(n,k)
 =\frac1r\sum_{s=1}^{r-1}f(s/r)S_{r-s}(n-k+1,k),\quad
 f(p)=\binom n{k-1}p^{k-1}(1-p)^{n-k+1}.
 \tag{5}
$$
The excluded size r cannot cross since k<=n. When 2k>n+1, the increment is zero. Otherwise n'=n-k+1>=n/2 and n'>=k. For s<=3r/4 the complementary cycle size r-s>=r/4; applying (3) at (n',r-s) gives S_{r-s}(n',k)<=20/(1+x), where x=rk/n. This cancels the scale of S_r's lower bound. For s>3r/4, f(s/r)<=exp(-c n), since k-1<=n/2 and the mean exceeds 3n/4. Its contribution even after division by S_r is exponentially small. A nonnegative unimodal f on [0,1] satisfies sum_{s=1}^{r-1}f(s/r)<=r integral f+2 max f, by comparing the grid to intervals towards the mode. Here integral f=1/(n+1). The maximum at p=(k-1)/n is O(1/sqrt(k)), by the binomial point-mass bound O(1/sqrt(np(1-p))) (e.g. Stirling's inequalities or Fourier inversion). Consequently the relative occupancy increment is O(1/n+1/(r sqrt(k))).

When k<=n/(2r), every f(s/r) is <=exp(-n/(8r)), so the relative increment is exponentially small instead. Otherwise k>n/(2r) and 1/(r sqrt(k))<=sqrt(2/(nr)). The r=1 case is exact. The relative errors (1) at both n,n+1 are exponentially small, which proves (4). QED.

The essential improvement over the crude one-ball upper bound is the complementary success factor in (5); dropping it loses a factor comparable to rk/n near large cutoffs.

## 3. Smoothness in the coefficient index at the transition

**Lemma 3.** For fixed 0<c<L, uniformly for c sqrt(n)<=r<=L sqrt(n) and 2<=k<=n,
$$
 B_{n,r+1}/B_{n,r}=1+O_{c,L}(n^{-1/10}).
 \tag{6}
$$

Proof. By (1) and S_r>=1/r, it suffices to prove this for S. Put x=rk/n, M=n^{1/10}, delta=n^{-1/8}.

First suppose x<=M. Couple the uniform permutations of r and r+1 by inserting the new label after a uniformly chosen predecessor among the r existing labels, or giving it its own singleton cycle, each of the r+1 choices equiprobable. Independently couple each ball's label by replacing its old uniform label with the new label with probability 1/(r+1). All new labels are independent and uniform. When inserting into an existing cycle, its occupancy can only increase, while every other cycle's occupancy can only decrease. Let F_p denote Pr(Bin(n,p)<=k-1), a decreasing function of p. The total possible gain in success probability is bounded by the singleton choice probability plus
$$
 \frac1{r+1}\sum_{s=1}^r (F_{s/r}-F_{(s+1)/(r+1)})\le\frac1{r+1}.
$$
Indeed expected number of old cycles of size s is 1/s and probability of selecting a predecessor in it is s/(r+1); the intervals [s/r,(s+1)/(r+1)] have disjoint interiors. The loss is bounded by singleton probability plus
$$
 \sum_{s=1}^r\frac1s(F_{s/(r+1)}-F_{s/r}).
$$
For s>4M+4, even the smaller mean n s/(r+1) exceeds 2k, and Chernoff gives an exponentially small total (bounded by r exp(-n/(8(r+1)))). For s<=4M+4 we have p<=1/2 throughout the interval for large n. The exact derivative
$$
 -F'_p=n\binom{n-1}{k-1}p^{k-1}(1-p)^{n-k}
$$
is O(sqrt(nr/s)) by the binomial point-mass bound. Multiplying by the interval length s/(r(r+1)) and summing with weights 1/s gives O(sqrt(n M)/r^{3/2})=O_{c,L}(n^{-1/4}sqrt(M)). Dividing the combined bounds by the lower bound (3) yields relative O_{c,L}(M/r+n^{-1/4}M^{3/2})=O_{c,L}(n^{-1/10}).

Next suppose x>M. If 2k>n, both S_r=1/r and S_{r+1}=1/(r+1), immediately giving the assertion. Otherwise x<=r/2. For m_-=ceil((1-delta)x), m_+=ceil((1+delta)x), let eta=r exp(-c' delta^2 k) for a sufficiently small absolute c'>0. The binomial Chernoff bounds and union bound give
$$
 (1-\eta)P_r(m_+)\le S_r(n,k)\le P_r(m_-)+\eta.
 \tag{7}
$$
Indeed all cycle sizes >=m_+ have means >=(1+delta)k; some size <m_- has mean <(1-delta)k. On this range eta is smaller than any power of n, since k>=M n/r>=M sqrt(n)/L.

For 1<=m<r, counting distinguished m-cycles among permutations with all cycles >=m gives
$$
 0\le P_r(m)-P_r(m+1)\le \frac1m P_{r-m}(m)\le 1/m^2.
 \tag{8}
$$
The last inequality uses (2) if r-m>=m and P=0 otherwise. Thus, by (2), (7) and summing (8),
$$
 S_r(n,k)=P_r(\lceil x\rceil)(1+O(\delta+1/x))
$$
uniformly in the large-x case. This also applies at r+1, with x replaced by (r+1)k/n. The new ceiling differs by at most 1. For fixed m<=r, subtract the recurrence (2) to get
$$
 P_{r+1}(m)-P_r(m)=\frac{P_{r+1-m}(m)-P_r(m)}{r+1}
$$
and hence absolute value <=1/[m(r+1)] (the subscript r+1-m is positive). Using (8) again for the possible cutoff shift and (2) for the denominator, the ratio of these rough-permutation probabilities is 1+O(1/r+1/x). Therefore (6) holds in this case too. QED.

## 4. Local theta function and exact index identification

Normalize at the scale q_j^n by the Laurent polynomial
$$
 F_{n,k,j}(u)=\frac{E_{n,k}(-q_j^n u)}{a_{n,j}(-q_j^n u)^j}
 =\sum_{d=1-j}^{n-1-j}(-1)^d
  \frac{B_{n,j+d}}{B_{n,j}}Q_{j+d,j}^n u^d,\qquad
 Q_{r,j}=(r/j)q_j^{r-j}.
 \tag{9}
$$
We extend the coefficient sequence by zero beyond its degree. Q_{r,j}<=1 for positive integer r, with equality exactly r=j,j+1. For any fixed C and 1<=j<=C sqrt(n), (3) gives
$$
 B_{n,r}/B_{n,j}\le D(1+|r-j|)\quad(r\ge1)
 \tag{10}
$$
with an absolute D (e.g. 40), for large enough n depending on C. For r<=L sqrt(n), where L>2C+2, (3) bounds the ratio by 40(1+jk/n)/(1+rk/n). For r<j this is at most 40 j/r<=40(1+j-r); for r>=j it is <=40. For r>L sqrt(n), use B_{n,r}<=1 and 1/B_{n,j}<=8(1+j)<=8(1+r-j).

The exact consecutive ratios of Q give, for h>=1 with j-h>=1,
$$
 Q_{j-h,j}\le (1-1/j^2)^h,
 \qquad \log Q_{j-h,j}\le -h^2/(2j^2).
 \tag{11}
$$
The first follows by multiplying the successive ratios moving down from j; the second uses log(1-h/j)<=-h/j-h^2/(2j^2) and log(1+1/j)<=1/j. For d>=2,
$$
 Q_{j+d,j}\le(1-1/(j+1)^2)^{d-1},\qquad
 \log Q_{j+d,j}\le-\frac{d(d-1)}{2(j+1)(j+d-1)}.
 \tag{12}
$$
Indeed the consecutive ratio at step i>=1 is 1-(i-1)/((j+1)(j+i-1)). This also proves the first inequality by monotonicity of the ratios.

For c sqrt(n)<=j<=C sqrt(n), put lambda=j/sqrt(n) and Q=exp(-1/lambda^2). On every fixed compact annulus 0<A<=|u|<=B<infinity, (9) converges uniformly, with its derivative, to the bilateral theta function with error O_{c,C,A,B}(n^{-1/10}):
$$
 F_{n,k,j}(u)=\Theta_\lambda(u)+O(n^{-1/10}),\qquad
 \Theta_\lambda(u)=\sum_{d\in\mathbb Z}(-1)^d Q^{d(d-1)/2}u^d .
 \tag{13}
$$
Here the target varies with n,j but lambda lies in the fixed compact interval [c,C]. To justify the rate, for |d|<=j/2 Lemma 3 implies the coefficient factor in (9) is 1+O(|d|n^{-1/10} exp(K |d|n^{-1/10})), and Taylor's formula gives
$$
 n\log Q_{j+d,j}=-d(d-1)/(2\lambda^2)+O_{c,C}((|d|^3+|d|)/sqrt(n)).
$$
For these d, (11)-(12) and the target exponent have Gaussian upper bounds -c_C d^2+O_C(1). The inequality |e^a-e^b|<=|a-b| exp(max(a,b)) bounds the error between exponentials, and the sum of all errors is O(n^{-1/10}), even after multiplication by |d| for a derivative. For |d|>j/2, negative d and positive d<=j have Gaussian tails, while positive d>j satisfy n log Q<=-c n d/j<=-c_C sqrt(n)d by (12); (10) shows these tails and their derivatives are exponentially small. This proves (13).

Use the classical Jacobi triple product
$$
 \Theta_\lambda(u)=\prod_{m=1}^\infty(1-Q^m)
                 \prod_{m=0}^\infty(1-uQ^m)
                 \prod_{m=1}^\infty(1-Q^m/u).
 \tag{14}
$$
Thus the zeros in C minus {0} are precisely u=Q^h, h integer, all simple, and Theta'_lambda(1)=-prod_{m>=1}(1-Q^m)^3<0. Uniformly on the compact lambda interval its absolute value is bounded away from zero. By (13), Rouché on the disk about u=1 of radius K n^{-1/10} (K sufficiently large) gives exactly one zero. It is simple, real by conjugation, and positive.

To identify its index among *all* complex zeros, consider the two circles |u|=Q^{1/2}, Q^{-1/2}. The theta function has no zeros there, with positive uniform minimum modulus by compactness. Its winding numbers about zero on these circles are respectively 0 and 1: in (14) the inner-product factors 1-Q^m/u have winding zero on both circles; the outer-product factors 1-uQ^m have winding zero on the smaller circle and only the m=0 factor winds once on the larger one. Uniform convergence of the nonvanishing products justifies this count. By (13) the same winding numbers hold for F_{n,k,j}. Multiplying by the denominator in (9), which contributes winding j, gives j and j+1 zeros of E respectively, including the zero at 0. Hence the zero near u=1 is exactly the j-th nonzero zero by absolute value, with no possible hidden complex zero between the two circles. This proves the claimed transition localization.

## 5. The small-index region without a logarithmic loss

Let rho_j=a_{n,j}/a_{n,j+1}=q_j^n B_{n,j}/B_{n,j+1}. Comparability (3) bounds rho_j/q_j^n between 1/D and 2D for a fixed absolute D. For |t| between rho_j/4 and 4rho_j, define
$$
 W_d=\frac{a_{n,j+d}|t|^{j+d}}{a_{n,j}|t|^j}.
$$
Equations (10)-(12) and the bounded |t|/q_j^n show
$$
 \sum_{d\ne0,1}(1+|d|^2)W_d\le K e^{-A_j},\qquad A_j=n/(j+1)^2,
 \tag{15}
$$
for 1<=j<=c_0 sqrt(n), with K absolute and c_0 sufficiently small. Explicitly, the negative d=-h sum is bounded by sum_{h>=1} D(1+h)(1+h^2)(4D)^h exp(-A_j h), the positive d>=2 sum by sum D(1+d)(1+d^2)(8D)^d exp(-A_j(d-1)); for A_j large enough both are bounded by absolute multiples of exp(-A_j). Choose c_0 so the resulting right side is below 1/100 for all large n.

Rouché on the disk |t+rho_j|=2K exp(-A_j)rho_j compares the adjacent pair a_{n,j}t^j(1+t/rho_j) to the tail and gives exactly one simple negative real zero there. Origin-centered circles |t|=rho_j/2 and |t|=2rho_j similarly count j and j+1 zeros including 0, proving the same exact index assertion. The normalized polynomial in (9), written in the variable t=-q_j^n u, has real logarithmic derivative dF/d(log u)=-q_j^n u/rho_j plus an error of absolute value <=K exp(-A_j) on this positive-u interval by (15). In particular it is bounded strictly away from zero in absolute value there. This proves the small-index localization. Together with the transition range, which may start at c_0 sqrt(n)/2, this covers every j<=C sqrt(n), with overlapping regions.

## 6. Consecutive-row root displacement and strict interlacing

Write u_n=R_{n,k,j}/q_j^n. Throughout the preceding regions u_n and u_{n+1} belong to a fixed compact positive interval (depending on C), and F_{n,k,j}(u_n)=0. We now compare row n+1 at the *same* normalized argument u_n.

Take L>2C+2 in Lemmas 1-2. For r=j+d between j/2 and L sqrt(n), the coefficient of (-1)^d u^d in (9) changes by the factor
$$
 Q_{r,j}\frac{B_{n+1,r}/B_{n,r}}{B_{n+1,j}/B_{n,j}}
 =Q_{r,j}(1+O_C((nj)^{-1/2})).
$$
The terms with r<j/2 are exponentially small in sqrt(n) in each row: (11) gives exp(-c n) from the Gaussian bound, or exp(-n/(2j)) from the geometric bound, and bounded u_n contributes at most exp(O_C(j)). More explicitly the Gaussian bound is exp(-n/8) for h>j/2, which dominates that latter factor. If there are no such terms the assertion is vacuous. The terms r>L sqrt(n) are likewise exponentially small by (12), (10) and the fixed bound on u_n. In the remaining range the sum of absolute normalized terms is O_C(1), from (13)'s Gaussian majorant or (15).

For all r>=1, elementary logarithm bounds give
$$
 0\le 1-Q_{r,j}\le 4d^2/j^2,\qquad Q_{j,j}=Q_{j+1,j}=1.
$$
For d>=0 use log(1+d/j)>=d/j-d^2/(2j^2) and log(1+1/j)<=1/j. For d=-h with h<=j/2 use log(1-h/j)>=-h/j-h^2/j^2 and log(1+1/j)>=1/j-1/(2j^2); if h>j/2 the claimed upper bound is trivial. Thus the total effect of the Q_{r,j} factors is O_C(1/n): in the transition region j^2 is comparable to n and the Gaussian-weighted second moment is bounded, whereas in the small region (15) bounds it by K exp(-A_j)/j^2=O(1/n). In the latter estimate use n/j^2<=4A_j and A_j exp(-A_j)<=1. We conclude
$$
 |F_{n+1,k,j}(u_n)|=O_C((nj)^{-1/2}).
 \tag{16}
$$

For the transition region, both u_n,u_{n+1} tend uniformly to 1, and (13)-(14), including the derivative estimate, bound |dF_{n+1,k,j}/d(log u)| below by a positive constant on the interval between them. The same holds in the small region by (15): the consecutive centers rho_{n,k,j}/q_j^n and rho_{n+1,k,j}/q_j^{n+1} differ relatively by O_C((nj)^{-1/2}) by (4), and the root locations have relative error <1/50. Hence both endpoints lie in the same factor-2 neighborhood of the row-(n+1) normalized center. The real mean-value theorem applied to (16) gives
$$
 \log(u_{n+1}/u_n)=O_C((nj)^{-1/2}),
$$
which proves the stated consecutive-row ratio. Since (nj)^(-1/2)=o(1/j) uniformly for j<=C sqrt(n), the same-index order is strict: R_{n+1,k,j}<R_{n,k,j}.

For the other inequality R_{n,k,j}<R_{n+1,k,j+1}, in the small region compare centers via q_{j+1}^n/q_j^n=(1+1/(j(j+2)))^n>=exp(n/(j+1)^2); the normalized centers lie in a fixed absolute ratio range, and q_{j+1}>=1/2. Choosing c_0 small as above makes this separation arbitrarily large, so it dominates both center-ratio constants and the small relative localization errors. In the transition region, u_n,u_{n+1} for their respective indices tend to 1 uniformly; the same q separation is bounded below by exp(1/(2C^2))>1, while q_{j+1} tends to 1. The overlapping regions cover adjacent indices across the boundary. This proves all strict consecutive inequalities. Finally R_{n,k,floor(C sqrt(n))} tends uniformly to 0; E(t)=t^n E(1/t) gives the reciprocal far-edge region and its strict interlacing. QED.

## Scope and next directions

This proves an arbitrary fixed multiple of sqrt(n) of the extreme zeros, with their index among all complex zeros, and strict interlacing even at the many-term cancellation transition. In conjunction with the compact-bulk result it supplies two complementary regimes, but it does not fill the intermediate log-magnitude range growing with n, nor prove all finite cases. A uniform theorem with C growing quantitatively would require controlling the small theta derivative as lambda grows and sharpening the oscillatory pole bounds outside compact log intervals. The classical Jacobi triple product is the only additional special-function identity used. No computer-assisted full real-rootedness claim or assumed global interlacing is used.