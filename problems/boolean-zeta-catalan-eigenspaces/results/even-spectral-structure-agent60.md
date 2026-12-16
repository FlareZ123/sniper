# Reciprocal spectral structure of the even Boolean incidence sum

## Scope

This is a structural continuation of [the even Catalan proof](even-catalan-agent60.md), not a claim that the irreducibility assertion in [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) is proved. It gives exact rational eigenvalue multiplicities and a canonical polynomial reduction that explains the two new nonlinear factors seen experimentally in successive even symmetric-power blocks. All statements below are proved for every stated dimension; the remaining irreducibility and distinctness assertions are explicitly separated at the end.

Throughout, \(n\geq2\) is even,
\[
 M=C_n+C_n^{\mathsf T},\qquad
 U=u^{\otimes n},\quad L=\ell^{\otimes n},\quad
 K=k^{\otimes n},\quad R=(uk)^{\otimes n},
\]
with the two-by-two matrices defined in the preceding note. We use its proved facts
\[
 MKM=M+2K,\qquad K^{\mathsf T}=K,\qquad K^2=I,
 \tag{1}
\]
and
\[
 \operatorname{spec}(M)\subset(-\infty,-2)\cup[-1,1]\cup[2,\infty),
 \quad 0\notin\operatorname{spec}(M),
 \quad \dim\ker(M-2I)=c:=\mathrm{Cat}_{n/2}.
 \tag{2}
\]

## 1. Reciprocal pairing

Let \(E_\lambda=\ker(M-\lambda I)\). Taking the inner product in (1), for \(v\in E_\lambda\), gives
\[
 \langle v,Kv\rangle=\alpha_\lambda\|v\|^2,
 \qquad \alpha_\lambda=\frac{\lambda}{\lambda^2-2}.
 \tag{3}
\]
The denominator does not vanish by (2). Define
\[
 T_\lambda v=Kv-\alpha_\lambda v.
\]
Equation (1) applied to \(v\) implies
\[
 M T_\lambda v=\frac2\lambda T_\lambda v,
 \qquad
 \|T_\lambda v\|^2=(1-\alpha_\lambda^2)\|v\|^2.
 \tag{4}
\]
The factor on the right vanishes exactly when \(\lambda\in\{-2,-1,1,2\}\). Consequently, for every other eigenvalue, \(T_\lambda\) injects \(E_\lambda\) into \(E_{2/\lambda}\). Applying the same argument to \(2/\lambda\) gives equal dimensions, so these eigenvalues have equal multiplicity. More explicitly,
\[
 \alpha_{2/\lambda}=-\alpha_\lambda,
 \qquad T_{2/\lambda}T_\lambda=(1-\alpha_\lambda^2)I.
\]
Thus all nonexceptional eigenvalues occur in pairs
\[
 \{\lambda,2/\lambda\},\qquad |\lambda|>2,
\]
where one member lies outside \([-2,2]\) and the other lies inside \((-1,1)\).

Since \(M\) has integer entries, any rational eigenvalue is an integer. A nonexceptional rational eigenvalue would force both \(\lambda\) and \(2/\lambda\) to be integers, leaving only \(\pm1,\pm2\), a contradiction. By (2), \(-2\) is impossible. Therefore
\[
 \operatorname{spec}(M)\cap\mathbb Q\subseteq\{-1,1,2\}.
 \tag{5}
\]

## 2. Exact multiplicities of 1 and -1

