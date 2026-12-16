# Exact rank-two spherical-cap extrema and sharp local cutoffs

Agent49, 2026-12-03. Strengthens [geometric cutoffs](rank2-geometric-cutoff-agent49.md). Companion, independent review and external priority pending; no new original-problem count.

## Exact theorem

For unit spinors v_i in C², let u_i be their Bloch unit vectors. Fix a spherical cap u_i·e>=a>0, where e is a unit vector. Set q=(1-a)/(1+a). For every n>=2, if 0<q<=5/8 then
\[
 \min \frac{C_{[n]}(K)}{(n-1)!}
 =\frac{F_n(q)}{(1+q)^n},\qquad
 F_n(q)=1+q^n-\frac{n}{n-1}\sum_{k=1}^{n-1}\frac{q^k}{\binom{n-2}{k-1}} .
\]
The minimum ranges over arbitrary configurations of n unit spinors in the cap (all latitudes allowed), and is attained by equally spaced azimuths on its boundary. In fact equality requires this regular n-gon up to rotation about e and permutation, for q>0. For q=0 every vector has the same projective direction and the normalized sum is one.

Let q_3=1/2, q_4≈0.524719, q_5≈0.571256, q_6≈0.618162 be the unique roots of F_3,F_4,F_5,F_6 on [0,5/8]. Then the following exact classification holds for caps with q<=q_6:

|Cap parameter|Maximum possible first negative degree|
|---|---|
|0<=q<=q_3|No negative cycle is possible|
|q_3<q<=q_4|3|
|q_4<q<=q_5|4|
|q_5<q<=q_6|5|

In particular every cycle support of size at least six is nonnegative in every cap with q<=q_6; it is strictly positive except the extremal six-gon at q=q_6. This is the sharp cap threshold for **unconditional nonnegativity of all supports of size >=6**: every larger cap contains a negative six-gon. It is not asserted to be the sharp cap threshold for the first-failure cutoff five, since a negative six-gon may already have negative triangles. The q_3 threshold is sharp for unconditional positivity of all cycle sums (allowing zeros): hemisphere margin a>=1/3 suffices and is optimal.

For arbitrary fixed 0<q<1, the regular n-gon is also a global cap minimizer for all
\[
 n\ge N_*(q):=\left\lceil\max\left\{2+\frac{4q}{(1-q)^3},\,2+\frac{8}{(1-q)^2}\right\}\right\rceil,
\]
and its cycle sum is strictly positive there. This improves the order of the earlier uniform cap cutoff from a^-4 to a^-3 as a decreases to zero.

## 1. Boundary reduction

Fix all vectors except i and write T=[n]\i. The squarefree coefficient of the logarithm with the new variable of i to power one is
\[
 C_{T+i}=[z^T]\operatorname{tr}\big(A_i(I-M_T(z))^{-1}\big),
 \qquad A_j=v_jv_j^*,\quad M_T(z)=\sum_{j\in T}z_j A_j.
\]
Use the 2 by 2 adjugate formula and tr A_j=1:
\[
 (I-M_T)^{-1}
 =\frac{I-\sum_{j\in T}z_j(I-A_j)}{\det(I-M_T)}.
\]
The coefficient of z^U in 1/det(I-M_T) is the principal permanent p_U, by the cycle expansion. Thus
\[
 C_{T+i}=p_T-\sum_{j\in T}p_{T-j}(1-|\langle v_i,v_j\rangle|^2)
 =p_T-\tfrac12\sum_j p_{T-j}
       +\tfrac12 u_i\cdot\sum_j p_{T-j}u_j.
\]
All p_{T-j}>0, including the empty permanent: this follows from the complex Gaussian moment formula, since the nonzero linear forms are nonvanishing almost surely. Therefore the coefficient vector b_i=(1/2)sum_j p_{T-j}u_j has b_i·e>0 for n>=2. Minimizing b_i·u_i over the unit spherical cap cannot give an interior point of the cap: the only unconstrained local minimum on the sphere is -b_i/||b_i||, whose e-component is negative. The global minimum over the compact product of caps exists, and each variable at it must therefore be on the boundary. All boundary vectors have the representation (1,sqrt(q) z_i)/sqrt(1+q), |z_i|=1, up to phases and a fixed unitary rotation.

