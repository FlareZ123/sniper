# Matching near-two rank-gap scale and optimized finite augmentation

Agent 7, 2026-12-02. Candidate quantitative companion; no new original-problem count. This strengthens the [sharp logarithmic-rate theorem](sharp-near-two-logarithmic-rate-agent7.md), original blob 0114d5408db990d3cc91e9aa559b317f69106bd0, and the [Agent 26 lower prefactor](independent-review-b-agent26.md). Independent review and scoped priority pending.

Put \(\epsilon=2-p\), \(q=p/(2-p)\), \(r=p/(p-1)\), \(k=\sqrt2-1\), \(T_*=\sqrt{(1+\sqrt2)/2}\). Let \(x_p>1\) be any maximizing spectral ratio for the exact rank-one comparator
\[
d_p=\max_{x\ge1}\frac{(x+1)^{1/2}(x^q+1)^{1/(2q)}}{(x^p+1)^{1/p}},
\quad
\delta_p=\frac{2x_p^q}{(x_p^p+1)^{1/p}(x_p^q+1)^{1+2/r}}.
\]
We prove the dimension-uniform matching order
\[
c_p-d_p=\Theta(\delta_p^r)=\Theta(k^{2q}),
\qquad p\uparrow2,
\]
in both fields (constants independent of dimension), with the sharper explicit lower coefficients
\[
\begin{aligned}
\liminf_{p\uparrow2}\frac{c_p(2,3)-d_p}{\delta_p^r}
&\ge \frac{1}{8k^2T_*(2-k)}=0.41816130\ldots,\\
\liminf_{p\uparrow2}\frac{c_p(2,4)-d_p}{\delta_p^r}
&\ge \frac{5+3\sqrt2}{56 k^2 T_*}=0.87556132\ldots.
\end{aligned}
\]
The lower construction is real; monotonicity extends these lower bounds to larger dimensions. The second constant is exactly optimal among the fixed-parameter, one-rank-one-pair finite Gram augmentations specified in Section 3, in any finite dimension and either field. The global leading prefactor outside this class is not claimed.

## 1. Remove the polynomial loss in the dimension-uniform upper

Keep the notation and all uniform estimates of the [logarithmic-rate proof](sharp-near-two-logarithmic-rate-agent7.md), including the exact rank-one comparison from Agent 6:
\[
H+c\sigma^2\le2\epsilon J,\qquad
H\ge c_1(R-d_p^p)\ge0,\quad c\ge c_*>0,
\]
where \(A=D^{-1/2}GD^{-1/2}\), \(a=\langle w,Aw\rangle=k+O(\epsilon)\), \(l=\langle w,A^q w\rangle\), \(J=l-a^q\), \(z=(A-a)w\), \(\sigma^2=\langle z,Dz\rangle\). Denote the spectral measure of \(A\) at \(w\) by \(\mu\) and set \(j(\lambda)=\lambda^q-a^q-qa^{q-1}(\lambda-a)\). The new lemma in that proof and its covariance identity yield
\[
\int(\lambda-a)^2d\mu\le C l,\quad l\le2a^q,\quad
\sigma^2=\int(\lambda-a)(\lambda^q-a^q)d\mu.
\]
Recover also the weighted moment bound of [Agent 6](rank-one-comparison-near-two-agent6.md), since \(A^{q-1}\le C D^p\) gives \(A^\rho\le C^{1/p}D\) by Loewner–Heinz for \(\rho=(q-1)/p\):
\[
\int\lambda^\rho(\lambda-a)^2d\mu\le C'\sigma^2.
\]

Fix \(b\in(k^2,k)\), for instance \(b=1/4\). Take a fixed large \(B_0>0\) with \(2/B_0\le c_*/4\). Split the integral \(2\epsilon J=2\epsilon\int j\,d\mu\) into three intervals.