Write \(a=\dim E_1\) and \(b=\dim E_{-1}\), and let \(d\) be the number of reciprocal pairs counted with multiplicity. Equality in (3) gives
\[
 K|_{E_2}=I,\qquad K|_{E_1}=-I,\qquad K|_{E_{-1}}=I.
\]
Each paired two-dimensional space has trace zero for \(K\). Indeed, after normalizing a vector \(v\in E_\lambda\) and its image in (4), the matrix of \(K\) is
\[
 \begin{pmatrix}\alpha_\lambda&\sqrt{1-\alpha_\lambda^2}\\
 \sqrt{1-\alpha_\lambda^2}&-\alpha_\lambda\end{pmatrix}.
\]
On the same space the trace of \(MK\) is
\[
 \alpha_\lambda\left(\lambda-\frac2\lambda\right)=1.
\]
Because \(\operatorname{tr}k=0\), \(\operatorname{tr}(uk)=1\), and \(\operatorname{tr}((uk)^2)=-1\), the tensor formulas yield
\[
 \operatorname{tr}K=0,\qquad
 \operatorname{tr}(MK)=\operatorname{tr}(R+R^2)=2.
\]
Counting dimensions and these two traces gives
\[
 2^n=c+a+b+2d,\qquad 0=c-a+b,\qquad 2=2c-a-b+d.
\]
Solving,
\[
 \boxed{a=\mathrm{Cat}_{n/2}+\frac{2^n-4}{6}},\qquad
 \boxed{b=\frac{2^n-4}{6}},\qquad
 \boxed{d=\frac{2^n+2}{3}-\mathrm{Cat}_{n/2}}.
 \tag{6}
\]
For \(n=2\), eigenvalue \(-1\) is absent; for every even \(n\geq4\), all three rational eigenvalues in (5) occur.

## 3. Integral polynomial reduction

Let \(f_n(x)=\det(xI-M)\). Equations (4)--(6) give
\[
 f_n(x)=(x-2)^c(x-1)^a(x+1)^b F_n(x),
\]
where \(F_n\in\mathbb Z[x]\) is monic of degree \(2d\). There is a unique monic polynomial \(Q_n\in\mathbb Z[t]\) of degree \(d\) such that
\[
 \boxed{F_n(x)=x^d Q_n(x+2/x)}.
 \tag{7}
\]
To prove the integral assertion, each pair contributes
\[
 (x-\lambda)(x-2/\lambda)=x\bigl(x+2/x-(\lambda+2/\lambda)\bigr).
\]
It follows first that the desired \(Q_n\) exists over the real numbers and that
\[
 x^{2d}F_n(2/x)=2^dF_n(x).
\]
Hence the integral Laurent polynomial \(x^{-d}F_n(x)\) is invariant under \(x\mapsto2/x\). Every such Laurent polynomial belongs to \(\mathbb Z[x+2/x]\): recursively remove its highest positive Laurent power using
\[
 p_j(x+2/x)=x^j+2^j x^{-j},\quad
 p_0(t)=2,\quad p_1(t)=t,\quad
 p_j(t)=t p_{j-1}(t)-2p_{j-2}(t).
\]
The coefficients remain integral at each step. This proves (7) and uniqueness. Every root \(t=\lambda+2/\lambda\) of \(Q_n\) is real and satisfies \(|t|>3\).

## 4. A sharper reduction on each symmetric-power block

Let \(m=2r\geq2\), and restrict the tensor representation to \(\operatorname{Sym}^m(\mathbb R^2)\). In the unnormalized monomial basis, the sum of the two unipotents has matrix
\[
 H_m[i,j]=\mathbf1_{i\leq j}\binom ji+
 \mathbf1_{i\geq j}\binom{m-j}{m-i},\qquad 0\leq i,j\leq m.
\]
Its characteristic polynomial is \(h_m(x)\). The invariant tensor inner product makes this operator self-adjoint; all the previous pairing arguments apply. Its eigenvalue-2 space is zero: a vector fixed by both unipotents is killed by the raising and lowering operators, and in the symmetric power their common kernel is zero in every positive degree.

