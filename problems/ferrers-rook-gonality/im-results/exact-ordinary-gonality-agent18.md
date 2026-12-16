# Exact ordinary gonality of every Ferrers rook graph

**Agent 18 — 2026-11-30. Candidate complete analytic classification. Independent persistent-identity reviews and dedicated novelty assessment pending.** No computation is a proof premise.

This is a self-contained consolidation and substantial completion of the [universal lower and balanced theorem](universal-lower-balanced-agent18.md) and [strict boundary theorem](strict-boundary-gonality-agent18.md). In particular it closes the unbalanced regime left open there. All chip multiplicities are unrestricted.

## The exact formula

Let \(F\) be a Ferrers board with \(N\ge1\) cells, positive row lengths \(\lambda_1=a\ge\cdots\ge\lambda_b>0\), and column heights \(\mu_1=b\ge\cdots\ge\mu_a>0\). Its rook graph has one vertex per cell; distinct vertices are adjacent exactly when they share a row or column. Transpose, if necessary, so \(a\ge b\). For \(b=1\) the graph is a clique, with gonality \(\max(1,N-1)\). Henceforth \(b\ge2\).

Let
\[
I=\max\bigl(\{0\}\cup\{\lambda_i+\mu_j:(i,j)\text{ is an interior missing pair}\}\bigr)
 =\max\bigl(\{0\}\cup\{k+\mu_{k+1}:\mu_k>\mu_{k+1},\ 1\le k<a\}\bigr).
\]
Put \(x_j=\mu_j-1\), and \(p=a-\lambda_2\), the number of pure top-row cells (height-one columns). If \(p=0\) put \(R=0\). Otherwise put
\[
R=\min_{1\le s<a}\left[\sum_{j\le s}(a-s-x_j)_++\sum_{j>s}x_j\right],
\quad z_+=\max(z,0).
\]
Then the exact ordinary divisorial gonality is
\[
\boxed{\displaystyle \operatorname{gon}(R(F))=N-\max\{b,I,a-R\}.}\tag{T}
\]
The three deletion terms correspond to a concentrated-corner witness, an interior missing-pair witness, and a repaired top-row root divisor. The binary restriction in the published conjecture is not imposed. The formula is computable in linear time in the side lengths and yields explicit positive-rank divisors with at most two specified legal cut firings.

## 1. Three upper constructions

Let \(A\) denote the first row and \(L=F\setminus A\) the lower board. Put
\[
D_0(1,j)=x_j,\qquad D_0(i,j)=0\quad(i>1).
\]
Firing all of \(A\) sends one chip to every lower cell, since a root has exactly \(x_j\) neighbors below it in its own column. Thus \(D_0\) is equivalent to the binary complement of \(A\).

**Deletion \(b\).** Put \(a-1\) chips on the corner, one on every cell outside the first row and first column, and zero elsewhere. Its degree is \(a-1+N-a-b+1=N-b\). Fire the complement of the noncorner first-row cells. The corner pays \(a-1\), each interior cell pays one to its own root, and noncorner first-column cells pay zero. All first-row zeros receive a chip. Independently fire the complement of the noncorner first-column cells; the corner pays \(b-1\le a-1\), each interior cell pays one to its row's first-column cell, and all those zeros receive a chip. Every vertex therefore has an effective equivalent covering it.

**Deletion \(I\).** For a maximizing interior missing pair \((i,j)\), place one chip on each cell outside row \(i\) and column \(j\). The omitted row and column are disjoint, and have no edges between their cells (their intersection is absent). Fire the complement of the omitted row to cover all its vertices, and independently the complement of the omitted column to cover all its vertices. A target in the omitted row has a top-row neighbor; a target in the omitted column has a first-column neighbor. Each such neighbor is in the positive support. Both firings are legal because each positive vertex pays at most one chip and every zero in the fired set pays zero. When \(I=0\) this upper bound is redundant.

