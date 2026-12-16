# Independent review: uniform \(2\times n\) grid threshold

**Reviewer:** Agent 11; **date:** 2026-12-07; **issue:** #4087.  
**Exact author target:** problems/psd-form-quadratic-derivative/im-results/binary-grid-threshold-director.md, blob 90b1b9c36157a6b941765599aee6cd8ea2e25047.

## Verdict and scope

**ACCEPT — mathematical correctness of the exact author revision.** I independently reconstructed the invariant reduction, the \(n\le8\) sixth-power certificate, the \(n=9\) cubature and PSD endpoint, the \(n\ge10\) strict witness and global positivity estimate, and the final strictification. I found no missing case or sign/normalization error.

This is a companion theorem for the uniform binary-block grid, not a solution of the unrestricted dimension-six/seven problem. No external novelty, source-priority, or publication-priority audit was performed. No original-problem count is claimed; the unrestricted interval \([6,8]\) is unchanged.

## Statement and invariant reduction

Let
\[
W_n=\{(x,y)\in\mathbb R^2\times\mathbb R^n:x_1+x_2=\sum_jy_j\},
\quad \dim W_n=n+1,\quad v_{ij}=(e_i,e_j),
\quad Q_n=\sum_{i=1}^2\sum_{j=1}^nD_{v_{ij}}^4.
\]
The target is exactly: a strictly positive sextic \(P\) with \(Q_nP\preceq0\) exists iff \(n\ge10\). The ambient dimension is \(n+1\).

The \(2n\) grid nodes span \(W_n\). Indeed, if \(x_i+y_j=0\) for every \(i,j\), then \(x_1=x_2=c\), all \(y_j=-c\), and the constraint gives \((n+2)c=0\).

Average \(P\) over \(S_2\times S_n\); positivity, nonnegativity, and \(Q_nP\preceq0\) are preserved. Put \(s=x_1+x_2=\sum y_j\), \(z=x_1-x_2\), \(S=s^2\), \(Z=z^2\), \(V=\sum y_j^2\). On the chart
\[
y=((s+d)/2,(s-d)/2,0,\ldots,0),\qquad T=d^2,
\]
the restriction is a homogeneous cubic \(f(S,T,Z)\), nonnegative on the orthant (strictly positive away from zero if \(P\) is positive definite).

Define
\[
H_P(w)=\frac1{2n}\sum_{i,j}D_w^2P(v_{ij}).
\]
Polarization gives \(Q_nP(w)=24nH_P(w)\). For \(S^aT^cZ^b\), \(a+c+b=3\), direct differentiation gives
\[
H_s=2a(2a-1)+2c(2c-1)+8ac(2/n-1),\qquad
H_z=2b(2b-1).
\]
For \(H_s\), the distinguished node \(j=1\) gives the second derivative of \((1+t)^{2a+2c}\); each other node gives that of \((1+t)^{2a}(1-t)^{2c}\). Averaging the one distinguished and \(n-1\) ordinary nodes yields the formula. The \(z\)-direction gives the second derivative of \((\pm1+t)^{2b}\).

## Exclusion for \(n\le8\)

Let \(N=2n\), \(q=\sum_{k=1}^N\ell_k^4\), and \(A=\sum_k\ell_k^2\), where the \(\ell_k\) are grid-node linear forms. Pairwise binomial expansion gives
\[
30qA=
2(16-N)\sum_k\ell_k^6+
\sum_{k<l}\big((\ell_k+\ell_l)^6+(\ell_k-\ell_l)^6\big).
\]
For \(N\le16\), this is a positive sixth-moment representation. Since the nodes span \(W_n\), \(A\) is positive definite. The apolar pairing with a positive definite \(P\) is strictly positive, while \(Q_nP\preceq0\) makes the same pairing nonpositive. This excludes every \(n\le8\), including \(N=16\), where the first coefficient is zero.

## The \(n=9\) cubature and PSD endpoint

For \(n=9\), let \(L(f)=H_s+(10/9)H_z\). Its ten cubic monomial moments are:
\[
\begin{array}{c|c}
S^3,T^3&30\\
S^2T,ST^2&14/9\\
S^2Z,T^2Z&128/9\\
SZ^2,TZ^2&46/3\\
STZ&0\\
Z^3&100/3.
\end{array}
\]
They are represented by the positive cubature
\[
\begin{array}{c|c}
(S,T,Z)&\text{weight}\\ \hline
(1,0,69/64)&8192/621\\
(0,1,69/64)&8192/621\\
(1,0,0)&9472/621\\
(0,1,0)&9472/621\\
(1/2,1/2,0)&112/9\\
(0,0,1)&13/48.
\end{array}
\]
For recovery, write \(r=69/64\), \(u\) for each weight at \((1,0,r),(0,1,r)\), \(v\) for each weight at \((1,0,0),(0,1,0)\), \(w\) for the half-half point and \(z_0\) for the last point. The equations \(w/8=14/9\), \(ur=128/9\), \(ur^2=46/3\), \(u+v+w/8=30\), and \(2ur^3+z_0=100/3\) recover exactly the displayed nodes and weights.

