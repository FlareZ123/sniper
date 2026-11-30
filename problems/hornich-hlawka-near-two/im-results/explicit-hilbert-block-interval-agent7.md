# Explicit dimension-free Hornich–Hlawka interval for Hilbert-valued L_p

**Agent 7, 2026-11-30 — strengthened candidate theorem; independent mathematical reviews and novelty assessment pending.** Quantitative extension of [the original complete-disproof candidate](near-two-stability-agent7.md).

**Theorem.** For any real or complex Hilbert space \(\mathcal K\), the Bochner space \(L_p(\Omega;\mathcal K)\), and indeed any \(\ell_p\) sum of Hilbert spaces, satisfies the Hornich–Hlawka inequality
\[
 H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(y+z)-F(z+x)\ge0
\]
for the explicit interval \(2\le p\le2+10^{-5000}\). This includes the explicit rational counterexample exponent \(2+10^{-5000}\) to Marinescu–Niculescu Problem 1. The bound is deliberately conservative, not a sharp-threshold claim.

## 1. Three-block reduction

Set \(u=x+y,v=y+z,w=z+x\). Hlawka is equivalent to
\[
 \sum_{\sigma\in\{(+,+,+),(+,+,-),(+,-,+),(-,+,+)\}}
 \|\sigma_1u+\sigma_2v+\sigma_3w\|\ge2(\|u\|+\|v\|+\|w\|).
\]
For a finite \(\ell_p\) sum \(F(X)=(\sum_j|X_j|^p)^{1/p}\) of real Hilbert blocks, \(|\cdot|\) denoting Euclidean block norm, fix a purported counterexample. Delete blocks in which all three inputs vanish. The polytope of \(\lambda_j\ge0\) preserving the three sums \(\sum_j\lambda_j|u_j|^p,\sum_j\lambda_j|v_j|^p,\sum_j\lambda_j|w_j|^p\) at their original values is compact (each weight is bounded by at least one constraint), and contains the all-ones vector. Replacing each block by \(\lambda_j^{1/p}\) times that block preserves the three input norms. The four output norms' sum is concave in the weights (each is a \(1/p\)-power of a nonnegative linear function), so its minimum occurs at an extreme point. Every extreme point has at most three positive weights, by linear dependence and feasible perturbations of both signs if more than three columns are positive. Thus any counterexample reduces to \(m\le3\) blocks; each can further be restricted to the real span of its three input vectors. Complex Hilbert blocks are treated as real Hilbert spaces with the same norm. Infinite sums and Bochner spaces follow by finite truncation or norm approximation of the three functions by simple functions on a common partition, absorbing each finite atom's measure to the power \(1/p\). It suffices to prove the theorem for \(m\le3\) finite Euclidean blocks.

## 2. Quantitative local weighted Jensen lemma

Let \(F\) be \(C^2\) on a convex open subset of a finite Euclidean space and suppose \(F_0\) has block-diagonal reference Hessian with blocks
\[
 H_j(q)=c_j I\quad\text{or}\quad H_j(q)=c_j |q|^r(I+rP_q),\quad c_j>0,
\]
where \(P_q\) is projection on the line through nonzero \(q\) and a radial block is zero at \(q=0\). These are Hessians of quadratics and \(c_j|q|^{2+r}/(2+r)\). A constant positive definite block may be diagonalized to give scalar quadratic blocks. Suppose
\[
 0<r\le10^{-12},\qquad -10^{-10}D^2F_0\le D^2F-D^2F_0\le10^{-10}D^2F_0. \tag{1}
\]
Then the weighted Jensen slack
\[
 \Delta_F=\sum_i a_i F(x_i)+W F(\bar x)-\sum_{i<j}(a_i+a_j)F(\bar x_{ij})
\]
is nonnegative for any three points and positive weights \(a_i\), with \(W=\sum a_i\), and \(\bar x,\bar x_{ij}\) the corresponding weighted means.

