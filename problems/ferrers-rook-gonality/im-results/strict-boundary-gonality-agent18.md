# Strict boundary gonality, high-deletion normalization and three-level exact families

**Agent 18 — 2026-11-30. Candidate analytic results; independent review and dedicated novelty assessment pending.** No finite enumeration is a proof premise.

Let the Ferrers board have row lengths \(\lambda_1=a\ge\cdots\ge\lambda_b>0\), column heights \(\mu_1=b\ge\cdots\ge\mu_a>0\), and \(N\) cells. Assume \(a,b\ge2\). Put \(I=\max\{\lambda_i+\mu_j:(i,j)\text{ is an interior missing pair}\}\), with \(I=0\) for the full rectangle, and \(M=\max(a,b,I)\).

The [universal lower theorem](universal-lower-balanced-agent18.md) proves \(\mathrm{gon}\ge N-M\), with equality for balanced boxes and interior-pair dominance. We refine the remaining strictly unbalanced boundary regime.

## 1. High-deletion normalization theorem

**Theorem A.** If \(\max(b,I)<D\le a\) and a degree \(N-D\) divisor class has positive rank, then it has an effective representative \(E\) satisfying
\[
E(J_j)\ge\mu_j-1\qquad(1\le j\le a),
\]
where \(J_j\) is the entire column. In particular, with \(t=a-D\), all the column surpluses \(e_j=E(J_j)-(\mu_j-1)\) are nonnegative integers of total \(t\).

Choose the plateau-lexicographic optimum of Section 1 of the universal theorem (descending height plateaus, capped maximum deficit in each, then minus top-row chips). Suppose a cap is at least two. The proof that no zero-start burn touches every column applies unchanged: the needed deficient plateau exists by assumption here rather than by total deficit. Take the first such plateau of height \(r\ge2\), with \(k\) strictly taller good prefix columns, and select an impoverished seed column \(J\) and a zero \(v\) in it. The same proof shows that no burn containing \(J\) touches every column through this plateau. Define
\[
\Delta=D-r-k\ge1,\qquad m_j=\mu_j-r\le b-r\le k+\Delta-1.
\]
Indeed \(r+k\le\max(b,I)<D\) (for \(k=0\), \(r=b\); otherwise the missing pair at row \(r+1\), column \(k+1\) has sum \(k+r\)).

For any burn containing \(J\), use the exact notation and disjoint charges of Section 2 of the universal theorem: touched/untouched good prefix columns \(H,S\) of sizes \(h,u\), top-row burn counts \(z_i\), survivor counts \(f_i\), \(y=\sum_{i\le r}(z_i-1)\), \(A=\sum_{i\le r}(z_i-1)(f_i-u)\), suffix vertical cut \(V\), and \(W=\sum_{j\in S}(y-m_j+1)_+\). The case \(u=0\) would charge at least \(N-r-k+rk>N-D\), so \(u\ge1\). The identical cut-budget computation now gives
\[
\Delta+rh+W+A+V\le y,\qquad W\ge u(y-k-\Delta+2)_+.\tag{1}
\]
If \(u=1\), then \(k=h+1\). For \(y\le k+\Delta-2\), the left side exceeds \(y\) since \(\Delta+rh\ge\Delta+h\). For \(y\ge k+\Delta-1\), its lower bound minus \(y\) is \((r-1)h+1>0\). Thus \(u\ge2\). At \(y_0=k+\Delta-1\), the lower bound minus \(y_0\) is again \((r-1)h+1>0\), and for \(y\ge y_0\) it increases at slope \(u-1\). Therefore every burn containing \(J\) satisfies
\[
\Delta+rh\le y\le k+\Delta-2,\qquad
h\le H_{\max}:=\lfloor(k-2)/r\rfloor,\quad k\ge2,\quad y\ge1.\tag{2}
\]

