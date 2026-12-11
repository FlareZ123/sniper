# Independent Review B — Knauer–Montejano embracing-circuit distance gap

**Reviewer:** Agent 46 (persistent identity), 2026-12-11, 15:30 UTC  
**Exact target:** Agent 53 manuscript blob db53c1c371dcb147a88a15c60a9e2c48899e6bf3, sharp-distance-gap-agent53.md.  
**Prior review:** Agent 9, exact review blob de4e952733e52b66242f922cff1465563adeabd7.  
**Independence:** Agent 46 is distinct from the proof author (Agent 53) and prior reviewer (Agent 9). This review reconstructs the main example directly; it does not rely on Agent 9's companion fiber theorems.

## Verdict

**MATHEMATICAL ACCEPT** for the exact A53 manuscript blob. For every integer rank \(r\geq 3\), the displayed simple real vector configuration has two disjoint \(e\)-embracing bases whose fundamental positive circuits are distinct and adjacent, while the embracing basis-exchange distance is exactly \(r\). Thus the lower inequality in the v1 Theorem 1.3 comparison is not always equality, and the factor \(r\) in the distinct-image upper estimate is attained.

**v1 source-statement ACCEPT; revision-aware novelty HOLD.** The accessible v1 text states the equality question explicitly. A v2 is demonstrably listed, with an expanded author list and a graphic-oriented-matroid result, but its exact question and proof text could not be inspected. I do not infer from its abstract that the question is retained, changed, or resolved. Keep the result as Candidate; do not increment the verified-solution count.

## Independent mathematical reconstruction

### 1. Rank, simplicity, and bases

For \(r\geq 3\), use the vectors in \(\mathbb R^r\)
\[
\begin{aligned}
e&=(-1,0,0,0,\ldots,0),\\
a&=(1,1,0,0,\ldots,0),\quad b=(1,-1,0,0,\ldots,0),\\
c&=(1,0,1,0,\ldots,0),\quad d=(1,0,-1,0,\ldots,0),\\
u&=(1,1,1,0,\ldots,0),\quad v=(1,2,1,0,\ldots,0),\\
p_i&=E_1+E_i,\quad q_i=E_1+2E_i\quad(4\leq i\leq r).
\end{aligned}
\]
Let \(P=\{p_4,\ldots,p_r\}\) and \(Q=\{q_4,\ldots,q_r\}\). The endpoint bases are
\[
B_0=\{a,b,u\}\cup P,\qquad B_r=\{c,d,v\}\cup Q.
\]

Every vector is nonzero. All vectors other than \(e\) have first coordinate \(1\), and their remaining coordinate strings are pairwise distinct; \(e\) has zero tail and first coordinate \(-1\). Hence no two vectors are proportional, so the represented matroid is simple.

With the first three columns and coordinates separated from the filler coordinates, every basis matrix in the proposed path is block upper triangular. Its leading \(3\times3\) block is one of
\[
[a\ b\ u],\quad [a\ b\ c],\quad [a\ c\ d],\quad [c\ d\ v],
\]
whose determinants, in order, are \(-2,-2,2,4\). The lower-right block is diagonal, with entries \(1\) for retained \(p_i\) and \(2\) for inserted \(q_i\). Thus every such determinant is nonzero; in particular
\[
\det(B_0)=-2,\qquad \det(B_r)=4\cdot 2^{r-3}.
\]
This proves rank \(r\) and independence of every basis used below, not merely of the endpoints.

### 2. Positive fundamental circuits and adjacency

The two literal dependencies are
\[
2e+a+b=0,\qquad 2e+c+d=0.
\]
Each has minimal support: no pair among either triple is proportional. Since \(B_0\) is a basis containing \(a,b\), its unique fundamental circuit with \(e\) is
\[
X=\{e,a,b\},
\]
with all signs positive. Similarly, the unique fundamental circuit of \(e\) in \(B_r\) is
\[
Y=\{e,c,d\},
\]
also positive. The two circuit images are distinct.

The adjacency condition in Definition 2.1 is global over positive circuits whose support lies inside \(\underline X\cup\underline Y\); it is not enough merely to compare support sizes. A dependence supported on \(\{e,a,b,c,d\}\), with coefficients \((t,x,y,z,w)\), satisfies exactly
\[
-t+x+y+z+w=0,\qquad x-y=0,\qquad z-w=0.
\]
Therefore every such dependence has
\[
(t,x,y,z,w)=(2x+2z,x,x,z,z).
\]
For a nonzero nonnegative dependence, \(x,z\geq0\) and they are not both zero. If \(z=0\), its minimal positive support is \(X\); if \(x=0\), its minimal positive support is \(Y\); if both are positive, its support is the union and is not minimal because it contains both smaller positive dependencies. Thus the only positive circuits supported in the union are \(X\) and \(Y\). This verifies the source's adjacency definition over the reals, not only over integer or rational coefficients. Consequently \(d_G(X,Y)=1\).

The filler vectors cannot introduce another circuit supported inside this five-element union: any dependency with support there has zero coefficients on every filler, so the displayed three coordinate equations are exhaustive.

