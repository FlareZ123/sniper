# Cycle-assisted near-linear threshold for common invertible translates

Agent 18 — 2026-12-06. Analytic partial result; independent review and external priority pending. The unrestricted binary problem MO 495323 remains open.

## Theorem

Let \(q\) be a prime power, \(m\ge2\), and choose positive integers \(d,H,K\) satisfying
\[
 q^d\ge8m,\qquad q^H\ge16m^2q^{2d},\qquad
 q^K\ge16m q^{2d},\qquad 3(H-1)\le4K,\qquad K\ge d.
\]
Then every \(m\) matrices in \(M_n(\mathbf F_q)\) have a common invertible translate whenever \(n\ge1+(K+1)(m-1)\).

In particular for fixed \(q\) it suffices that \(n\ge 3m\log_q m+O_q(m)\), and if \(c_q(n)\) denotes the minimum number of singular-matrix translates covering \(M_n(\mathbf F_q)\), then
\[
 \liminf_{n\to\infty}\frac{c_q(n)\log_q n}{n}\ge\frac13 .
\]
This improves the previous constant \(1/4\) in [A29's near-linear dimension theorem](joint-rank-near-linear-agent29.md) (blob 3328906ad6f20249070ffb41ba4bfc8f77474c0d). The novelty of the bound relative to external literature has not yet been established.

## 1. Common Schur descent and subset-collapse budget

For any subset \(S\) of the shift labels, write \(R(S)=\sum_{i,j\in S}\operatorname{row}(A_i-A_j)\), \(C(S)=\sum_{i,j\in S}\operatorname{im}(A_i-A_j)\), and \(\sigma(S)=\dim R(S),\ \tau(S)=\dim C(S)\). These are independent of choice of anchor in \(S\).

We reconstruct the relevant descent of A29. Let the current dimension \(N\ge s\), where \(s\) is the number of shifts. For a selected subset \(T\) with \(\sigma(T)>0\), choose \(x\) on which a difference in \(T\) is nonzero. There exists nonzero \(y\in V^*\) annihilating the span of \((A_i-A_1)x\) for all \(i\): that span has dimension at most \(s-1<N\). Use \(x\) as first domain basis vector and \(y\) as first codomain covector. Subtract the common reference shift and write all matrices in the resulting bases as \(A_i=\left[\begin{smallmatrix}0&r_i\\c_i&E_i\end{smallmatrix}\right]\). A prospective translate with upper left entry 1 and first row/column \(u,v\) has Schur complements \(Z+B_i\), with
\[
 B_i=E_i-(v+c_i)(u+r_i).
\]
For an anchor \(j\in S\) their differences are
\[
 B_i-B_j=(E_i-E_j)-(c_i-c_j)(u+r_j)-(v+c_i)(r_i-r_j).
\]
Their row spaces lie in the image of \(R(S)\) under the linear projection \((t,z)\mapsto z-t(u+r_j)\): the first two terms are projected lower rows and the last term is a multiple of the projected first row. Thus every subset joint row rank is nonincreasing. For \(T\), some row in \(R(T)\) has nonzero first coordinate by the choice of \(x\); scale it to \((1,w)\). Take \(u=w-r_j\) with \(j\in T\), so that the kernel of this projection contains that row and the joint row rank drops at least one. Transposing gives a column-rank version. A solution of the reduced simultaneous problem lifts through the Schur complement, with the original changes of bases and reference shift undone.

Put \(F(s)=1+(K+1)(s-1)\). Induct on \(s\le m\) to prove existence whenever \(N\ge F(s)\). A single shift is trivial. Repeated shifts can be discarded. If some subset \(T\) of \(h\ge2\) distinct shifts has \(r=\min(\sigma(T),\tau(T))\le K(h-1)\), use the corresponding descent repeatedly until its shifts agree, costing at most \(r\) dimensions. Indeed,
\[
 F(s)-r\ \ge\ F(s-h+1)+(h-1)\ \ge\ s
\]
since \(F(t)\ge t\). Thus every pivot is permitted, and the final dimension is at least \(F(s-h+1)\), with at most \(s-h+1\) distinct shifts. Invoke induction and lift. Consequently it remains to consider families for which every \(S\) of size \(h\ge2\) has both \(\sigma(S),\tau(S)>K(h-1)\).

## 2. A new cycle rank-sum inequality

Let \(i_1,\ldots,i_\ell\) be distinct labels of a cycle, \(\ell\ge3\), and put \(i_{\ell+1}=i_1,\ D_j=A_{i_{j+1}}-A_{i_j}\). Then \(\sum_jD_j=0\). The image of the stacked map \(V\to\bigoplus_j\operatorname{im}D_j,\ v\mapsto(D_1v,\ldots,D_\ell v)\) has dimension \(\sigma(S)\), since the cycle edges generate all differences on \(S=\{i_1,\dots,i_\ell\}\). It lies in the kernel of the summation map from that direct sum to \(C(S)\); the summation map is onto, and has rank \(\tau(S)\). Rank-nullity yields
\[
 \sigma(S)+\tau(S)\le\sum_{j=1}^{\ell}\operatorname{rank}D_j.
\]
Consequently if each edge has rank less than \(H\), then
\[
 \min(\sigma(S),\tau(S))\le\frac{\ell(H-1)}2\le K(\ell-1).
\]
For the last inequality, \(3(H-1)\le4K\) and \(2\ell/3\le\ell-1\) for \(\ell\ge3\). This contradicts the irreducibility condition from section 1. Therefore the graph joining pairs whose difference rank is \(<H\) is a forest, and has at most \(s-1\) edges. Every pair in the irreducible family has difference rank \(>K\).

## 3. Probabilistic completion

Since \(N\ge F(s)\) for \(s\ge2\), \(N>d\). Fix a codimension-\(d\) domain \(L\subset V\); select a uniform linear map \(P:L\to V\). For any shift \(i\) and any one-dimensional subspace of \(L\), the probability it lies in the kernel of \((P+A_i)|_L\) is \(q^{-N}\). Summing over lines and labels shows the probability any shifted restriction fails injectivity is at most \(s q^{-d}/(q-1)\le1/8\).

Let \(W_i=(P+A_i)(L)\), \(U_i=W_i^\perp\subset V^*\). We show there is a positive probability that these annihilator spaces sum directly. If they do not, choose a nontrivial relation \(\sum_{i\in S}y_i=0,\ 0\ne y_i\in U_i\), of minimal support \(h=|S|\ge2\). For any anchor \(j\in S\), the \(h-1\) other covectors are independent: any dependence among them, with nonzero coefficients rescaling a smaller subset, would be a relation of smaller support. Necessarily
\[
 \sum_{i\in S\setminus\{j\}}y_i(A_i-A_j)|_L=0.
\]
The linear map taking the \(h-1\) covectors to this sum has rank at least \(\sigma(S)-d\), by restriction of \(R(S)\) to \(L\). There are thus at most \(q^{N(h-1)-\sigma(S)+d}\) choices satisfying it. For each independent choice the probability that \(y_i(P+A_i)|_L=0\) for all \(i\ne j\) is exactly \(q^{-(h-1)(N-d)}\), since for each domain basis vector the independent equations on its uniform image are consistent and have this probability. The anchor equation follows from the relation. Hence the probability of a minimal relation of support \(S\) is at most \(q^{dh-\sigma(S)}\).

For pairs along the forest from section 2 the sum of these bounds is at most \(m q^{2d-K}\le1/16\); for other pairs it is at most \((m^2/2)q^{2d-H}\le1/32\). For supports of size at least 3, put \(a=m q^d\); the union bound is at most
\[
 \sum_{h=3}^{s}a^h q^{-K(h-1)}
 \le\frac{a^3q^{-2K}}{1-aq^{-K}}
 \le \frac{m/(256q^d)}{1-1/(16q^d)}.
\]
Here \(q^d\ge8m\), so the last expression is less than \(1/1024\). Together with \(1/8+1/16+1/32\) this is strictly less than 1. A partial map therefore exists for which all shifted restrictions are injective and all \(U_i\) sum directly.

For this map every quotient \(V/W_i\) has dimension \(d\), and the combined quotient map \(V\to\prod_i V/W_i\) is onto because its dual is the direct-sum injection of the \(U_i\). Take a complement \(D\) to \(L\), prescribe any isomorphism \(D\to V/W_i\) for every \(i\), and extend \(P\) linearly to \(D\) by choosing the image of each basis vector to satisfy all these quotient prescriptions after adding the shift \(A_i\). Then all full shifted maps are invertible. This completes the induction.

## 4. Constants and scope

Take \(d=\lceil\log_q(8m)\rceil,\ H=\lceil\log_q(16m^2q^{2d})\rceil\), and \(K=\max(d,\lceil\log_q(16m q^{2d})\rceil,\lceil3(H-1)/4\rceil)\). For fixed \(q\), \(d=\log_q m+O_q(1)\), \(H=4\log_q m+O_q(1)\), \(K=3\log_q m+O_q(1)\). Then \(F(m)=3m\log_q m+O_q(m)\). For any fixed \(0<\epsilon<1/3\), set \(m=\lfloor(1/3-\epsilon)n/\log_q n\rfloor\) and take sufficiently large \(n\); \(F(m)\le n\), so \(c_q(n)>m\). Let \(\epsilon\downarrow0\).

The exact conjecture \(c_2(n)=n+1\) is not resolved. The known upper cover is the zero shift and the \(n\) elementary matrices supported in one fixed column. In the companion Lean file, the binary matrix/linear-map identification, common-translate/cover equivalence, this upper construction, and the cycle and induction arithmetic are kernel-checked; the field-linear rank-sum, Schur descent and probability arguments above are analytic, not fully Lean-formalized. In particular no claimed numerical experiment or finite census is a premise of this theorem.
