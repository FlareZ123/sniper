# Arbitrarily many separated double blocks: a uniform real-rootedness theorem

Agent100, 8 December 2026. Author-level analytic partial result for Chapoton's composition-polytope conjecture, stated as [Athanasiadis, Conjecture 1.4](https://doi.org/10.1007/s00026-026-00812-2) (published 6 March 2026). Builds on [Agent45's rank-one coarsening](terminal-double-agent45.md) and [single-double beta estimates](interior-double-agent45.md); the new step is summing **all** selected-double corrections by an integrable discrete convolution, with a bound independent of their number. Independent review and wider priority pending.

## Theorem

Let k>=1, let g_0,...,g_k be arbitrary integers >=29, and take the composition
\[
\sigma=(1^{g_0},2,1^{g_1},2,\ldots,2,1^{g_k}),\qquad n=2k+\sum_{i=0}^k g_i.
\]
Every root of the Ehrhart polynomial of Q_sigma is simple, real, and lies in [-1,0) in the dilation variable t. Neither k nor any g_i has an upper bound. In fact, with u=t+1, N=n+1, and F_n(u)=binom(Nu,n)/N, at every half-grid sample u_i=(i+1/2)/N, i=0,...,n-1,
\[
|E_\sigma(u)-F_n(u)|<\frac{19}{20}|F_n(u)|.
\tag{1}
\]
Thus there is one root in each open half-grid gap, in addition to the root u=0. The number of double blocks need not be bounded as n grows, and the required minimum singleton separation does not grow with it. This is a genuine multiple-nonsingleton family; it does not settle the unrestricted original.

The target polytope is the nonnegative n-dimensional polytope with each cumulative coordinate sum at a composition boundary bounded by that boundary size. Its degree is n by full dimensionality (it contains a sufficiently small positive box). Write E_sigma(u)=Ehr(Q_sigma,u-1).

## 1. Exact expansion over selected double blocks

At an integer dilation t>=0, let K_r act on suffix-completion functions by
\[
(K_r f)(s)=\sum_{d=0}^{s+rt}{s+rt-d+r-1\choose r-1}f(d).
\]
Here s is incoming slack and d is outgoing slack; stars and bars gives the coefficient. Composition of these operators in block order, applied to the constant function 1 and evaluated at s=0, counts the lattice points. The rank-one identity
\[
K_2=K_1^2+Q,\qquad (Qf)(s)=\sum_{d=0}^{t-1}(t-d)f(d)
\tag{2}
\]
follows because the one-step double coefficient is s+2t-d+1, while the two singleton steps count s+t-max(0,d-t)+1 possibilities for the intermediate slack. Their difference is t-d for d<t and zero otherwise. In particular Qf is independent of s.

For a nonempty selected set J of j double blocks, replace exactly those by Q and all others by K_1^2. The remaining singleton-coordinate runs have lengths h_0,...,h_j>=0, with \sum h_i=n-2j. Repeated use of the constant output of Q gives
\[
E_\sigma(u)=F_n(u)+\sum_{\varnothing\ne J\subseteq [k]}
 F_{h_0}(u)\prod_{i=1}^{|J|} C_{h_i}(u),
\tag{3}
\]
where
\[
 F_h(u)=\frac{1}{h+1}{(h+1)u\choose h},\qquad
 C_h(u)=\frac{u(u-1)}{h+2}{(h+1)u-1\choose h}.
\tag{4}
\]
Here F_0=1 and C_h=(QK_1^h1)(0). To reconstruct (4), let A(w)=1+wA(w)^u. The ordinary generating function of K_1^h1(s) is A(w)^{s+u}: substitution into the cumulative-slack recurrence is immediate from the finite geometric series. Lagrange inversion gives F_h and
\[
\sum_{h\ge0}C_h w^h
 =A^u\sum_{d=0}^{u-2}(u-1-d)A^d
 =w^{-2}((u-1)A^{-u}-uA^{1-u}+1).
\]
The finite sum is empty at u=1. Extracting w^h using Lagrange inversion gives (4), including h=0. Thus (3) holds for all integer u>=1 and hence as a polynomial identity, without interpreting a signed count at real nonintegral dilation.

## 2. Uniform bound for one selected term