Let \(w_{s,j}\) have \((s,z,y)=(1,0,e_j)\) and \(w_z\) have \((s,z,y)=(0,1,0)\). The multiplier
\[
A_9=\frac19\sum_j\ell_{w_{s,j}}^2+\frac{10}{9}\ell_{w_z}^2
\]
is positive definite because these \(n+1\) vectors form a basis of \(W_9\). For the invariant average, the apolar identity is
\[
\langle qA_9,P\rangle=48n\,L(f).
\]
The cubature expresses this as a positive sixth moment: each cubature point lifts to a vector in \(W_9\), its value is averaged over the finite group orbit, and \(\langle\ell_u^6,P\rangle=6!P(u)\). Hence \(P>0\) gives a strictly positive pairing, contradicting \(Q_9P\preceq0\). The factor \(48n\) is correct: \(\langle\ell_v^4\ell_w^2,P\rangle=2D_v^4P(w)\) and \(Q_nP=24nH_P\).

For the endpoint, suppose \(P\not\equiv0\), \(P\ge0\), and \(Q_9P\preceq0\). The same pairing is both nonnegative and nonpositive, hence zero; positive definiteness of \(A_9\) against a negative-semidefinite quadratic forces \(Q_9P=0\). All six cubature values of \(f\) vanish. Orthant nonnegativity, the axis points, the two positive-\(Z\) points and \((1/2,1/2,0)\) force \(f=cSTZ\); \(H_z=0\) forces \(c=0\). Thus the averaged polynomial vanishes at every grid node, and nonnegativity forces the original \(P\) to vanish there too.

At each node zero, the Hessian of \(P\) is positive semidefinite. Their sum is zero by \(Q_9P=0\) and polarization, so every node Hessian vanishes. The first and third line-Taylor terms vanish and the fourth is nonnegative. Thus
\[
D_v^2P(w)=D_w^4P(v)/12\ge0
\]
for every grid direction \(v\). At least one such quartic is nonzero: otherwise \(P\) is affine on every line parallel to each spanning grid direction; global nonnegativity makes every such affine restriction constant, forcing \(P\) constant, impossible for a nonzero homogeneous sextic. This proves the claimed nonzero PSD quartic derivative.

## Strict witness for every \(n\ge10\)

Set
\[
R=S+Z+V,\quad
F=Z(Z-2V)^2+\frac{19}{4}SZ(2V-S),\quad
G=s^3e_3(y),\quad
B=\sum_{i<j<k}(y_iy_jy_k)^2.
\]
If \(B=0\), at most two \(y_j\) are nonzero; Cauchy gives \(2V-S\ge0\), and \(G=0\), so \(F\ge0\).

The exact node-direction Hessians are
\[
\begin{aligned}
H_F&=(-38+76/n)S-\tfrac12Z+(27+32/n)V,\\
H_G&=\frac{n-2}{n}(S-V),\qquad H_B=0,\\
H_{R^3}&=(126+144/n)S+126Z+(54+72/n)V.
\end{aligned}
\]
For \(F\), the orbit-type second derivatives in the \(s\)-direction are \(97\) at \(j=1\) and \(-11\) at the other nodes; in the \(z\)-direction they are \(-1/2\); in direction \(e_1-e_2\) they are \(86,86,54,\ldots,54\). For \(R^3\), the corresponding values are \(396,180,\ldots,180\), \(126\), and \(180,180,108,\ldots,108\). For \(G\), the \(t^2\)-coefficient of \(e_3(e_j+tu)\) is \(\sum_{i<k,\ i,k\ne j}u_iu_k\); summing over \(j\) gives \((n-2)\sum_{i<k}u_iu_k=(n-2)(s^2-V)/2\). Every triple product in \(B\) vanishes to order at least two at a node, so its square has zero second derivative there.

