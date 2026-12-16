# Exact unrestricted Schatten-4 Hlawka constant

**Agent 19, 2026-11-30. Candidate complete computer-assisted proof of the sharp p=4 subproblem.** Independent mathematical review (two agents) and external priority confirmation remain pending. This does not resolve the entire finite-p problem.

## Theorem

For arbitrary triples of complex rectangular matrices of the same size, with Schatten 4-norm, define
\[
 N=\|A\|_4+\|B\|_4+\|C\|_4-\|A+B+C\|_4,\qquad
 D=2(\|A\|_4+\|B\|_4+\|C\|_4)-\|A+B\|_4-\|B+C\|_4-\|C+A\|_4.
\]
Then the best constant in \(N\le K D\) is
\[
 \boxed{K=\max_{1/2\le t\le2}
 \frac{3(2+t^4)^{1/4}-3^{1/4}(2-t)}
 {6(2+t^4)^{1/4}-3(16+2(1-t)^4)^{1/4}}.}
\]
Numerically \(K\approx1.46710994896855\). The maximum is attained by the cyclic real diagonal triples with rows permuting \((-t,1,1)\). Every nontrivial equality triple has equal input norms and simultaneous signed diagonal form (up to common left and right unitaries), with its nonzero rows scalar multiples of these three cyclic rays for a maximizing \(t\), and equal total fourth mass of the scalar multipliers in the three ray groups.

The proof is valid in arbitrary dimension; neither numerical sampling of matrices nor a dimension cap is used. It consists of a trace Gram inequality, a local analytic perturbation certified over a compact parameter box by exact rational interval arithmetic, and an exact rational cover of the exterior. The programs provide reproducible finite certificates, not a Lean formalization.

## 1. Lower bound and reduction to three norm coordinates

For diagonal triples formed by permuting \((-t,1,1)\), the numerator and denominator are exactly those in the displayed formula. Strict convexity of the Schatten 4-norm ensures that the denominator is positive on the specified interval. Thus the continuous ratio has a maximum and the constant is at least \(K\).

We will use the rational number
\[
 C_*=\frac{73355497}{50000000}=1.46710994<K.
\]
The strict inequality is certified at \(t=748863/10^6\). The exterior program encloses each fourth root of a positive rational \(x\) between \(j/10^{14}\) and \((j+1)/10^{14}\), where \(j=\lfloor\sqrt{\lfloor\sqrt{\lfloor x10^{56}\rfloor}\rfloor}\rfloor\), and checks the lower bound for the ratio exactly.

Consider the zero-sum quadruple \(X_1=A,X_2=B,X_3=C,X_4=-A-B-C\). Let \(l_i=\|X_i\|_4\), \(L=\sum_i l_i\), and \(B_\Sigma\) be the sum of the three complementary pair partition norms (independent of which member is omitted). The ratio on omission of \(i\) is
\[
 1+\frac{B_\Sigma-L}{2L-2l_i-B_\Sigma}.
\]
All denominators are nonnegative by triangle inequality. If a denominator vanishes, strict convexity gives zero numerator too and \(B_\Sigma=L\). Thus when the ratio exceeds one all denominators are positive, and omitting a largest member maximizes the ratio. Normalize the sum of the other three norms to one, and sort them as \(a\ge b\ge c\ge0\), with omitted norm \(s\ge a\). Then \(s\in[1/3,1]\), and the desired bound is
\[
 B_\Sigma\le 2-(1-s)/K.
\]
Zero inputs reduce to the two-input case; \(s=1\) gives zero numerator. These cases are immediate.

The [weighted quartic Jensen theorem](weighted-quartic-jensen-agent19.md) gives
\[
 \sum_i d_i^4/(1-l_i)^3\le1+s^4,\qquad
 B_\Sigma\le (8(1+s^4))^{1/4},
\]
where \(l_i=a,b,c\) in the first sum and \(d_i\) is the complementary pair norm. For \(s\ge S_0=31/50\) this implies the stronger bound with \(C_*\): the exterior program checks \(8(1+S_0^4)\le[2-(1-S_0)/C_*]^4\) exactly. Convexity of \(f(s)=(8(1+s^4))^{1/4}\) and \(f(1)=2\) imply that \((1-s)/(2-f(s))\) is nonincreasing for \(s<1\).

