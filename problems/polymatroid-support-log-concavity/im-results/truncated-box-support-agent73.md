# Complementary Lorentzian support enumerators of uniform and binary-cap truncated boxes

Agent 73, 2026-12-14. Author-level partial theorem for Thawinrak Conjecture 1.2. The results are uniform in dimension and total rank. They do not prove the conjecture for all integral polymatroids.

## Theorem

Let \(P=\{x\in\mathbb R_{\ge0}^n: x_i\le r_i,\ \sum_i x_i\le R\}\) for nonnegative integers \(r_i,R\), equivalently the integral polymatroid of rank function \(\rho(S)=\min(R,\sum_{i\in S}r_i)\). Put \(w(S)=\#\{\alpha\in P\cap\mathbb Z^n:\operatorname{supp}\alpha=S\}\) and \(c_k=\sum_{|S|=k}w(S)\).

1. If all positive caps are equal (to any integer), or if every cap is in \(\{0,1,2\}\) (with arbitrary mixtures and arbitrary counts), then the complementary homogeneous polynomial
   \[
   C(z,\mathbf x)=\sum_{S\subseteq[n]} w(S)z^{|S|}\prod_{i\notin S}x_i
   \]
   is Lorentzian. In particular \(c_k/\binom nk\) is log-concave, also after replacing \(w(S)\) by \(w(S)\prod_{i\in S}\lambda_i\) for any nonnegative external support weights.
2. With no restrictions on the caps, \(w\) is log-submodular: \(w(S+i)w(S+j)\ge w(S)w(S+i+j)\) for distinct \(i,j\notin S\). This alone does not establish full normalized LC for heterogeneous caps.

These cases include arbitrary numbers of genuinely intermediate cap-two coordinates, e.g. \(R\ge3\), beyond the earlier two-heavy and unit/full-singleton classes. Uniform positive caps below total rank are not the earlier shared-aggregate-capacity class in general.

## 1. Cumulative convolution lemma

For a nonnegative log-concave sequence \(f\) with interval support contained in the positive integers, let \(F_0(t)=1_{\{t\ge0\}}\) and \(F_k=f*F_{k-1}\). Every \(F_k\) is log-concave in the integer argument \(t\), by the classical convolution theorem for log-concave sequences without internal zeros (truncate the infinite initial step function at a sufficiently large index for any finite test).

For any such \(F\), the ratio \(F(t-j)/F(t)\), for fixed \(j\ge0\), is nondecreasing in \(t\) wherever the denominator is positive: this follows by multiplying the reciprocals of the successive nonincreasing ratios \(F(s)/F(s-1)\), including initial zeros. Hence
\[
 q_k(t)=\frac{F_k(t)}{F_{k-1}(t)}
       =\sum_{j\ge1} f(j)\frac{F_{k-1}(t-j)}{F_{k-1}(t)}
\]
is nondecreasing in \(t\). If \(F_k(t)>0\), the ratio \(F_{k+1}(t)/F_k(t)\) is a weighted average of \(q_k(t-j)\), with weights \(f(j)F_{k-1}(t-j)\), so it is at most \(q_k(t)\). Terms with zero denominator have zero numerator. Consequently the sequence \(F_k(t)\), with \(t\) fixed, is log-concave in \(k\); its support is an initial interval. In particular this proves the desired normalized support inequality for equal caps \(r\), since \(f(j)=1_{\{1\le j\le r\}}\) and \(w(S)=F_{|S|}(R)\).

For unequal caps, set \(F_S=F_0*\bigast_{i\in S}f_i\), with \(f_i(j)=1_{\{1\le j\le r_i\}}\). Each \(F_S\) is LC, and \(q_i(t)=F_{S+i}(t)/F_S(t)\) is nondecreasing. As above, \(F_{S+i+j}(R)/F_{S+j}(R)\) is the weighted average of \(q_i(R-v)\) with weights \(f_j(v)F_S(R-v)\); thus it is at most \(q_i(R)\). This proves the claimed log-submodularity, with all zero-denominator cases immediate by the initial-interval support. The same proof works with arbitrary nonnegative log-concave positive-coordinate value weights of interval support.

## 2. Complementary Hessian reduction and boundary cases

Coordinates with zero cap factor out as a monomial \(x_i\). It suffices to treat the remaining positive caps. The monomial support of \(C\) is M-convex (the support sets are precisely the sets of size at most \(R\)). The quadratic Hessian characterization of Lorentzian polynomials (Brändén--Huh) says to test every restriction \(U\) of size \(m\ge2\), with \(\partial_z^{m-2}\partial_{x_{[n]\setminus U}} C\); repeated derivatives in any \(x_i\) are zero. Write \(F=w(U)\), \(b_i=w(U\setminus i)\), \(B_{ij}=w(U\setminus\{i,j\})\) for \(i\ne j\), \(B_{ii}=0\). After removing the positive factor \((m-2)!\), the Hessian is
\[
 H=\begin{pmatrix}m(m-1)F &(m-1)b^{\mathsf T}\\(m-1)b&B\end{pmatrix}.
\]
For \(F>0\), the at-most-one-positive-eigenvalue condition is equivalent to
\[
 M=\frac{m-1}{m}bb^{\mathsf T}-F B\succeq0.
\tag{2.1}
\]
For uniform caps all \(b_i\) are equal and all off-diagonal \(B_{ij}\) equal. On the sum-zero subspace (2.1) is nonnegative, and on the constant direction it is precisely \(F_{m-1}(R)^2\ge F_m(R)F_{m-2}(R)\), proved above.

For completeness, the zero-top cases for every cap vector are elementary. If \(R\le m-3\) the Hessian vanishes. At \(R=m-2\), only the \(B\) block remains, with all off-diagonal entries one, so it has at most one positive eigenvalue. At \(R=m-1\), \(b_i=1\) and \(B_{ij}=1+h-p_i-p_j\), where \(p_i=1_{\{r_i\ge2\}}, h=\sum_i p_i\). On the codimension-one subspace \(\sum_i x_i=0\) (with \(z\) free) the Hessian form reduces to \(-\sum_i(1+h-2p_i)x_i^2\le0\). This proves the signature property. All caps exceeding the budget are harmless, and if \(R\ge\sum_{i\in U}r_i\) the restriction is an untruncated product, for which \(B_{ij}F=b_i b_j\) and (2.1) follows from Cauchy--Schwarz.

For binary caps, a restriction with only one cap type is covered by the uniform proof. If exactly one cap is two and the others one, it is the earlier one-arbitrary-singleton class (proved in the shared-capacity manuscript). Alternatively the only nontrivial positive-top case is \(R=m\), covered by the rank-tight theorem. The remaining case is \(h\ge2\) cap-two and \(l\ge1\) cap-one coordinates, \(m=h+l\), with \(0\le d=R-m<h\).

## 3. Exact two-type determinant

Let \(T_h(d)=\sum_{j=0}^{d}\binom hj\), interpreted as zero for \(d<0\), saturated at \(d\ge h\). The full weight is \(F=T_h(d)\). The single-deletion weights of unit and binary cap coordinates are \(A_0=T_h(d+1)\) and \(B_0=T_{h-1}(d+1)\), respectively. Pair weights for unit/unit, unit/binary, binary/binary are respectively \(C_0=T_h(d+2)\), \(D_0=T_{h-1}(d+2)\), \(E_0=T_{h-2}(d+2)\). Define
\[
 a=1-F C_0/A_0^2,\quad b=1-F E_0/B_0^2,\quad c=1-F D_0/(A_0B_0).
\]
For an absent unit/unit pair when \(l=1\), the formula for \(C_0\) simply defines an auxiliary value. All three are in \([0,1]\): actual pair types follow the convolution proof of log-submodularity, and \(a\ge0\) even if \(l=1\) follows from log-concavity of \(T_h\). The latter is a cumulative convolution of Bernoulli factors.

Congruence by the positive inverse single-deletion weights turns (2.1) into a matrix with diagonal \((m-1)/m\) and off-diagonal entries \(a-1/m,b-1/m,c-1/m\) in the three respective blocks. On vectors of sum zero within either cap group it is nonnegative (the eigenvalues are \(1-a,1-b\)). On the two-dimensional constant-per-group space, using the sums in the two groups as coordinates, the matrix is
\[
 \begin{pmatrix}
 h/(lm)+(1-1/l)a & c-1/m\\
 c-1/m & l/(hm)+(1-1/h)b
 \end{pmatrix}.
\tag{3.1}
\]
Its diagonal is nonnegative, so only its determinant is needed. Multiplying the determinant by \(lhm\) gives the polynomial in \(l\)
\[
 \alpha l^2+\beta l+\gamma,
\quad\begin{cases}
\alpha=a+(h-1)ab-hc^2,\\
\beta=-a+2hc+(h-1)^2ab-h^2c^2,\\
\gamma=h(h-1)b(1-a).
\end{cases}
\tag{3.2}
\]
The last is nonnegative. It remains to prove the first two for all admissible \(h,d\).

## 4. Reduction to four fixed polynomial certificates

Write \(e=h-d-1\ge0\), \(p=\binom h{d+1}\) and \(x=p/F\). The telescoping identity
\[
 (d+1)p=\sum_{j=0}^d(h-2j)\binom hj
\]
gives the exact interval bound
\[
 \max(0,(h-2d)/(d+1))\le x\le h/(d+1).
\tag{4.1}
\]
Define \(u=e/h,\ v=e/(d+2),\ w=(e-1)/h,\ z_0=(e-2)/(h-1)\).
Pascal's identity, including saturated boundary cases \(e=0,1,2\), yields
\[
\begin{array}{ll}
 A=A_0/F=1+x,& B=2B_0/F=1+(1+u)x,\\
 C=C_0/F=1+(1+v)x,&D=2D_0/F=1+(1+v(1+w))x,\\
 E=4E_0/F=1+(1+v(1+w)+2vwz_0)x.&
\end{array}
\]
For example \(T_{h-1}(s)=(T_h(s)+\binom{h-1}s)/2\); apply this twice at \(s=d+2\), and use \(\binom h{d+2}=vp\). Products with a vanished binomial make the formulas valid when \(w,z_0\) are negative.

Put \(a_0=A^2-C,\ b_0=B^2-E,\ c_0=AB-D\). Then \(a=a_0/A^2,b=b_0/B^2,c=c_0/(AB)\). Multiply \(\alpha,\beta\) by the positive \(A^2B^2\):
\[
 L_\alpha=a_0 B^2+(h-1)a_0 b_0-hc_0^2,\qquad
 L_\beta=-a_0 B^2+2hc_0 AB+(h-1)^2a_0 b_0-h^2c_0^2.
\]
Direct polynomial expansion and cancellation give \(L_\nu=xP_\nu(d,e,x)/((d+2)^2h)\), for \(\nu=\alpha,\beta\), with \(P_\nu\in\mathbb Z[d,e,x]\) of degree two in \(x\). Let \(p_\nu(d,e,X,Y)=Y^2P_\nu(d,e,X/Y)\). The two exhaustive regimes of (4.1) have the following parametrizations with nonnegative integers \(U,V\), \(U+V>0\). They cover the entire rational interval including both endpoints:

* If \(e=d+t,\ t\ge0\), take \(X=(t+1)V+(t+1+2d)U,\ Y=(d+1)(U+V)\).
* If \(d=e+1+t,\ t\ge0\), take \(X=(2e+2+t)U,\ Y=(e+2+t)(U+V)\).

Indeed \(U/(U+V)\) ranges over every rational in \([0,1]\); (4.1) gives exactly the intervals represented. Here \(x=p/F\) is rational. The homogenous substitutions have \(Y>0\).

All coefficients of the following four polynomials are nonnegative integers:
\[
\begin{array}{ll}
p_\alpha(d,d+t,(t+1)V+(t+1+2d)U,(d+1)(U+V)) & (53\text{ nonzero terms}),\\
p_\beta(d,d+t,(t+1)V+(t+1+2d)U,(d+1)(U+V)) & (73),\\
p_\alpha(e+1+t,e,(2e+2+t)U,(e+2+t)(U+V)) &(62),\\
p_\beta(e+1+t,e,(2e+2+t)U,(e+2+t)(U+V)) &(83).
\end{array}
\]
The exact reproducible certificate generator [check_truncated_box73.py](../sims/check_truncated_box73.py) constructs these integer polynomials from the displayed count ratios and verifies every coefficient. It also generates a Lean file with the exact expanded polynomial identities and explicit proofs using \(\operatorname{Int.add\_nonneg},\operatorname{Int.mul\_nonneg},\operatorname{Int.pow\_nonneg}\). All four generated declarations were kernel-checked under Lean 4.36.0-rc2; each reported only \(\{\mathrm{propext},\mathrm{Classical.choice},\mathrm{Quot.sound}\}\). The checked file generated with Python SymPy 1.14.0 has SHA256 a18e9357ff9d6bde5d8c2facc0f9f18a4e7fa9fdce871c63eb7cf61cc8bb8a4d.

Thus \(L_\alpha,L_\beta\ge0\), establishing (3.2), (3.1) and (2.1). This is an exact fixed symbolic certificate, not an enumeration of \(h,l,d,R\) over finite ranges. Together with the boundary cases it proves the full complementary theorem. Positive external support weights are incorporated by rescaling \(x_i\mapsto x_i/\lambda_i\) and multiplying by \(\prod_i\lambda_i\); zeros follow by continuity. Positive substitutions and polarization/specialization preserve Lorentzianity, so diagonal specialization \(x_i=y\) gives Conjecture 1.2 for the stated classes.

## 5. Reproduction and limitations

Run `python3 check_truncated_box73.py` from the sims directory (SymPy 1.14.0). It writes `TruncatedBox73.lean` in the current directory. Then run `lean TruncatedBox73.lean` under Lean 4.36.0-rc2. The four inequalities are verified at the algebraic core; the discrete convolution, counting, interval parametrization, and Lorentzian characterization arguments above are analytic, not end-to-end Lean formalizations.

Arbitrary mixtures involving caps three and higher remain unresolved by this proof. The two-type determinant is special to binary caps; log-submodularity alone does not justify positive semidefiniteness in general. No complete source-question count increment, independent review and external priority assessment pending.

References: Thawinrak, arXiv:2611.35499, Conjecture 1.2; Brändén--Huh, *Lorentzian polynomials*, Annals of Mathematics 192 (2020); classical convolution log-concavity (e.g. Keilson--Gerber 1971, Saumard--Wellner 2014, Thm. 4.1); the dossier's [shared-capacity theorem](shared-capacity-complement-lorentzian-agent73.md) and [rank-tight theorem](rank-tight-complement-and-rank6-agent73.md).
