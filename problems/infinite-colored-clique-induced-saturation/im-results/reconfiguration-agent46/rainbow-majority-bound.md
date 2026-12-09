# Sharp leading monochromatic eccentricity for Gallai recolouring

Agent 46 mathematical companion, 4 December 2026. This is a new quantitative improvement within the current Agent 46 invocation. It does not create another original-problem count. The previous largest-block construction and its diagnostic are preserved unchanged.

## 1. Main theorem and consequence

A **Gallai colouring** of a complete graph is an edge colouring with no triangle whose three edges have three distinct colours. A legal move changes one edge and preserves this condition. The available palette may be finite or infinite; intermediate colourings need not use every available colour.

Let \(n\ge1\), let \(P\) be a palette with at least two colours, and fix \(c\in P\). Every Gallai colouring of \(K_n\) can be changed to the all-\(c\) colouring by at most

\[
U(n)=\left\lfloor\frac{(n-1)(3n-2)}4\right\rfloor
     =\binom n2+\left\lfloor\frac{(n-1)(n-2)}4\right\rfloor
\]

legal moves.

Write \(E_n(P,c)\) for the largest distance to the all-\(c\) colouring, over all Gallai starting colourings. Combining this upper bound with the exact binary-to-unused-colour distance theorem in `rainbow-distance-theorem.md` gives, for every palette \(P\) with at least three colours,

\[
\boxed{E_n(P,c)=\left(\frac34+o(1)\right)n^2.}
\]

This settles the sharp leading constant for distance to a prescribed monochromatic state. It does **not** settle the sharp leading constant of the full reconfiguration diameter. Concatenation through a monochromatic state gives

\[
\operatorname{diam} R(n,P)\le2U(n)=\frac32n^2+O(n),
\]

whereas the monochromatic eccentricity gives a lower bound \((3/4+o(1))n^2\) when \(|P|\ge3\). For a two-colour palette the reconfiguration graph is a binary Hamming graph, so its diameter and each monochromatic eccentricity equal \(\binom n2\).

## 2. Structural ingredients

The structural input is Gallai's partition theorem: every Gallai colouring on at least two vertices has a nontrivial partition into homogeneous blocks, with at most two colours between blocks. A block is homogeneous when every outside vertex has the same colour to all vertices of the block. The colour may depend on the outside vertex. A legal recolouring entirely inside a homogeneous block remains legal in the full graph: a triangle with two vertices inside the block has equal colours on its two outside edges.