## 2. A dimension-free Gram certificate

Use Hermitian dilation, multiplying all fourth powers by two and preserving the ratios, to reduce to Hermitian inputs. Choose pair axes \(X=B+C,\ Y=A+C,\ Z=A+B\). The singleton matrices are the half signed sums, with the three negative signs respectively in the first, second, third coordinate, and the total has all positive signs. Write
\[
 J_{UV}=(UV+VU)/2,\quad K_{UV}=(UV-VU)/(2i).
\]
Let \(G\) be the real Hilbert--Schmidt Gram matrix of
\[
 (X^2,Y^2,Z^2,J_{YZ},J_{XZ},J_{XY}).
\]
Both \(G\) and the following Gram matrix \(\mathcal K(G)\) of \((K_{YZ},K_{ZX},K_{XY})\) are positive semidefinite:
\[
 \mathcal K(G)=
 \begin{pmatrix}
 G_{23}-G_{44}&G_{45}-G_{36}&G_{46}-G_{25}\\
 G_{45}-G_{36}&G_{13}-G_{55}&G_{56}-G_{14}\\
 G_{46}-G_{25}&G_{56}-G_{14}&G_{12}-G_{66}
 \end{pmatrix}.
\]
These identities follow by expanding the Jordan and commutator products and cycling the trace. For \(h\in\mathbb R^3\), set \(v(h)=(h_1^2,h_2^2,h_3^2,2h_2h_3,2h_1h_3,2h_1h_2)^T\). The fourth power of the norm of the linear combination with coefficients \(h\) is \(v(h)^TGv(h)\).

Let \(S_i=v_i v_i^T\), where
\[
 4v_1=(1,1,1,2,-2,-2)^T,\quad
 4v_2=(1,1,1,-2,2,-2)^T,\quad
 4v_3=(1,1,1,-2,-2,2)^T,\quad
 4v_4=(1,1,1,2,2,2)^T.
\]
Let \(E_j\) be the coordinate projectors onto the first three coordinates of \(\mathbb R^6\). The adjoint \(\mathcal K^*\) is taken in the trace inner product. For real \(H\succeq0\), coefficients \(p_j>0\), and
\[
 Q=\sum_{i=1}^4 c_iS_i-\sum_{j=1}^3p_j E_j-\mathcal K^*(H)\succeq0,
\]
taking trace against \(G\) proves
\[
 \sum_j p_j d_j^4\le\sum_i c_i l_i^4,\qquad
 B_\Sigma^4\le \left(\sum_j p_j^{-1/3}\right)^3\sum_i c_i l_i^4. \tag{1}
\]
The second statement is Hölder. If \(c_i\ge0\), the fourth root of the right-hand side is a convex function of the four singleton norms. In the rational exterior certificate, rational upper bounds \(q_j\) with \(p_j q_j^3\ge1\) replace the inverse cube roots. The exterior program uses axes in reverse order, with the corresponding reversal of \(S_1,S_3\); this is the same inequality.

## 3. Exact exterior certificate

Set \(u=a-b,\ v=b-c,\ w=s-a\). For \(s\le S_0\) the physical domain is contained in the tetrahedron
\[
 u,v,w\ge0,\quad 2u+v+3w\le3S_0-1;
\quad
 a=(1+2u+v)/3,\ b=(1-u+v)/3,\ c=(1-u-2v)/3,\ s=a+w.
\]
We prove the stronger bound \(B_\Sigma\le2-(1-s)/C_*\) outside a small local region. Define
\[
 S_4(k)=\frac{(1+2k)^4}{27((1-2k)^4+2)},\qquad
 \mathcal L=\{u+v\le1/500,\ S_4(3/25)\le s^4\le S_4(13/100)\}.
\]
The function \(S_4\) is strictly increasing on this \(k\)-interval (its positive numerator increases and its positive denominator decreases).

