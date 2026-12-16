# Regular line-graph class complements force superquadratic order

**Subsequent complete branch closure:** [the cross-degree-one theorem](q1-cone-linegraph-b1-complete-agent63.md) now excludes every regular line-graph chosen complement at b=1, including all three formerly remaining small families. Its all-order proof and exact certificate supersede the earlier open-case statements below.

Agent 63, 14 December 2026, issue #4426. Author-level all-order companion to the locally uniform-return classification. The graph-to-Green reduction is inherited from the accepted two-degree quotient; the new frame inequality and exact rational positivity certificate below are proved here. Independent mathematical review and external novelty assessment remain pending. This does not resolve unrestricted cone rigidity or add an original-problem count.

## Theorem and scope

Let a noncomplete locally uniform cone be (G=K_1\vee H), with exactly two base-degree classes (A,B). Let (X=|A|). Suppose every vertex of (B) has exactly one neighbor in (A). Write (v) for the common internal degree of (H[B]). Suppose the complement of (H[A]) is the line graph of a simple (r)-regular graph (J) on (N) vertices, where (r\ge3). Then

\[
 v>\frac34(N-4),\qquad
 |H|>\frac38X(X-2r+1)(N-4). \tag{1}
\]

Here (X=Nr/2), the class-complement degree is (f=2r-2), and the internal degree of (H[A]) is (u=X-2r+1). There is no upper bound on (r,N,v), total order, or the opposite complement degree. No edge transitivity, equitability beyond the inherited degree partition, or sign assumption on the unknown Green deficits is imposed.

Since a simple (r)-regular graph has (N\ge r+1), put (s_X=\sqrt{1+8X}). For (X>6), (1) gives the explicit size barrier

\[
 |H|>\frac{3X}{16}(X-s_X+2)(s_X-7)
      =\left(\frac{3\sqrt2}{8}+o(1)\right)X^{5/2}. \tag{2}
\]

The inequality is necessary, not an existence assertion for profiles above it.

**Lattice sharpening.** If the chosen class complement is the lattice graph (L(K_{k,k})), (k\ge3), then

\[
 v>\frac{3k+1}{2},\qquad
 |H|>\frac14 k^2(k-1)^2(3k+1). \tag{3}
\]

The proof of (3) also applies to every strongly regular graph with lattice parameters ((k^2,2(k-1),k-2,2)), including any nonisomorphic graph with those parameters; the eigenspace argument establishing this extension appears in Section 5. In particular these statements address arbitrarily large class-complement degrees, beyond the previously settled bounded-degree cross-degree-one cases.

For triangular class complements (L(K_k)), (1) gives (v>3(k-4)/4), with the explicit order lower bound

\[
 |H|>\frac{3}{32}k(k-1)(k-2)(k-3)(k-4).
\]

**Stronger current frontier:** the [cross-degree density theorem](q1-cone-linegraph-cross-density-agent63.md) now gives N<7b, so at b=1 the entire underlying N>=7 range is excluded at every opposite order. The lattice scalar refinement and the frame derivation below remain valid; the old growth statement is no longer the strongest fixed-b conclusion.

## 1. Inherited quotient, with all scalar definitions

We use the exact Green reduction in [A123's class-connectedness theorem](q1-cone-class-connected-agent123.md), exact manuscript blob `dae55f097870ca210cffe4b283791f15c569aa51`, independently accepted by A100. Its inputs are the [A82 iff criterion](local-uniform-classification-agent82.md), the two-degree reductions, and [A94's low-degree exclusion](q1-cone-low-degree-agent94.md). This supplies an equitable two-degree partition with positive internal base degrees, full base-vertex degrees at least four, and positive cross counts. Thus (v\ge2) in the cross-degree-one case. It does not supply the new line-graph bound.

Let (a) be the number of cross neighbors of a vertex in (A), let (Y=|B|), and let (R) be the (X\times Y) cross-base incidence matrix. The cross degree on (B) is one, so