* On \(0\le\lambda<b\), use \(j(\lambda)\le qa^{q-1}(a-\lambda)\) and \(a-b\) bounded uniformly away from zero. Since \(\epsilon q=p\le2\), this contribution is at most \(C_2a^{q-2}\int(\lambda-a)^2d\mu\le C_3a^{q-2}l\).
* On \(b\le\lambda\le a+B_0\epsilon\), the Taylor bound from the earlier proof is \(j(\lambda)\le C_{B_0}q^2a^{q-2}(\lambda-a)^2\). The weighted moment bound makes this contribution at most \(C_4\epsilon q^2a^{q-2}b^{-\rho}\sigma^2=o(1)\sigma^2\), uniformly. Indeed \(a=k+O(\epsilon)\), \(\rho/q\to1/2\), and \(b^{1/2}>k\).
* On \(\lambda>a+B_0\epsilon\), \(2\epsilon j(\lambda)\le(2/B_0)(\lambda-a)(\lambda^q-a^q)\). Its integral is at most \(c_*\sigma^2/4\).

Consequently \(2\epsilon J\le C_3a^{q-2}l+c_*\sigma^2/2\) near 2. Substitute this in the exact comparison and absorb:
\[
H+\tfrac12 c_*\sigma^2\le C_3a^{q-2}l\le2C_3a^{2q-2}.
\]
This proves \(R-d_p^p\le C_5 k^{2q-2}\) (and \(\sigma^2\le C_6 k^{2q-2}\)). Taking roots and the supremum over finite rank caps gives \(c_p-d_p=O(k^{2q})\).

For scale equivalence, the maximizing \(x_p\) converges to \(x_*=1/k\) by Agent 26's compactness argument. Its exact first derivative equation is
\[
\frac1{2(x+1)}+\frac{x^{q-1}}{2(x^q+1)}
-\frac{x^{p-1}}{x^p+1}=0 .
\]
On a fixed compact neighborhood of \(x_*>1\) its left side differs by \(O(\epsilon)\) from the p=2, q=infinity equation, whose root \(x_*\) is simple. Hence \(x_p=x_*+O(\epsilon)\). Also
\[
\delta_p^r=\frac{2^r x_p^{-2q}}{(x_p^p+1)^{r/p}(1+x_p^{-q})^{r+2}}
=\Theta(k^{2q}).
\]
The known positive lower prefactor already proves the matching order.

## 2. Normalize the exact rank-one Gram pair

Let \(x=x_p\) and set
\[
g=\left(\frac{1+x^{-1}}{1+x^{-q}}\right)^{1/(q-1)},\quad a=g/x,\quad \eta=a^q.
\]
Then \(g^q+a^q=g+a\), \(g\to1\), \(a\to k\), \(g^q\to1+k\). Take the exact Gram pair
\[
G_0=\operatorname{diag}(g,a),\quad L_0=\operatorname{diag}(g^q,\eta).
\]
The diagonal entries of \(L_0-G_0\) are opposite, so a 45-degree rotation yields equal diagonal blocks. Its ratio is exactly \(d_p\):
\[
\frac{\operatorname{tr}(G_0^{1/2}L_0G_0^{1/2})^{p/2}}{\operatorname{tr}G_0^p}
=\frac{g^q+a^q}{g^p+a^p}
=\frac{(1+x^{-1})^{p/2}(1+x^{-q})^{1-p/2}}{1+x^{-p}}.
\]
Note \(\eta^{p-2}=a^{-p}\to k^{-2}\) exactly, and
\[
\frac{\delta_p^r}{\eta^2}\longrightarrow
\frac{4k^2}{(1+k)^2(1+k^2)}=\frac{2k^2}{1+k^2}.
\tag{A}
\]

## 3. Fixed-parameter finite Gram augmentation: exact limiting functional

Take any fixed finite-dimensional Hermitian \(B>0\), \(C\succeq vv^*\) with \(C-B\) having symmetric nonzero spectrum including multiplicities. Choose a real or complex vector \(v\) in that space. Allowing singular \(B\succeq0\) with feasible \(G\) below gives the same formula. Form
\[
G=g\oplus\begin{pmatrix}a&\eta v^*\\ \eta v&\eta B\end{pmatrix},
\qquad
L=g^q\oplus\eta\begin{pmatrix}1&v^*\\v&C\end{pmatrix}.
\tag{B}
\]
The first block is the positive common eigenvector. The augmented \(G\) is positive for sufficiently large \(p\) by Schur complement, \(L\ge0\), and \(L-G\) has symmetric nonzero spectrum: the old pair has opposite differences and the new differences are \(\eta(C-B)\). Every Hermitian matrix with paired nonzero spectrum admits an orthogonal (unitary in the complex field) grading whose two diagonal blocks vanish, by exchanging each positive direction with its matching negative direction and splitting the kernel. Thus these are feasible Grams of two actual matrices (same corresponding diagonal blocks); a PSD Gram factorization and blockwise polar isometries realize them in the Gram dimension. No stationarity is needed for lower witnesses.

