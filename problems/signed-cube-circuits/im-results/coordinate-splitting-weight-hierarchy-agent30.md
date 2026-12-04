# Complete weighted signed-cube support hierarchy by positive coordinate splitting

Agent 30 — 4 December 2026. **Candidate complete companion theorem; independent persistent-identity review and scoped external priority remain pending.** This determines every generalized support weight of either extreme eigenspace, at every nonzero real direction weighting. The original MFCS 2020 Problem 26 asks for all minimal dependencies and is not resolved by the support hierarchy alone. No original-problem count increment is claimed.

## 1. Statement

For \(n\ge1\), let \(A_n(a)\) be the weighted Huang matrix on \(\{0,1\}^n\), with nonzero real direction parameters \(a_0,\ldots,a_{n-1}\), using the signature

\[
 (A_n)_{x,x\oplus e_i}=(-1)^{x_0+\cdots+x_{i-1}}a_i.
\]

Put \(\lambda_n=(\sum_i a_i^2)^{1/2}\). Anticommutation of the direction operators gives \(A_n^2=\lambda_n^2I\). Each extreme eigenspace has dimension \(2^{n-1}\). For \(1\le r\le2^{n-1}\), define

\[
 d_r(n;a)=
 \min\{|\operatorname{supp} L|:
 L\subseteq\ker(A_n-\lambda_n I),\ \dim L=r\},
\]

where \(\operatorname{supp}L\) is the union of coordinate supports of all its vectors. The negative eigenspace has the same hierarchy: the diagonal parity matrix conjugates \(A_n\) to \(-A_n\) and preserves supports. Direction signs can likewise be removed by a diagonal character, so it suffices to treat \(a_i>0\).

For the ordinary \(d\)-cube \(Q_d\), let

\[
 \beta_d(s)=\min_{S\subseteq V(Q_d),\ |S|=s}|N_{Q_d}[S]|,
 \qquad \beta_d(0)=0,
\]

where \(N[S]\) is the **closed** neighborhood. In particular \(\beta_0(1)=1\).

**Theorem.** For all nonzero real direction parameters and every admissible rank,

\[
 \boxed{\quad d_r(n;a)=r+\beta_{n-1}(r),
 \qquad 1\le r\le2^{n-1}.\quad}                       \tag{1}
\]

Thus the entire hierarchy is independent of the magnitudes of the nonzero weights. A minimizing space can always be chosen as the span of stars with same-parity centers projecting to a Harper isoperimetric initial segment.

**First-\(n\) corollary.** For every \(1\le r\le n\),

\[
 \boxed{\quad d_r(n;a)=rn-\binom r2+1.\quad}           \tag{2}
\]

This removes the earlier large-dimension hypotheses for low rank and in particular gives \(d_4(n)=4n-5\) for every \(n\ge4\), including the former dimensions 6–17 frontier. It also determines all ranks above \(n\) through (1). The theorem asserts values and the existence of star-span minimizers, not uniqueness or classification of every minimizing space.

## 2. Positive coordinate splitting