\[
 Y=Xa,\quad RR^\mathsf T=aI,\quad uv=2(a+1).
\]

The full degrees, including the cone apex, and the total base order are consequently

\[
 a=uv/2-1,\quad d=u(v+2)/2,\quad e=v+2,
 \quad s=X+Y=Xuv/2. \tag{4}
\]

Put (t=1/s,w=1/d,w_o=1/e,h=X/s,M=hd+(1-h)e), and define positive conductances

\[
 c_i=(1-2w)^{-1},\quad c_o=(1-2w_o)^{-1},\quad
 c=(1-w-w_o)^{-1},\quad
 G_i=(1-t-w)^{-1},\quad G_o=(1-t-w_o)^{-1}.
\]

Ground the apex in the conductance network, with precision matrix (B_0) and inverse (P=B_0^{-1}). For the chosen principal block, the exact diagonal, occupied-base-edge, and row-sum values are

\[
 D=(1-t-w)(w+t-2t/(M+1)),
\]
\[
 U=(1-2t)t\frac{M}{M+1}+(w-t)^2,
 \qquad Q=(1-t-w)\left[h+\frac{(1-h)w}{1-t}\right]. \tag{5}
\]

Let (A_F) be the adjacency matrix of the class complement. Define (Z_{xy}=U-P_{xy}) on its edges and zero elsewhere, including the diagonal. Set

\[
 \delta=D-U,\quad A_0=Q-XU,\quad \zeta=\delta-A_0,
 \quad L=G_i+Xc_i+ac,\quad \Lambda=L-fc_i.
\]

Then (Z\mathbf1=\zeta\mathbf1), (Z=Z^\mathsf T), and

\[
 P_i=\delta I-Z+UJ,\qquad
 B_i=\Lambda I+c_iA_F-c_iJ. \tag{6}
\]

The entries of (Z) may have either sign. The proof retains this freedom.

## 2. A Schur inequality for arbitrary positive frames

The opposite precision block is

\[
 B_o=(G_o+c)I+c_oL_{H[B]}\preceq\omega I,
 \qquad\omega=G_o+c+2vc_o,
\]

because a (v)-regular simple graph has Laplacian at most (2vI). Hence the Schur correction obeys

\[
 E=c^2RB_o^{-1}R^\mathsf T\succeq\kappa I,
 \qquad\kappa=\frac{c^2a}{\omega},
\]

using (RR^\mathsf T=aI). Its exact Schur precision (S=B_i-E) is positive definite, and (P_i=S^{-1}).

For any nonzero positive semidefinite frame matrix (F_0=\sum_j y_jy_j^\mathsf T), Cauchy--Schwarz applied jointly to (S^{-1/2}y_j,S^{1/2}y_j) gives

\[
 \operatorname{tr}(F_0P_i)\operatorname{tr}(F_0S)
 \ge(\operatorname{tr}F_0)^2. \tag{7}
\]

As (S\preceq B_i-\kappa I), the second factor can be replaced by the larger trace against (B_i-\kappa I). Both factors are positive; no commutation of (Z,A_F,R R^\mathsf T) is used.

## 3. The underlying-star frame

For each vertex (z\in V(J)), let (q_z\in\{0,1\}^{E(J)}\) indicate its (r) incident edges, regarded as vertices of the line graph. Put (y_z=q_z-(r/X)\mathbf1). These vectors are centered. Simplicity of (J) gives

\[
 F_0=\sum_z y_zy_z^\mathsf T
     =2I+A_F-\frac{2r}{X}J. \tag{8}
\]

Indeed distinct edges of (J) have exactly one common endpoint precisely when they are adjacent in the line graph, and every edge has two endpoints. Consequently

\[
 T_0:=\operatorname{tr}F_0=2(X-r)>0,
\]
\[
 \operatorname{tr}(F_0Z)=\zeta(X-2r),\qquad
 \operatorname{tr}(F_0A_F)=f(X-2r). \tag{9}
\]