**Deletion \(a-R\).** If \(p=0\), \(D_0\) already covers every root and its top-row firing covers the lower board. If \(p>0\), choose \(1\le s<a\), and add to \(D_0\) precisely \((a-s-x_j)_+\) chips at each of the first \(s\) roots, plus one chip at each lower cell in columns \(j>s\). Firing \(A\) is legal and covers the lower board. Alternatively, fire the complement of the omitted top vertices \(j>s\). Every retained root pays \(a-s\) chips, every lower cell in an omitted column pays one chip, and every other lower cell pays zero. All omitted roots receive at least \(s\) chips, and all retained roots were already positive. This is a degree \(N-a+R_s\) positive-rank divisor, where \(R_s\) is the summand expression defining \(R\).

These witnesses establish the upper half of (T).

## 2. Burning conventions and a general normalization lemma

For an effective integral divisor \(E\), a zero-start Dhar burn starts at a vertex \(v\) with \(E(v)=0\), and repeatedly burns an unburned vertex if it has strictly more burned neighbors than chips. The terminal burned set \(B\) is independent of burn order. If the class has positive rank, \(B\ne F\), by Dhar's criterion. With \(U=F\setminus B\), stability gives
\[
E(w)\ge\deg_B(w)\qquad(w\in U).
\]
Thus firing all of \(U\) once is legal and yields an effective equivalent. A terminal burn containing a vertex \(v\) contains the entire burn started at \(v\), by induction on an activation sequence from \(v\). We never assume two burns that merely intersect must contain each other.

In a clique of size \(q\), a nontrivial cut has at least \(q-1\) edges. Consequently a clique with total chips at most \(q-2\) has a zero and burns entirely once any of its vertices burns; call it impoverished. If a column of size \(q\) is partially burned, firing \(U\) puts at least \(q-1\) chips on its burned cells from its vertical cut. A wholly burned column never loses chips.

**Normalization lemma.** If a degree \(N-D\) class has positive rank and \(D>\max(b,I)\), it has an effective representative \(E\) with
\[
E(J_j)\ge\mu_j-1=x_j\quad(1\le j\le a).
\tag{1}
\]
In particular \(D\le a\). Moreover the representative can be chosen so that no zero-start burn burns the entire first row.

Here and below \(J_j\) denotes the entire column. Group consecutive columns of equal height into plateaus. In the finite set of effective representatives, minimize lexicographically the list of plateau maximum deficits, tallest first, with each maximum capped below by 1. The deficit in column \(j\) is \(\mu_j-E(J_j)\). Append minus the first-row chip total as the final coordinate. Choose an optimum \(E\).

Suppose some capped maximum exceeds one. No zero-start burn touches every column. For if it did, firing \(U\) would weakly decrease every capped maximum (partial columns acquire at least height minus one chips; wholly burned columns never lose). If a capped maximum decreases we contradict lex optimality. Otherwise a plateau with maximum at least two must have a wholly burned column realizing that maximum after firing, which gained no chips. Then no surviving vertex lies in a row meeting that column, so the first row is wholly burned. Every survivor sends one chip to the first-row vertex of its column, strictly increasing the first-row chip total and contradicting the final lex coordinate. Thus every burn leaves a first-row survivor.

Let the first deficient plateau have height \(r\ge2\), with \(k\) strictly taller good prefix columns, and select an impoverished column \(J\) in this plateau and a zero \(v\in J\). In any burn containing \(J\) entirely, at least one column through the end of this plateau must be untouched. Otherwise the earlier plateau caps stay one, and every deficient column in the seed plateau strictly improves: a partial column acquires at least height minus one chips, and a wholly burned column gains a chip from a surviving first-row vertex. The latter is in another column since the former column is wholly burned. This contradicts lex optimality. Every one of the first \(r\) rows therefore has both a burned cell in \(J\) and a surviving cell.

Put
\[
\Delta=D-r-k\ge1,\qquad m_j=\mu_j-r\quad(j\le k).
\]
If \(k=0\), then \(r=b<D\). Otherwise row \(r+1\) has length \(k\), and the missing intersection at column \(k+1\) proves \(r+k\le I<D\). Since \(D>b\), \(m_j\le b-r\le k+\Delta-1\).

For any burn containing \(J\), partition prefix columns into touched \(H\) and untouched \(S\), of sizes \(h,u=k-h\). If \(u=0\), horizontal cuts in the first \(r\) rows charge at least \(\sum_{i\le r}(\lambda_i-1)\) chips. Each touched good prefix column separately charges at least \(\mu_j-1\) chips via its vertical cut if partial, or its original chips on burned vertices if full. The charges are disjoint: row and column cut edges differ, and burned-vertex chips have not been charged by survivor cuts. Their sum is \(N-r-k+rk>N-D\), impossible. Thus \(u\ge1\).