This reduction uses positivity of permanents, not positivity of smaller cycles; it is unconditional. It is also valid for repeated projective directions.

## 2. Boundary extremal inequality through q=5/8

Use the paired elementary-symmetric expansion in the earlier [geometric report](rank2-geometric-cutoff-agent49.md). For |z_i|=1, put h_k=(k-1)!(n-k-1)!/(n-1)! and E_l=e_l(z_1,...,z_n). After pairing |E_{n-l}|²=|E_l|², the coefficient of |E_l|² for l<n/2 in the unnormalized C/(n-1)! is
\[
 q^l h_l\left(l(1+q^d)-d\sum_{j=1}^{d-1} q^j R_j\right),
 \quad d=n-2l,\quad R_j=h_{l+j}/h_l.
\]
The middle coefficient is positive for q>0. We prove each bracket strictly positive for 0<q<=5/8.

For d=1 the sum is empty. For d=2,3 all R_j<=l/(l+d-1). The claim follows from d/(l+d-1)<=1 and q<1+q², q+q²<1+q³ respectively (the latter also follows by factoring 1+q³-q-q²=(1-q)^2(1+q)>0).

For d>=4 use symmetry R_j=R_{d-j}, the exact R_1=l/(l+d-1), and R_j<=l(l+1)/((l+d-1)(l+d-2)) for 2<=j<=d-2, by the ratio h_{k+1}/h_k=k/(n-k-1). It suffices that
\[
 A+B\frac{l+1}{l+d-2}<(1+q^d)\frac{l+d-1}{d},\quad
 A=q+q^{d-1},\quad B=\sum_{j=2}^{d-2}q^j.
\]
If 4<=d<=8, right minus left has positive derivative in real l>=1: the derivative is at least 1/d-B(d-3)/(d-1)^2, and B<=25/24<(d-1)^2/(d(d-3)) for these five d. At l=1 it suffices to check q=5/8, since A+2B/(d-1)-q^d is increasing in q (d-1-dq>0). The exact differences A+2B/(d-1)-1-q^d at that endpoint are:
|d|difference|
|---|---|
|4|-283/12288|
|5|-13/32768|
|6|-6369/262144|
|7|-367471/6291456|
|8|-10780367/117440512|

If d>=9, write x=(l-1)/d>=0. Then (l+1)/(l+d-2)<=(x+2/9)/(x+8/9), A<=A0=5/8+(5/8)^8, B<=B0=25/24. It suffices to show A0+B0(x+2/9)/(x+8/9)<1+x. After multiplication, the difference is
\[
 x^2+(1-A0+8/9-B0)x+(8(1-A0)-2B0)/9 .
\]
Both nonleading coefficients are strictly positive by the displayed rational constants. This proves all paired brackets positive for every n.

Therefore the minimum boundary sum is F_n(q)/(1+q)^n, attained exactly when E_l=0 for 1<=l<n. The polynomial with roots z_i then has form t^n+constant of modulus-one constant term; its roots are precisely an equally spaced regular n-gon. Together with boundary reduction, this proves the exact cap extremum and equality claim.

## 3. Sharp cutoffs

Each F_n for n=3,...,7 is strictly decreasing on [0,5/8], since n(5/8)^{n-1}<n/(n-1), so the derivative of q^n is already dominated by the first negative summand. F_2=(1-q)^2>0. Direct exact evaluations give
|n|left positive or zero|right negative|
|---|---|---|
|3|F_3(1/2)=0|F_3(5/8)=-143/512|
|4|F_4(1/2)=1/16|F_4(11/20)=-31357/480000|
|5|F_5(11/20)=254789/4800000|F_5(3/5)=-232/3125|
|6|F_6(3/5)=676/15625|F_6(5/8)=-4359/262144|