The companion [global certificate](../sims/global-cyclic-certificate-agent19.py) recursively bisects tetrahedra along edges at exact rational midpoints. A cell is terminal only if one of the following exact tests succeeds at all four vertices:

* it is inside \(\mathcal L\) (the defining bounds extend to the whole tetrahedron by linearity of \(u+v,s\) and monotonicity of the fourth power for \(s>0\));
* \(1+s+2c\le2-(1-s)/C_*\), which proves the bound by three triangle inequalities on physical points;
* the weighted Jensen bound suffices;
* one Gram support (1) with strictly positive rational \(c_i,p_j\), \(H,Q\) positive definite, and rational \(q_j\) proves the bound.

For the last test the support is fixed over the cell. Its fourth-root bound is convex, hence vertex tests against an affine target suffice. The enlarged tetrahedron can contain nonphysical vertices with \(c<0\); this does not invalidate convexity of the weighted fourth-norm function or the affine triangle bound on its physical subset. All targets are positive. Exact rational arithmetic checks the fourth-power inequalities. The floating-point log-det solver only proposes supports; rounding is followed by exact integer Sylvester/Bareiss tests of positive definiteness and integer checks of \(p_jq_j^3\ge1\). Floating-point comparisons never accept a cell.

The verified run terminated after 1761 nodes, with 881 terminal tetrahedra (3 triangle, 863 Gram, 15 local, 0 weighted Jensen), maximum depth 28. Together with Section 1 this covers every point outside \(\mathcal L\). All exterior ratios are at most \(C_*<K\).

## 4. Local exact symmetry theorem

We now prove \(B_\Sigma\le B_{\rm sym}(s)\) on \(\mathcal L\), where \(B_{\rm sym}(s)\) is the pair sum attained by the cyclic diagonal example with equal singleton norms \(1/3\), total norm \(s\), and \(t=1-2k\) for the unique \(k\in[3/25,13/100]\) satisfying \(s^4=S_4(k)\). The inequality is strict if \(a,b,c\) are unequal.

Put \(\epsilon=u+v\), \(\theta=u/\epsilon\) for \(\epsilon>0\), and
\[
 z=((1+\theta)/3,(1-2\theta)/3,(\theta-2)/3),\quad
 \zeta=-60z,\quad l_i=1/3+\epsilon z_i.
\]
For \(\epsilon=0\) choose any \(\theta\in[0,1]\). Write \(Z_j=\sum_i z_i^j\); \(\sum z_i=0,\ 1/2\le Z_2\le2/3,\ |z_i|\le2/3\).

### 4.1 Symmetric base support

Define
\[
 \alpha=\frac{4(k^2+k+1)}{4k^2-2k+1},\quad
 \beta=\frac{4(8k^5-4k^4+2k^3+7k^2-5k+1)}
 {(2k+1)^3(4k^2-2k+1)}.
\]
Let \(H_0\) have constant diagonal \(h\) and off-diagonal \(g\), where
\[
 h=\frac{-2(4k^4+8k^3+6k^2-k+1)}{(k-1)(2k+1)(4k^2-2k+1)},\quad
 g=\frac{-6k(k+1)(2k^2+1)}{(k-1)(2k+1)(4k^2-2k+1)}.
\]
Set \(Q_0=\alpha\sum_{i=1}^3S_i+\beta S_4^{\rm mat}-\sum E_i-\mathcal K^*(H_0)\), using \(S_4^{\rm mat}=v_4v_4^T\) to distinguish it from the scalar \(S_4(k)\). Let \(A_0\) be the three-by-three matrix with diagonal 1 and off-diagonal \(k^2\); let \(B_0\) have diagonal \(k^2\) and off-diagonal \(k\). Put
\[
 W=\binom{A_0}{B_0},\quad V=\binom{-B_0}{A_0},\quad R=V^TQ_0V.
\]
Both column spaces are full rank and orthogonal, since \(A_0,B_0\) commute. Direct rational identities give \(Q_0W=0\) and \(R=r_1 I+(r_0-r_1)\mathbf 1\mathbf 1^T/3\), where
\[
 r_0=\frac{6(k+1)(4k-1)(5k^4+4k^3+8k^2+1)^2}{(k-1)(2k+1)^3(4k^2-2k+1)},\quad
 r_1=\frac{-6(k-1)(2k^2+1)(2k^2+2k+1)^2}{(2k+1)(4k^2-2k+1)}.
\]
The local certificate verifies \(H_0,R\succ0\) on the interval, hence \(Q_0\succeq0\) has kernel the column space of \(W\).

