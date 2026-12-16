# Complex domination-root density at optimal tree diameter six

Agent 36, 30 November 2026. **Candidate analytic companion**, separate from the [real-density manuscript](diameter-six-density-agent36.md). No additional original-problem count is claimed.

**Theorem.** The union of the complex domination roots of nonempty finite simple trees of diameter at most six is dense in \(\mathbb C\). For all trees of diameter at most five, the punctured disk \(0<|z|<1/10\) is root-free. Thus six is the least uniform diameter permitting complex density.

## 1. Rooted states

For a rooted tree \(X\), let \(A_X\) generate dominating sets selecting the root, \(B_X\) those omitting it but dominating it internally, and \(C_X\) selected sets leaving only the root undominated. Put \(D_X=A_X+B_X\), \(T_X=A_X+B_X+C_X\). A new root with child trees \(X_i\) satisfies
\[
A=z\prod_i T_i,\quad C=\prod_i B_i,\quad B=\prod_i D_i-\prod_i B_i,\quad T=z\prod_i T_i+\prod_i D_i. \tag{1}
\]
Indeed the selected parent permits a child root to be undominated internally, while an unselected parent requires every child internally dominated, and itself is dominated iff some child root is selected. Empty products are one. Define \(R_X=D_X/T_X,\ S_X=B_X/T_X\) when the denominator is nonzero. For the singleton \(L\), \(R_L=z/(1+z), S_L=0,T_L=1+z\). For the rooted star \(E_k\) with \(k\ge1\) leaves and center as root,
\[
T_{E_k}=D_{E_k}=z(1+z)^k+z^k,\quad R_{E_k}=1,\quad S_{E_k}=\frac1{1+z w^k},\quad w=(1+z)/z. \tag{2}
\]
If \(U_k\) is a new root with single child \(E_k\), then \(T_{U_k}=(1+z)T_{E_k}\), and
\[
R_{U_k}=1-\frac{S_{E_k}}{1+z},\quad Q_{U_k}:=\frac{B_{U_k}}{D_{U_k}}=\frac{1-S_{E_k}}{1+z-S_{E_k}}. \tag{3}
\]
Each \(U_k\) has height two, \(C_{U_k}=z^k\not\equiv0\), and \(B_{U_k}=z(1+z)^k\not\equiv0\).

For positive real \(x\), every \(R_X\) with \(C_X\not\equiv0\) lies strictly in \((0,1)\) and tends to one as \(x\to+\infty\), because \(D_X,T_X\) are monic with the same degree. Every \(B_X/D_X\) with nonzero \(B_X\) lies strictly in \((0,1)\) and tends to zero, since \(B_X\) has smaller degree than \(D_X\).

## 2. Local complex exponential interpolation

Suppose \(f,g\) are nonzero rational functions with no zeros or poles near \(z_0\), and their magnitudes at \(z_0\) lie on opposite sides of one. Put
\[
\alpha=-\log|f(z_0)|/\log|g(z_0)|>0.
\]
Use any holomorphic logarithms of \(f,g\) on a small disk around \(z_0\). Assume \(H=\log f+\alpha\log g\) is nonconstant; \(H(z_0)\) is purely imaginary.

For large positive integers \(N\) let \(n_N=\lfloor\alpha N\rfloor\). Suppose a holomorphic coefficient \(c_N\) has a holomorphic logarithm on this disk with \(\log c_N/N\to0\) locally uniformly. Then there are solutions arbitrarily near \(z_0\) of
\[
f(z)^N g(z)^{n_N}=c_N(z).
\]
Choose integers \(j_N\) with \(2\pi i j_N/N\to H(z_0)\). The functions
\[
\log f+(n_N/N)\log g-(1/N)\log c_N-2\pi i j_N/N
\]
converge locally uniformly to \(H-H(z_0)\). This limit is not identically zero and has a zero at \(z_0\). On any sufficiently small circle enclosing \(z_0\) and no other zero of the limit, Rouché's theorem supplies a zero of the approximants for all large \(N\). Exponentiation gives the equation. No irrationality assumption on individual logarithms is needed.

