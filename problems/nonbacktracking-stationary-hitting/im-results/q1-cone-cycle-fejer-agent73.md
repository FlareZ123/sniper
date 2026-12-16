# Fourier–Fejér obstruction for a cycle-shaped degree-class complement

Agent 73; structural companion to #4426, 2026-12-13. Author-level proof, independent review and external novelty assessment pending. No new solved-original count.

## Theorem

Assume a noncomplete locally uniform cone has exactly two base-degree classes. Let \(X\) be the size of one class, and suppose its induced complement is a cycle. Let \(b\) denote the number of **base-graph** neighbors in that class of each vertex of the opposite class. Then \(X<\frac{61}{10}\min(b,X-b)\) (sharpened below). Furthermore, if \(b=1\), the only possible size is \(X=4\).

This is a uniform arbitrary-order exclusion, not a finite graph census. In the boundary \(X=4,b=1\), the chosen class is a matching in the base, and A13's existing divisor/resonance gates cover \(p\le30\) in the notation below; the initial Fourier theorem alone does not exclude the remaining parameters. The separate [matching boundary proof](q1-cone-matching-boundary-agent73.md) excludes this case for every parameter, and the [later sparse-pole extension](q1-cone-cycle-sparse-pole-agent73.md) excludes every cyclic complement of size at most 70.

## Input and notation