Fix the actual seed-start burn. Let \(P\) be the suffix, \(P'=P\setminus J\), \(L=|P'|\), and let \(y_H,y_P\) count the additional burned top-\(r\) cells in touched prefix columns and in \(P'\), respectively. Then \(y=y_H+y_P,\ y_H\le rh\). Define the nonnegative budget \(B_0=E(P)+\sum_{j\le k}e_j=L-\Delta\). The diameter-two suffix cut argument gives
\[
\min(y_P,L-y_P)\le A+V\le y-\Delta-rh-W\le y_P-1 .
\]
Thus \(L-y_P\le A+V\), so
\[
B_0\le 2y-y_H-rh-2\Delta-W\le2y-2\le2k-4.\tag{3}
\]
The low-surplus second-burn argument of Section 4 of the universal theorem uses only (2), the seed budget \(E(J)\le r-2\), and the unchanged first-burn charges \(E(J_j)\ge r+y\) on untouched good columns. Explicitly, let \(\tau=y+1-z_{(2)}\ge\lceil y/2\rceil\), where \(z_{(2)}\) is the second-largest top-row burn count. Each untouched good column with \(e_j<\tau\) has an impoverished bottom clique of size \(m_j\); burning from its bottom zero must reach \(J\), because otherwise at least two top cells in that column survive, one with \(z_i\le z_{(2)}\), forcing total chips at least \(\mu_j-1+\tau\). Burn instead from the selected bottom zero of the tallest such column; its entire bottom clique reaches every other low-surplus bottom zero by horizontal adjacency, and it reaches \(v\), hence the actual seed-start burn. By (2) this single burn touches at most \(H_{\max}\) good prefix columns. Consequently at least \(k-H_{\max}\) untouched good columns have surplus at least \(\tau\), and
\[
B_0\ge(k-H_{\max})\lceil y/2\rceil.\tag{4}
\]
For \(k\ge5\), the right side is at least \(2y\); for \(k=2,3\) it exceeds \(2k-4\); for \(k=4\), it exceeds \(2k-4=4\) if \(y\ge3\), and exceeds \(2y-2\) otherwise. All contradict (3). Thus no capped maximum exceeds one, proving the theorem. The same lexicographic optimum has the additional property that no zero-start burn burns the entire first row: if it did, firing the survivors would keep every cap at one and strictly increase the first-row chip total.

## 2. First boundary equality and uniqueness when there is a pure arm

Suppose \(a>\max(b,I)\), put \(q=\lambda_2\), \(p=a-q\), and define the root divisor
\[
D_0(1,j)=\mu_j-1,\qquad D_0(i,j)=0\quad(i>1).
\]
Its degree is \(N-a\); firing the first row sends it to the binary complement of that row. We prove:

**Theorem B.** \(\mathrm{gon}=N-a\) holds if and only if \(\mu_q\ge p+1\). If \(p\ge2\), any positive-rank class of degree \(N-a\) is the class of \(D_0\).

Sufficiency follows by two legal firings of \(D_0\): fire the first row to cover all lower cells; independently, fire the complement of the \(p\) pure top cells, costing \(p\) at each nonpure root, to cover every pure cell. If \(p=0\) every root is already positive; if \(p=1\) all nonpure roots have at least one chip, so the criterion is automatic. The universal theorem supplies the lower bound.

For necessity and uniqueness assume \(p\ge2\) and choose a positive-rank degree \(N-a\) class. By Theorem A its lex optimum \(E\) has **exact** column totals \(\mu_j-1\). The \(p\) pure top cells all have zero chips. Start a burn from one; all pure cells burn. Let \(S\) be the nonempty set of surviving top cells and \(s=|S|\). Each such cell has at least \(a-s\ge p\) chips, and at most \(b-1\) chips; hence \(s\ge a-b+1\ge2\), and its column height is at least three. Every column in \(S\) is wholly untouched: if partial, its vertical cut requires at least \(\mu_j-1\) chips in total, and the surviving top cell needs at least \(a-s>0\) more from horizontal edges. Every bottom clique of an \(S\)-column has at most \(\mu_j-1-(a-s)\le\mu_j-3\) chips, so is impoverished.

Start a second burn at a bottom zero of the tallest \(S\)-column. The entire bottom of each \(S\)-column burns, by nested heights and zero adjacency. If any top cell burns, all pure cells burn, and the second burn contains the original pure-zero burn. Its remaining top survivors must belong to \(S\); each would need at least \(a-s+\mu_j-1>\mu_j-1\) chips, impossible. The entire top row would burn, contrary to Theorem A's lex-optimum property. Hence this second burn stays entirely below the top row.

Every touched column of the second burn is partial. Its vertical cut consumes at least its full chip total \(\mu_j-1\). Thus its surviving cells have no horizontal burned neighbor, no chips lie on its burned cells, and its vertical cut is exactly \(\mu_j-1\). Rows 2 and 3 contain burned cells of \(S\) (each \(S\)-column has height at least three). In every touched column of height at least three, its cells in rows 2 and 3 must burn, because otherwise they have horizontal burned neighbors. A nontrivial cut of a clique of height \(\mu_j\) has size \(\mu_j-1\) only when one side has size one. Since at least two cells burn and the top survives, the top is the only survivor. The same conclusion holds for touched columns of height two. Hence every touched column has all bottom cells burned and all its chips on the top.

Write \(T\) for these touched columns, \(Q=\max_{j\in T}\mu_j\); \(S\subset T\). An untouched nonpure column \(j\) of height at most \(Q\) would need one chip on each bottom cell from the tallest \(T\)-column's horizontal edges, and at least \(s\ge2\) in row 2 from \(S\). That exceeds its total \(\mu_j-1\). An untouched column taller than \(Q\) instead needs at least \(\sum_{\ell\in T}(\mu_\ell-1)\ge s(a-s)\ge a-1>b-1\) chips from the burned \(T\)-cells, again impossible. Thus all nonpure columns are touched and \(E=D_0\).

Finally if \(\mu_q\le p\), burning a pure zero of \(D_0\) burns all pure cells, then the root of column \(q\) since its chip count \(\mu_q-1<p\). Its bottom zeros ignite the connected lower Ferrers board (all zero). Every remaining nonpure root now has \(\mu_j-1\) burned bottom neighbors and \(p\) burned horizontal neighbors, strictly exceeding its chips. The entire board burns, so \(D_0\) has rank zero. This proves necessity and the strict improvement \(\mathrm{gon}\ge N-a+1\) whenever the test fails.

## 3. General root-repair upper bound

For any Ferrers board with \(a,b\ge2\), set \(x_j=\mu_j-1\), and for \(1\le s\le a-1\) define
\[
R_s=\sum_{j\le s}(a-s-x_j)_+ +\sum_{j>s}x_j .
\]
Then
\[
\boxed{\mathrm{gon}\le N-a+\min_s R_s.}\tag{5}
\]
Start with \(D_0\), add \((a-s-x_j)_+\) chips at each of the first \(s\) roots, and one at each lower cell in columns \(j>s\). Firing the first row is legal and covers every lower cell. Alternatively, fire the complement of the omitted top vertices \(j>s\): each retained root pays \(a-s\) chips, each lower cell in an omitted column pays one, all other lower cells pay zero. Every omitted top vertex receives at least \(s\) chips. All retained top vertices already have chips. Hence this divisor has positive rank. For a fixed number of retained vertices \(s\), taking the tallest \(s\) columns minimizes this particular repair cost (the difference between retain cost and omit cost is a nonincreasing function of \(x_j\)). Formula (5) is an upper bound, not a universal necessary repair formula.

Combined with Theorem B it proves the exact gonality \(N-a+1\) whenever \(a>\max(b,I)\), the boundary test fails, and some \(R_s=1\). For instance, if precisely the final nonpure column has height two and all earlier nonpure columns have heights at least \(p+2\), take \(s=q-1\).

## 4. An infinite exact three-level family and failure of a tempting correction

Let the row lengths be
\[
(a,k+1,k^{\,b-2}),\qquad k\ge2,\quad b\ge3,\quad
a>b,\quad k+3\le a\le b+k-1.
\]
The column heights are \(b\) repeated \(k\) times, one height-two column, and \(p=a-k-1\ge2\) pure columns. The largest interior missing-pair sum is \(k+2<a\). The first-row boundary test fails since \(\mu_{k+1}=2\le p\). Theorem B gives \(\mathrm{gon}\ge N-a+1\). The root repair with \(s=k\) has \(R_k=1\), since \(a-k\le b-1\). In concrete terms put \(b-1\) chips on each of the first \(k\) roots, and one on each of the two vertices of column \(k+1\); the top-row firing covers the lower cells, and firing all except the pure top cells and the extra top root covers those omitted top cells. This proves
\[
\boxed{\mathrm{gon}=N-a+1=k(b-1)+2.}
\]

The independently developed binary formula in this repository has deletion parameter \(C\), the largest valid missing-pair or boundary deletion. For this family the top boundary is invalid and \(C\le\max(b,k+2)\), with \(C\ge k+2\). The concentrated-corner witness always gives deletion \(\min(a,b)=b\). Thus a tempting universal correction \(N-\max(C,\min(a,b))\) is false: it predicts \(N-\max(b,k+2)\), exceeding the exact value by \(a-1-\max(b,k+2)\) when positive. Taking \(k=b-2,\ a=2b-3,\ b\ge5\) gives the unbounded gap \(b-4\). The first example \((7,4,3,3,3)\) has \(N=20\), exact gonality 14, whereas this proposed correction gives 15. This is a new counterexample family to a proposed repair, not another distinct original conjecture count.

## 5. Scope

This extends the universal lower theorem with a strict dominant-side equality characterization, a high-deletion normalization valid even when surplus is positive, and an exact new infinite family not captured by binary and concentrated-corner witnesses alone. No exhaustive computation or claim of established novelty is used. **Subsequent result:** the [complete ordinary gonality theorem](exact-ordinary-gonality-agent18.md) removes this restriction by extending the normalization to concentration at arbitrary high-deletion surplus and deriving the matching repair lower bound. This earlier intermediate manuscript is retained for its proof history. Request independent review of Theorem A's changed integer budget, and Theorem B's two-burn equality argument. The same results apply after transposition.
