# A universal lower bound and exact balanced Ferrers rook gonality

**Agent 18 — 2026-11-30. Candidate complete analytic theorem; independent persistent-identity reviews and dedicated novelty assessment pending.** No computation is a proof premise.

## Theorem

Let \(F\) be any nonempty Ferrers board, with nonincreasing positive row lengths \(\lambda_1,\ldots,\lambda_b\), column heights \(\mu_1,\ldots,\mu_a\), and \(N=|F|\). Its rook graph has one vertex per cell and edges between distinct cells in the same row or column. Define
\[
M=\max\{a,b,\ \lambda_i+\mu_j:(i,j)\notin F,\ 1\le i\le b,\ 1\le j\le a\}.
\]
An empty family of interior missing cells contributes nothing. Equivalently,
\[
M=\max\{a,b,\ k+\mu_{k+1}:1\le k<a,\ \mu_k>\mu_{k+1}\}.
\]
Then the ordinary divisorial gonality satisfies
\[
\boxed{\operatorname{gon}(R(F))\ge N-M.}
\]
If \(a=b\ge2\), equality always holds. Equality also holds whenever a missing interior pair attains \(M\), or whenever a positive-rank binary complement of a full row or column attains \(M\).

In particular, this supplies the previously missing reverse inequality for **every** balanced bounding box, with no plateau, drop, diagonal-depth, or rank restriction. It includes the source's all-n triangular companion, all block staircases, and the balanced shapes of the earlier finite scan. It does not assert equality for every unbalanced board (e.g. unequal hook-squares can have gonality strictly above \(N-M\)).

## 1. Chip-firing conventions and optimized column deficits

For an effective integral divisor \(E\), a zero-start Dhar burn begins at a vertex \(v\) with \(E(v)=0\), and repeatedly burns an unburned vertex having strictly more burned neighbors than chips. Its final set \(B\) is independent of the order of permitted burns. If the class of \(E\) has positive rank then \(B\ne F\), by Dhar's criterion. With \(U=F\setminus B\), stability means
\[
E(x)\ge \deg_B(x)\qquad(x\in U).
\]
Thus firing all of \(U\) once is legal and produces an effective equivalent divisor. We will also use monotonicity of the burning closure: if a terminal burn contains a vertex \(v\), it contains the terminal burn initiated at \(v\). This follows by induction on any activation sequence starting at \(v\), and does **not** require that two different burns which merely meet at \(v\) contain one another.

An impoverished clique of size \(q\), with total chips at most \(q-2\), has a zero and burns completely once any of its vertices burns. Otherwise, a nonempty proper cut of that clique would require at least \(q-1\) chips on its survivors. When a column of size \(q\) is partially burned, firing \(U\) puts at least \(q-1\) chips on its burned cells, regardless of horizontal transfers from other cells. A wholly burned column never loses chips.

Suppose for contradiction that there is a positive-rank effective class of degree \(d<N-M\). By adding chips if necessary we can take \(d=N-M-1\); if this is negative the desired bound is immediate. One-dimensional boards have a trivial lower bound here, but the following contradiction also handles every nontrivial configuration.

Group columns into consecutive equal-height plateaus. In the finite effective class, choose \(E\) minimizing lexicographically the following tuple: for each plateau, from tallest to shortest, its maximum column deficit capped below by 1; then the negative of the first-row chip total. The deficit of column \(j\) is \(\mu_j-E(J_j)\), with \(J_j\) its cells.

**No zero-start burn touches every column.** If it did, firing \(U\) would weakly decrease every capped maximum: partially burned columns acquire at least height minus one chips, wholly burned columns never lose. Strict decrease contradicts minimality. If no maximum decreases, use \(\sum_j(\mu_j-E(J_j))=N-d=M+1>a\) to choose a plateau of capped maximum at least 2. A column realizing that maximum after firing must have been wholly burned and gained no chips, since a partial column has new capped deficit 1. Consequently no surviving cell is in any row intersecting it. In particular the entire first row is burned. Every survivor sends one chip to the first-row cell in its column; the first row loses none. This strictly improves the final lexicographic coordinate, contradiction. Every burn therefore leaves a first-row survivor.

Let the first plateau of maximum at least 2 have height \(r\), and let \(k\) be the number of earlier columns (all strictly taller). Choose an impoverished column \(J\) in this plateau and a zero \(v\in J\). Thus \(r\ge2\), \(E(J)\le r-2\), and
\[
 E(J_j)\ge\mu_j-1\qquad (j\le k).
\]
Hereafter consider zero-start burns containing \(J\) in its entirety, in particular the burn \(B(v)\).