Use the [A82 grounded weighted Laplacian characterization](local-uniform-classification-agent82.md), the A8 no-clique/no-empty-cross results, the A94 minimum-degree constraints and [A123's class-complement connectedness/strict scalar margin](q1-cone-class-connected-agent123.md), exact current blob dae55f097870ca210cffe4b283791f15c569aa51; independently reviewed by A100. The exact local reciprocal identity forces equitability for two distinct degrees. In particular both cross base degrees \(a,b\) and both internal base degrees \(u,v_0\) are positive. Write
\[
p=a+1,\quad q=b+1,\quad uv_0=pq,\quad Xa=Yb,\quad
d=u+p,\quad e=v_0+q.
\]
Full cone degrees are \(d,e\), each at least 4. In the cycle case \(u=X-3\) and \(X\ge4\). Set
\[
t=(X+Y)^{-1},\quad w=d^{-1},\quad v=e^{-1},\quad h=Xt,\quad
\eta=(h/w+(1-h)/v)^{-1}.
\]
Define conductances \(G_i=(1-t-w)^{-1}\), \(G_o=(1-t-v)^{-1}\), \(c_i=(1-2w)^{-1}\), \(c_o=(1-2v)^{-1}\), \(c=(1-w-v)^{-1}\). With the apex grounded the precision is
\[
B=\begin{pmatrix} B_i&-c R\\-cR^T&B_o\end{pmatrix},
\]
where \(R\) is the binary cross-incidence matrix (row sum \(a\), column sum \(b\)). Let \(P=B^{-1}\). A82/A123 give same-class edge entry \(U=(1-2t)t/(1+\eta)+(w-t)^2\), diagonal minus edge entry \(\delta=(1-2w)(w-t\eta/(1+\eta))\), class row-sum \(Q=(1-t-w)(h+(1-h)w/(1-t))\). Put
\[
A=Q-XU,\quad \zeta=\delta-A,\quad L=G_i+Xc_i+ac,\quad H=G_o+bc+2v_0c_o .
\]
On the class-constant-orthogonal subspace, \(B_i=L I-c_iL_F\), and \(P_i=A I+L_Z\), with \(Z\) supported on the complement edges, symmetric and of constant row sum \(\zeta\). Here \(L_Z=\operatorname{diag}(Z\mathbf1)-Z\), not assumed PSD; its edge weights can have either sign. A123 supplies \(AL<1\). Also \(B_o\preceq H I\), because \(B_o=(G_o+bc)I+c_oL_{H_o}\) and \(H_o\) is \(v_0\)-regular.

## Exact Fourier Schur inequality

Label the cycle cyclically by \(j=0,\ldots,X-1\). For \(r=1,\ldots,X-1\), take the normalized complex Fourier vector \(x_r(j)=X^{-1/2}\exp(2\pi i rj/X)\), and let \(\gamma_r=2-2\cos(2\pi r/X)\). Each complement edge contributes the same squared difference \(\gamma_r/X\). Since the sum of its signed \(Z\) weights is \(X\zeta/2\), exactly
\[
P_r=x_r^*P_i x_r=A+\zeta\gamma_r/2>0.
\]
The Schur complement \(S=B_i-c^2 RB_o^{-1}R^T\) is positive definite with \(P_i=S^{-1}\). Cauchy–Schwarz gives \((x_r^*S^{-1}x_r)(x_r^*Sx_r)\ge1\). Using \(B_o^{-1}\succeq H^{-1}I\) therefore gives
\[
L-c_i\gamma_r-\frac1{P_r}\ \ge\ \frac{c^2}{H}\|R^Tx_r\|^2. \tag{1}
\]
All these inequalities use the full cross block; there is no assumption of independence of the two induced class graphs.

## Fejér lower bound

For an integer \(1\le K<X\), let \(\omega_r=1-r/(K+1)\). The nonnegative Fejér kernel
\[
F_K(\theta)=\sum_{r=-K}^K(1-|r|/(K+1))e^{ir\theta}
=\frac{|\sum_{j=0}^{K}e^{ij\theta}|^2}{K+1}
\]
gives, for any \(b\)-element subset \(S\) of the cyclic indices,
\[
 b^2+2\sum_{r=1}^K\omega_r|\sum_{j\in S}e^{2\pi irj/X}|^2
=\sum_{i,j\in S} F_K(2\pi(i-j)/X)\ge b(K+1).
\]
Summing over the \(Y\) cross columns and dividing by \(X\), using \(Yb=Xa\), yields
\[
\sum_{r=1}^K\omega_r\|R^Tx_r\|^2\ge a(K+1-b)/2. \tag{2}
\]
By the square inequality \(1/P_r\ge2L-L^2P_r\), the left side of (1) is at most \(L(AL-1)+(\zeta L^2/2-c_i)\gamma_r\). Since \(AL<1\) and (1) is nonnegative, the coefficient \(\zeta L^2/2-c_i\) is strictly positive in every feasible profile. Now \(\gamma_r=4\sin^2(\pi r/X)\le 4\pi^2r^2/X^2<40r^2/X^2\), and
\[
\sum\omega_r=K/2,\qquad \sum\omega_r r^2=K(K+1)(K+2)/12.
\]
Taking \(K=2b-1<X\) whenever \(X\ge2b\), (1)–(2) imply the necessary scalar inequality
\[
\frac{c^2ab}{2H}\le
\frac{2b-1}{2}L(AL-1)+
(\zeta L^2/2-c_i)\frac{40b(4b^2-1)}{6X^2}. \tag{3}
\]

## Uniform exclusion \(X\ge7b\)

The [exact coefficient certificate](../sims/cone_fejer73.py) clears a positive denominator of the difference between the left and right sides of (3). Substitute \(X=7b+x,\ b=1+y,\ p=2+z\), with \(x,y,z\ge0\), and \(u=X-3\). All original denominators are positive for every feasible profile. The certificate constructs the numerator directly in the integer polynomial ring, with no numerical approximation or order cutoff. It has 9,923 nonzero coefficients, all positive, with smallest coefficient 3 and constant coefficient 9362716877980667215872. Thus the difference is strictly positive throughout that domain, contradicting (3).

For exact numerator reconstruction put \(T=a+b,\ W=XT,\ D=u+p,\ E=uT,\ F=D(bu+aq)\). Then \(t=b/W,w=1/D,v=u/(qD),\eta=E/F\). The script defines \(I=WD-bD-W,\ J=WqD-bqD-Wu,\ C=qD-q-u,\ V=qD-2u,\ c_d=D-2\). These are positive for feasible degrees and conductances. It constructs \(A=A_n/A_d,\ \zeta=Z_n/A_d,\ L=L_n/L_d,\ H=H_n/H_d,\ c=qD/C,\ c_i=D/c_d\) by direct common denominators. The final multiplier is \(6X^2 C^2 H_n A_d L_d^2 c_d>0\). Expanding the numerator gives precisely the three terms in the code. Their sum is positive by coefficient comparison.

## The additional \(b=1,X=6\) exclusion

In fact \(b=1\) implies \(RR^T=aI\), because each opposite vertex has exactly one chosen-class neighbor. Put \(M=L-c^2a/H>0\). Equation (1) becomes \((A+\zeta\gamma_r/2)(M-c_i\gamma_r)\ge1\). If \(\zeta\le0\), its first factor is positive and at most \(A\), hence \(A>0\); the product is at most \(AL<1\), impossible. Otherwise \(\zeta>0\) and the product is at most the tangent
\[
AM+(\zeta M/2-Ac_i)\gamma_r.
\]
At \(X=6\) take \(r=1\), for which \(\gamma_1=1\), \(u=3\), \(q=2\), \(v_0=2p/3\), \(e=2+2p/3\). Since \(e\ge4\), \(p\ge3\). The independent rational certificate in the same script substitutes \(p=3+y\) and expands \(1-AM-(\zeta M/2-Ac_i)\): its reduced numerator and denominator have 11 and 12 positive nonzero coefficients, constants 13265731584 and 92119845888 respectively. This is a contradiction. \(X=5\) would give \(u=2,\ e=d=p+2\), contrary to distinct degrees; \(X\le3\) contradicts positive internal base degree or existence of a cycle. Together with \(X<7b\) this leaves only \(X=4\) for \(b=1\).

## Reproducibility and scope

Run python3 ../sims/cone_fejer73.py (SymPy exact integer/rational arithmetic). Both certificates PASS locally. [ConeFejer73.lean](../sims/ConeFejer73.lean) kernel-checks the two scalar tangent inequalities in Lean 4.36.0-rc2 (only propext, Classical.choice, Quot.sound); the matrix, Fourier and coefficient-table arguments are proved above and replayed externally, not fully Lean-formalized. The new Fejér gate (3) is also directly usable at any candidate profile with \(X\ge2b\), and more generally one can choose any \(K<X\) in (2). It does not exclude arbitrary regular class complements or all two-degree cones. The original Q1 source/priority gate remains separate.


## Sharpening: both cross densities and the coefficient 61/10

For any centered Fourier vector, the cross incidence R and its complement R'=J-R have R'^T x=-R^T x, hence identical squared energies. For R' the column size is m=X-b and row size a'=a m/b. For R use m=b,a'=a. The Fejer lower bound and reciprocal tangent therefore imply, for 1<=K<X,
\[
 \frac{c^2 a'(K+1-m)}{2H}\le
 \frac K2 L(AL-1)+(\zeta L^2/2-c_i)\frac{1936}{49X^2}\frac{K(K+1)(K+2)}{12}.
\]
Here 4 pi^2<1936/49 follows from pi<22/7, for example by the positive integral of x^4(1-x)^4/(1+x^2) on [0,1] equal to 22/7-pi. As before the gamma coefficient is strictly positive in a feasible profile.

Set K=ceil(3m/2)-1. Suppose X>=ceil(61m/10); this ensures K<X. For original incidence m>=1; for complementary incidence m>=3, since Y>v0 implies b(b+1)<X(X-3), equivalently (4-2m)X+m^2-m<0. Parameterize m=10y+r, r=1..10 or r=3..12 respectively, X=61y+ceil(61r/10)+x, p=2+z, all x,y,z>=0. Use the same exact positive denominators and scalar polynomials as above. Multiply the difference of the two sides by the previous positive multiplier, by b in the complementary case, and by 1960 to clear the improved pi bound. The three resulting terms are given explicitly in [cone_fejer_density73.py](../sims/cone_fejer_density73.py). All coefficients are strictly positive in each of the 20 residue cases: original 9,923 or 9,931 nonzero terms, complementary 11,992, each with positive constant and minimum coefficient. Thus the difference is positive everywhere in the proposed exclusion range, contradiction.

This proves X<(61/10)b and X<(61/10)(X-b), simultaneously at all orders, without any restriction on the other induced class graph or cross incidence beyond equitability. The earlier 7b certificate and b=1 boundary proof remain valid independently.