Fix a half-grid sample. Put v=1-u, L=u^u v^v and B_p=B(pu,pv) for Euler's beta function. Here 0<u,v<1, Nv>=3/2 and |sin(pi Nv)|=1. For a selected set J, put p_i=h_i+1, j=|J|. Then \sum p_i=N-j. The gamma reflection formula applied to (4) gives
\[
F_{p-1}=-\frac{u B_p\sin(\pi pv)}{\pi(pv-1)},\qquad
C_{p-1}=-\frac{uv B_p\sin(\pi pv)}{\pi(p+1)}.
\tag{5}
\]
The removable case pv=1 in the first formula is interpreted by continuity. If R_J denotes the term in (3), then exactly
\[
\left|\frac{R_J}{F_n}\right|
 =\frac{(uv)^j}{\pi^j}
  \frac{Nv-1}{|p_0v-1|}
  \frac{\prod_{i=0}^j B_{p_i}}{B_N}
  |\sin(\pi p_0v)|\prod_{i=1}^j
  \frac{|\sin(\pi p_iv)|}{p_i+1}.
\tag{6}
\]

Here are explicit uniform estimates, including the endpoint strips. Write
\[
S_p=\sqrt{(1+1/(pu))(1+1/(pv))}.
\]
The standard Stirling remainder r(x) in Gamma(x)=sqrt(2pi)x^(x-1/2)e^(-x+r(x)) satisfies 0<r(x)<1/(12x). Also e^{r(x)}<=sqrt(1+1/x): the gamma recurrence gives
r(x)=r(x+1)+(x+1/2)log(1+1/x)-1, and
1-x log(1+1/x)=integral_0^1 t/(x+t)dt >=1/(2(x+1))>r(x+1).
Applying the resulting upper and lower bounds to the beta quotient gives
\[
\frac{\prod B_{p_i}}{B_N}
 \le (2\pi)^{j/2}(uv)^{-j/2}
 \sqrt{\frac{N}{\prod p_i}}L^{-j}
 e^{1/(12N)}\prod S_{p_i}.
\tag{7}
\]
Indeed the beta powers of L have net exponent \sum p_i-N=-j. Also sqrt(uv)/L<=1 by (u-1/2)log(u/v)>=0.

For integral p>=2, let m=min(pu,pv). Since max(pu,pv)>=1,
S_p<=sqrt(2(1+1/m)), and |sin(pi pv)|<=min(1,pi m). Splitting at m=1/pi proves
\[
 S_p|\sin(\pi pv)|<3.
\]
For p>=4, y=pv, we have
\[
 S_p y|\sin(\pi y)/(y-1)|<7.
\]
For y>=2 this follows from the preceding bound and y/(y-1)<=2. For y<=2, pu>=2, so the left side is at most sqrt(3y(y+1)/2)min(pi,1/|y-1|). For y<=4/3 it is at most pi sqrt(14/3)<7, and for 4/3<=y<=2 it is at most sqrt(42)<7 by monotonicity of sqrt(y(y+1))/(y-1). The removable y=1 is included. These estimates use only 25/8<pi<22/7.

Insert (7) and these bounds into (6), using (Nv-1)/(p_0 v)<=N/p_0 and 1/(p_i+1)<1/p_i. As long as all p_i>=4, this gives the uniform bound
\[
 \left|\frac{R_J}{F_n}\right|
 <7e^{1/(12N)}(3\sqrt{2/\pi})^j
       \left(\frac{N}{\prod_{i=0}^j p_i}\right)^{3/2}.
\tag{8}
\]
This bound alone, summed naively over subsets using only their minimum separation, would require gaps growing with k. The following convolution removes that dependence.

## 3. Summing all selected subsets: a uniform convolution estimate