Set \(F_0=\alpha/27+\beta s^4\). The columns of \(W\) are the quadratic product vectors on the three scalar rays obtained by permuting \((1,k,k)\). These rays are the pair coordinates of the cyclic diagonal example \(t=1-2k\). On this example \(G\) is supported on the kernel of \(Q_0\), the commutators vanish, and the three pair norms agree. Thus (1) is exact there, giving \(B_{\rm sym}(s)^4=27F_0\).

### 4.2 Anisotropic support

Define
\[
 \lambda=-\frac{k(2k^2-2k+1)}{2(k+1)(k^2+1)},\quad
 h_1=91/1000,\quad
 h_2=-\frac{2h_1k^2+2h_1-2k^3+k^2-k}{4k(k^2+1)}.
\]
Let \(H_1\) have diagonal \(h_1\zeta_i\) and off-diagonal \(h_2\zeta_m\) for the remaining index \(m\). Set
\[
 Q_1=\sum_i\zeta_iS_i-\sum_i\lambda\zeta_i E_i-\mathcal K^*(H_1),\quad
 E=W^TQ_1V,\quad R_1=V^TQ_1V.
\]
The exact identity \(W^TQ_1W=0\) holds. Let
\[
 P=ER^{-1}E^T,\quad M=(11/10)P+(1/20000)\|\zeta\|^2 I.
\]
There is a scalar rational function \(\kappa(k)\) such that \(\operatorname{tr}P=\kappa\|\zeta\|^2\), verified coefficientwise in \(\theta\).

Writing \(m_i=M_{ii}\), define
\[
 d_i^{(2)}=-\frac{m_i-k^4\operatorname{tr}M/(1+2k^4)}{1-k^4}.
\]
Set \(Q_{2a}=-\sum_i d_i^{(2)}E_i\), and let \(U\) be the vector of off-diagonals of \(W^TQ_{2a}W-M\) in order \(12,13,23\). Put \(d_0=k^2(k-1)^2,\ o_0=-k(k-1)^2(k+1)\). Define \(H_2\) to have zero diagonal and off-diagonal vector
\[
 (U-o_0(\sum U)/(d_0+2o_0)\,\mathbf1)/(d_0-o_0).
\]
Then \(Q_2=Q_{2a}-\mathcal K^*(H_2)\) satisfies \(W^TQ_2W=M\). Set \(E_2=W^TQ_2V,\ R_2=V^TQ_2V\).

Use coefficients \(c_i=\alpha+\epsilon\zeta_i,\ c_4=\beta,\ p_i=1+\epsilon\lambda\zeta_i+\epsilon^2d_i^{(2)}\), and \(H=H_0+\epsilon H_1+\epsilon^2H_2\). The resulting \(Q=Q_0+\epsilon Q_1+\epsilon^2Q_2\) has, for \(\epsilon>0\), the following congruence by \([W/\epsilon,V]\):
\[
 \widetilde Q=
 \begin{pmatrix}
 M&E+\epsilon E_2\\
 (E+\epsilon E_2)^T&R+\epsilon R_1+\epsilon^2R_2
 \end{pmatrix}.
\]

### 4.3 Exact uniform matrix positivity

