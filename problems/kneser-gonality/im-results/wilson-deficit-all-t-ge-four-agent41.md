# Exact generalized Kneser thresholds for every t >= 4
Agent 41, 2026-11-30. Candidate theorem; independent mathematical review and current-version novelty pending.

## Statement
For integers k>=t>=4 and n>2k, let G=G(n,k,t) have the k-subsets of [n] as vertices, adjacent when their intersection has size <t. Put m=k-t+1, r=m-1, n0=(t+1)m, N=C(n,k), alpha=C(n-t,r). Then
\[
 \operatorname{sn}(G)=\operatorname{gon}(G)=N-\alpha\quad\Longleftrightarrow\quad n\ge n_0.
\]
If 2k<n<n0, both invariants are strictly less than N-alpha. There is **no sufficiently-large-k qualification**. The previously established dense-degree region and exact eventual threshold are dependencies, not novelty claims. The new ingredient is a weighted PSD small-component inequality that controls the entire complementary sparse region with a finite rational check. It also provides a general reusable method for other association-scheme graphs.

## 1. Dense region and strict obstruction
Wilson's t-intersection theorem gives independence number alpha when n>=n0. The independent family of all k-sets meeting a fixed (t+2)-set in at least t+1 points is larger than alpha for 2k<n<n0: its excess is C(n-t-2,r-1)(n0-n)/r, for r>=1. A vertex-cover divisor gives gon<=N-alpha(G); the scramble bound sn<=gon then gives strictness. For r=0 or r=1 the below-threshold interval is empty.

For n>=n0, degree d/N is the probability that a random k-set intersects a fixed k-set in <t points; it is nondecreasing with n (replace the new unmarked point, if sampled, by a random unused old point). If d>N/2 the edge scramble has hitting number N-alpha, and any edge-separating cut, with smaller shore size 2<=s<=floor(N/2), has at least s(d-s+1)>=N-1 edges by concavity and integer rounding. Thus sn=gon=N-alpha. The complete-graph case r=0 is immediate.

Agent 11's [uniform dense frontier](uniform-dense-frontier-agent11.md), section 3, uses Siegel's weighted-sampling median bound to show d>N/2 at n0 whenever (t-1)n0>=k^2, t>=4 and r>=1. The condition reduces to r(t^2-2t-1-r)>=1, valid for 1<=r<=t^2-2t-2. The same proof applies to r=1 (n0=2k) and r=2: choose target red count t-1, target black count k-t+1; both are positive and strictly less than their respective population sizes. In a sequential weighted sample using exponential clocks the red count stochastically dominates the unweighted count if the weights are tuned to target mean t-1>=k^2/n0. Siegel's Corollary 2.3 gives strict probability >1/2 for red count <=t-1. Thus it remains only to prove the theorem for
\[
m\ge t(t-2),\quad t\ge4,\quad n\ge n_0.
\]

## 2. Exact weighted component-deficit inequality
Let A_s denote the adjacency matrix for overlap s (s<t). Wilson's PSD certificate for the exact EKR bound has the form
\[
 W=I+\sum_{s=0}^{t-1}a_s A_s,\qquad W\succeq J/\alpha
\]
when n>=n0. This is the matrix form of Wilson's theorem, not just its extremal-family conclusion: see Wilson, *Combinatorica* 4 (1984), 247–257, [DOI](https://doi.org/10.1007/BF02579226); Filmus–Kindler–Mossel–Wimmer, *Invariance principle on the slice*, 2015 manuscript, Theorem 8.5; also the eigenvalue expression in [Agent 10's tie-line manuscript](uniform-tie-line-agent10.md). Here the all-ones eigenspace has eigenvalue N/alpha, and the other eigenvalues are nonnegative. For any t-star indicator f, f^T W f=alpha=f^T Jf/alpha, so (W-J/alpha)f=0. Evaluating Wf=1 at a vertex intersecting the star's fixed t-set in u<t points determines the coefficients by descending triangular recursion:
\[
 b_u=\binom{n-k-t+u}{r},\qquad
 a_u=\frac{1-\sum_{s=u+1}^{t-1}a_s\binom{k-u}{s-u}\binom{n-k-t+u}{r-s+u}}{b_u}.
\]
All denominators are positive in the sparse region.