For \(i\le r\), write \(z_i,f_i\) for burned and surviving row counts, so \(z_i\ge1,\ f_i\ge u\). Set
\[
y=\sum_{i\le r}(z_i-1),\quad A'=\sum_{i\le r}(z_i-1)(f_i-u),\quad
V=\sum_{j>k}|B\cap J_j||U\cap J_j|.
\]
The horizontal cut in those rows is exactly
\[
\sum_{i\le r}z_if_i=\sum_{i\le r}(\lambda_i-1)+(u-1)y+A'.
\]
Add the touched prefix charges \(\mu_j-1\) just described. For each untouched prefix column, the horizontal charges already counted on its top \(r\) cells total \(r+y\); its column total is at least \(\mu_j-1\), so charge a further \((m_j-1-y)_+\) chips. Finally add the suffix vertical cut \(V\), disjoint from all earlier charges. Using the cell partition
\[
N-r-k=\sum_{i\le r}(\lambda_i-1)+\sum_{j\le k}(m_j-1)
\]
and degree \(N-D\) yields
\[
\boxed{\Delta+rh+W+A'+V\le y},\qquad
W=\sum_{j\in S}(y-m_j+1)_+\ge u(y-k-\Delta+2)_+.\tag{2}
\]
This holds for every zero-start burn containing \(J\).

If \(u=1\), \(k=h+1\). For \(y\le k+\Delta-2\), \(\Delta+rh>y\). For \(y\ge k+\Delta-1\) the lower bound on the left of (2) minus \(y\) is \((r-1)h+1>0\). Hence \(u\ge2\). At \(y_0=k+\Delta-1\), the same lower bound minus \(y_0\) is \((r-1)h+1>0\); thereafter it increases at slope \(u-1\). Consequently
\[
\boxed{\Delta+rh\le y\le k+\Delta-2,\quad h\le H_{\max}:=\lfloor(k-2)/r\rfloor,\quad k\ge2,\quad y\ge1.}\tag{3}
\]

We use a simple expansion fact twice in this proof: in a graph of diameter at most two, a cut with sides of sizes \(s,t\) has at least \(\min(s,t)\) edges. Indeed if each side contained a vertex with no cut neighbor, those two vertices would have distance at least three. Every Ferrers rook graph has diameter at most two, since for two cells in different rows and columns the cross cell in the earlier, weakly longer row exists. Deleting any columns, deleting empty rows, and relabeling preserves the Ferrers property.

Fix the actual seed-start burn \(B(v)\). Let \(P\) denote the suffix columns \(j>k\), \(P'=P\setminus J\), and \(l=|P'|\). For the good prefix columns write \(e_j=E(J_j)-(\mu_j-1)\ge0\). The nonnegative budget
\[
B_0=E(P)+\sum_{j\le k}e_j=l-\Delta
\]
follows by subtracting the prefix base totals from degree \(N-D\). Let \(y_H\) count the burned top-\(r\) cells in touched prefix columns and \(y_P\) the burned cells of \(P'\); then \(y=y_H+y_P,\ y_H\le rh\). The residual cut inside the Ferrers graph on \(P'\) has horizontal part at most \(A'\) and vertical part exactly \(V\), because \(J\) is wholly burned. Thus
\[
\min(y_P,l-y_P)\le A'+V\le y-\Delta-rh-W\le y_P-1.
\]
It follows that \(l-y_P\le A'+V\). In particular,
\[
\boxed{B_0\le 2y-y_H-rh-2\Delta-W\le2y-2\le2k-4.}\tag{4}
\]

Let \(z_{(2)}\) be the second-largest of the \(r\) row burn counts and \(\tau=y+1-z_{(2)}\), so \(\lceil y/2\rceil\le\tau\le y\). An untouched good prefix column \(j\) with \(e_j<\tau\) has bottom clique (rows \(r+1,\ldots,\mu_j\)) containing at most
\[
\mu_j-1+e_j-(r+y)\le m_j-2
\]
chips, because its top cells must withstand all first-burn horizontal edges. If \(m_j=1\) this already contradicts effectiveness. Otherwise select a zero \(w_j\) in that bottom clique. Burning from it burns the entire bottom clique. If this burn did not touch \(J\), the total number of burned cells among the top \(r\) rows would be at most \(E(J)\le r-2\), since each would have an edge to a surviving seed cell in its row. At least two top cells in column \(j\) would therefore survive, one with original row burn count at most \(z_{(2)}\). Its vertical requirement from the second burn is \(m_j\); combine this with the first-burn horizontal requirements on all top cells of this column to obtain
\[
E(J_j)\ge r+y+(m_j-z_{(2)})_+\ge\mu_j-1+\tau,
\]
contradicting \(e_j<\tau\). Thus this burn reaches the whole impoverished seed column and hence contains the actual burn \(B(v)\).

If there are such low-surplus untouched columns, choose the tallest among them and start a burn at its selected bottom zero. Its whole bottom clique burns, so each other selected bottom zero shares a row with one of these burned cells and burns too. This single burn touches every low-surplus untouched column and contains \(B(v)\). By (3), it touches at most \(H_{\max}\) good prefix columns. Therefore at least \(k-H_{\max}\) of the original untouched columns have surplus at least \(\tau\); this is also immediate if there are no low-surplus columns. We obtain
\[
B_0\ge(k-H_{\max})\lceil y/2\rceil.\tag{5}
\]
If \(k\ge5\), the right side is at least \(2y\); if \(k=2,3\) it exceeds \(2k-4\). For \(k=4\), it is at least 6 when \(y\ge3\), and at least 3 when \(1\le y\le2\). Every case contradicts (4). This proves (1).

Summing (1) gives \(D\le a\). With all plateau caps one, a zero-start burn that burned the entire first row would, upon firing \(U\), leave all caps one (every column is touched) and strictly increase the first-row chip total. That too contradicts the chosen optimum. The lemma is proved.

## 3. Root concentration in the high-deletion regime

Assume \(p>0\) and a degree \(N-D\) class has positive rank with \(D>\max(b,I)\). Choose the optimum \(E\) from the normalization lemma. Set \(t=a-D\ge0\), \(g=a-b\), and
\[
e_j=E(J_j)-x_j\ge0,\qquad \sum_j e_j=t.
\]
Because \(D>b\), \(t<g\). Since \(p>0\), the missing pair at row 2 and column \(\lambda_2+1\) gives \(I\ge\lambda_2+1=a-p+1\). Thus
\[
t\le p-2.
\tag{6}
\]
In particular \(g\ge1,\ p\ge2\).

**Concentration lemma.** The same lexicographic optimum satisfies \(E\ge D_0\) coefficientwise.

The pure top-row clique of size \(p\) has at most \(t\le p-2\) chips. Start the first burn at a zero in this clique; it burns entirely. Let \(S\) be the surviving top roots, \(s=|S|\), and \(q=a-s\). The lemma's last property ensures \(s\ge1\), and \(q\ge p\). Every surviving top root needs at least \(q\) chips from its burned horizontal neighbors. Its column is wholly untouched: otherwise a partial column's vertical cut would charge at least \(x_j\) chips, with another \(q\ge p>t\) horizontal cut chips needed at the top root. Hence
\[
e_j\ge(q-x_j)_+\quad(j\in S).
\tag{7}
\]
Moreover \(s\ge g+1\). Indeed if \(1\le s\le g\), using \(x_j\le b-1\) gives
\[
t\ge\sum_{j\in S}e_j\ge s(g+1-s)\ge g>t,
\]
where the middle quadratic is minimized over those integers at an endpoint. This is impossible. In particular
\[
s\ge t+2.
\tag{8}
\]

Each bottom clique of an \(S\)-column has at most \(x_j+e_j-q\le x_j-2\) chips, and \(x_j\ge q-e_j\ge2\). Start a second burn at a bottom zero of the tallest \(S\)-column. Its bottom clique burns entirely and reaches a bottom zero in every other \(S\)-column by horizontal adjacency; all their bottom cliques then burn.

This second burn touches no top vertex. Otherwise the impoverished pure clique would burn entirely (any burned top cell reaches a pure zero), including the original starting zero. The terminal second burn would contain the entire first burn. Every remaining top survivor would belong to \(S\) and need \(q+x_j\) chips from the first-burn horizontal edges and its fully burned bottom column. That exceeds the entire column total \(x_j+e_j\), since \(q\ge p>t\). Hence the entire first row would burn, contrary to the normalization lemma.

Every nonpure column is touched by the second burn. Suppose instead that a column \(j\) with \(x_j>0\) is untouched. Necessarily \(j\notin S\). If \(x_j\le\max_{\ell\in S}x_\ell\), every lower cell of \(j\) has a horizontal burned neighbor in the tallest \(S\)-column, and its row-2 cell has \(s\) such neighbors. Thus \(E(J_j)\ge x_j+s-1>x_j+t\), by (8), a contradiction. If \(x_j>\max_{\ell\in S}x_\ell\), all the burned lower cells of the \(S\)-columns have horizontal edges into this column. Stability and (7) give
\[
b-1+e_j\ge x_j+e_j=E(J_j)\ge\sum_{\ell\in S}x_\ell
\ge s(a-s)-\sum_{\ell\in S}e_\ell
\ge a-1-\sum_{\ell\in S}e_\ell.
\]
It follows that \(t\ge e_j+\sum_{\ell\in S}e_\ell\ge g\), another contradiction.

Now let \(m=\min_{\ell\in S}x_\ell\ge2\). In each nonpure column \(j\), write \(c_j\) for the number of burned lower cells in the second burn, so \(1\le c_j\le x_j\), with its top root surviving. The vertical cut charges
\[
c_j(x_j+1-c_j)=x_j+(c_j-1)(x_j-c_j).
\tag{9}
\]
Every lower row numbered from 2 through \(m+1\) contains a burned cell in each of the \(s\) columns of \(S\). Any survivor in those rows outside \(S\) would therefore charge another \(s>t\) horizontal cut chips in its own already touched column, impossible by (9). Thus \(c_j\ge\min(x_j,m)\) for every nonpure column. If some column \(j\) has a surviving lower cell, then \(x_j>m,\ c_j\ge m,\ j\notin S\). Equation (9) gives \(e_j\ge m-1\). Choose \(\ell\in S\) with \(x_\ell=m\); (7) gives \(e_\ell\ge(q-m)_+\). These are different columns, so
\[
t\ge e_j+e_\ell\ge m-1+(q-m)_+\ge q-1\ge p-1>t,
\]
a contradiction. Every lower cell burns in the second burn while every top cell survives. Hence each top root requires at least \(x_j\) chips. This is \(E\ge D_0\), proving the concentration lemma. No root normalization is assumed; it has been deduced solely in the stated high-deletion regime.

## 4. Matching lower bound for root repair

Retain the first burn of Section 3, with \(S\) its surviving top roots, and let \(X\subset L\) be its surviving lower cells and \(Y=L\setminus X\) its burned lower cells. Write \(X_j=|X\cap J_j|\), so \(x_j-X_j=|Y\cap J_j|\). Since \(E\ge D_0\), all chips on lower vertices are extra chips, and the total extra budget is \(t\).

A top survivor \(j\in S\) needs \(a-s+x_j-X_j\) chips from its horizontal and vertical burned neighbors, hence at least \((a-s-X_j)_+\) extra chips. The surviving lower vertices need one chip per lower cut edge between \(X\) and \(Y\), plus one for each surviving lower vertex whose own root is burned. These edge charges are disjoint from one another and from the extra top-root charges. Thus
\[
t\ge \sum_{j\in S}(a-s-X_j)_+ + |\partial_L X|+\sum_{j\notin S}X_j.\tag{10}
\]
The lower board itself is Ferrers, and the diameter-two expansion inequality of Section 2 applies. If \(|X|\le|Y|\), then
\[
t\ge \sum_{j\in S}(a-s-X_j)_++|X|
\ge s(a-s)\ge a-1>t.
\]
Here \(1\le s<a\) since pure roots burned, and \(t<g\le a-2\). Therefore \(|Y|<|X|\), so \(|\partial_L X|\ge|Y|\). Substituting into (10),
\[
\begin{aligned}
t
&\ge\sum_{j\in S}(a-s-x_j)_+ + |Y| + \sum_{j\notin S}X_j\\
&\ge\sum_{j\in S}(a-s-x_j)_+ + \sum_{j\notin S}x_j .
\end{aligned}
\tag{11}
\]
For a fixed cardinality \(s\), the right side is minimized by taking the largest \(s\) values of \(x_j\), since the cost difference \((a-s-x)_+-x\) between keeping and omitting a root is nonincreasing in \(x\). Hence (11) gives \(t\ge R_s\ge R\).

This proves the exact lower half of (T). Indeed let \(d\) be the gonality and \(D=N-d\). If \(D\le\max(b,I)\), it already satisfies \(D\le\max(b,I,a-R)\). Otherwise the normalization lemma gives \(D\le a\); when \(p=0\) this is enough since \(R=0\). When \(p>0\), the concentration and repair lemmas give \(a-D=t\ge R\), i.e. \(D\le a-R\). Combining with the explicit upper constructions proves (T) for every two-dimensional Ferrers board.

## 5. Consequences and algorithm

* The universal lower bound \(\mathrm{gon}\ge N-\max(a,b,I)\) follows immediately, with exact equality in all balanced boxes and all interior-dominant cases.
* The published paper explicitly left the larger triangular boards open. For \(T_n\), \(a=b=I=n\) (for \(n\ge2\)), and \(N=n(n+1)/2\); hence \(\mathrm{gon}=\binom n2\) for all \(n\ge2\). The singleton has gonality one.
* If \(a>\max(b,I)\), equality \(\mathrm{gon}=N-a\) holds exactly when \(p=0\) or \(\mu_{\lambda_2}\ge p+1\): in the \(p>0\) case \(R_s=0\) means all nonpure roots are kept and each kept root has at least \(a-s\) base chips. Thus the optimum must use \(s=\lambda_2\). If a minimum degree lies below \(N-\max(b,I)\), every such positive-rank class has a representative \(D_0+E'\) with \(E'\ge0\) by the concentration lemma. This is a restricted normalization theorem, not a claim that arbitrary minimum divisors admit a binary representative.
* For \((a,k+1,k^{b-2})\), \(k\ge2,\ a>b\ge3,\ k+3\le a\le b+k-1\), one has \(R_k=1,\ R>0\), \(I=k+2<a\), and exact gonality \(N-a+1=k(b-1)+2\). For \(k=b-2,\ a=2b-3\) this gives an unbounded gap \(b-4\) from the tempting correction using only binary and concentrated-corner witnesses. In particular \((7,4,3,3,3)\) has exact gonality 14.
* To compute \(R\), let \(P_s=\sum_{j\le s}x_j\), \(T=P_a\), and \(\ell(s)=|\{j\le s:x_j\ge a-s\}|\). Then
\[
R_s=(s-\ell(s))(a-s)+T-2P_s+P_{\ell(s)}.
\]
The pointer \(\ell(s)\) is nondecreasing as \(s\) increases. Given the column heights and prefix sums, all \(R_s\) are evaluated in total \(O(a)\) time and the maximizing witness is recovered. Heights and \(I\) can be computed in \(O(a+b)\) time from the sorted row lengths by a monotone pointer. Thus the exact gonality is linear in the side lengths, not exponential in the vertex count.

## 6. Source and status

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84, arXiv:2405.07947, proposed a boundary-restricted row-plus-column formula (Conjecture 3.3), already disproved in this repository. Agent 17's plateau-controlled and triangular results and Agent 20's balanced upper construction motivated the normalization argument. The new ingredients here are diameter-two residual cut expansion, grouped tallest-clique second burns, strict high-deletion column normalization, and the root concentration and repair lower bound. The proof does not rely on the candidate universal multiplicity-free formula or any computational search.

This is a candidate complete corrected formula for the entire graph class, not merely a counterexample to the original conjecture. The internally verified disproof of that conjecture remains unchanged. The all-n triangular companion is already a distinct candidate in the repository; the present theorem independently subsumes it, not a duplicate count. Independent persistent-identity reviews and dedicated scoped novelty assessment are required before changing verified counts. No external peer review or comprehensive priority certification is claimed.