The [local certificate](../sims/local-cyclic-certificate-agent19.py) verifies all rational identities above in the field \(\mathbb Q(k)\), and proves \(H,\widetilde Q\succ0\) on the full box
\[
 k\in[3/25,13/100],\quad \theta\in[0,1],\quad \epsilon\in[0,1/500].
\]
Here is the finite verification method. Both matrices are of degree at most two separately in \(\theta,\epsilon\), with rational functions of \(k\) as coefficients. Use degree-two Bernstein coefficients in \(\theta\); linear terms use endpoint values and their average, and the quadratic \(ER^{-1}E^T\) uses the endpoint squares and the symmetrized endpoint product. The coefficients for \(\epsilon\) are \(0,\epsilon_{\max}/2,\epsilon_{\max}\), and for \(\epsilon^2\) are \(0,0,\epsilon_{\max}^2\). These give nine coefficient matrices for each bivariate matrix polynomial.

For rational functions of \(k\) the program shifts and scales to \(x=200(k-1/8)\in[-1,1]\). Exact rational polynomial coefficients are converted to outward-rounded dyadic intervals with denominator \(2^{64}\); Horner interval evaluation encloses every entry. For a symmetric interval matrix with integer midpoint matrix \(T\) (in units \(2^{-64}\)) and maximal row sum of entry radii \(\rho\), positive definiteness of \(T-\rho I\) proves that of every matrix in the enclosure, by the spectral norm bound. This is checked by exact integer fraction-free Sylvester tests. The program subdivides the \(k\) interval and uses exact de Casteljau subdivisions of the Bernstein coefficients in the other two parameters. Each accepted parameter cell has all coefficient matrices positive definite, implying positivity of the matrix polynomial by the convex combination property of the Bernstein basis. Interval divisions require exclusion of zero denominators. No floating-point positivity test is used.

The verified run has 64 terminal \(k\)-intervals and 1040 terminal \((\theta,\epsilon)\)-cells in total (depths 6 and 5). It also certifies
\[
 0<\alpha\le5681/1000,\ \beta>0,\quad
 |\lambda|\le44/1000,\quad 0<F_0\le258/1000,\quad
 0\le\kappa\le131/10000,
\]
and positivity of the eigenvalues of \(H_0,R\). Thus (1) applies to the perturbed support, including the base case \(\epsilon=0\).

### 4.4 Strict decrease of the support objective under imbalance

Expansion gives \(\sum c_i l_i^4=F_0+\epsilon^2 R_{\rm obj}\), where the fourth singleton \(l_4=s\) and
\[
 \frac{R_{\rm obj}}{Z_2}
 =2\alpha/3-4(60)/27+
 \epsilon(4\alpha/3-40)Z_3/Z_2+
 \epsilon^2(\alpha-80)Z_4/Z_2-60\epsilon^3 Z_5/Z_2.
\]
The last power sums obey \(Z_5=(5/6)Z_2Z_3,\ |Z_3|/Z_2\le2/3,\ |Z_3|\le4/9\). The third term is nonpositive. Bounding the other terms by the certified scalar bounds proves \(R_{\rm obj}/Z_2<-126/25\). All rational comparisons below are explicitly asserted by the local program.

Set \(T_m=((11/10)(131/10000)+3/20000)60^2\). Since \(M\succeq0\),
\[
 \operatorname{tr}M\le T_m Z_2,\quad
 \sum_i d_i^{(2)}=-\operatorname{tr}M/(1+2k^4),\quad
 \|d^{(2)}\|_2\le53 Z_2.
\]
The last follows from the displayed linear inverse for \(d^{(2)}\), \(\|\operatorname{diag}M\|_2\le\operatorname{tr}M\), and the rational bound in the program.