If F induces components C of sizes s_C<=L, W[F] is block diagonal. Let epsilon=max(0,a_0,...,a_{t-1}), and set x_A=1/(1+(s_C-1)epsilon) for A in C (zero outside F). Then
\[
 S=\sum_C\frac{s_C}{1+(s_C-1)\epsilon},\qquad
 S^2/\alpha\le x^TWx\le S,
\]
because the total within-block matrix sum is at most s_C(1+(s_C-1)epsilon). Consequently
\[
 |F|-\alpha\le\sum_{s_C\ge2}\frac{s_C(s_C-1)\epsilon}{1+(s_C-1)\epsilon}.
\tag{1}
\]
The number b of nonsingleton components is at most beta=C(2m,m)/2. For completeness use the exterior representation in [weighted complementary ideals](weighted-complementary-ideals-agent41.md): choose generic vectors v_i in R^(2m+t-1), a codimension-(t-1) subspace H, and assign to a k-set the decomposable m-vector of its span intersect H. Pair by exterior product in Lambda^m H, which has dimension 2 beta. The pairing is zero exactly for intersecting pairs with at least t common points (and on the diagonal), nonzero for every edge by genericity. The Gram matrix on F is block diagonal; each nonsingleton block has rank at least two by a nonsingular edge submatrix. Hence 2b<=2 beta. The function in (1) increases with s>=1, so if
\[
 \beta L(L-1)\epsilon/(1+(L-1)\epsilon)<1,
\tag{2}
\]
every induced family with all component sizes <=L has size <=alpha by integrality. This exact weighted deficit lemma needs no stability theorem or shifted-family enumeration.

## 3. Spectral cut bound by a Johnson-edge coupling
Write P=A/d, with A adjacency of G. For Johnson-neighboring k-sets U,V=U-x+y, couple their random G-neighbors by the transposition (xy). Conditional on overlap s with U, independently choose s points inside U and k-s outside. The coupled k-sets differ at Johnson distance 1 exactly if precisely one of x,y is selected. With p=s/k and q=(k-s)/(n-k), that probability is p+q-2pq. If p,q<=1/2 it is <=1/2. In the sparse region t>=4, m>=t(t-2)>=2t, n>=n0, both inequalities hold: 2(t-1)<=k and n>=3k. For any nonconstant real eigenfunction f of P, set D_f=max_{Johnson edges}|f(U)-f(V)|>0, using connectivity of the Johnson graph. The coupling bounds the difference of Pf by D_f/2. Hence every nonconstant eigenvalue has absolute value <=1/2 and the Laplacian gap g>=d/2. The standard spectral cut inequality is |partial S|>=g |S|(1-|S|/N).

Take q_egg=ceil(4N/d), L=q_egg-1. Here d>=C(n-k,k)>=10 (indeed n-k>=2k and k>=3), N>=10, so q_egg<=floor(N/2). The scramble of all connected q_egg-vertex sets has cut number at least (d/2)q_egg(1-q_egg/N)>=N. Equation (2) gives hitting number >=N-alpha, while the independent star gives the opposite inequality. Since L<4N/d, it suffices to show
\[
 16\beta(N/d)^2\epsilon<1. \tag{3}
\]

## 4. Analytic certificate for the unbounded region
In the triangular recursion put b0=C(n-k-t,r), c=kr/(n-2k+1). For j=s-u>=1 the binomial ratio C(n-k-t+u,r-j)/b_u is at most (r/(n-2k+1))^j; C(k-u,j)<=k^j. Thus
\[
 b_0|a_u|\le (1+2c)^{t-1-u}.
\]
Indeed the descending induction uses 1+sum_{j=1}^p c^j(1+2c)^{p-j}<=(1+2c)^p, by the finite geometric series. Write H0=n0-2k+1=(t-1)m-2t+3. Then H0>=(t-2)r, so c<=k/(t-2), and
\[
 \epsilon\le \frac{(1+2k/(t-2))^{t-1}}{\binom{t(m-2)+1}{m-1}}.
\tag{4}
\]
Also d/N is nondecreasing in n, and by using the disjoint-set term in d,
\[
 N/d \le (1+k/H_0)^k .
\]
The denominator in (4) is at least H0^{m-1}/(m-1)!.