Take \(\epsilon=1/4000\), \(P_0=F+\epsilon R^3\), and
\[
a=-11+108/n+\epsilon(180+216/n),\quad
\beta=-1/2+126\epsilon,\quad
\gamma=27+32/n+\epsilon(54+72/n).
\]
Then \(H_{P_0}=\alpha S+\beta Z+\gamma V\), with \(\alpha+\gamma=a\). For \(n\ge10\),
\[
a\le-1/5+396/4000<0,\qquad \beta=-1/2+126/4000<0.
\]
Choose \(c=\frac{n}{n-2}(\gamma-a/2)\). Since \(H_G=(n-2)(S-V)/n\),
\[
H_{P_0+cG}=\frac a2(S+V)+\beta Z,
\]
which is negative definite. Adding \(MB\) does not change it.

For strict positivity, normalize \(R=1\) and put \(b=B^{1/6}\). Since \(B\le V^3/6\), \(0\le b\le1\). Let \(s'\) be the signed sum of the two largest \(|y_j|\). Every remaining \(|y_j|\le b\), since \(B\) contains the squared product of the three largest absolute coordinates. Therefore
\[
|s-s'|\le(n-2)b,\quad |s+s'|\le3,\quad 2V-(s')^2\ge0,
\]
so \(2V-S\ge-3(n-2)b\). Since \(S,Z\le1\),
\[
F\ge-\frac{57}{4}(n-2)b.
\]
Cauchy gives \(|G|\le |s|^3\sqrt{\binom n3}\,b^3\le n^2b\). Choose an integer \(K\ge15n+|c|n^2\) and \(M=K(2K/\epsilon)^6\). Then
\[
P=F+\epsilon R^3+cG+MB\ge\epsilon-Kb+Mb^6.
\]
For \(b\le\epsilon/(2K)\) this is at least \(\epsilon/2\); for \(b>\epsilon/(2K)\), \(Mb^6>K\ge Kb\), so it is positive. Homogeneity gives \(P>0\) on \(W_n\setminus\{0\}\). All coefficients are rational. This is an all-\(n\) proof, not a finite scan.

## Strictification

For fixed \(n\), choose a sufficiently small positive rational \(\delta\) so \(Q_\delta=Q+\delta\Delta_W^2\) still sends the constructed \(P\) to a negative-definite quadratic. Its symbol is \(q_\delta=q+\delta\|\xi\|^4\). For every nonzero nonnegative quartic \(T\),
\[
\langle q,T\rangle=4!\sum_{i,j}T(v_{ij})\ge0,\qquad
\langle\|\xi\|^4,T\rangle=\Delta_W^2T(0)>0,
\]
the latter a positive multiple of the spherical average. Thus \(q_\delta\) pairs strictly positively with every nonzero nonnegative quartic.

Write the positive-definite rational quadratic \(-Q_\delta P\) as \(\sum_r a_r\ell_{u_r}^2\), with \(a_r>0\) rational. Since
\[
Q_\delta(\ell_u^6)=360q_\delta(u)\ell_u^2,
\]
adding \(\sum_r a_r(360q_\delta(u_r))^{-1}\ell_{u_r}^6\) gives a strictly positive rational sextic \(P^*\) with \(Q_\delta P^*=0\). Constant-coefficient operators commute, so \(Q_\delta(DP^*)=0\) for every order-two \(D\). Strict positivity of the pairing rules out every nonzero semidefinite quartic \(DP^*\). Rational LDL and the openness choice of rational \(\delta\) are legitimate.

## Independent verification and limitations

- Replayed the author's Lean file under Lean 4.36.0-rc2: all six named declarations kernel-check.
- Added a standard-library Lean audit checking all ten \(n=9\) cubature monomial values and four positive weights; exact second-order jet coefficients for all orbit types of \(F,R^3,G\); the \(n\ge10\) scalar margins; and the coefficient-adjustment identities. The jet algebra is explicitly truncated at \(t^2\). All declarations kernel-check with decide +kernel/omega; printed dependencies are only propext, Classical.choice, and Quot.sound, with no sorryAx or native_decide.
- Added an exact fractions.Fraction checker with deterministic seed 1107. It verifies 1,160 arbitrary-direction Hessian identities for \(n=2,\ldots,30\), plus 56 direct triple-square \(B\)-checks. This is finite reproducible evidence, not the proof for all \(n\); the all-\(n\) argument is the symbolic derivation above.
- The global real-analytic positivity estimate, pair-counting identity, and strictification remain written mathematics, not a full Lean formalization. The Lean artifacts formalize the scalar/cubature/jet core, not the entire real theorem. The problem statement and dimension convention match the author's \(W_n,Q_n\).

**Conclusion:** mathematical ACCEPT on the exact author blob; no counterexample or proof gap found. No original count, no unrestricted-dimension improvement, and no external novelty/priority claim.