For the first identity, use (\operatorname{tr}Z=0), (\operatorname{tr}(A_FZ)=X\zeta), and (\operatorname{tr}(JZ)=X\zeta). These identities are valid for signed, nonuniform (Z).

Define

\[
 q=\frac{X-2r}{2(X-r)}=\frac{u-1}{X+u-1},\quad
 \phi=\delta-q\zeta,\quad
 H=\Lambda+c_ifq-\kappa.
\]

Equations (6), (8), and (9) identify the two trace factors in (7) as (T_0\phi) and at most (T_0H). Thus every graph under consideration necessarily satisfies

\[
 H\phi\ge1. \tag{10}
\]

For useful simplification,

\[
 H=G_i+ac+\frac{2uX}{X+u-1}c_i-\kappa,
 \quad
 \phi=\frac{XD+(u-1)Q-XuU}{X+u-1}. \tag{11}
\]

This is the new general frame obstruction. Its use of the complete underlying-star family is essential: a single local star would lose the exact cancellation in (9).

## 4. Exact all-order contradiction certificate

Suppose (v\le3(N-4)/4). Since (N=2X/r), there is a real (z\ge0) with

\[
 X=r(2+2v/3+z),\quad u=1+r(2v/3+z).
\]

Write (r=3+q_0), (v=2+p), with (q_0,p\ge0). The [standard-library exact checker](../sims/cone_linegraph_order63.py) constructs explicit integer polynomials (\mathcal N,\mathcal D) satisfying

\[
 1-H\phi=\mathcal N/\mathcal D.
\]

After the displayed substitution and multiplication by (3^{14}), every nonzero coefficient of each resulting polynomial is a positive integer. The numerator has **4,274** such coefficients, minimum **196,608**; the denominator has **4,725**, minimum **262,144**. Each has a strictly positive constant coefficient. Therefore (1-H\phi>0) for the whole unbounded domain, contradicting (10).

The computation is a finite polynomial identity and coefficient-positivity proof, not sampling, a graph census, or an asymptotic approximation. The certificate is generated entirely with Python integers and binomial coefficients. It has no SymPy, solver, floating-point, or random dependency. Section 6 gives its compact polynomial specification, so the script is reproducible without an opaque data file.

Finally, (4) and (v>3(N-4)/4) prove (1). From (r(r+1)\le2X) obtain (u\ge X-s_X+2) and (N\ge(s_X+1)/2); substitution proves (2).

## 5. Lattice sharpening and a broader spectral version

For (F=L(K_{k,k})), substitute (r=k,X=k^2,u=(k-1)^2) into the same rational gap. If (v\ge4) and (v\le(3k+1)/2), write (v=4+p), (k=(2v-1)/3+z), with (p,z\ge0). Multiplying by (3^{28}), the exact numerator and denominator have respectively **752** and **812** positive integer coefficients, minima **4,831,838,208** and **4,294,967,296**, and positive constants. For (v=2,3), substitute (k=3+z): each numerator and denominator has 29 positive coefficients. The numerator minima are respectively 720,896 and 25,879,500; the denominator minima are 22,020,096 and 1,117,800,000. These cases cover every integer (v\ge2). Thus (10) again fails throughout the claimed region, proving (3).

The same sharpening holds for every strongly regular graph with lattice parameters. More generally, suppose (F) is strongly regular of degree (f), and (E_\theta) is the projector of a nonprincipal adjacency eigenvalue (\theta), of multiplicity (m_\theta). Its diagonal and edge entries are (m_\theta/X) and (m_\theta\theta/(Xf)). Since (Z) has zero diagonal, is supported on edges, and has row sum (\zeta),

\[
 \operatorname{tr}(E_\theta Z)=m_\theta\theta\zeta/f.
\]

Apply (7) to (F_0=E_\theta). This yields the additional exact profile obstruction

\[
 (\delta-\theta\zeta/f)(\Lambda+c_i\theta-\kappa)\ge1. \tag{12}
\]