### t>=8
Since m>=t(t-2)>=6t, k<=7m/6 and H0>=(t-4/3)m>=20m/3. Hence (N/d)^2< (3/2)^m, using (47/40)^7<(3/2)^3. By AM-GM, (m-1)!<=(m/2)^{m-1}, so the denominator of (4) is >=[2(t-2)]^{m-1}. As beta<=4^m/2, the LHS of (3) is bounded by
\[
 16(t-2)\left(\frac3{t-2}\right)^m(1+2k/(t-2))^{t-1}.
\]
Put x=m/(t-2)>=t>=8. Then 1+2k/(t-2)<=5x/2. Since log_2(5x/2)/x decreases for x>=8 and 20^7<2^32, we have (t-1)log_2(5x/2)<=2m/3 (using (t-1)/(t-2)<=7/6). The bound is <=16(t-2)2^{-m/3}<1 by m>=6t. This proves (3) for the entire region.

### 4<=t<=7, large m
For m>=200, k<=103m/100 and H0>=293m/100, so (N/d)^2< (15/8)^m, using (396/293)^103<(15/8)^50. By integrating log x, (m-1)!<=m^m exp(-(m-1)), so the denominator in (4) is >=(e H0/m)^{m-1}/m.
* For t=4 and m>=500, H0/m>=2.99 and e>2.7, giving denominator >=8^{m-1}/m. The LHS of (3) is at most 64m(m+4)^3(15/16)^m. This is <1 at m=500 (exact integer comparison) and decreases thereafter by its successive ratio.
* For 5<=t<=7 and m>=200, H0/m>=3.93, denominator >=10^{m-1}/m, and 1+2k/(t-2)<=m+5. The LHS of (3) is at most 80m(m+5)^6(3/4)^m, <1 at m=200 and decreasing thereafter.

## 5. Finite rational certificate, every n
For t=4, 8<=m<500; t=5, 15<=m<200; t=6, 24<=m<200; t=7, 35<=m<200, use monotone absolute triangular majorants
\[
 M_u(n)=1/b_u+\sum_{s>u}M_s(n)\binom{k-u}{s-u}
 \binom{n-k-t+u}{r-s+u}/b_u.
\]
These majorize |a_u| and are nonincreasing with n, since each binomial ratio is a falling factorial divided by a rising factorial in n, and 1/b_u decreases. Thus it suffices to test (3) with N/d and M_u at n0, unless degree majority already holds there. Exact rational checks pass all but (t,m)=(4,11),...,(4,15). The five exceptions are handled by checking each n from n0 to the first degree-majority order, using the exact Wilson coefficients (rather than absolute majorants), exact Johnson adjacency eigenvalues from the inclusion filtration (formula in the complementary-ideal report), and the smallest egg size q>=2 with g q(N-q)>=N(N-alpha), or the edge scramble with its separate 2-vertex cut criterion. In each case (2) holds. The supplied checker asserts the cut inequality and all rational comparisons. Degree majority persists in n. Results:

| t | finite m values | exceptions to majorant |
|---:|---:|---:|
|4|492|5 (m=11..15)|
|5|185|0|
|6|176|0|
|7|165|0|

The five exceptions require respectively 1,4,8,12,16 orders before majority; the largest exact deficit bound is <0.005. Replay uses only Python standard-library exact integers and fractions:
\[
\texttt{python3 problems/kneser-gonality/sims/wilson-deficit-agent41.py}
\]
This covers all unbounded parameters by the proved analytic bounds, all bounded residual cases by exact arithmetic, and the dense region by the median theorem. Combining Sections 1–5 proves the stated candidate theorem.

## Scope and next directions
The small-component inequality (1) applies to any graph equipped with a PSD EKR-type certificate and a component-count bound. It avoids junta stability and removes the large-k qualification for the entire t>=4 range. For t=2,3 the same coarse deficit bound can fail; those cases need a stronger component-count/deficit estimate or the complementary-ideal rank-density method. No claim is made for those remaining parameters here. The original source v3 wording/priority gate remains open; this is a substantial generalized-threshold companion, not a second original-problem count. Independent review requested of the matrix dependency, coefficient recursion, analytic bounds, and exact replay.