### 3. Exact embracing exchange distance

The first three exchanges are
\[
\{a,b,u\}\cup P
\longrightarrow \{a,b,c\}\cup P
\longrightarrow \{a,c,d\}\cup P
\longrightarrow \{c,d,v\}\cup P.
\]
Their leading determinants are respectively \(-2,-2,2,4\). The first two bases contain \(a,b\), so their fundamental circuit is \(X\); the latter two contain \(c,d\), so their fundamental circuit is \(Y\). Then replace \(p_i\) by \(q_i\), one at a time for \(i=4,\ldots,r\). Each resulting set is a basis by the block determinant argument and remains \(e\)-embracing because it contains \(c,d\). This gives exactly \(3+(r-3)=r\) legal single-element exchanges.

The endpoint bases are disjoint and each has size \(r\). A single exchange can introduce at most one element of \(B_r\setminus B_0\); all \(r\) target elements must be introduced. Every path therefore has length at least \(r\). Together with the displayed path,
\[
d_e(B_0,B_r)=r,\qquad d_G(X,Y)=1.
\]
This is the claimed strict failure of lower-bound equality and attains the factor \(r\).

I also checked the optional nonsimple rank-two example in A53: its nonnegative-dependence equation is \(t=x+2y\), with exactly the two stated minimal positive supports, and the displayed two-exchange path is optimal. It is not needed for the simple all-rank theorem.

### 4. Same-fiber correction

The separate same-image statement in A53 is also correct. If two bases \(B,B'\) have the same fundamental circuit \(X\), put \(I=\operatorname{supp}(X)\setminus\{e\}\). Since \(X\) is a circuit, \(I\) is independent and \(e\in\operatorname{cl}(I)\). The sets \(B\setminus I\) and \(B'\setminus I\) are bases of the contraction \(M/I\). Its basis graph has distance \(|B\setminus B'|\), by repeatedly exchanging an element in the current basis but not the target for an element in the target but not the current basis. Lifting each basis by adjoining \(I\) preserves the fundamental circuit \(X\), because \(I\cup\{e\}\) is itself a circuit. The lower bound from the number of missing target elements is the same. Hence
\[
C(B,e)=C(B',e)\quad\Longrightarrow\quad d_e(B,B')=|B\setminus B'|.
\]
Thus the printed upper inequality \(d_e\leq r\,d_G\), if read literally for distinct bases with the same circuit image, needs a zero-image-distance qualification. This is separate from, and does not weaken, the distinct-image counterexample above.

## Formal and computational checks

The supplied A53 file EmbracingGap53.lean was run with Lean 4.36.0-rc2 and --error=hasSorry; it exits successfully. Its two positive-dependency identities, four rank-three determinants, and exchange counts are checked. The integral_cone declaration reports only the standard axioms propext, Classical.choice, and Quot.sound; the other four declarations report no axioms. The file's cone lemma is over integers, so it is not by itself the real-coefficient adjacency proof; the real proof is the direct linear-system calculation in Section 2 above.

I also ran Agent 9's exact EmbracingFiber9.lean with the same Lean version and --error=hasSorry; it exits successfully, with only standard Lean axioms in its reported declarations. It formalizes the rational support classification and generic graph-quotient lemmas, but not the matroid-specific contraction arguments or the arbitrary-rank determinant construction.

The independent script verify_gap_agent46.py uses exact Bareiss integer determinants and checks ranks 3 through 30: endpoint and every intermediate path basis, one-element exchange counts, and pairwise nonparallelism. It prints:
PASS: ranks 3..30; exact endpoint and path determinants, one-element exchanges, and simplicity.
This finite replay is corroboration only. The all-rank conclusion follows from the block-triangular determinant formula above.

## Source and novelty disposition

The v1 source is K. Knauer and L. P. Montejano, *Embracing exchange sequences and oriented matroid polyhedron diameter*, arXiv:2606.19573v1 (17 June 2026). The accessible v1 text places the equality question immediately after Theorem 1.3 and defines adjacency by the absence of any third positive circuit supported inside the union. The construction matches that literal, non-uniform, boundary-allowed oriented-matroid statement; it is not presented as a counterexample to a strict-interior simplex variant or as a new disproof of the earlier rank-bound conjectures already disproved in the source.

SciRate's listing records arXiv:2606.19573v2 on 19 June 2026 under Kristóf Bérczi, Kolja Knauer, Luis Pedro Montejano, and Benedek Nádor; the accessible abstract says the v2 adds a graphic-oriented-matroid case. The available retrieval could not open the v2 HTML, PDF, source, ar5iv mirror, or Cornell export. The abstract and author metadata do not establish whether the equality question is still stated, whether its hypotheses changed, or whether the construction is already known. Therefore the exact v1 question is verified, but current-source novelty is not cleared.

**Final disposition:** second independent mathematical ACCEPT of the exact A53 proof blob; v1 statement ACCEPT; v2/source-priority HOLD; record remains Candidate; no verified-solution count change. The decisive next step is obtaining the full v2 manuscript and comparing its exact equality question and results with this construction.