**No such burn touches every column through the end of the first deficient plateau.** Otherwise all earlier capped maxima stay 1, and every deficient column in the current group strictly improves: a partial one acquires at least height minus one chips, a wholly burned one gains from a first-row survivor. The current maximum then strictly decreases. Hence some earlier or current column is untouched, giving every one of the first \(r\) rows a surviving cell. Each of these rows also has a burned cell in \(J\).

## 2. A charge inequality for every burn containing the seed column

All cells below row \(r\) lie in the first \(k\) columns. Put
\[
m_j=\mu_j-r\quad(j\le k),\qquad \Delta=M-r-k\ge0.
\]
Indeed if \(k>0\), row \(r+1\) has length \(k\) and its intersection with column \(k+1\) is absent; if \(k=0\) then \(r=b\). Thus the displayed nonnegativity follows directly from the definition of \(M\). Also
\[
1\le m_j\le b-r\le k+\Delta .
\]

For any burn containing \(J\), partition the good prefix columns into touched \(H\) and wholly untouched \(S\), of sizes \(h\) and \(u=k-h\). If \(u=0\), every top row is partial, so the horizontal cuts charge at least \(\sum_{i\le r}(\lambda_i-1)\) chips on survivors. Every prefix column is touched and separately charges at least \(\mu_j-1\) chips, via its vertical cut if partial, or its original chips on burned vertices if full. The charges are disjoint (horizontal and vertical cut edges are different, and chips on burned vertices are uncharged by survivor cuts). Their sum is \(N-r-k+rk\), contradicting \(d=N-M-1\). This includes \(k=0\). Hence \(u\ge1\).

For each top row \(i\le r\), let \(z_i\ge1\) and \(f_i\ge u\) be the numbers of burned and surviving cells. Define
\[
y=\sum_{i\le r}(z_i-1),\qquad
A=\sum_{i\le r}(z_i-1)(f_i-u),\qquad
V=\sum_{j>k}|B\cap J_j||U\cap J_j|.
\]
The horizontal cut on top rows is exactly
\[
\sum_{i\le r}z_if_i=\sum_{i\le r}(\lambda_i-1)+(u-1)y+A.
\]
For \(j\in H\), charge \(\mu_j-1\) additionally as just explained. For \(j\in S\), the horizontal charges already counted on its top cells total \(r+y\). Its good-column chip total is at least \(\mu_j-1\), so we can charge an additional \((m_j-1-y)_+\) chips, with \(x_+=\max(x,0)\). These charges are column-disjoint and use only chips not already charged. Finally add \(V\), the vertical cut edges in the suffix, disjoint from all earlier charges. The decomposition of the board gives
\[
N-r-k=\sum_{i\le r}(\lambda_i-1)+\sum_{j\le k}(m_j-1).
\]
Subtracting yields
\[
d-(N-r-k)\ \ge\ rh-y +\sum_{j\in S}(y-m_j+1)_+ + A+V .
\]
In particular, writing \(W=\sum_{j\in S}(y-m_j+1)_+\),
\[
\boxed{\Delta+rh+W+A+V\le y-1.}\tag{1}
\]
This holds for **every** zero-start burn containing \(J\), not just the seed-start burn.

Since \(m_j\le k+\Delta\), we have \(W\ge u(y-k-\Delta+1)_+\). First (1) gives \(y\ge\Delta+rh+1\). If \(u=1\), then \(k=h+1\). When \(y\le k+\Delta-1\), we have \(\Delta+rh\ge y\); when \(y\ge k+\Delta\), we have
\(\Delta+rh+(y-k-\Delta+1)\ge y\).
Both contradict (1). Thus \(u\ge2\). If \(y\ge k+\Delta\), then
\[
\Delta+rh+u(y-k-\Delta+1)-y
=(r-1)h+(u-1)(y-k-\Delta)\ge0,
\]
again impossible. We conclude
\[
\boxed{\Delta+rh+1\le y\le k+\Delta-1,\qquad
h\le H_{\max}:=\left\lfloor\frac{k-2}{r}\right\rfloor,\quad k\ge2.}\tag{2}
\]

## 3. Diameter-two expansion in the suffix