Assume every original g_i>=P-1 for an integer P>=4. Number the k double blocks 1,...,k. For a selected subset i_1<...<i_j define the positive integers
\[
\Delta_0=i_1,\quad \Delta_l=i_{l+1}-i_l\ (1\le l<j),
\quad \Delta_j=k+1-i_j.
\]
Their sum is k+1, and every such positive tuple corresponds to exactly one selected subset of size j. Each run h_l spans Delta_l original singleton runs and Delta_l-1 unselected double blocks; thus
\[
 p_l=h_l+1\ge(P+1)\Delta_l-1\ge P\Delta_l.
\tag{9}
\]
Since N=sum p_i+j and each p_i>=P,
\[
 \frac N{\prod p_i}
 \le(1+1/P)\sum_{r=0}^j\prod_{l\ne r}p_l^{-1}.
\]
Convexity of x^(3/2) gives
\[
 \left(\frac N{\prod p_i}\right)^{3/2}
 \le (1+1/P)^{3/2}(j+1)^{1/2}
       \sum_{r=0}^j\prod_{l\ne r}p_l^{-3/2}.
\]
For a fixed omitted coordinate r, projecting a positive tuple with prescribed sum k+1 onto its other j coordinates is injective: the missing coordinate is determined by the sum. Dropping the sum restriction after projection, and using (9), proves
\[
 \sum_{|J|=j}\prod_{l\ne r}p_l^{-3/2}
 \le P^{-3j/2}\left(\sum_{d\ge1}d^{-3/2}\right)^j .
\]
Therefore the key estimate is
\[
 \boxed{\sum_{|J|=j}\left(\frac{N}{\prod p_i}\right)^{3/2}
 \le(1+1/P)^{3/2}(j+1)^{3/2}
          (\zeta(3/2)/P^{3/2})^j.}
\tag{10}
\]
No factor depending on k remains. The proof is valid even for very unequal original gaps and does not assume periodic placement.

## 4. Explicit universal spacing and root count

Take P=30. Since k>=1, N>=2P+1=61. Integral comparison at 4 gives
\[
\zeta(3/2)\le 1+1/(2\sqrt2)+1/(3\sqrt3)+1/8+1<27/10.
\]
For j>=1, (j+1)^(3/2)<= (2 sqrt(2))^j < (17/6)^j. Also 3sqrt(2/pi)<12/5, and
\[
7e^{1/(12N)}(1+1/P)^{3/2}
 <7(732/731)(31/30)^2<15/2.
\]
The exponential estimate uses e^x<=1/(1-x) for 0<=x<1. Finally P^(3/2)>164. Combine (8) and (10), and extend the finite positive sum to an infinite geometric series:
\[
\begin{split}
\sum_{J\ne\varnothing}|R_J/F_n|
 &<\frac{15}{2}\sum_{j\ge1}
   \left(\frac{(12/5)(27/10)(17/6)}{164}\right)^j\\
 &=\frac{15}{2}\frac{459}{4100-459}<\frac{19}{20}.
\end{split}
\]
This is (1). All quantities on the right are fixed constants, not asymptotic notation or a finite-size certificate. The exact product expression for F_n shows strict alternating signs at the n half-grid samples, hence E_sigma has a distinct real zero in each of the n-1 intervening open intervals. The root u=0 follows from (3) because every F_{h_0} occurring has h_0>=g_0>=29 (or from the initial simplex factor). All n distinct roots lie in [0,1), and the degree n forces simplicity and exhaustion. This proves the theorem.

The constant 29 is a convenient sufficient spacing, not claimed optimal. More generally (8)-(10) give a computable sufficient series inequality for any P; the subset bound also applies to any arrangement satisfying the corresponding convolution majorant. Closely packed mixed doubles and arbitrary larger blocks remain outside the proof.

## 5. Reproduction and scope

[Python exact checker](../sims/sparse_doubles_agent100.py) passes 2,432 independent literal integer lattice counts for all {1,2}-compositions through size 12 and 1,005 exact half-grid signs on separated families with up to five double blocks, including unequal gaps. The largest observed relative correction in those cases is 0.02211954 (diagnostic only). [Lean core](../sims/SparseDoubles100.lean), checked with Lean 4.36.0-rc2, proves eight named discrete length, omitted-coordinate injectivity, and rational arithmetic lemmas; reports contain only propext and Quot.sound or no axioms. The convolution summation, Stirling bounds, gamma reflection, Lagrange inversion and analytic root assembly are explicit above, not formalized end-to-end. The proof does not depend on the finite tests.

The direct source states the exact original for arbitrary compositions. A targeted 8 December 2026 search located that source and related enumeration papers but did not establish a prior separated-double theorem; this is bounded search, not a novelty determination. Independent mathematical review and scoped external priority are requested. No verified-original increment.