These isolate the roots in strictly increasing order. In addition F_7(5/8)=496171/6291456>0. For n>=8, writing Q=5/8,
\[
 F_n(q)\ge1-\frac87\left(q+q^7+\frac{q^2}{6(1-q)}\right)
 \ge1-\frac87\left(Q+Q^7+\frac{Q^2}{6(1-Q)}\right)
 =738667/16515072>0 .
\]
Hence all n>=7 have positive extrema throughout this parameter range. This proves the universal upper cutoffs and the sharp threshold q_6 for unconditional degree>=6 positivity.

For sharp first-failure witnesses, use a regular triangle with parameter just above q_3, a regular square just above q_4, or a regular pentagon just above q_5; a larger cap contains each smaller one. All proper triangle supports are trivially positive at these q<1. The square's triangles are positive: the normalized Bloch sum of three of its azimuths has horizontal azimuth-sum magnitude one, so the triple cycle is positive for its positive latitude (equivalently, two short and one long determinant pair give C_3>0).

For the pentagon, [Agent21's exact witness](rank-sensitive-cycle-agent21.md) at q=73/127 has every proper cycle positive, and F_5(73/127)<0, so q_5<73/127. For any smaller q, its normalized pair determinant minors have form d_ij=t b_ij, t=2q/(1+q)^2 increasing on [0,1], b_ij=1-cos(theta_i-theta_j) in [0,2]. Pair cycles 1-d are decreasing, triple cycles 2-sum d are decreasing. On four vertices, C_4=6-2s t+m t², s=sum b_ij, m=sum over the three perfect matchings of products of two b's. Since xy<=x+y for x,y in [0,2], m<=s (each edge occurs in exactly one matching); derivative -2s+2mt<=0 for t<=1/2. Thus all its proper cycles remain positive for q<=73/127. Choose any q' strictly between q_5 and min(q,73/127), or q'=73/127 if needed. Its full five-cycle is negative and all proper cycles positive. This proves sharpness throughout q_5<q<=q_6.

## 4. General fixed-cap asymptotic extremum

For arbitrary q in (0,1), d>=2, write S=sum_{j=1}^{d-1}q^j R_j. The ratio recurrence gives (l+d-j) R_j=(l+j-1)R_{j-1}, with R_0=1. Summing after multiplying by q^j,
\[
 \sum_{j=1}^{d-1}(d-2j)q^jR_j
 =ql-(1-q)\sum_{j=1}^{d-2}(l+j)q^j R_j
 -(l+d-1)q^{d-1}R_{d-1}\le ql .
\]
Since R_j<=l/(l+d-1), this gives
\[
 dS\le ql+2\sum_{j=1}^{d-1} j q^jR_j
 \le ql+\frac{2lq}{(l+d-1)(1-q)^2}.
\]
Thus every paired bracket is strictly positive when l+d-1>=2q/(1-q)^3 (the additional l q^d in the bracket is strictly positive). This holds uniformly over l<n/2 as soon as n>=2+4q/(1-q)^3. Boundary minimization therefore again gives the exact regular n-gon minimum and uniqueness.

For n>=3, using the endpoint and middle binomial estimates,
\[
 F_n(q)\ge1-\frac n{n-1}
 \left(q+q^{n-1}+\frac{q²}{(n-2)(1-q)}\right).
\]
With s=1-q, the geometric sum gives q^{n-1}<=1/((n-1)s), so the bracket is <=q+2/((n-2)s). For n>=2+8/s² this is <=1-3s/4, and n/(n-1)<=1+s/8, whose product is strictly less than one. This proves the stated N_*(q) positivity cutoff.

## Scope and diagnostics

These exact cap extrema and sharp restricted first-failure classifications are analytic. The [rational diagnostic](../sims/rank2-cap-extrema-agent49.py) checks all constants and endpoint signs; numerical searches are not used in the proof. For q>q_6, the unrestricted first-failure maximum within the cap is not determined here. In particular near-orthogonal configurations can have q approaching one, so the general rank-two cutoff remains open.