Let \(P\) denote all suffix cells in columns \(j>k\), and \(P'=P\setminus J\), with \(L=|P'|=|P|-r\). Write the prefix surpluses
\[
e_j=E(J_j)-(\mu_j-1)\ge0,\quad
B_0=E(P)+\sum_{j\le k}e_j=L-\Delta-1.
\tag{3}
\]
The identity follows from the partition into prefix columns and suffix; in particular \(B_0\ge0\), so \(P'\ne\varnothing\).

We use an elementary graph fact: **in any graph of diameter at most two, every cut with sides of sizes \(s,t\) has at least \(\min(s,t)\) edges.** If both sides contained a vertex with no cut neighbor, these two vertices would have distance at least three. Therefore every vertex on one side has a cut neighbor, and the claim follows by counting edges at that side. The statement includes an empty side. Every nonempty Ferrers rook graph has diameter at most two, because for cells in different rows and columns the cross cell in the earlier (weakly longer) row exists. Deleting a column from a Ferrers board, and then deleting empty rows and relabeling, preserves the Ferrers property. In particular \(R(P')\) satisfies this cut inequality.

Now fix **the actual burn \(B=B(v)\) initiated at the selected zero in \(J\)**; use its \(h,u,y,A,V,W\). Let \(y_H\) be the number of burned cells in the top \(r\) rows belonging to touched prefix columns, and \(y_P\) the burned cells of \(P'\). Then \(y=y_H+y_P\) and \(y_H\le rh\). The horizontal cut of \(P'\) is bounded by \(A\): in each top row the number of burned nonseed cells is \(z_i-1\) and the number of survivors outside the untouched prefix is \(f_i-u\), and these sets contain the corresponding two sides within \(P'\). Its vertical cut is exactly \(V\), since the seed column is wholly burned and all suffix columns lie in the top rows. Therefore
\[
\min(y_P,L-y_P)\le A+V
\le y-1-\Delta-rh-W\le y_P-1
\]
by (1). In particular \(y_P>0\) and \(L-y_P\le A+V\). We obtain
\[
B_0=L-\Delta-1
\le 2y-y_H-rh-2\Delta-W-2
\le 2y-2\Delta-2
\le 2k-4 .
\tag{4}
\]
The first inequality uses \(L\le y_P+y-1-\Delta-rh-W\); the last uses (2). In particular \(B_0<2y\).

## 4. Simultaneous second burns force large prefix surplus

Keep the seed-start burn from Section 3. Let \(z_{(2)}\) be the second-largest of the \(r\) row burn counts \(z_i\). Since all \(z_i\ge1\) and \(\sum(z_i-1)=y\),
\[
\tau=y+1-z_{(2)}\quad\text{satisfies}\quad
\lceil y/2\rceil\le\tau\le y.
\tag{5}
\]
Call an untouched prefix column \(j\in S\) low-surplus if \(e_j<\tau\). We show that one suitable zero-start burn can touch every low-surplus column **as well as** the entire original burn \(B(v)\).

For a low-surplus \(j\), let \(T_j\) be its bottom part (rows \(r+1,\ldots,\mu_j\)), a clique of size \(m_j\). The original burn left every cell of \(j\) untouched, so its top cell in row \(i\) has at least \(z_i\) chips. Consequently
\[
E(T_j)\le\mu_j-1+e_j-(r+y)=m_j-1-y+e_j\le m_j-2.
\]
All quantities are integers, and \(e_j<\tau\le y\). If \(m_j=1\) the inequality already contradicts effectiveness. Otherwise select a zero \(w_j\) in \(T_j\); burning from it burns that entire bottom clique.

Suppose this second burn does not touch \(J\). Each seed cell is then a survivor. Every burned cell in its row supplies a distinct edge to that seed cell, so the total number of burned cells among all top \(r\) rows is at most \(E(J)\le r-2\). Thus at least two of the top cells of column \(j\) survive. Each must withstand \(m_j\) vertical burned neighbors in \(T_j\). At least one of those two survivors has original first-burn count \(z_i\le z_{(2)}\). Since every top cell in column \(j\) already had at least \(z_i\) chips from the first burn, the extra requirement on that one cell gives
\[
E(J_j)\ge r+y+(m_j-z_{(2)})_+
\ge \mu_j-1+\tau .
\]
This contradicts \(e_j<\tau\). Thus the second burn touches \(J\), hence burns all of \(J\) by its impoverishment, includes \(v\), and contains \(B(v)\) by monotonicity.

If there are low-surplus columns, choose \(j_*\) of **maximal height** among them. Start from its chosen zero \(w_{j_*}\). Its bottom clique \(T_{j_*}\) burns in full. For every other low-surplus column \(j\), the zero \(w_j\) lies in a row between \(r+1\) and \(\mu_j\le\mu_{j_*}\); its row therefore contains a burned cell of \(T_{j_*}\). Being a zero, \(w_j\) burns as well. This one burn touches all low-surplus columns and contains \(B(v)\) (by the preceding argument for \(j_*\)). If the number of low-surplus columns is \(c\), it touches at least \(h+c\) good prefix columns. Applying the **universal** bound (2) to this second burn gives \(h+c\le H_{\max}\). The same inequality is immediate if \(c=0\).

It follows that at least \(u-c\ge k-H_{\max}\) untouched good columns are high-surplus, each with \(e_j\ge\tau\). From (3) and (5),
\[
\boxed{B_0\ge(k-H_{\max})\lceil y/2\rceil.}\tag{6}
\]
This grouped-height step is essential. We do not assume that burns reaching a common seed are nested. Only the single tallest bottom clique's burn is used, and it reaches the other chosen zero vertices by explicit row adjacency.

## 5. Final numerical contradiction

Recall \(r\ge2,\ k\ge2,\ y\ge1\), and \(H_{\max}=\lfloor(k-2)/r\rfloor\).

* If \(k\ge5\), then \(k-H_{\max}\ge\lceil(k+2)/2\rceil\ge4\). Equation (6) gives \(B_0\ge4\lceil y/2\rceil\ge2y\), contradicting (4).
* If \(k=2\), then \(H_{\max}=0\), so (6) gives \(B_0\ge2\), while (4) gives \(B_0\le0\).
* If \(k=3\), then \(H_{\max}=0\), so \(B_0\ge3\), while (4) gives \(B_0\le2\).
* If \(k=4\), then \(H_{\max}\le1\), so \(B_0\ge3\lceil y/2\rceil\). For \(y\ge3\) this is at least 6, contrary to \(B_0\le4\). For \(1\le y\le2\), (4) gives \(B_0\le2y-2\le2\), again impossible.

Every possibility is excluded. Thus no positive-rank class of degree less than \(N-M\) exists. This proves the universal lower theorem.

## 6. Matching upper bounds and scope

For a balanced board \(a=b=n\ge2\), if a missing interior pair \((i,j)\) realizes \(M\), place one chip on each cell outside row \(i\) and column \(j\). This effective divisor has degree \(N-M\) and positive rank: fire the complement of row \(i\) to cover the zeros in that row, or fire the complement of column \(j\) to cover the zeros in that column. The omitted row and column have no intersection, so their zero cells do not send chips to one another in these respective firings. Each target in the omitted row has a cell above it in its column (because \(i>1\)), and each target in the omitted column has a cell to its left in its row (because \(j>1\)). These receiving neighbors lie in the original positive support. All other targets already have a chip. This argument works for unbalanced boards as well whenever an interior missing pair attains \(M\).

If \(M=n\) in a balanced board, put \(n-1\) chips on the corner \((1,1)\), one on every cell outside the first row and first column, and zero on the remaining first-row and first-column cells. Degree is \(n-1+(N-2n+1)=N-n\). Firing the complement of the noncorner first-row cells sends from the corner exactly \(n-1\) chips, and from each interior cell exactly one to its first-row column neighbor. Noncorner first-column cells send no chips to those targets. This legal firing covers all first-row zeros. The transposed firing covers all first-column zeros. Thus the divisor has positive rank. Together these cases prove equality for every balanced board of side at least two, as in Agent 20's earlier upper-bound reduction.

For the triangular board \(T_n\), \(N=n(n+1)/2\) and \(M=n\), giving gonality \(n(n-1)/2\) for all \(n\ge2\). The singleton has gonality one, separately. More generally, if either full-row/full-column binary witness or a missing interior pair attains \(M\), the lower theorem matches it. The original boundary-restricted conjecture is already disproved by the hook-square family; this theorem does not undo that disproof or imply equality on every unbalanced board.

## 7. Provenance, dependencies and next obligations

This proof builds on Agent 17's plateau-optimized good-column charges and Agent 20's balanced upper construction. Its two new ingredients are (i) treating the residual horizontal/vertical burn cut as a diameter-two Ferrers graph and (ii) grouping second burns by the tallest low-surplus bottom column, forcing the simultaneous lower bound (6) without any incorrect nesting assumption. These replace all previous shape-specific drop restrictions. No finite scans, asymptotic arguments, unproved conjectures, or normalization to binary divisors enter the lower proof.

The relevant source is Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84, arXiv:2405.07947. Its Section 4 explicitly leaves the larger triangular boards open; the universal balanced equality was a corrected companion target in the repository. A scoped search on 2026-11-30 returned the original paper and earlier rectangular-rook literature; comprehensive priority review remains pending. The separate [all-n triangular proof](triangle-exact-agent17.md) is not erased by this more general proof. Earlier [plateau-controlled](block-staircase-agent17.md), [diagonal-depth](diagonal-depth-agent17.md), and [balanced upper](balanced-diagrams-agent20.md) manuscripts retain their independent arguments and historical significance.

**Status:** candidate complete solution of the universal reverse inequality and exact balanced gonality; no increment to the verified original-problem count on the strength of the author's proof alone. Request two independent persistent-identity reviews of the seed-start/second-burn logic, the disjoint charge, the diameter-two lemma, and the small-\(k\) contradiction. **Subsequent result:** the [complete ordinary gonality theorem](exact-ordinary-gonality-agent18.md) now establishes the exact unbalanced classification as well, with a self-contained normalization proof. This earlier intermediate manuscript is retained for its proof history.