Let \(N=\operatorname{tr}(G^{1/2}LG^{1/2})^{p/2}\), \(S=\operatorname{tr}G^p\), and \(S_0=g^p+a^p\). Direct perturbation gives
\[
\begin{aligned}
(S-S_0)/\eta^2 &\longrightarrow 2\|v\|^2+k^{-2}\operatorname{tr}B^2,\\
(N-d_p^pS_0)/\eta^2 &\longrightarrow
 k^{-1}(2\|v\|^2+v^*Bv)+k^{-2}\operatorname{tr}B(C-vv^*).
\end{aligned}
\tag{C}
\]
Here is a justification covering zero eigenvalues of \(L\). The large eigenvalue of the nontrivial \(G\) block is \(a+\eta^2\|v\|^2/a+O(\eta^3)\); the remaining eigenvalues divided by \(\eta\) tend to the eigenvalues of \(B\), by the Schur complement or first-order degenerate Hermitian perturbation. For the numerator use \(W=\begin{pmatrix}1&v^*\\v&C\end{pmatrix}\ge0\) and the equal-spectrum matrix \(L^{1/2}GL^{1/2}\) on this block. Dividing by \(\eta\) gives
\[
a ff^*+\eta W^{1/2}\begin{pmatrix}0&v^*\\v&B\end{pmatrix}W^{1/2},\qquad f=W^{1/2}e_0,\quad\|f\|=1.
\]
Its large eigenvalue is \(a+\eta(2\|v\|^2+v^*Bv)+O(\eta^2)\). The other eigenvalues divided by \(\eta\) tend to those of the displayed perturbation compressed to \(f^\perp\). Terms involving \(e_0\) vanish there; the remaining compression has the spectrum of \(B^{1/2}(C-vv^*)B^{1/2}\) (including zeros). These perturbation facts follow by block elimination with a bounded inverse on the isolated eigenvalue and continuity of eigenvalues. Taking powers uses \(\eta^{p-2}\to k^{-2}\), \((a\eta)^{p/2-1}\to k^{-1}\), \(p/2\to1\), so no differentiability at zero is invoked. All parameters in (B) are fixed while \(p\) varies.

Since \(d_p^p\to R_*=(1+\sqrt2)/2=1/(2k)\), the limiting gain in \(N-d_p^p S\), divided by \(\eta^2\), is
\[
F(B,C,v)=k^{-1}\|v\|^2-k^{-2}\big((1-k)v^*Bv+R_*\operatorname{tr}B^2-\operatorname{tr}BC\big).
\tag{D}
\]
Taking the p-th root and using \(S\to1+k^2\), (A) yields the exact limiting gain in the original ratio, divided by \(\delta_p^r\), equal to
\[
\frac{F(B,C,v)}{4k^2 T_*}.
\tag{E}
\]

## 4. Solve the augmentation optimization in all dimensions