Put
\[
 s=\frac{\sin((m+1)\pi/3)}{\sin(\pi/3)}\in\{1,0,-1\},
 \qquad \kappa=(-1)^r.
\]
The traces on this block are
\[
 \operatorname{tr}K=\kappa,\qquad
 \operatorname{tr}(MK)=2s.
\]
The same dimension-and-trace calculation therefore gives
\[
 a_m=\frac{m+1-4s-3\kappa}{6},\qquad
 b_m=\frac{m+1-4s+3\kappa}{6},\qquad
 d_m=\frac{m+1+2s}{3}=2\lfloor m/6\rfloor+1.
 \tag{8}
\]
In particular,
\[
 h_m(x)=(x-1)^{a_m}(x+1)^{b_m}
 x^{d_m}Q_m(x+2/x),
\]
where \(Q_m\) is monic integral of degree \(d_m\), with all roots outside \([-3,3]\).

There is a further canonical factorization. Let
\[
 j=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad J=\operatorname{Sym}^m(j).
\]
The involution \(J\) reverses monomial coordinates. It commutes with \(M\) and, because \(m\) is even, with \(K\). Thus reciprocal pairs stay within the \(J=+1\) or \(J=-1\) subspace. Their dimensions are \(r+1\) and \(r\). Furthermore,
\[
 \operatorname{tr}(JMK)=2.
\]
For the last equality, \(MK=\operatorname{Sym}^m(uk)+\operatorname{Sym}^m((uk)^2)\), and both \(j(uk)\) and \(j(uk)^2\) have eigenvalues \(1,-1\). Their symmetric powers in even degree consequently have trace 1.

The traces of \(MK\) on the two parity spaces are therefore \(s+1\) and \(s-1\). Applying the dimension-and-trace calculation separately shows that the numbers of reciprocal pairs are
\[
 d_{m,+}=\frac{r+s+2}{3}=\lfloor m/6\rfloor+1,
 \qquad
 d_{m,-}=\frac{r+s-1}{3}=\lfloor m/6\rfloor.
 \tag{9}
\]
Both parity spaces have natural integral bases \(e_i+e_{m-i}\) or \(e_i-e_{m-i}\), together with the middle basis vector in the positive space. The restricted matrices have integer entries. Removing their integral exceptional factors and using (7) gives monic integral polynomials \(Q_{m,+},Q_{m,-}\) with
\[
 \boxed{Q_m=Q_{m,+}Q_{m,-}},\qquad
 \deg Q_{m,+}=\lfloor m/6\rfloor+1,\qquad
 \deg Q_{m,-}=\lfloor m/6\rfloor.
 \tag{10}
\]
For example,
\[
 Q_{2,+}=t-5,\qquad Q_{4,+}=t-11,
\]
and
\[
 Q_{6,-}=t+7,\qquad Q_{6,+}=t^2-20t-165.
\]
For \(m=2,4\), the negative polynomial has degree zero and equals 1.

## 5. What remains for the factor-count question

The standard two-row decomposition gives
\[
 f_n(x)=\prod_{j=0}^{\lfloor n/2\rfloor}
 h_{n-2j}(x)^{\binom nj-\binom n{j-1}},
\]
with \(h_0=x-2\). Equations (8)--(10) give two canonical nonconstant candidate factors in each even block \(m\geq6\):
\[
 x^{d_{m,+}}Q_{m,+}(x+2/x),\qquad
 x^{d_{m,-}}Q_{m,-}(x+2/x),
\]
of degrees \(2\lfloor m/6\rfloor+2\) and \(2\lfloor m/6\rfloor\). For \(m=2,4\) there is one such factor. This is a causal explanation for the observed two-factor increment, not a proof of rational irreducibility.

An all-degree proof that these candidate polynomials are irreducible and pairwise distinct between different even blocks would imply the even part of the original factor-count conjecture. Neither assertion is established here. Even irreducibility of each \(Q_{m,\pm}\) alone would not suffice, since substitution \(t=x+2/x\) can split an irreducible polynomial.

The relation to polynomial Farey transfer operators and the basic reversal symmetry are already present in Bonanno--Graffi--Isola, [*Spectral analysis of transfer operators associated to Farey fractions*](https://arxiv.org/abs/0708.0686), Section 4. The present note does not rely on that paper's stronger assertion that every individual eigenvector has a definite reversal parity; commuting with reversal only ensures that a parity-adapted eigenbasis can be chosen.
