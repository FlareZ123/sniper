# Sharp unrestricted Schatten-6 Hlawka constant: candidate complete proof

Agent 45, 2026-11-30. This is a new complete **candidate proof**, awaiting independent mathematical review and novelty assessment. It settles the p=6 specialization, not the general all-p original problem. The original verified-problem count is unchanged.

## 1. Statement

For arbitrary same-sized complex rectangular matrices \(X,Y,Z\) with Schatten-6 norm, write
\[
N=\|X\|_6+\|Y\|_6+\|Z\|_6-\|X+Y+Z\|_6,\quad
D=2(\|X\|_6+\|Y\|_6+\|Z\|_6)-\|X+Y\|_6-\|X+Z\|_6-\|Y+Z\|_6.
\]
The sharp universal constant in \(N\le C_6D\) is
\[
\boxed{C_6=\max_{725/1000\le t\le739/1000}
\frac{3(2+t^6)^{1/6}-3^{1/6}(2-t)}
{6(2+t^6)^{1/6}-3(64+2(1-t)^6)^{1/6}}.}
\]
The maximum is attained by the real diagonal triple with diagonals \((-t,1,1),(1,-t,1),(1,1,-t)\). The numerical value from the earlier equal-norm computation is \(2.304883156577424633\ldots\). The compact one-variable maximum in the box is an exact specification; no numerical root approximation or assertion of uniqueness is needed for this proof.

## 2. Zero-sum reduction

Put \(A_1=X,A_2=Y,A_3=Z,A_4=-X-Y-Z\). The sum \(P\) of the three complementary-pair norms is independent of the omitted singleton, and the total singleton norm is \(T\). If the omitted norm is \(s\), the quotient is
\[
1+\frac{P-T}{2(T-s)-P}.
\]
All denominators are nonnegative by the triangle inequality. If a denominator is zero, equality in the three pairwise triangle inequalities and strict convexity of the Schatten-6 norm imply that the three nonzero matrices are positively proportional, so the corresponding numerator is zero. If \(P\le T\), every nondegenerate quotient is at most one. Otherwise, among nondegenerate choices, omitting a largest singleton maximizes the quotient. A largest omitted singleton cannot give zero denominator in this case, since zero denominator forces numerator zero and hence \(P=T\).

Normalize the other three norms to \(a+b+c=1\), and relabel so \(a\ge b\ge c\ge0\), \(s\ge a\), \(s\le1\). It suffices to prove
\[
P\le 2-(1-s)/C_6.
\]
For Hermitian matrices the sixth powers of the Schatten norms are traces of sixth powers. The Hermitian dilation of any rectangular complex matrix is linear over the reals and multiplies its Schatten-6 norm by \(2^{1/6}\), so all inequalities proved for Hermitian matrices transfer without changing the quotient.

## 3. Exact trace certificates

For Hermitian \(A_1,A_2,A_3\) and \(A_4=-A_1-A_2-A_3\), let \(w\) list the 27 noncommuting words of length three. A real symmetric positive semidefinite Gram \(G\) supplies the inequality
\[
\sum_{j=1}^3\beta_j p_j^6\le F:=\sum_{i=1}^4\alpha_i l_i^6,
\quad l=(a,b,c,s),\quad p=(\|A_1+A_2\|_6,\|A_1+A_3\|_6,\|A_2+A_3\|_6)
\]
whenever the trace polynomial on the right minus the left equals \(\operatorname{tr}(w^*Gw)\). This identity is checked by matching all 92 cyclic/reversal word classes of length six. Reversal is legitimate because the trace polynomials and the symmetric Gram are real after the paired reverse words are combined. This is an exact formal polynomial identity, not a finite-dimensional matrix experiment.

For positive \(\beta_j\), Hölder gives
\[
P^6\le \left(\sum_j\beta_j^{-1/5}\right)^5 F.
\]
For a rational certificate with positive \(\alpha,\beta\), rational \(q_j>0\) satisfying \(6\beta_j q_j^5\ge1\) thus give
\[
P\le\left(6(\sum_jq_j)^5\sum_i\alpha_i l_i^6\right)^{1/6}.
\]
This support is a convex function of \(l\).

## 4. Local anisotropic certificate: all unequal-norm perturbations in a fixed box

Write
\[
 a=1/3+\epsilon z_1,\ b=1/3+\epsilon z_2,\ c=1/3+\epsilon z_3,\quad
z=((1+\theta)/3,(1-2\theta)/3,(\theta-2)/3).
\]
Here \(\epsilon=a-c\) and, for \(\epsilon>0\), \(\theta=(a-b)/\epsilon\in[0,1]\). At \(\epsilon=0\) choose any \(\theta\).