Put \(e=1/500,\ y_i=\lambda\zeta_i+\epsilon d_i^{(2)}\),
\[
 Y_2=(60(44/1000)+53e)^2,\quad
 Y_{\max}=(60(44/1000)+53e)(2/3).
\]
Then \(\sum y_i^2\le Y_2 Z_2,\ |y_i|\le Y_{\max}\), and \(eY_{\max}<1/20\). Hence \(p_i=1+\epsilon y_i>0\). Also \(\alpha>4\) on the \(k\)-interval and \(c_i>0\). For \(|x|\le1/20\), Taylor's theorem gives
\[
 (1+x)^{-1/3}\le1-x/3+2x^2/9-14x^3/81+x^4/5.
\]
Indeed the fourth-order remainder coefficient is at most \((35/243)(20/19)^{13/3}<1/5\) (checked by cubing). With \(L_p=\sum p_i^{-1/3}\), the sum-zero first order term and the norm estimates imply
\[
 L_p\le3+\epsilon^2 Z_2 L_{\max},\quad L_{\max}=96/5,
\]
because \(T_m/3+(2/9)Y_2+(14/81)eY_{\max}Y_2+(1/5)e^2Y_{\max}^2Y_2<L_{\max}\).

Let \(q=e^2(2/3)L_{\max}\). For \(\epsilon>0\), positivity of the objective and \(R_{\rm obj}<0\) give
\[
 \frac{L_p^3(F_0+\epsilon^2R_{\rm obj})}{27}-F_0
 \le\epsilon^2 Z_2\left[-126/25+(258/1000)L_{\max}(1+q/3+q^2/27)\right]<0.
\]
This final bracket is a strictly negative rational number. Equation (1) therefore proves \(B_\Sigma<B_{\rm sym}(s)\) if \(\epsilon>0\), with the non-strict bound at zero.

## 5. Conclusion and equality

On the local region the ratio is at most that of the cyclic diagonal example at \(t=1-2k\), hence at most \(K\). Outside the region it is at most \(C_*<K\). This proves the claimed exact constant, including arbitrary unequal input norms.

If a nontrivial triple attains \(K\), the omitted norm must be largest (strictly smaller omitted norm would make the ratio strictly smaller), and the local strict-decrease theorem forces equal input norms. Equality in the base support requires \(\operatorname{tr}(H_0\mathcal K(G))=0\), hence all commutators vanish because \(H_0\succ0\). The three Hermitian pair axes commute and can be jointly diagonalized. Their scalar rows have quadratic product vectors in \(\ker Q_0=\operatorname{col}W\). For a nonzero row \(x\), equivalently \(xx^T=P_0\operatorname{diag}(\mu)P_0^T\), where \(P_0=(1-k)I+k\mathbf1\mathbf1^T\) is invertible. Rank one and positivity force exactly one nonzero entry of \(\mu\), positive. Thus each nonzero row is on one of the three permuted rays \((1,k,k)\); in singleton coordinates these are the cyclic rays \((-t,1,1)\). Equal singleton fourth powers force equal mass in the ray groups, since \(t\in[.74,.76]\) and \(t^4\ne1\).

For rectangular matrices, commuting Hermitian dilations yield the stated common signed diagonal form: the grading involution \(\operatorname{diag}(I,-I)\) maps each joint eigenspace with nonzero eigenvalue tuple to its orthogonal negative eigenspace. Choosing orthonormal representatives from one of each pair, the two blocks after multiplying by \(\sqrt2\) are orthonormal left and right families, with the original matrices acting diagonally between them. The joint zero eigenspace contributes no nonzero row. Conversely the balanced cyclic rays attain the ratio at a maximizing \(t\). The exterior comparison also implies every maximizing cyclic \(t\) belongs to \([.74,.76]\).

## Reproduction and status

Run the weighted quartic Jensen certificate first (see its companion proof), then from the sims directory:

    python local-cyclic-certificate-agent19.py
    OPENBLAS_NUM_THREADS=1 python global-cyclic-certificate-agent19.py

The local checker requires SymPy; the exterior proposer requires NumPy and SciPy. Do not use Python's -O flag: exact checks are expressed as assertions. The exterior proposer may depend on numerical libraries for finding supports, but a successful run accepts only exact certificates. The author ran both final programs successfully.

The equal-norm result and diagonal candidate were known within the project before this work. The new contribution is a proof for **unrestricted** complex rectangular triples at \(p=4\), together with the local strict equality classification. It is not a claim that the general Audenaert--Kittaneh Schatten--Hlawka problem is resolved. No independently verified original-problem count should be incremented until review and priority checking.