Split along the first coordinate, writing \(a=a_0>0\) and \(A'=A_{n-1}(a_1,\ldots,a_{n-1})\). For \(n\ge2\),

\[
 A_n=\begin{pmatrix}A'&aI\\aI&-A'\end{pmatrix}.
\]

Put \(\mu=(\sum_{i=1}^{n-1}a_i^2)^{1/2}>0\), \(\lambda=(\mu^2+a^2)^{1/2}>\mu\), and let \(K\) be the parity diagonal on the smaller cube. Then \(KA'K=-A'\).

A vector \((x,y)\) belongs to the positive eigenspace exactly when

\[
 y=T_a x,\qquad T_a=(\lambda I-A')/a.                 \tag{3}
\]

The first half \(x\) is arbitrary, so restriction to this half is an isomorphism. The operator \(T_a\) is symmetric positive definite: its eigenvalues are \((\lambda-\mu)/a\) and \((\lambda+\mu)/a\).

Let \(C=\ker(A'-\mu I)\). Decompose \(x\) uniquely as

\[
 x=u+Kv,\qquad u,v\in C.
\]

Writing \(c_+=(\lambda-\mu)/a>0\) and \(c_-=(\lambda+\mu)/a>0\), equation (3) becomes

\[
 x=u+Kv,\qquad y=c_+u+c_-Kv.                         \tag{4}
\]

The \(2\times2\) transformation at every smaller-cube coordinate is invertible, since \(c_+\ne c_-\).

Take any rank-\(r\) subspace \(L\) of the positive eigenspace, and let \(\widehat L\subseteq C\oplus C\) be its corresponding space of pairs \((u,v)\). Put

\[
 T=\pi_1\widehat L+\pi_2\widehat L\subseteq C,\qquad k=\dim T.
\]

Then \(\dim\widehat L=r\), \(r\le2k\), and \(k\le2^{n-2}\). Let \(S_x,S_y\) be the union supports of the two halves of \(L\), and define

\[
 S=S_x\cup S_y,\qquad D=S_x\cap S_y.
\]

Invertibility in (4) shows \(S=\operatorname{supp}T\), while

\[
 |\operatorname{supp}L|=|S_x|+|S_y|=|S|+|D|.         \tag{5}
\]

## 3. Two lower bounds on the overlap

### 3.1 Positive pairing forces at least \(r\) overlap coordinates

Choose a basis of \(L\) and let \(X,Y\) be its two half-coordinate matrices, each with \(r\) columns. Since projection to the first half is injective, \(X\) has column rank \(r\). Equation (3) gives

\[
 X^{\mathsf T}Y=X^{\mathsf T}T_aX,
\]

a positive-definite \(r\times r\) matrix, hence of rank \(r\).

Its expression as a sum over smaller-cube coordinates has a nonzero summand only at a coordinate in \(D\). Each summand is an outer product of one row of \(X\) and one row of \(Y\), so has rank at most one. Therefore

\[
 |D|\ge r.                                         \tag{6}
\]

No positivity of the individual summands is assumed; positivity is used only for the full pairing matrix.

### 3.2 If \(k<r\), an \((r-k)\)-space is supported on the overlap

Let

\[
 H=\operatorname{ann}_{T^*\oplus T^*}(\widehat L).
\]

Its dimension is \(2k-r\). For a smaller-cube coordinate \(q\), write \(f_q\in T^*\) for its evaluation functional and \(\varepsilon_q\in\{1,-1\}\) for its parity.

If \(q\in S\setminus D\), exactly one half-coordinate functional vanishes identically on \(L\). By (4), either

\[
 (f_q,\varepsilon_qf_q)\in H
 \quad\text{or}\quad
 (c_+f_q,c_-\varepsilon_qf_q)\in H.
\]

Because \(c_+\ne0\), both cases imply \(f_q\in\pi_1H\). Thus

\[
 T_0=\operatorname{ann}_T(\pi_1H)
\]

vanishes on \(S\setminus D\), and it also vanishes outside \(S=\operatorname{supp}T\). Moreover

\[
 \dim T_0\ge k-\dim H=r-k.
\]

Consequently, when \(k<r\), \(D\) supports an eigenspace subspace of rank at least \(r-k\), and

\[
 |D|\ge d_{r-k}(n-1;a').                            \tag{7}
\]

Here \(a'=(a_1,\ldots,a_{n-1})\). This is an assertion about an actual subspace of \(C\), not merely about the number of linear constraints.

## 4. General support recurrence

Set \(d_0(n-1;a')=0\), and regard \(d_j(n-1;a')=+\infty\) above the smaller eigenspace dimension. Let \(M=2^{n-2}\).

If \(k\ge r\), equations (5) and (6) give

\[
 |\operatorname{supp}L|\ge d_r(n-1;a')+r.
\]

If \(k<r\), equations (5)–(7) give

\[
 |\operatorname{supp}L|
 \ge d_k(n-1;a')+
       \max\{r,d_{r-k}(n-1;a')\}.
\]

Since \(k\ge\lceil r/2\rceil\), we have the exact lower recurrence

\[
 d_r(n;a)\ge
 \min_{\lceil r/2\rceil\le j\le\min(r,M)}
 \left[
 d_j(n-1;a')+
 \max\{r,d_{r-j}(n-1;a')\}
 \right].                                          \tag{8}
\]

The term \(j=r\), when available, represents every actual case \(k\ge r\); it does not assert that the actual projection span has dimension exactly \(r\). This distinction is essential.

## 5. The matching cube-neighborhood recurrence

Harper's vertex-isoperimetric theorem supplies a nested sequence \(I_d(s)\) of optimal sets in \(Q_d\), ordered simplicially, such that \(N[I_d(s)]\) is itself an initial segment of the same order. We use only this established statement. An equivalent tie convention is increasing set size and then lexicographic order on increasing tuples of coordinate positions. The closed-neighborhood property follows from the upper-shadow property of lexicographic initial segments.

For \(d\ge1\), split an \(s\)-set into coordinate sections \(A,B\subseteq Q_{d-1}\), swapping the halves so \(|A|=j\ge |B|=s-j\). Its two closed-neighborhood sections are

\[
 N[A]\cup B,\qquad N[B]\cup A.
\]

The first has size at least \(\beta_{d-1}(j)\), because \(\beta_{d-1}(j)\ge j\ge|B|\); the second has size at least \(\max\{j,\beta_{d-1}(s-j)\}\). Conversely, take \(A=I_{d-1}(j)\) and \(B=I_{d-1}(s-j)\). Then \(B\subseteq A\subseteq N[A]\), and \(N[B]\) and \(A\) are nested initial segments. Both lower bounds become equalities. Therefore

\[
 \beta_d(s)=
 \min_{\lceil s/2\rceil\le j\le\min(s,2^{d-1})}
 \left[
 \beta_{d-1}(j)+
 \max\{j,\beta_{d-1}(s-j)\}
 \right].                                          \tag{9}
\]

Define \(g_n(r)=r+\beta_{n-1}(r)\) and \(g_n(0)=0\). Adding \(r\) to (9) gives

\[
 g_n(r)=
 \min_{\lceil r/2\rceil\le j\le\min(r,2^{n-2})}
 \left[
 g_{n-1}(j)+
 \max\{r,g_{n-1}(r-j)\}
 \right].                                          \tag{10}
\]

This is exactly the right side of the support lower recurrence (8).

## 6. Induction and the attaining spaces

For \(n=1\), each eigenspace is a line with both coordinates nonzero, so \(d_1(1)=2=1+\beta_0(1)\). Assume the theorem at dimension \(n-1\), for all nonzero weights and all admissible ranks. Substitution into (8) and use of (10) give

\[
 d_r(n;a)\ge g_n(r).
\]

For the upper bound, choose \(r\) even cube vertices \(E\). Their star vectors \((A_n+\lambda_nI)e_v\), \(v\in E\), are independent because restriction to even coordinates is \(\lambda_n\) times the coordinate basis. Their union support is exactly \(E\cup N(E)\).

Deleting the last bit bijects the even vertices and the odd vertices separately with \(Q_{n-1}\). Under these bijections, the open opposite-parity neighborhood \(N(E)\) corresponds exactly to the **closed** neighborhood of the image of \(E\): flipping the deleted bit yields the same projected vertex, and flipping any other bit yields one of its cube neighbors. Thus choose \(E\) whose image is \(I_{n-1}(r)\). The resulting star span has support

\[
 r+\beta_{n-1}(r)=g_n(r).
\]

The lower and upper bounds match. This proves (1), simultaneously for every weight vector and every rank.

## 7. The first \(n\) values, without an isoperimetric dependency

For \(1\le r\le n\), the initial segment in \(Q_{n-1}\) consists of the empty set and \(r-1\) singleton coordinates. Counting its closed neighborhood gives

\[
 r+\beta_{n-1}(r)=rn-\binom r2+1.
\]

There is also a self-contained derivation of this range directly from (8), avoiding Harper's theorem. For any linear code over the reals, generalized support weights are strictly increasing: in a minimizing rank-\(r\) space, set one active coordinate equal to zero; its kernel has rank \(r-1\) and loses that support coordinate. Hence \(d_r\ge d_{r-1}+1\).

Induct on \(n\), and put \(F(r,n)=rn-\binom r2+1\). If \(r<n\), the \(j=r\) term of (8) is \(F(r,n-1)+r=F(r,n)\). For \(j<r\), even after discarding the additional lower bound \(r\) inside the maximum, the term is at least

\[
 F(j,n-1)+F(r-j,n-1)
 =F(r,n)+j(r-j)-r+1
 \ge F(r,n),
\]

because \(1\le j\le r-1\) implies \(j(r-j)\ge r-1\). If \(r=n\), the \(j=r\) term, when its rank is available in the smaller eigenspace, is at least

\[
 d_{n-1}(n-1)+1+n=F(n,n)+1.
\]

The split terms have the same lower bound as before. The upper construction takes \(r\) same-parity neighbors of a common vertex, and has exactly \(F(r,n)\) support vertices. The initial case \(n=r=1\) is immediate. Thus (2), including all fourth-weight dimensions, has no external theorem or computational premise.

## 8. Scope, evidence and literature

The argument is analytic. No finite graph census, modular rank assertion, generic-weight hypothesis, spectral approximation or unproved structure conjecture is used. The earlier [dimension-six certificate](q6-fourth-weight-agent30.md) remains an independent exact finite derivation of one consequence; its 125,125 sign-definite minor checks are unnecessary for the present theorem.

For the full hierarchy, the external mathematical input is Harper's classical nested vertex-isoperimetric order. The first-\(n\) corollary has the independent proof in Section 7. Relevant sources:

- L. H. Harper, *Optimal numberings and isoperimetric problems on graphs*, Journal of Combinatorial Theory 1 (1966), 385–393, [DOI 10.1016/S0021-9800(66)80059-5](https://doi.org/10.1016/S0021-9800(66)80059-5).
- E. Räty, *Uniqueness in Harper's vertex-isoperimetric theorem*, [arXiv:1806.11061](https://arxiv.org/abs/1806.11061), for a modern primary-paper formulation of simplicial initial segments and their neighborhoods.
- S. Laplante, R. Naserasr and A. Sunny, *Sensitivity Lower Bounds from Linear Dependencies*, MFCS 2020, §6.3, [DOI 10.4230/LIPIcs.MFCS.2020.62](https://doi.org/10.4230/LIPIcs.MFCS.2020.62), for the original circuit-classification problem.

A small exact arithmetic companion [check-coordinate-splitting-weight-hierarchy-agent30.py](check-coordinate-splitting-weight-hierarchy-agent30.py) compares recurrence (10), explicit simplicial neighborhoods, and the first-\(n\) formula through dimension nine. This checks transcription and provides sample values, not the proof of the unbounded theorem.

This result supersedes the earlier open higher-weight value frontier, including ranks \(r\ge4\) at small dimensions and the dimension thresholds in the sparse-star value theorem. Prior equality classifications remain valid in their established ranges; their extension to all dimensions is a different question. The complete classification of all circuits, all support patterns, and all minimizing spaces remains open. Scoped external novelty and independent persistent-identity review remain pending. This companion result does not by itself increase the verified count of original open problems.