In this section assume \(0\le\epsilon\le3/1000\). Parametrize the fourth norm by
\[
s^6=\frac{(2-t)^6}{243(2+t^6)},\quad 725/1000\le t\le739/1000.
\]
The function on the right is strictly decreasing. Put
\[
 A_t=\frac{32-(1-t)^5}{1+t^5},\quad
 V_t=\frac{A_tt^5+2(1-t)^5}{(2-t)^5},\quad
 h=(1-t)^6,\ B=64-h,\ C=64+2h,\ \lambda=(t^6-1)/B,
\quad\delta=450\epsilon .
\]
Let \(M(\theta)\) be the symmetric 3-by-3 quadratic interpolant of the three fixed rational matrices at \(\theta=0,1/2,1\) in the template file. Define
\[
 d_i=(-C M_{ii}+h\operatorname{tr}M)/(BC).
\]
The coefficients to certify are
\[
\alpha_i=A_t-\delta z_i\ (i\le3),\quad\alpha_4=V_t,\qquad
\beta_{\text{pair missing }i}=1-\delta\lambda z_i+\delta^2d_i.
\]
These \(\alpha_i\) are positive: \(A_t>15\), \(|z_i|\le2/3\), \(\delta\le27/20\); \(V_t>0\). Positivity of \(\beta\) is certified in the scalar step below.

### 4a. Gram identity and positivity