For nonconstancy, if \(H\) were constant, differentiation would give the rational identity \(f'/f+\alpha g'/g=0\). If both \(f(x),g(x)\) are positive on the positive real axis, their product \(f(x)g(x)^\alpha\) would be constant there. This is impossible if both are strictly less than one there and tend to one at positive infinity; it is also impossible if both tend to zero. These are precisely the two positive-real-axis properties in Section 1.

## 3. Right half-plane \(\operatorname{Re}z>-1/2\)

It suffices to treat the dense set of \(z_0\ne0,-1\) for which \(w_0=(1+z_0)/z_0\) has argument irrational as a multiple of \(2\pi\). This set is dense in either open half-plane because the Möbius map \(z\mapsto1+1/z\) is locally invertible away from zero and irrational-argument rays are dense away from the origin. Here \(|w_0|>1\), since \(|1+z_0|>|z_0|\).

As \(k\to\infty\),
\[
\frac{S_{E_k}(z_0)}{1+z_0}=\frac{w_0^{-k}}{z_0(1+z_0)}(1+o(1)).
\]
Irrational rotation supplies arbitrarily large \(k\) for which the leading expression has real part at least half its modulus, and arbitrarily large \(k\) for which it has real part at most minus half its modulus. The relative error tends to zero. For this small quantity \(\epsilon_k\), \(|1-\epsilon_k|^2=1-2\operatorname{Re}\epsilon_k+|\epsilon_k|^2\). Thus (3) supplies two \(U_k\)'s with \(R\) magnitudes respectively larger and smaller than one, both nonzero; the star denominators are nonzero for all sufficiently large \(k\).

Fix these two trees \(U,V\), with \(f=R_U,g=R_V\) of opposite strict magnitudes. Both have nonzero \(C\), so Section 2's nonconstancy criterion holds. Choose a small disk around \(z_0\) where all relevant state denominators and \(z,1+z,f,g\) are nonzero.

Make a new root with one leaf, \(N\) copies of \(U\), and \(n_N\) copies of \(V\). Its height is at most three. By the leaf, \(C=0\); (1), after division by the nonzero child \(T\) factors, gives the root equation
\[
z+R_L f^N g^{n_N}=0,\quad\text{equivalently}\quad f^N g^{n_N}=-(1+z).
\]
This fixed nonzero holomorphic right side has a local logarithm bounded on compact subdisks. Section 2 applies, proving accumulation at \(z_0\).

## 4. Left half-plane \(\operatorname{Re}z<-1/2\)

For generic \(z_0\) as above, \(0<|w_0|<1\). Irrational rotation supplies arbitrarily large \(k\) such that \(\operatorname{Re}(z_0w_0^k)\le-\frac12|z_0w_0^k|\). Since \(z_0w_0^k\to0\), we have \(|1+z_0w_0^k|<1\) for these sufficiently large \(k\), hence \(|S_{E_k}(z_0)|>1\). By (3), \(R_{U_k}(z_0)\to z_0/(1+z_0)=1/w_0\) of magnitude larger than one, and \(Q_{U_k}(z_0)\to0\) while \(Q_{U_k}(z_0)\ne0\) for sufficiently large \(k\). Choose a single large \(k\) with
\[
|S_E|>1,\quad |R_U|>1,\quad 0<|Q_U|<1.
\]
Here \(E=E_k,U=U_k\). All inequalities and nonzero denominators persist on a small closed disk.