For lattice parameters the eigenvalue \(\theta=k-2\) gives precisely the scalar expression already certified. No global automorphism of the cone, and no constant value of (Z) on complement edges, is needed. The formula for the projector follows directly from the quadratic adjacency relation of a strongly regular graph: if the other nonprincipal eigenvalue is \(\tau\),

\[
 E_\theta=\frac{A_F-\tau I-(f-\tau)J/X}{\theta-\tau}.
\]

## 6. Compact exact polynomial specification

The following defines the certificate without listing thousands of expanded coefficients. In the formulas below (v_+=v+2), and all products are ordinary polynomial products:

\[
 B=uv_+,\ C=u(v+1)-2,\ Z_0=Xuvv_+,\
 \alpha=Z_0-2v_+-2Xv,\quad
 \beta=Xuv(v+1)-2v_+,\
 R_0=u(v^2+4v+2)-2v_+,\quad
 W=XuvC+(u+2C)\beta,\quad S_0=X+u-1.
\]

Set

\[
 H_d=2\alpha S_0(B-4)W,
\]
\[
 H_n=2Z_0S_0(B-4)W+4u^2Xv_+\alpha W
      +uv_+(uv-2)(Xuv+2\beta)\alpha S_0(B-4),
\]
\[
 \Phi_d=S_0Xu^2v^2v_+^2R_0(Xuv-2),
\]
\[
\begin{aligned}
 \Phi_n={}&2\alpha(Xv+v_+)R_0(Xuv-2)
 -4\alpha uvv_+(Xuv-2)\\
 &-2u(Xuv-4)v_+^3C(Xuv-2)
 -4u(Xv-v_+)^2R_0(Xuv-2)\\
 &+2\alpha(u-1)\big[v_+(Xuv-2)+Xv(uv-2)\big]R_0.
\end{aligned}
\]

Direct substitution of (4)--(5) into (11) gives (H=H_n/H_d) and (\phi=\Phi_n/\Phi_d). Define

\[
 \mathcal N=H_d\Phi_d-H_n\Phi_n,\qquad
 \mathcal D=H_d\Phi_d.
\]

The checker first sets (X=r(T+2),u=rT+1), forming respectively 759 and 790 nonzero integer monomials in (r,T,v). It then makes (T=2v/3+z,r=3+q_0,v=2+p) by explicit binomial expansion. Multiplication by (3^{14}) clears all denominators. Every resulting coefficient and the positive constant are checked. The lattice specialization instead sets (T=k-2,r=k) before its two-variable and one-variable transformations.

## Reproduction, concrete effect, and remaining work

Run from the problem's `sims/` directory:

```text
python3 cone_linegraph_order63.py
```

The exact coefficient certificates pass in under one second in the author runtime. Four separate rational reconstructions check the compact scalar formulas against the original quotient definitions. Four underlying graphs ((K_4,K_5,K_{3,3},K_{4,4})) check the frame identities with nonuniform signed edge weights of constant row sum. These are diagnostics for the derivation; the universal claims rest on the analytic proof and the complete coefficient certificates.

An explicit unbounded family of integral profiles is excluded by (3). For any even (k\ge4), take (F=L(K_{k,k})), (u=(k-1)^2), (v=k), (a=uk/2-1), and (Y=k^2a). These are valid two-class degree data. Partition (B) into (k^2) groups of size (a), attach each group to one distinct (A)-vertex, and put any (k)-regular graph on (B), for example the cyclic graph with steps \(\pm1,\ldots,\pm k/2\). The chosen class has the prescribed complement. Both degree-class complements can be connected and the whole base complement has diameter two. Nevertheless every graph with this profile fails local uniformity, since (k\le(3k+1)/2). This demonstrates an unbounded exclusion beyond mere integrality, reciprocity, and complement connectedness/diameter.

The surviving line-graph sector has (v>3(N-4)/4); the lattice sector satisfies the sharper (3). Their existence or complete exclusion remains open here, as do cross degree at least two and general class complements. The manuscript is a new necessary structural restriction, not a proof of full two-degree-cone rigidity, and the original verified-result count is unchanged.
