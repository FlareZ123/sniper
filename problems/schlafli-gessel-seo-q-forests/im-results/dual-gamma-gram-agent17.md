# Dual q-gamma Gram expansion about B=1

Agent 17, 2026-12-02, issue #1303. This is a new exact structural reduction and a full polynomial total-nonnegativity theorem for each fixed dual rank block. It does **not** solve the original independent-B central TN problem, or claim the entire shifted-B Gram sum is polynomial TN. Independent review and wider priority pending.

## 1. Dual expansion

Use \(q=1+r\), \(G_n(B)=\prod_{h<n}(1+B(q^h-1))\), \(Q_n=q^{\binom n2}\), \(F_n=Q_nG_n\), \(P_{iu}(q)={i\brack u}_q\), and \(g_u(q)=q^{\binom u2}\prod_{h=1}^u(q^h-1)\) as in [Agent 21](rank-pair-newton-agent21.md). Define \(M\) by \(F_{i+j}/(F_iF_j)=(PMP^t)_{ij}\), \(L_{uv}=G_uM_{uv}\), \(K_{uv}=L_{uv}/g_v(q)\). The original central criterion for full two-sided divided gap-Newton positivity is coefficientwise TN of L.

Write \(B=1+C\), \(p=q^{-1}\), and \(T_n=G_n(1+C)/Q_n=\prod_{h<n}(1+C(1-p^h))\). Thus \(F_n=Q_n^2T_n\). The exact q-gamma interpolation of Agent 21, applied at base p and parameter -C, gives
\[
 T_{i+j}/(T_iT_j)=\sum_{l\ge0}P_{il}(p)P_{jl}(p)
 \frac{(-C)^l p^{l(l-1)}\prod_{h=1}^l(p^h-1)}{T_l}.
\]
This is a rational-function identity, with no positivity assumption on p or -C. Since \(P_{il}(p)=q^{-l(i-l)}P_{il}(q)\) and
\[
 2ij-l(i-l)-l(j-l)=2(i-l)(j-l)+l(i-l)+l(j-l)+2l^2,
\]
use the rank identity at base \(q^2\) for \(q^{2(i-l)(j-l)}\). The resulting kernel is
\[
 \frac{F_{i+j}}{F_iF_j}=
 \sum_{l,k\ge0}
 \frac{C^l q^{\binom{l+1}{2}}g_l(q)g_k(q^2)}{G_l(1+C)}
 V_{i,l,k}V_{j,l,k},\qquad
 V_{i,l,k}=q^{l(i-l)}P_{il}(q)P_{i-l,k}(q^2),
\tag{1}
\]
with \(V=0\) for \(i<l\). In the weight, the signs from \((-C)^l\) and \(\prod(p^h-1)\) cancel, and the factor \(q^{2l^2}\) cancels every remaining negative q power after replacing \(T_l\) by \(G_l/Q_l\). This is an exact complementary expansion to the rank-pair expansion at B=0. In particular its only denominators are the original G factors, not general Neville pivots.

## 2. Positive polynomial connection columns and fixed-rank TN