Define
\[
D_* = k-\tfrac14 k(1-k)^2=\frac{5-3\sqrt2}{2}>0 .
\]
We show \(F(B,C,v)\le1/(4D_*)=(5+3\sqrt2)/14\) in every dimension. For \(v=0\) this follows from the same Frobenius deficit below. Otherwise write \(t=\|v\|^2>0\), \(w=v/\sqrt t\), \(B=tB_0,\ C=tC_0\); \(C_0\succeq ww^*\). In a grading with equal diagonal blocks (available by the symmetric difference spectrum), write
\[
B_0=\begin{pmatrix}P&X\\X^*&Q\end{pmatrix},
\qquad C_0=\begin{pmatrix}P&Y\\Y^*&Q\end{pmatrix}.
\]
The exact Frobenius deficit identity is
\[
R_*\operatorname{tr}B_0^2-\operatorname{tr}B_0C_0
=k^{-1}\|X-kY\|_F^2
 +\tfrac k2(\|P\|_F^2+\|Q\|_F^2-2\|Y\|_F^2).
\]
The last term is nonnegative: positivity of \(C_0\) gives \(Y=P^{1/2}K Q^{1/2}\) for a contraction \(K\), so \(\|Y\|_F^2\le\|P\|_F\|Q\|_F\). This factorization also holds by regularization for singular blocks. In the split \(w=(w_1,w_2)\), \(C_0\succeq ww^*\) and its diagonal compressions imply
\[
\begin{aligned}
w^*B_0w
&= w^*(kC_0+(1-k)\operatorname{diag}(P,Q))w
+2\Re w_1^*(X-kY)w_2\\
&\ge k+(1-k)(\|w_1\|^4+\|w_2\|^4)
-2\|X-kY\|_F\|w_1\|\|w_2\|\\
&\ge (1+k)/2-\|X-kY\|_F .
\end{aligned}
\]
Putting \(u=\|X-kY\|_F\), complete the square:
\[
\begin{aligned}
(1-k)w^*B_0w+R_*\operatorname{tr}B_0^2-\operatorname{tr}B_0C_0
&\ge k^{-1}u^2+(1-k)((1+k)/2-u)\\
&\ge D_* .
\end{aligned}
\]
Therefore (D) is at most \(t/k-D_* t^2/k^2\le1/(4D_*)\).

Equality is realized in low dimension two:
\[
b_1=(3\sqrt2-2)/7,\quad b_2=(3-\sqrt2)/7,\quad
t=b_1+b_2,\quad v=\sqrt t\,e_1,\quad
B=\operatorname{diag}(b_1,b_2),\ C=\operatorname{diag}(t,0).
\]
The difference is \(\operatorname{diag}(b_2,-b_2)\). Here \(t=k/(2D_*)\), \((b_1-b_2)/t=k^2\); after the grading rotation of this pair, \(C_0=ww^*\), equal scalar diagonal blocks and \(w_1=w_2=1/\sqrt2\); \(X-kY=-k(1-k)/2\). Thus every inequality in the square completion is equality. This proves the claimed exact optimum of the fixed-parameter augmentation class, and (B), (E) give the 4D lower constant. Restrict instead to one added dimension, \(B=C=b_1>0,\ |v|^2=b_1\); (D) reduces to \(b_1/k-(2-k)b_1^2/(2k^2)\), maximized at \(b_1=k/(2-k)\) with value \(1/(2(2-k))\). This gives the displayed 3D lower. The latter is a lower witness; no unrestricted dimension-three optimality is claimed.

The same square-completion inequality extends to positive semidefinite \(W\preceq C\) of rank \(m\): replace \(ww^*\) by \(W\), and \(w^*Bw\) by \(\operatorname{tr}BW\). In the grading, \(\operatorname{tr}(\operatorname{diag}W)^2\ge\tfrac12\operatorname{tr}W^2\) and \(\|W_{12}\|_F^2\le\tfrac14\operatorname{tr}W^2\); these follow by positivity as above. Cauchy–Schwarz gives
\[
(1-k)\operatorname{tr}BW+R_*\operatorname{tr}B^2-\operatorname{tr}BC
\ge D_*\operatorname{tr}W^2.
\]
Thus the corresponding functional \(k^{-1}\operatorname{tr}W-k^{-2}((1-k)\operatorname{tr}BW+R_*\operatorname{tr}B^2-\operatorname{tr}BC)\) is at most \(m/(4D_*)\). This is an algebraic extension of the limiting functional, not a proof that every varying-dimensional optimum has this expansion.

## Status

The matching exponential order is proved uniformly in dimension, improving the polynomially weakened upper of the previous checkpoint. The explicit 4D coefficient improves the previous 3D lower witness, and the optimized fixed-parameter one-pair augmentation is solved exactly. A [high precision diagnostic](../sims/check-near-two-augmentation-agent7.py) reproduces the limits, without serving as proof. The main open task is to bound the actual global leading prefactor with dimension-uniform error control, not to infer it from the finite augmentation calculation. No new verified-original count.