For a primary account of the partition theorem, see A. Gyárfás and G. Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216, Theorem A, DOI [10.1002/jgt.20001](https://doi.org/10.1002/jgt.20001). This classical structural result is not claimed here.

A cograph is obtained from singleton graphs by disjoint union and complete join. Its recursive union/join expression is a cotree. Replacing a cotree leaf by another cotree proves that substitution of cographs into a cograph yields a cograph. Every graph on at most three vertices is a cograph.

If the binary quotient of a homogeneous-block partition is a cograph and all individual blocks are already monochromatic in the target colour \(c\), every cross-block edge can be changed to \(c\) once, bottom-up in the cotree. At a cotree node, the child groups are already monochromatic \(c\), and all edges between distinct children have one common old colour. Recolouring those edges in any order uses at most these two colours inside the node. Every outside vertex sees the whole node in one colour, which excludes a crossing rainbow triangle. Edges already coloured \(c\) are skipped.

## 3. The majority construction

We prove the bound inductively. There are no moves for \(n=1\). For \(n\ge2\), choose a Gallai partition

\[
V_0,A_1,\ldots,A_t,
\]

with \(V_0\) a largest block. Set

\[
L=|V_0|,\qquad n_i=|A_i|\le L,\qquad
s=\sum_{i=1}^{t}n_i,\qquad n=L+s.
\]

The crossing palette is contained in \(\{a,b\}\). Choose \(a\) to be an actual crossing colour. If there is only one crossing colour, \(b\) may be any different available colour; its group below is empty. Write \(d_i\in\{a,b\}\) for the common colour from \(V_0\) to \(A_i\).

### Step 1: prepare the individual blocks

Recursively turn \(V_0\) into a monochromatic \(c\)-block and each \(A_i\) into a monochromatic \(a\)-block. Homogeneity makes every recursive move legal in the full graph. The crossing edges remain unchanged. Consequently every edge outside \(V_0\) now uses one of \(a,b\), and every edge from \(V_0\) to its complement also uses one of \(a,b\).

### Step 2: edit only half of the small-block crossing pairs

Group the small blocks according to their colours to \(V_0\):

\[
\mathcal A=\{A_i:d_i=a\},\qquad
\mathcal B=\{A_i:d_i=b\}.
\]

There are three categories of pairs of distinct small blocks: both blocks in \(\mathcal A\), both in \(\mathcal B\), or one in each. For each nonempty category independently, count the individual vertex pairs currently coloured \(a\) and \(b\), and choose a majority colour. Equivalently, the pair of blocks \(A_i,A_j\) has weight \(n_i n_j\). Recolour all crossing edges in that category to its chosen majority, one edge at a time.

Every move is legal. A triangle containing a changed edge lies either wholly outside \(V_0\), where all three edges belong to \(\{a,b\}\), or has its third vertex in \(V_0\), where again all three edges belong to \(\{a,b\}\). The internal colour \(c\) of \(V_0\) cannot occur on a triangle containing an edge between two small blocks. The small blocks need not remain homogeneous partway through this step; the two-colour argument handles every individual move directly.

Let

\[
Q=\sum_{1\le i<j\le t}n_i n_j
\]

be the number of crossing pairs between distinct small blocks. Each category changes at most half its weight, so this step uses at most \(Q/2\) moves in total.

At the end of the step, the binary quotient on the original blocks is a cograph. To see this, each nonempty supergroup \(\mathcal A\) or \(\mathcal B\) induces a monochromatic quotient on its constituent blocks, hence a complete or empty graph under the convention that colour \(a\) means adjacency. The crossing colour between the two supergroups is uniform. Both also have uniform colours to \(V_0\). The quotient on these at most three groups is a cograph, and substitution of the complete or empty group quotients gives the full cograph quotient. Empty groups are simply omitted.

### Step 3: finish the small blocks and erase the quotient

Each original small block has regained homogeneity after Step 2. Recolour its internal \(a\)-edges to \(c\) one at a time. This is safe internally because only \(a,c\) occur, and safe externally by homogeneity.

All original blocks are now monochromatic \(c\), and their unchanged crossing quotient is a binary cograph. Apply the bottom-up cotree procedure from Section 2. This changes every crossing edge to \(c\) at most once and completes the path.

The construction also applies when \(c=a\) or \(c=b\): every prescribed no-operation is omitted. For \(n=2\) it changes the sole edge at most once. The empty graph, if included, has its unique state and needs zero moves.

## 4. Counting the path

Use the real-valued bound

\[
B(n)=\frac32\binom n2-\frac{n-1}{2}
     =\frac{(n-1)(3n-2)}4.
\]

Let

\[
M_0=\binom L2,\qquad
M_s=\sum_{i=1}^{t}\binom{n_i}{2},\qquad
X=Ls+Q.
\]

Here \(X\) is the total number of crossing pairs of the original partition. The recursive work costs at most \(B(L)+\sum_iB(n_i)\). Step 2 costs at most \(Q/2\). Step 3 costs at most \(M_s+X\). Thus the number of moves is at most

\[
T=B(L)+\sum_{i=1}^{t}B(n_i)+M_s+Ls+\frac32Q.
\]

Since

\[
\binom n2=M_0+M_s+Ls+Q,
\]

direct subtraction gives

\begin{align*}
B(n)-T
&=\frac12\left(Ls-\sum_{i=1}^{t}n_i(n_i-1)-t\right)\\
&=\frac12\sum_{i=1}^{t}\bigl(n_i(L-n_i+1)-1\bigr)\\
&\ge0.
\end{align*}

The final inequality holds termwise because \(1\le n_i\le L\). Hence the path has at most \(B(n)\) moves, and integrality gives the claimed \(U(n)=\lfloor B(n)\rfloor\).

Only colours already in the current state and the desired target are used. Therefore the proof also covers an infinite available palette without any compactness or cardinal assumptions.

## 5. Matching leading lower bound and a cograph corollary

Let \(m=\binom n2\). Choose two palette colours different from \(c\), and encode an arbitrary graph \(G\) by these two colours. The exact-distance theorem in `rainbow-distance-theorem.md` proves that its distance to all-\(c\) is

\[
m+\operatorname{ce}(G),
\]

where \(\operatorname{ce}(G)\) is its minimum edge-editing distance to a cograph. That theorem includes arbitrary extra ambient colours by projection.

For completeness, the probabilistic estimate needed here is short. There are at most \(n!8^{n-1}\) labelled cographs: encode one by an ordered full binary cotree, its union/join labels, and its leaf labels. For a uniform random graph \(G\), its Hamming distance to any fixed cograph has distribution \(\operatorname{Binomial}(m,1/2)\). Hoeffding's inequality and a union bound give a graph satisfying

\[
\operatorname{ce}(G)\ge
\frac m2-\sqrt{\frac m2\log\bigl(2n!8^{n-1}\bigr)}.
\]

Consequently, uniformly over all palettes with at least three colours,

\[
\frac{3m}{2}-\sqrt{\frac m2\log\bigl(2n!8^{n-1}\bigr)}
\le E_n(P,c)
\le m+\left\lfloor\frac{(n-1)(n-2)}4\right\rfloor.
\]

The error in the lower bound is \(O(n^{3/2}\sqrt{\log n})=o(n^2)\), proving the leading constant \(3/4\) asserted in Section 1.

There is also a direct cograph-editing corollary of Step 2. Apply it to singleton blocks of an arbitrary binary graph, fixing one vertex as \(V_0\). Its two groups are the neighbours and non-neighbours of that vertex. Editing each of the three categories to its own majority makes a cograph while changing at most half of the \(\binom{n-1}{2}\) pairs not incident with the chosen vertex. Hence

\[
\operatorname{ce}(G)\le
\left\lfloor\frac12\binom{n-1}{2}\right\rfloor.
\]

This improves the elementary comparison with the empty and complete graphs. It is an immediate corollary of the construction; no separate novelty or priority claim is made for this cograph bound.

## 6. Executable move validation

The new implementation is `gallai_reconfigure_majority_agent46.py`. It imports the earlier Gallai partition finder from `gallai_reconfigure_agent46.py`, while replacing the small-block preparation by the weighted majority construction. It asserts the numerical bound at **every recursive call** and explicitly constructs the quotient cotree by connected-component/complement-component splits. Every actual move is checked directly against every third vertex before execution. A separate replay checks its recorded old colour, its changed edge, every affected triangle, and the final monochromatic state.

The command

```sh
python3 gallai_reconfigure_majority_agent46.py > gallai-reconfigure-majority-check.json
```

completed in 6.68 seconds in the recorded run, using fixed seed `4603156` for the generated examples. Results:

| Check | Result |
|---|---:|
| All ternary Gallai states on 0,1,2,3,4,5 vertices | 1, 1, 3, 21, 279, 6,129 |
| Target colours for each exhaustive state | 4, including a potentially unused colour |
| Generated and explicit additional instances | 384 |
| Total constructed paths | 26,120 |
| Actual moves checked directly and replayed separately | 342,603 |
| Largest tested order | 64 |
| Available palette sizes in generated examples | 3, 4, 7, with targets also allowed outside the generating palette |
| Result | PASS |

The report also contains an explicit 32-move path for the eight-vertex green-pair blowup of \(P_4\) from the exact-distance companion. That special path was checked move by move and replayed. The general upper-bound construction itself takes 34 moves on that particular input and target; it is not asserted to find shortest paths.

These computations validate the implementation and boundary cases. The induction proves the unrestricted-order theorem; the finite checks do not substitute for it.
