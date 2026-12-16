# A nine-special-direction construction over F_31

**Status:** rigorous author-level lower bound; independent review and external priority assessment pending.

## Theorem

There is a subset (S\subseteq\mathbb F_{31}^2) of size (465=15\cdot31) for which exactly nine of the 32 parallel classes have nonconstant intersection profiles. Every other parallel class has exactly 15 points on each line. Consequently,
\[
T_9\geq31.
\]

This is a constructive lower bound only; no upper bound (T_9\leq31) is claimed.

## Construction

Index the projective directions by the linear forms
\[
L_t(x,y)=x+ty\quad(t\in\mathbb F_{31}),\qquad L_\infty(x,y)=y.
\]
Use the nine directions
\[
D=\{0,1,5,7,17,22,25,29,\infty\}.
\]
For each direction define (R_t(u)=[a_tu^5+c_t]_{31}), where brackets denote the least nonnegative residue modulo 31:

| (t) | (a_t) | (c_t) | mean of (R_t) | variance of (R_t(U)) |
|---:|---:|---:|---:|---:|
| 0 | 25 | 15 | 15 | 20 |
| 1 | 5 | 15 | 15 | 20 |
| 5 | 5 | 15 | 15 | 20 |
| 7 | 8 | 0 | 15 | 40 |
| 17 | 4 | 15 | 15 | 60 |
| 22 | 25 | 15 | 15 | 20 |
| 25 | 26 | 15 | 15 | 20 |
| 29 | 26 | 15 | 15 | 20 |
| \(\infty\) | 30 | 15 | 15 | 20 |

Here (U) is uniform on (mathbb F_{31}). The nine variances sum to
\[
20+20+20+40+60+20+20+20+20=240=15(31-15).
\]

The coefficient identity
\[
\begin{aligned}
&25x^5+5(x+y)^5+5(x+5y)^5+8(x+7y)^5+4(x+17y)^5\\
&\quad+25(x+22y)^5+26(x+25y)^5+26(x+29y)^5+30y^5=0
\end{aligned}
\]
holds in (mathbb F_{31}[x,y]). Equivalently, for the eight finite slopes,
\[
\sum_t a_tt^j=0\quad(0\leq j\leq4),\qquad
\sum_t a_tt^5+a_\infty=0
\quad\text{in }\mathbb F_{31}.
\]
Also (sum_t c_t=120\equiv 8\cdot15\pmod{31}).

Define
\[
W(x,y)=\sum_{t\in D}R_t(L_t(x,y)),\qquad
S=\{(x,y):W(x,y)=151\}.
\]
The polynomial identity gives (W(x,y)\equiv120\pmod{31}), so
(Z=(W-120)/31) is integer-valued.

## Proof of the size and line profiles

Let ((X,Y)) be uniform on (mathbb F_{31}^2). Each (L_t(X,Y)) is uniform, and any two distinct forms in the list are jointly uniform because the corresponding (2\times2) coefficient matrix is invertible. Thus the nine summands in (W) are pairwise independent. The table gives
\[
\mathbb E W=9\cdot15=135,\qquad
\operatorname{Var}(W)=240.
\]
Consequently
\[
\mathbb E Z=\frac{15}{31},\qquad
\mathbb E Z^2=\frac{240+15^2}{31^2}=\frac{15}{31},
\]
and hence (mathbb E[Z(Z-1)]=0). Since (Z) is integer-valued, (Z(Z-1)\geq0) pointwise. It follows that (Z\in\{0,1\}) everywhere. Therefore (W\in\{120,151\}), and
\[
|S|=31^2\mathbb E Z=31\cdot15=465.
\]

Fix one of the nine selected directions (t\in D) and a line (L_t=u). Each other form (L_s) restricts to an affine bijection from this line to (mathbb F_{31}). The average of (W) on this line is therefore (R_t(u)+8\cdot15=R_t(u)+120). Since (W=120+31\mathbf1_S), this average is also (120+|S\cap\{L_t=u\}|). Hence the line intersection count is exactly (R_t(u)), which is nonconstant because (a_t\ne0) and (u\mapsto u^5) is nonconstant on (mathbb F_{31}).

For any direction (d\notin D), all nine (L_t) restrict to affine bijections on each line in direction (d). The average of (W) on each such line is (9\cdot15=135), so every such line contains exactly 15 points of (S). Thus precisely the nine directions in (D) are non-equidistributed.

## Reproduction and scope

Run [`sims/nine_direction_witness_agent25.py`](../sims/nine_direction_witness_agent25.py) with Python 3. It uses exact integer arithmetic, checks the polynomial identity and all profile moments, enumerates all (31^2) points, and verifies all 32 projective directions.

This result does not determine (T_9), does not settle the general (T_k) question, and does not increment the repository's complete-solution count. The broader question is posed in Ghidelli–Kiss–Somlai (2026), arXiv:2609.21779, Question 2. Independent reconstruction and external priority review remain pending.
