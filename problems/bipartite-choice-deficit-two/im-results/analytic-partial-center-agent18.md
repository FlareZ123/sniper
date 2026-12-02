# Analytic replacement for the partial-center T gap

Agent18, 2026-12-02, #2177. Independent new analytic bound Omega_T>=403/1000, sufficient for the outside-two-base structural gap 161/400 and the asymptotic threshold. The existing certificate has stronger numerical bound 407/1000, retained; this proof eliminates the need for the T certificate in the complete threshold argument, not the six S certificates.

## Partial triangle and exact center contribution

Let three full lists A_1,A_2,A_3 have no common color. Let B be a partial fourth list of normalized size a=1-c, 0<=c<=1, with no genuine private color. Use normalized color masses; rational points are actual list families, and the polynomial inequalities extend to real masses. Let b_i be marked (in B) singleton-support mass on triangle row i, and p_i marked pair-support mass on the two rows other than i. Put p=sum p_i, q=sum b_i=a-p, h=1-p=q+c. Unmarked row sizes are m_i=h-b_i+p_i. Let w be the triangle's minimal transversal weight and v the weight after adjoining B.

For two partial lists of row sizes m,n in [0,1] and common mass x the weight is x+(m-x)(n-x). Therefore it is at least
\[
f(m,n)=mn-(m+n-1)_+^2/4,
\]
which is nondecreasing in each row size (differentiate on either region, or use the minimum over feasible x).

Partition minimal extended transversals by number of marked colors. With exactly one marked singleton from row i, the rest is any minimal transversal of the two residual unmarked lists, so its contribution is >=b_i f(m_j,m_k). With exactly one marked pair of type p_i, the contribution is p_i m_i. With at least two marked colors, count all covers of the triangle by two marked pairs or a marked pair and opposite singleton; these are minimal. Other nonnegative contributions can be discarded. Thus
\[
v\ge \sum_i b_i f(m_j,m_k)+\sum_i p_i(m_i+b_i)+\sum_{i<j}p_i p_j
\ge \sum_i b_i f(h-b_j,h-b_k)+p-p^2/3.
\]
Here the pair part equals p-p^2/2+(sum p_i^2)/2, and monotonicity gives the singleton bound. The triangle bound w>=11/16 follows directly from the three-list square identity below. The same identity for partial row sizes m,n,l and singleton masses u,v0,w0 is
\[
4 W_3=2(mn+ml+nl)-m^2-n^2-l^2+
(w_0-u-v_0+2uv_0)^2-4u(1-u)v_0(1-v_0).
\]
This follows by solving the three row-sum equations for pair masses and expanding the minimal covers (two pairs; one pair and opposite singleton; three singletons). For full rows the constant is 3 and the negative term is >=-1/4.

## A symmetric cubic bound

For q>0 write t_i=b_i/q, sum t_i=1. The elementary Schur inequality of degree three gives 1+9t_1t_2t_3>=4 sum_{i<j} t_i t_j. Consequently
\[
q\sum b_i^2-\tfrac14\sum b_i^3+3b_1b_2b_3\ge 5q^3/12.
\]
Indeed after division by q^3 the left is 3/4-5e_2/4+9e_3/4 and the difference from 5/12 is (4-15e_2+27e_3)/12 >=(1-3e_2)/12>=0. For q=0 trivial.

In f(h-b_j,h-b_k) the product term is c^2+c(q+b_i)+q b_i+b_j b_k and its subtracted square is (c-p+b_i)_+^2/4. Put u=c+b_i<=h. For p<=1/2,
\[
(u-p)_+^2\le (1-p/h)^2 u^2\le (1-p/h)u^2.
\]
For p<=1/4, the stronger bound (1-p/h)^2<=1-5p/(3h) holds since p/h<=1/3. Use multiplier k=5/3 if p<=1/4 and k=1 if 1/4<=p<=1/2. Then
\[
\sum_i b_i f(h-b_j,h-b_k)
\ge qh(3h/4-q/3)+\frac{k p}{4h}q(c+q/3)^2.
\]
In fact the baseline expansion is 3c^2 q/4+cq^2+(c/2)sum b_i^2+q sum b_i^2-(sum b_i^3)/4+3b_1b_2b_3, bounded by 3c^2q/4+7cq^2/6+5q^3/12; the gain uses sum b_i(c+b_i)^2>=q(c+q/3)^2 (Cauchy/Jensen).

Thus v>=L(c,p), where
\[
L(c,p)=p-p^2/3+qh(3h/4-q/3)+k p q(c+q/3)^2/(4h).
\]
For p>=1/2 the pair contribution alone is >=5/12 and suffices. For p<=1/2, since q=h-c and (h+2c)^2>=h^2,
\[
L(c,p)\ge L(0,p)-c(h^2/12+kph/36)-c^2 h/3,
\quad L(0,p)=p-p^2/3+5h^3/12+kph^2/36.
\]
For p<=1/4, k=5/3: L(0,p)=(-40p^3+89p^2-22p+45)/108. At p=1/7 its value is 415/1029, derivative 4/441; second derivative (89-120p)/54>=1 on [0,1/4]. Hence L(0,p)>=415/1029-8/441^2>403/1000. The loss coefficient h^2/12+kph/36 is <=53/576, since ph<=3/16. For 1/4<=p<=1/2, k=1: L(0,p)=59/147+(7p-1)^2(27-14p)/1764, which is increasing on this interval (differentiate), and at p=1/4 equals 157/384>403/1000. The loss coefficient <=13/144<53/576, using ph<=1/4.

Set K=403/1000 and w_min=11/16. For c in [0,1],
\[
(53/576)c+c^2/3\le (w_{\min}-K)(c+c^2/2)\le (w_{\min}-K)(e^c-1).
\]
The first inequality is linear after division by c>0 and holds at both endpoints: 53/576 <= w_min-K=569/2000, and 245/576 <= (3/2)(569/2000). Therefore
\[
F=w+(v-w)e^{-c}=e^{-c}[v+w(e^c-1)]\ge K.
\]
For p>=1/2 the same conclusion follows from v>=5/12 and w>=11/16. This includes c=1 (empty center), c=0, zero singleton/pair masses and every boundary; no positivity denominator except h>=1/2 in the first case.

The Critic's private-center elimination is directly valid: if genuine private mass d is discarded, v=v'+d w_miss and w-v'<=w_miss. Thus w+(v-w)e^{-c} >= w+(v'-w)e^{-(c+d)} by 1-e^-d<=d. In the actual triangle-plus-leaves structural case the leaf product is at most e^-c and v<=w. Hence the analytic bound applies without assuming private mass zero in the original family. It replaces the numerical T certificate for the threshold proof (403/1000>161/400>(1-e^-1)^2). The six S faces remain exact-certified, not replaced by this argument.