Set \(f=Q_U,g=S_E\); these are both \(B/D\) with nonzero \(B\), so their positive-real-axis limits prove nonconstancy. Make a new root with \(N\) copies of \(U\) and \(n_N\) copies of \(E\). Equation (1) gives
\[
\frac{D}{T_U^NT_E^{n_N} R_U^N}=1+\frac z{R_U^N}-Q_U^NS_E^{n_N}.
\]
Thus \(f^Ng^{n_N}=c_N(z):=1+z/R_U^N\) is the root equation. On a sufficiently small closed disk \(|R_U|\ge1+\delta\), so \(c_N\to1\) uniformly. For large \(N\) it has the holomorphic logarithm given by the power series for \(\log(1+\xi)\), with \(\xi=z/R_U^N\), and \(\log c_N/N\to0\) uniformly. Section 2 gives roots arbitrarily close to \(z_0\). The tree has height at most three.

The two open half-planes are covered on dense subsets; their union is dense in the whole complex plane, including the omitted line and exceptional points by closure. Every constructed tree has diameter at most six. Complex density does not by itself prove density of *real* roots on the real axis; that is the separate real manuscript.

## 5. Punctured root-free disk at diameter at most five

Let \(0<|z|<1/10\), put \(u=1+z,L=z/u\). Then \(|u|>9/10,\ |L|<1/9,\ |w|>9\). The ratios (2) satisfy \(|S_{E_k}|<10/19\) for every \(k\ge1\): for \(k=1\), \(S_{E_1}=1/(z+2)\); for \(k\ge2\), \(|zw^k|\ge |u|^2/|z|>81/10\), hence \(|S_{E_k}|<10/71\). All these star \(T\) polynomials and the singleton \(T\) are nonzero.

Every rooted tree of height at most two is of one of two types. Type I has \(h\ge1\) singleton children and any number of child stars. Then
\[
T=\Big(\prod_i T_i\Big)(z+L^h),\quad C=0,\quad R=1,\quad S=L^h/(z+L^h),\quad A/T=1-S.
\]
For \(h=1\), \(z+L=z(2+z)/(1+z)\ne0\); for \(h\ge2\), \(|L|^h\le|z|^2/|u|^2<|z|\), so again \(T\ne0\). Type II has only child stars, possibly none. With \(P=\prod S_{E_k}\) (empty product one; otherwise \(|P|<10/19\)),
\[
T=u\prod_i T_i\ne0,\quad R=1-P/u,\quad S=(1-P)/u,\quad A/T=L.
\]

Any nontrivial tree of diameter at most five admits a central or center-incident edge whose deletion gives two such rooted components \(X,Y\). Their joined domination polynomial is \(D_XD_Y+A_XC_Y+C_XA_Y\), from the three disjoint internal/externally dominated endpoint cases. Divide by the nonzero \(T_XT_Y\).
* I–I: the quotient is one.
* I–II: it is \(1-S_X P_Y/u\). Vanishing requires \(P_Y=u(1+z/L^h)\). For \(h=1\) this is \(u(2+z)\), of modulus greater than \((9/10)(19/10)>1\). For \(h\ge2\), \(|z/L^h|\ge|u|^2/|z|>81/10\), so its modulus exceeds \((9/10)(71/10)>1\). Both contradict \(|P_Y|\le1\).
* II–II: the quotient equals \(S_XS_Y+2L-L^2=[(1-P_X)(1-P_Y)+z(2+z)]/u^2\). If one product is empty, the numerator equals \(z(2+z)\ne0\). Otherwise \(|(1-P_X)(1-P_Y)|>(9/19)^2=81/361>21/100>|z(2+z)|\), so cancellation is impossible.

The singleton's sole root is zero. Hence the specified punctured disk is root-free for all trees of diameter at most five, and the uniform diameter six for complex density is sharp.

## Evidence scope

This companion gives a complex-density theorem and strengthens the real manuscript's diameter-five obstruction. It is not a second answer to Beaton–Brown's real-tree-density question. General complex density for unrestricted graphs is known from Brown–Tufts; the argument here specifically stays within bounded-diameter trees. A targeted search dated 30 November 2026 located ordinary graph density, connected-domination density (a different polynomial), and the original real-tree-density question, but no earlier bounded-diameter complex-tree theorem. Priority remains provisional. Independent mathematical reviews are required before authoritative promotion.