Let \(H_{uk}\) be the connection from q to \(q^2\), i.e. \(P(q^2)=P(q)H\), as in [Agent 30's node-deletion theorem](two-arrow-transfer-agent30.md), Section 4. Equivalently, writing \(N_u(X;q)=\prod_{h<u}(X-q^h)\), one has \(N_u(X;q)=\sum_k H_{uk}N_k(X;q^2)\). The latter identity yields
\[
 H_{uk}=H_{u-1,k-1}+(q^{2k}-q^{u-1})H_{u-1,k}.
\]
The support is \(k\le u\le2k\), and, putting \(d=u-k,\ s=2k-u\),
\[
 H_{uk}=q^{d^2}r^d\,\frac{[u]!}{[s]!\prod_{h=1}^d[2h]}
       =q^{d^2}r^d {u\brack 2d}_q\prod_{h=1}^d[2h-1].
\tag{2}
\]
Here \([u]=(q^u-1)/(q-1)\). Direct verification of the recurrence divides the two terms by (2), obtaining \([s]/[u]\) and \(q^s[2d]/[u]\); their sum is one. Terms with invalid indices vanish, including the boundary \(u=k\) or \(u=2k\). The base H(0,0)=1 and recurrence prove the formula. Its polynomial positivity is explicit.

For completeness, all minors of H are coefficientwise nonnegative by node deletion, not merely its entries. To delete one node \(a_p\) from a nondecreasing list a of q powers, let b be the surviving list. For u>p,
\[
 N_u(X;a)=N_u(X;b)+(b_{u-1}-a_p)N_{u-1}(X;b).
\]
For u<=p the two polynomials agree. The connection is unit lower bidiagonal with nonnegative polynomial weights in r. Delete the odd-indexed nodes \(q,q^3,\ldots\) through the required finite degree and multiply the bidiagonals. This proves TN by Cauchy--Binet.

Define the lower bidiagonal matrix D by \(D_{t,t}=q^t,\ D_{t+1,t}=q^t(q^{t+1}-1)\). Since \(q^mP_{mt}(q)=q^tP_{mt}(q)+q^t(q^{t+1}-1)P_{m,t+1}(q)\), multiplication by \(q^{lm}\) in this basis has coefficient matrix \(D^l\). Gaussian flag multiplication \(P_{il}P_{i-l,t}=P_{i,l+t}P_{l+t,l}\) now gives
\[
 V_{i,l,k}=\sum_u P_{iu}(q)R_{u,l,k},\qquad
 R_{u,l,k}={u\brack l}_q(D^lH)_{u-l,k}.
\tag{3}
\]
Put R=0 for u<l. Thus for **each fixed l**, the entire matrix \(R_l\) (rows u, columns k) is polynomial TN in r, by row scaling, shifting, and multiplication of TN matrices. Its support is \(l+k\le u\le2(l+k)\). In particular all rank columns in (1), even for varying l, have nonnegative polynomial entries.

Equations (1) and (3), and triangular invertibility of P on every finite leading block, imply
\[
 M=\sum_{l\ge0}\frac{C^l q^{\binom{l+1}{2}}g_l(q)}{G_l(1+C)}
      R_l\,\mathrm{diag}(g_k(q^2))\,R_l^t .
\tag{4}
\]
All entry sums terminate. This shows directly that **every fixed-l summand of L is polynomial TN jointly in C,r at B=1+C**, with no division by a positive polynomial. For rows \(u_a\ge l\), absorb \(G_l\) into each \(G_{u_a}\), so all row factors \(G_{u_a}/G_l=\prod_{l\le h<u_a}(q^h+C(q^h-1))\) are polynomial nonnegative. The remaining factors in (4) and all their minors are polynomial nonnegative by Cauchy--Binet. If any selected row lies below l, the minor vanishes. The same argument applies to each individual Cauchy--Binet term with a single common l. This isolates mixed dual-rank column sets as the new obstruction. TN of the sum is not inferred from TN of its summands.

## 3. Exact first-rank columns and a normalized-path obstruction

Let n=l+k. For l=0 equation (3) is H. For l=1,
\[
 R_{u,1,n-1}=[u]q^{u-1}H_{u-1,n-1}
       +[u-1](q^u-1)q^{u-2}H_{u-2,n-1}
       =q^{2n-u-1}[u]H_{un}.
\tag{5}
\]
To see this, divide the first term by H using (2): the factor becomes \(q^{u-1}[s]\). The second factor becomes \(q^{s-1}[2d]\). Their sum is \(q^{s-1}[u]\). At s=0 the formal q^{-1} is cancelled by the explicit \(q^{d^2}\) factor in H (n>=1). Formula (5) makes the first-C obstruction particularly concrete: one must combine H columns and the marked H columns in (5), not arbitrary rank-pair T columns.

For comparison remove the normalization. Let
\[
 A_{u,n,l}=[N_u(X;q)]\,N_n(X;q)X^l\prod_{h=l}^{n-1}(X+q^h).
\]
The notation denotes the coefficient in the N basis. Multiplying by \(X+c\) sends \(N_u\) to \(N_{u+1}+(q^u+c)N_u\). From the explicit product for V,
\[
 R_{u,l,k}=\frac{g_u(q)}{q^{l^2+2lk}g_l(q)g_k(q^2)}\,A_{u,n,l}.
\tag{6}
\]
This is an exact rational equality; (3), not division by the g factors, establishes entry polynomial positivity.

The unnormalized columns A with l=0 or 1, ordered by n and then l, are polynomial TN in r. For each n>=1, apply the last factor X+1 (l=0) or X (l=1) first. Both columns use the intermediate states at height n and n+1, with block
\[
 \begin{pmatrix}q^n+1&q^n\\1&1\end{pmatrix},
\]
whose determinant is 1. The remaining factors \(X+q^{n-1},\ldots,X+q\) form a common path network from source \((-(n-1),n+\epsilon)\), \(\epsilon=0,1\), to sink \((0,u)\), with hold or rise-one edges. For two increasing distinct n, the larger source path is weakly above the smaller at the latter's start; for equal n the source heights are ordered. Any inverted sink pair therefore forces a vertex intersection. The intermediate network is TN by LGV, the initial map is block diagonal with TN blocks, and Cauchy--Binet proves the claim. The n=0 singleton has support only u=0 and does not affect signs. This does **not** prove polynomial TN of normalized mixed H/marked-H minors because of the g denominators in (6). The normalization is the precise missing first-C step.

There is also a genuine obstruction to proving all ranks by termwise signs even in the dual expansion. Take n=8,l=8 (k=0) and n=9,l=0 (k=9), rows u=10,12. At q=1 the raw minor is
\[
 {8\choose2}{9\choose3}2^6-
 {8\choose4}{9\choose1}2^8=-10752.
\]
At q=2 the same minor is \(45358944350930991837142759620971436441600>0\), by the two-term multiplication recurrence above (exact replay below). The scaling factors in (6) are strictly positive for q>1. Hence the normalized R minor is a nonzero polynomial in r with a positive real root, by continuity and the opposite signs for q>1 sufficiently close to 1 and at q=2.

In the principal L minor on rows 10,12, select exactly these two columns of the dual Gram expansion. Its lowest C power is 8. After row G absorption its coefficient is a nonzero polynomial: it is the square of the R minor times positive q/g monomials and the G-ratio evaluated at C=0 (all factors positive for q>1). It vanishes at the positive real root, so it has at least one negative coefficient in r. This is an exact obstruction to termwise nonnegativity in (4), despite every fixed-l block being TN. It is not a counterexample to central TN or to the original conjecture; other Cauchy--Binet terms may compensate.

## 4. Reproduction and next obligation

[Exact Python replay](../sims/dual-gamma-gram-agent17.py), standard library only: 4,496 exact integer/rational checks of (1)--(6), including q=2,3,4,5, multiple rational C values, plus the exact sign-changing raw minor at q=1,2. These diagnostics supplement the all-index analytic identities and fixed-rank theorem; they are not a finite scan asserted to prove unrestricted TN.

The useful next target is polynomial TN, or direct Gram compensation, for the interleaved H/marked-H family in (5) at first C-degree, before addressing general l. Both original B=0 rank-pair compensation and the full independent-B conjecture remain open. No original-problem count increment.