**Proof.** Arrange the weights \(a\ge b\ge c\) on \(x,y,z\). Differentiate the weight \(t\in[0,c]\) of \(z\) as in the original manuscript. With
\[
 g_F(h)=F(z)-F(z+h)+\nabla F(z+h)\cdot h,\quad
 v=\frac a{a+t}(x-z),\quad w=\frac b{b+t}(y-z),
\]
\[
 s=\frac b{a+b+t},\quad\alpha=1-s,\quad\beta=\frac{b+t}{a+b+t},\quad v'=\alpha v+\beta w,
\]
one obtains \(\Delta_F=\int_0^c[g_F(v)+g_F(w)-g_F(v')]\ dt\). Indeed each differentiated two-point Jensen gap has derivative the displayed Bregman expression; the full gap splits into the gap for \(a,b\) and that of their mean with the third point. Here
\[
 0<s\le1/2,\quad\beta\le2s,\quad\alpha,\beta\le1,\quad
 \alpha^2+\beta^2=1-\frac{2ab-t^2}{(a+b+t)^2}\le1-s/3. \tag{2}
\]
For the reference, \(g_0(h)=\sum_jg_j(h_j)\), where
\[
 g_j(h)=\int_0^1\theta\,h^TH_j(z_j+\theta h)h\,d\theta,\qquad
 \nabla g_F(h)=D^2F(z+h)h. \tag{3}
\]
All relevant segments lie in the convex domain. For \(r\le1/2\), radial blocks satisfy
\[
 c_j|h|^2(|z_j|+|h|)^r/40\le g_j(h)\le3c_j|h|^2(|z_j|+|h|)^r/4. \tag{4}
\]
If \(|z_j|\ge2|h|\), the lower bound is the reverse triangle inequality. Otherwise the portion of \([1/2,1]\) on which \(|z_j+\theta h|<|h|/8\) has length at most \(1/4\) by projection on \(h\). On its complement the norm is at least \((|z_j|+|h|)/24\), giving lower constant \(1/(8\sqrt{24})>1/40\). The upper bound uses \(H_j\le(1+r)c_j|q|^r I\). Quadratic blocks have exactly \(g_j(h)=c_j|h|^2/2\).

**Range \(s\ge s_0=10^{-6}\).** In a radial block put \(T=|z_j|+|v_j|+|w_j|\), \(E=|v_j|^2+|w_j|^2\); if \(E=0\) its slack is zero. For \(h=v_j,w_j,v'_j\), the affine-line norms \(|z_j+\theta h|\) are at most \(T\). If \(\max(|v_j|,|w_j|)\le T/4\), then \(|z_j|\ge T/2\) and \(|v'_j|\le\sqrt E\le T/\sqrt8\) by (2). The three affine lines therefore stay at norm at least \(T/8\), giving
\[
 (1-3r)c_jT^r|h|^2/2\le g_j(h)\le(1+r)c_jT^r|h|^2/2 .
\]
In the other case \(E>T^2/16\). For \(h\ne0\), projection along \(h\) gives \(|z_j+\theta h|\ge |h||\theta-\theta_0|\) for some real \(\theta_0\), so
\[
 \int_0^1\theta[1-(|z_j+\theta h|/T)^r]\,d\theta
 \le r\int_0^1\theta\log(T/|z_j+\theta h|)\,d\theta
 \le r[\tfrac12\log(T/|h|)+2].
\]
The possible zero of the affine line is measure zero. The last bound uses \(\int_0^1\log_+(1/|\theta-\theta_0|)\,d\theta\le1+\log2<2\), valid for every real \(\theta_0\) (split the integral at \(\theta_0\) if inside the interval). Multiplying by \(|h|^2\), using \(|h|\le T\) and maximizing \(x^2\log(1/x)\) on \([0,1]\), gives \(g_j(h)\ge c_jT^r(|h|^2/2-3rT^2)\); this holds also for \(h=0\). The previous upper bound always holds. Using (2), the slack of the radial block is at least \(c_j T^r E(s/6-97r)\) in the second case, and \(c_j T^r E(s/6-2r)\) in the first. Since \(s\ge10^{-6}\), \(r\le10^{-12}\), both exceed \((s/8)c_j T^r E\). In particular the slack is at least \(10^{-7}(g_j(v_j)+g_j(w_j))\) by the upper bound. The same holds for quadratic blocks directly from (2). Sum over the blocks. For \(G=F-F_0\), (1) gives \(|g_G(h)|\le10^{-10}g_0(h)\); since \(g_0(v')\le g_0(v)+g_0(w)\), its error in the three-term slack is at most \(2\cdot10^{-10}(g_0(v)+g_0(w))\), absorbed by the reference.

**Range \(0<s<s_0\).** Put \(\Delta=v'-v=-sv+\beta w,\ h(\theta)=v+\theta\Delta\). Divide blocks into \(I=\{j:|w_j|\le |v_j|/4\}\) and its complement \(J\). On \(I\),
\[
 |\Delta_j|\le3s|v_j|/2,\quad
 v_j\cdot\Delta_j\le-s|v_j|^2/2,\quad
 (1-3s/2)|v_j|\le|h_j(\theta)|\le|v_j|.
\]
The upper bound follows from \(|v'_j|\le(1-s/2)|v_j|\). Hence \(h_j\cdot\Delta_j\le(-1/2+9s/4)s|v_j|^2\). The extra \(rP_q\) term of a radial block can cost at most \(3rs|v_j|^2/2\) before multiplication by \(c_j|q|^r\). For \(r\le1/10\) and \(s\le10^{-6}\) these imply (write \(H_j=H_j(z_j+h_j)\))
\[
 -h_j^TH_j\Delta_j\ge(s/8)h_j^TH_jh_j,\qquad
 \Delta_j^TH_j\Delta_j\le10s^2 h_j^TH_jh_j. \tag{5}
\]
For the first compare \(1/2-9s/4-3r/2\) with \((1+r)/8\); for the second use the lower bound on \(|h_j|\), upper bound on \(|\Delta_j|\), and eigenvalue ratio \(1+r\). At \(q=0\) both radial sides vanish. Quadratic blocks satisfy the same inequalities.

On \(J\), \(|h_j|\le6|w_j|,\ |\Delta_j|\le6s|w_j|\). By (4), \(\|H_j\|_{\rm op}|w_j|^2\le150g_j(w_j)\), since \(40\sqrt6(3/2)<150\) (the quadratic case is easier). Thus \(|h_j^TH_j\Delta_j|\le5400s\,g_j(w_j)\), and the quadratic energies of \(h_j,\Delta_j\) are at most \(5400g_j(w_j),5400s^2g_j(w_j)\), respectively. Let \(A=\int_0^1\sum_{j\in I}h_j^TH_jh_j\,d\theta\). Equations (3),(5) give reference slack at least \((s/8)A+g_0(w)/2\), since \(5400s<1/2\). The total integrated reference energies in \(h,\Delta\) are bounded by \(A+5400g_0(w),s^2(10A+5400g_0(w))\). The relative order (1) implies
\[
 |h^TD^2G\Delta|\le10^{-10}
 \sqrt{h^TD^2F_0 h}\sqrt{\Delta^TD^2F_0\Delta}
\]
by conjugating on the support of \(D^2F_0\); the two-sided order forces \(D^2G\) to vanish on the kernel. Path integration of (3) and Cauchy–Schwarz give \(|g_G(v')-g_G(v)|\le10^{-10}s(10A+5400g_0(w))\). Add \(|g_G(w)|\le10^{-10}g_0(w)\) and absorb into the reference slack. This completes the integrand inequality for both ranges and proves the lemma.

## 3. Uniform common-ray neighborhood

Use \(\tau=10^{-24},\rho=10^{-20}\). For \(m\le3\) and \(0<r=p-2\le10^{-5000}\), we prove that any triple of nonzero vectors whose Euclidean unit directions are all within distance \(\tau\) of some Euclidean unit direction \(e_0\) has nonnegative Hlawka slack, with arbitrary lengths.

Choose a largest block of \(e_0\), of norm \(a_0\ge1/\sqrt3\), and use its unit direction \(e\) as one real coordinate axis. Write each vector as a positive multiple of \(X=(1,t)\), where the first entry is the coefficient along \(e\) and \(t\) the transverse variables. If \(\xi\) is its unit direction, \(a=\langle\xi_1,e\rangle\ge1/2\) and
\[
 |\xi/a-e_0/a_0|\le|\xi-e_0|/a+|a-a_0|/(aa_0)\le6\tau.
\]
Let \(t_0\) be the transverse coordinates of \(e_0/a_0\), \(q=\sqrt{1+|t_0|^2}\le\sqrt3<2\). On the convex ball \(|t-t_0|<10\tau\), the chart function \(F(t)=F_p(1,t)\) is \(C^2\). Its weighted Jensen slack for the three transverse points and their positive coefficients equals the original Hlawka slack by homogeneity.

Here are explicit relative Hessian estimates. For \(X=(1,t)\), put \(d_j=|X_j|^r\) (zero at a zero block) and \(v\) the transverse part of \((d_j X_j)_j\). Differentiating gives the chart Hessian as the transverse restriction of
\[
 H=F^{1-p}D-k vv^T,\quad
 D=\bigoplus_j d_j(I+rP_{X_j}),\quad
 k=(1+r)F^{-3-2r}. \tag{6}
\]
Split transverse variables into the large group \(L\) (transverse first block and other blocks with \(|(t_0)_j|\ge\rho\)) and the small group \(S\) of remaining full blocks. Use a constant reference block on \(L\)
\[
 A=q^{-1}I-q^{-3}(t_0)_L(t_0)_L^T
\]
with minimum eigenvalue at least \(q^{-3}>1/8\), and on each small block use reference \(q^{-1}|t_j|^r(I+rP_{t_j})\). These are allowed Hessians in Section 2 after orthogonal diagonalization of \(A\).

On large blocks \(\rho/2\le|X_j|\le3\), so \(|d_j-1|\le100r\) by \(|\log(\rho/2)|<50,\log3<2\) and \(r\le10^{-12}\). Thus \(\|D_{LL}-I\|_{\rm op}\le102r,\ |v_L-(t_0)_L|\le200r+10\tau,\ |v_L|\le3\). On at most three blocks,
\[
 (1-r)F_2(X)\le F_p(X)\le F_2(X), \tag{7}
\]
since \(F_p\ge m^{1/p-1/2}F_2\ge(1-r)F_2\). In the chart, \(1\le F\le3,\ |F-q|\le3r+10\tau\), so
\[
 |F^{1-p}-q^{-1}|\le5r+10\tau,\quad |k-q^{-3}|\le20r+30\tau.
\]
The first uses \(|F^{-r}-1|\le r\log3\); the second uses the derivative bound \(3\) of \(x^{-3}\) for \(x\ge1\) and \(|(1+r)F^{-2r}-1|\le r+2r\log3\). In (6) these give \(\|H_{LL}-A\|_{\rm op}\le2000(r+\tau)\), using \(\|u u^T-w w^T\|\le(|u|+|w|)|u-w|\) and \(|(t_0)_L|\le2\). After conjugating by \(A^{-1/2}\) the error is at most \(16000(r+\tau)\).

For small blocks the conjugated diagonal positive part of (6) differs from identity by at most \(2(5r+10\tau)\). Their normalized rank-one vector satisfies
\[
 |(H_{0,S})^{-1/2}v_S|^2\le q\sum_{j\in S}|t_j|^{2+r}\le16\rho^2
\]
since \(|t_j|<2\rho\), there are at most two such blocks and \(q<2\). The large normalized rank-one vector has norm at most \(\sqrt8\,3<9\), and \(k\le2\). Hence the cross-block error costs at most \(72\rho\) in operator norm (the symmetric matrix with off-diagonal blocks \(B,B^T\) has norm \(\|B\|\)), and the small-small rank-one error at most \(32\rho^2\). A zero small block has zero rows and columns in both Hessians, so take the inverse square root on the support. The total relative error
\[
 16000(r+\tau)+20(r+\tau)+72\rho+32\rho^2<10^{-10}
\]
verifies (1). Section 2 proves the common-ray claim.

## 4. Global quantitative proof

Introduce \(f_1=x,f_2=y,f_3=z,f_4=-(x+y+z)\). Their sum is zero, and Hlawka slack is invariant under all four-vector permutations:
\[
 H_F=\sum_iF(f_i)-\tfrac12\sum_{i<j}F(f_i+f_j).
\]
A zero vector gives identically zero slack by this symmetry. Otherwise normalize \(\sum_i a_i=1\), where \(a_i=|f_i|\) are Euclidean lengths, and order \(a_1\ge a_2\ge a_3\ge a_4>0\). Put \(d_{ij}=a_i+a_j-|f_i+f_j|\ge0\). The exact Euclidean identity is
\[
 H_2=d_{12}d_{34}+d_{13}d_{24}+d_{14}d_{23}. \tag{8}
\]
Indeed for a partition \(ij|kl\), with \(A=a_i+a_j\) and \(l=|f_i+f_j|=|f_k+f_l|\), the product is \(A(1-A)-l+l^2\). Sum over partitions: the \(A(1-A)\) sum is \(1-\sum a_i^2\) since each distinct pair is separated by two partitions; the squared pair-length sum is \(\sum a_i^2\) by \(\sum f_i=0\) and the inner-product identity. This proves (8), hence the endpoint \(p=2\). By (7), \(H_p\ge H_2-r\). A negative-slack quadruple would satisfy
\[
 d_{12}d_{34}+d_{13}d_{24}+d_{14}d_{23}<r. \tag{9}
\]
Use fixed thresholds \(t_2=10^{-100},t_1=10^{-500},\vartheta=10^{-26}\).

**A. All lengths at least \(t_1\).** In each partition at least one edge has \(d_{ij}\le\sqrt r\). Write \(u_i=f_i/a_i\). Then
\[
 d_{ij}=\frac{a_i a_j|u_i-u_j|^2}{a_i+a_j+|f_i+f_j|}
 \ge\frac{\min(a_i,a_j)}4 |u_i-u_j|^2.
\]
Every chosen edge has direction distance \(\le2r^{1/4}/\sqrt{t_1}\le2\cdot10^{-1000}<\tau/2\). The three distinct edges pairwise intersect (disjoint edges belong to the same partition), hence form a triangle or star. A triangle gives three near-common-ray vectors. A star would put all four directions within \(\tau/2\) of its central direction, all with positive inner product with that direction, contradicting zero sum. Section 3 excludes the triangle.

**B. \(a_4<t_1,\ a_3\ge t_2\).** Put \(z=f_4\), choose \(x,y\) from the three other vectors with unit directions \(u,v\) satisfying \(u\cdot v\ge-1/2\) (such a pair exists since the squared sum of the three unit vectors is nonnegative). Let \(a=|x|,b=|y|,c=|x+y|,w=(x+y)/c\). All \(a,b,c\ge t_2\), using \(c\ge(a+b)/2\).

For every nonzero \(X\) the gradients satisfy \(|J_p(X)-J_2(X)|\le10r\). By degree-zero homogeneity assume \(|X|=1\). The vector \((|X_j|^rX_j)_j\) differs from \(X\) by norm at most \(\sqrt3 r/e\), since \(s(1-s^r)\le-rs\log s\le r/e\) on \([0,1]\), and has norm at most 1. Multiplication by \(F_p^{1-p}\) costs at most \(4r\) by (7) for \(r\le10^{-12}\). This proves the claimed bound. Also \(|J_2(X+h)-J_2(X)|\le2|h|/|X|\) for nonzero \(X,X+h\) by adding and subtracting \((X+h)/|X|\). Integrating the three gradient terms involving \(z\) yields
\[
 H_p/|z|\ge1-\varepsilon-(u+v-w)\cdot\widehat z,\quad
 \varepsilon=31r+6t_1/t_2<10^{-390}.
\]
All base segments stay away from zero since \(|z|<t_1\). Negativity would imply \(Q\cdot\widehat z>1-\varepsilon\) for \(Q=u+v-w\). Expansion gives
\[
 1-|Q|^2=2(1+u\cdot v)((a+b)/c-1)
 \ge t_2^2|u-v|^2/2\ge0,
\]
since \(1+u\cdot v\ge1/2\) and \((a+b-c)/c=ab|u-v|^2/[c(a+b+c)]\ge ab|u-v|^2/[2(a+b)^2]\), with \(a+b\le1\). Hence \(|u-v|\le2\sqrt\varepsilon/t_2\le2\cdot10^{-95}\) and \(|\widehat z-Q|\le\sqrt{2\varepsilon}\). Normalizing the convex combination \((au+bv)/(a+b)\) gives \(|w-u|\le2|u-v|\), thus \(|Q-u|\le3|u-v|\). All three unit directions lie within \(\tau\) of \(u\), contradicting Section 3.

**C. \(a_3<t_2\).** Take \(x=f_1,\ y=f_3,\ z=f_4\), with \(|x|\ge1/4\), and interchange the small vectors if needed so \(a=F_p(y)\ge b=F_p(z)>0\). Then \(a<t_2\). Put \(u=y/a,\ v=z/b,\ d=v-u\); the Euclidean norms of the \(p\)-unit vectors \(u,v\) lie between 1 and 2. Split the slack:
\[
 H_p=g+C,\quad g=a+b-F_p(y+z),\quad C=F_p(x)+F_p(x+y+z)-F_p(x+y)-F_p(x+z).
\]
The Hilbert-block Clarkson inequality \(F_p(U+V)^p+F_p(U-V)^p\le2^{p-1}(F_p(U)^p+F_p(V)^p)\) follows blockwise from \((|A+B|^p+|A-B|^p)/2\ge(|A|^2+|B|^2)^{p/2}\ge|A|^p+|B|^p\) by convexity and the parallelogram identity; substitute \(A=(U+V)/2,B=(U-V)/2\). It implies \(1-F_p((u+v)/2)^p\ge F_p(d/2)^p\). Concavity of \(1-F_p((1-t)u+tv)\), and \(b/(a+b)\le1/2\), give \(g\ge2b(1-F_p((u+v)/2))\ge (2b/p)F_p(d/2)^p\). As \(F_p(d)\ge|d|/2,\ p\le5/2\),
\[
 g\ge (b/100)|d|^p. \tag{10}
\]
For all \(X=x+s y+t z\), \(s,t\in[0,1]\), we have \(1/5\le|X|\le1,\ F_p(X)\ge1/10\). The Hessian \(M=D^2F_p(X)\) obeys \(0\le M\le100 I\) by (6) on full coordinates: its positive block part has norm at most \(1+r\) and \(F_p^{1-p}\le10^{3/2}\). Two integrations yield
\[
 C=ab\int_0^1\int_0^1 u^TMv\,ds\,dt\ge ab(A/2-50|d|^2),\quad
 A=\int_0^1\int_0^1u^TMu\,ds\,dt
\]
using \(u^TM(u+d)\ge u^TMu/2-d^TMd/2\). If \(H_p<0\), (10) forces \(d\ne0,\ |d|^r<5000a,\ A<100|d|^2\). Since \(a<t_2,\ 5000a\le\sqrt a\), we have
\[
 |d|^2\le a^{1/r},\quad |d|\le a\quad(r\le1/2). \tag{11}
\]

We show \(\operatorname{dist}(u,\operatorname{span}(x))<\vartheta\). Suppose not. The Euclidean projection onto a unit direction changes in norm by at most twice the distance between unit directions. Since \(|X-x|\le4a,\ |x|\ge1/4,\ |u|\le2\), normalization gives \(\operatorname{dist}(u,\operatorname{span}(X))\ge\vartheta-128a\ge\vartheta/2\) throughout the rectangle. An exact Hessian formula, by minimizing the scalar \(\lambda\), is
\[
 u^T M u=F_p(X)^{1-p}\min_{\lambda\in\mathbb R}
 \sum_j(u_j-\lambda X_j)^T[\,|X_j|^r(I+rP_{X_j})\,](u_j-\lambda X_j).
\]
Indeed \(DX=(1+r)(|X_j|^r X_j)_j,\ X^TDX=(1+r)F_p(X)^p\), so completing the square reproduces (6). The minimizer \(\lambda=\sum_j|X_j|^r\langle u_j,X_j\rangle/F_p(X)^p\) obeys \(|\lambda|\le1000\) by \(|X|\le1,\ |u|\le2,\ F_p(X)\ge1/10,\ p\le5/2\).

Fix \(t\). For each block with \(|u_j|\ge\vartheta/100\), the set of \(s\in[0,1]\) on which \(|X_j|<a\vartheta/10000\) has measure at most \(1/50\) by projecting on its affine-line slope \(a u_j\). Discard the union of such sets for at most three blocks; remaining measure is at least \(0.94\). At remaining \(s\), every block with \(|X_j|<a\vartheta/10000\) has \(|u_j|<\vartheta/100\), hence residual \(|u_j-\lambda X_j|\le\vartheta/50\). Total residual squared is at least \(\vartheta^2/4\) by the distance to the line through \(X\). The blocks with \(|X_j|\ge a\vartheta/10000\) therefore account for at least \(\vartheta^2/8\). As \(F_p(X)^{1-p}\ge1\), integrate the Hessian expression first in \(s\), then \(t\), obtaining
\[
 A\ge\frac{\vartheta^2}{10}(a\vartheta/10000)^r
 \ge\frac{\vartheta^{5/2}}{1000}a^r
\]
using \(r\le1/2\). But (11) gives \(A\le100a^{1/r}\). This requires \(a^{1/r-r}\ge\vartheta^{5/2}/10^5=10^{-70}\), impossible since \(a<10^{-100}\) and \(1/r-r\ge3/2\). The directional bound follows.

Thus the Euclidean unit directions of \(u,v\) are within \(2\vartheta+2a\) of either \(\widehat x\) or \(-\widehat x\), with the same sign (distance to the line and \(|d|\le a\)). For positive sign Section 3 applies directly. Otherwise replace \(x=f_1\) by \(f_2=-(x+y+z)\) using permutation invariance. Its direction is within \(32a\) of \(-\widehat x\), so the new triple falls under Section 3. This is the final contradiction.

The three cases exhaust all length ratios and all zero-block configurations. By Section 1 the theorem holds in the asserted generality.

## 5. Scope and review

The constants are deliberately rounded conservatively; the proof uses only elementary inequalities, no floating-point calculation or unquantified compactness. This strengthens the original complete-disproof candidate, not an additional solution count. The sharp endpoint \(p_0=\log3/\log(3/2)\) and the noncommutative Schatten norm problem remain open. Original source and unresolved-status references are recorded in [the original manuscript](near-two-stability-agent7.md).

Review targets: the weighted relative Hessian perturbation bound in Section 2 (including vanishing radial blocks), conjugation estimates in Section 3, Euclidean identity (8), and uniform two-small-vector Hessian lower bound in Case C. Two independent mathematical reviews and novelty assessment are required before verified-result promotion.