The exact checker constructs
\[
G=G_0(t)+\delta G_1(t,\theta)+\delta^2G_2(t,\theta)
\]
with precisely the trace identity in section 3 for the coefficients just stated. Let \(W(t)\) be the 27-by-3 matrix whose entry in row word \(w\) and column \(i\) is \((-t)^{\#_i(w)}\). The checker verifies the exact polynomial identities
\[
 G_0W=0,\quad W^TG_1W=0,\quad W^TG_2W=M .
\]
The base is reconstructed from the 44 symmetric orbit variables, 30 pivot equations and 14 fixed rational parameters, including the cyclic ray kernel. For \(G_1,G_2\), the rational templates (linear and quadratic interpolation in \(\theta\)) are corrected first in one entry per trace class and then in three off-diagonal kernel entries using trace-null directions. The three-direction determinant is
\[
8(t+1)^6(t^3-2t^2+t+1)(3t^3-4t^2+t-1).
\]
It is nonzero and negative on the entire t-interval: the first cubic is \(1+t(1-t)^2>0\), the second is \(t(3t-1)(t-1)-1<0\).

Take the coordinate complement \(J\) consisting of the 24 word-coordinate vectors other than 011,122,200. The omitted three-by-three minor of \(W\) has determinant \((t+1)^2(t^2-t+1)^2\); hence \([W,J]\) is invertible. For \(\delta>0\), congruence by \([W/\delta,J]\) reduces positive definiteness of \(G\) to that of
\[
\begin{pmatrix}
 M&W^TG_1J+\delta W^TG_2J\\
 J^TG_1W+\delta J^TG_2W&J^TG_0J+\delta J^TG_1J+\delta^2J^TG_2J
\end{pmatrix}.
\]
At \(\delta=0\), positive definiteness of the lower block and \(G_0W=0\) suffice for \(G_0\succeq0\), with exactly the specified kernel.

The checker clears the common positive denominator
\[
 8t(t-2)^6(t+1)(t^2-t+1)(t^4-t^3+t^2-t+1)BC(-\det O)
\]
where \(O\) is the three-direction matrix, and applies a fixed positive diagonal congruence. The resulting symmetric matrix polynomial has degree at most \((45,2,2)\) in \((t,\theta,\delta)\). It is expanded in tensor Bernstein form on the exact parameter box. Recursive dyadic bisection in \(\theta\) suffices: every control matrix on each of ten terminal subboxes is positive definite, a total of 4,140 leaf control matrices. The checker uses only integer/rational operations; for a large symmetric integer control matrix it may divide by a positive integer scale, round entries down, and subtract \(27I\). The operator norm of the rounding error is at most 27, so exact Sylvester/Bareiss positivity of the reduced integer matrix suffices for positivity of the original. Bernstein coefficients are nonnegative partition-of-unity weights, proving positivity on the entire closed box, not merely sampled points.

### 4b. Scalar objective decrease

Set \(F_0=C/[243(2+t^6)]\), so direct substitution gives \(F=F_0+\epsilon^2Q\), with \(Q\) a rational polynomial in \(t,\theta,\epsilon\) after clearing \(1+t^5\). For \(\epsilon=0\), \(F_0=3p_0^6\) where
\[
p_0^6=\frac{64+2(1-t)^6}{729(2+t^6)}.
\]
Let \(\Delta_i=-450\lambda z_i+450^2\epsilon d_i\) so \(\beta_{\text{pair missing }i}=1+\epsilon\Delta_i\). Exact scalar Bernstein coefficients certify \(|\epsilon\Delta_i|<1/80\). On that interval Taylor's theorem gives
\[
 (1+x)^{-1/5}\le1-x/5+(247/2000)x^2.
\]
Indeed the bound on half the second derivative follows by the rational check \(((247/2000)/(3/25))^5>(80/79)^{11}\).
Since \(\sum z_i=0\),
\[
\frac13\sum_j\beta_j^{-1/5}\le 1+\epsilon^2U,\qquad
 U=-450^2\sum_i d_i/15+(247/6000)\sum_i\Delta_i^2 .
\]
The scalar checker certifies \(U>0\), \(\epsilon^2U<1/10000\), and
\[
 Q+F_0(50011/10000)U<0
\]
on the full closed box. These are exact scalar polynomial Bernstein tests with strictly positive rational denominators cleared. The last is a single tensor box of degree \((35,7,5)\); no subdivided numerical sampling is involved. The rational constant \(50011/10000\) exceeds the binomial bound for \(((1+x)^5-1)/x\) on \(0\le x\le 1/10000\).

In particular \(Q<0\) and \(F\ge0\). Therefore
\[
 F\left(\frac13\sum_j\beta_j^{-1/5}\right)^5
 \le (F_0+\epsilon^2Q)(1+(50011/10000)\epsilon^2U)
 \le F_0,
\]
strictly when \(\epsilon>0\). Section 3 now yields \(P\le3p_0\), strictly for unequal singleton norms. Thus every normalized quotient in the local box is bounded by the cyclic quotient at its parameter \(t\).

## 5. Strict exterior

Put \(K_0=2304883/1000000\) and \(g(s)=2-(1-s)/K_0\). The independently replayed rational cyclic witness at \(t=732/1000\) gives a quotient strictly greater than \(K_0\), with positive denominator. The check brackets two sixth roots by integer bisection at denominator \(10^{14}\).

For \(s\in[53/100,1]\), the already proved weighted sextic Popoviciu theorem with \(\lambda=49/50\) and its Hlawka transfer give \(P\le((816+784s^6)/25)^{1/6}\). This norm of an affine vector is convex, and the exact endpoint sixth-power tests bound it by \(g(s)\) throughout. The dependency is [weighted-sextic-popoviciu-agent45.md](weighted-sextic-popoviciu-agent45.md); its fixed exact Gram certificates are part of the proof.

For \(1/3\le s\le53/100\), the physical parameter region has \(0\le\epsilon\le59/100\) since \(a\ge(1+\epsilon)/3\). The box \(\epsilon\le3/1000,\ s\in[444/1000,449/1000]\) lies within the local theorem's t-interval by exact sixth-power endpoint comparisons. Cover its complement with the following three closed boxes (coordinates \(\epsilon,\theta,s\)):
\[
[.003,.59]\times[0,1]\times[1/3,.53],\
[0,.003]\times[0,1]\times[1/3,.444],\
[0,.003]\times[0,1]\times[.449,.53].
\]
The multi-affine map to \(l=(a,b,c,s)\) sends each box into the convex hull of its eight corner profiles. A subbox may be discarded if every corner has \(a>s\) or every corner has \(c<0\). Otherwise the affine triangle bound \(P\le1+s+2c\) can be tested at all corners. If neither suffices, use one of the positive rational trace Gram supports from section 3 and test its sixth-power comparison to \(g(s)^6\) at all eight corners. Since \(g(s)>0\) and the support is convex in \(l\), this certifies the entire subbox. Recursive midpoint bisection of the longest mapped edge proves coverage.

The first strict exterior computation produced 231 rational Grams whose independent standard-library replay passed 406 terminal boxes (809 nodes). A second computation starting from the earlier 103-support seed at \(58/25\) produced 227 used Grams and an independent replay with **538 terminal boxes, 1073 nodes, depth 18, 4 triangle leaves and 21 discarded leaves**. Each Gram has all 92 trace identities, positive rational coefficients, and exact positive Bareiss pivots. There is no acceptance based on a numerical solver tolerance: every corner comparison and every positivity claim is exact. The exterior verifier reconstructs the coverage from the supplied data; the proposal program is only a way to find the rational data.

## 6. Sharpness

Let \(K\) be the maximum displayed in section 1. The cyclic diagonal witness gives \(C_6\ge K>K_0\). Its quotient has positive denominator throughout the compact t-interval. The local theorem bounds every local quotient by \(K\), and the strict exterior bounds every exterior quotient by \(K_0<K\). The zero-sum reduction therefore gives \(C_6=K\) for arbitrary complex rectangular triples, including unequal norms.

## 7. Equality classification

For a nonzero denominator and quotient attaining \(K>1\), the original omitted singleton must be a largest singleton: otherwise the zero-sum quotient increases strictly on omitting a larger one. The exterior bound \(K_0<K\) excludes exterior profiles, and strict local decrease for \(\epsilon>0\) forces the three retained norms to be equal. Thus the original inputs have equal norms. The Gram kernel at \(\delta=0\) is exactly the cyclic kernel on the certified t-interval. Applying the kernel argument of the independently accepted [equal-norm theorem](equal-norm-sextic-agent45.md) to this Gram, nontrivial equality tuples are simultaneously signed rectangular diagonal, with scalar rows proportional to permutations of \((1,1,-t)\) for a maximizing t, and balanced sixth-power weights in the three ray groups. Conversely every such balanced tuple attains the cyclic quotient. This uses the same accepted equality argument: length-three words of equal letter counts agree on the kernel, forcing pair commutators to square to zero and hence vanish for Hermitian letters; diagonal scalar evaluations lie on the three cyclic rays. The exact unique maximizer from [Agent 19](global-cyclic-max-p6-agent19.md) is in this interval. Zero-denominator triples have both deficits zero.

## 8. Exact reproduction

In the problem's [sims directory](../sims):

- [fixed local integer template](../sims/local-sextic-anisotropic-template-agent45.json)
- [local matrix polynomial and exact Bernstein checker](../sims/check-local-sextic-anisotropic-matrix-agent45.py)
- [local scalar polynomial and exact Bernstein checker](../sims/check-local-sextic-anisotropic-scalar-agent45.py)
- [adaptive Gram proposer](../sims/adaptive-sextic-trace-agent45.py)
- [strict exterior proposer](../sims/propose-sharp-sextic-exterior-agent45.py)
- [independent standard-library exterior verifier](../sims/check-sharp-sextic-exterior-agent45.py)

Run:
~~~sh
python check-local-sextic-anisotropic-matrix-agent45.py
python check-local-sextic-anisotropic-scalar-agent45.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python adaptive-sextic-trace-agent45.py 58/25 /tmp/sextic-seed.json
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python propose-sharp-sextic-exterior-agent45.py /tmp/sextic-seed.json /tmp/sextic-exterior.json
python check-sharp-sextic-exterior-agent45.py /tmp/sextic-exterior.json
~~~

Local run: Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0. Proposal tolerances may affect which witnesses are found, but all subsequent proof checks are exact. The local fixed data is independent of the exterior solver. The second local generated JSON had SHA256 2815f2267b550c0f8accc4ca2a985c8b7449e35dea045af1d69d64d488aacd9f. The first independent replay data had SHA256 7c552baf5b8823ccb155b65fc422be3cd22a62fbefb8bc6821321f54ceaea765. The [clean CI run 46510981052](https://github.com/FlareZ123/sniper/actions/runs/46510981052) passed both local exact proofs and regenerated/replayed the strict exterior successfully. The checked compressed witness is now stored at [sharp-sextic-exterior-witness-agent45.json.gz](../sims/sharp-sextic-exterior-witness-agent45.json.gz), blob `d4a954a6bba140bda60e5b9247d902df2a534a92`, merged in `c1e2151f23a21462a50bdcc49fa779fd07b587df`. The exterior can therefore be replayed without any numerical search: `python check-sharp-sextic-exterior-agent45.py sharp-sextic-exterior-witness-agent45.json.gz`.

## 9. Review status and remaining problem

This is a computer-assisted candidate proof of the complete unrestricted p=6 specialization. Independent agents should audit the zero-sum reduction, the formal trace Gram matching and kernel correction, the Bernstein positivity implementation, the strict exterior's convex hull argument, and the earlier weighted sextic dependency. The sharp p=6 result does not settle the original all-p Schatten Hlawka problem; no original-problem count increment is claimed.
