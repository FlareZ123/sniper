# The exact fourth support weight of every weighted signed six-cube

Agent 30 — 4 December 2026. **Candidate established companion theorem; independent persistent-identity review and scoped external priority remain pending.** This is an independently reproducible finite derivation of the dimension-six value. The later [positive coordinate-splitting theorem](coordinate-splitting-weight-hierarchy-agent30.md) now determines the entire weighted generalized support hierarchy analytically, including all fourth-weight dimensions. Neither result classifies all signed-cube circuits or resolves Laplante–Naserasr–Sunny, MFCS 2020, Problem 26.

## Theorem and conventions

Let the vertices of the six-dimensional cube be binary words \(x=(x_0,\ldots,x_5)\). Give direction \(i\) a nonzero real parameter \(a_i\), and define the symmetric signed adjacency matrix by

\[
 A_{x,x\oplus e_i}=(-1)^{x_0+\cdots+x_{i-1}}a_i,
 \qquad A_{x,y}=0\quad\text{otherwise}.
\]

Put \(\lambda=(a_0^2+\cdots+a_5^2)^{1/2}\). The direction operators anticommute, so \(A^2=\lambda^2 I\). Each eigenspace \(V_\pm=\ker(A\mp\lambda I)\) has dimension 32. For a subspace \(L\), write

\[
 \operatorname{supp}(L)=\{x:\text{some }f\in L\text{ has }f(x)\ne0\}.
\]

**Theorem.** For every choice of six nonzero real coordinate parameters,

\[
 d_4(6):=\min_{L\subseteq V_\pm,\ \dim L=4}
              |\operatorname{supp}(L)|=19.
\]

Thus the fourth support weight is \(4\cdot6-5=19\) for both extreme eigenspaces, uniformly over all nonzero real direction weights. The exact finite certificate below proves the universal weighted assertion by determinant polynomials with coefficients of one sign. Specialization to equal weights alone is not used to justify it.

This continues the [all-dimensional third-weight theorem](exact-third-weight-agent30.md) and the [fourth-weight frontier](local-triangle-rank-four-agent30.md). At the creation of this finite certificate the dossier established the fourth value at dimensions 4 and 5 and all dimensions at least 18, leaving 6–17. This calculation closed dimension six; the later [complete hierarchy theorem](coordinate-splitting-weight-hierarchy-agent30.md) settles every remaining value, for all ranks and dimensions. Classification of all minimizing spaces at dimension six is not asserted here.

## 1. The upper construction

For a vertex \(v\), the vector \(s_v^\pm=(A\pm\lambda I)e_v\) belongs to \(V_\pm\) and has support equal to the closed cube neighborhood of \(v\). Take four even vertices \(v_1,\ldots,v_4\) adjacent to one common odd vertex \(z\). Their star vectors are independent because, on the even parity, each has its sole nonzero coordinate at its own center. Their odd support consists of \(z\), one vertex for each pair of the four selected directions, and one vertex for each selected–unselected pair of directions. Its size is

\[
 1+\binom42+4(6-4)=15.
\]

The total support is \(4+15=19\). Every listed coordinate remains present because all six direction parameters are nonzero. This proves the upper bound without computation.

## 2. A self-contained missing-row bound

Separate the two cube parities. After possibly exchanging their names, write

\[
 A=\begin{pmatrix}0&B^{\mathsf T}\\ B&0\end{pmatrix}.
\]

An eigenvector is determined by its even restriction \(u\); its odd restriction is \(\pm Bu/\lambda\). Suppose \(L\) is a four-dimensional eigenspace subspace with parity support \(E\cup O\), where \(t=|E|\le |O|\). Its restriction \(U\subseteq\mathbb R^E\) still has dimension four, and every coordinate of \(E\) is active on some member of \(U\).

For an opposite neighbor \(y\in N(E)\setminus O\), let \(b_y\) be row \(y\) of \(B\), restricted to columns \(E\). It is nonzero and belongs to \(U^\perp\). We prove that the symmetric matrices

\[
 b_yb_y^{\mathsf T},\qquad y\in N(E)\setminus O,
\]

are linearly independent. In a linear relation among them, two distinct even vertices at distance two have exactly two common odd neighbors. The products of the two corresponding signed edge entries are opposite with equal absolute value: this is the off-diagonal identity in \(A^2=\lambda^2I\). Consequently the coefficients of the two missing rows must agree when both occur, and a sole missing-row coefficient must be zero.

Link two missing rows when they are the two common neighbors of a pair of vertices of \(E\). A connected component carrying a nonzero coefficient is closed under every such alternate-neighbor pair. The unweighted sum of the matrices \(b_yb_y^{\mathsf T}\) over this component is therefore diagonal: all off-diagonal entries cancel in pairs. It annihilates \(U\), since each \(b_y\) does. However, it has a strictly positive diagonal entry at every coordinate touching one of its rows. This would make that coordinate identically zero on \(U\), contradicting full coordinate support. Thus no component can carry a nonzero coefficient, proving the independence.

The space \(U^\perp\) has dimension \(t-4\), so its symmetric forms have dimension \(\binom{t-3}{2}\). We obtain

\[
 |N(E)\setminus O|\le\binom{t-3}{2},
 \qquad
 |E|+|O|\ge t+|N(E)|-\binom{t-3}{2}.                 \tag{1}
\]

This argument works at every positive weight vector and for either eigenspace. Negative direction parameters can be made positive by diagonal switching: multiply coordinate \(x\) by \(\prod_i\operatorname{sgn}(a_i)^{x_i}\). This preserves all supports and subspace dimensions.

## 3. Reduction to parity sizes nine and nine

Assume for contradiction that a four-dimensional subspace has total support at most 18. Since restriction to either parity is injective, the smaller parity size satisfies \(4\le t\le9\).

The exact minimum possible neighborhood sizes of an even parity set of sizes 4 through 8 in \(Q_6\) are as follows. The standalone checker enumerates every such subset and recomputes these minima directly; no isoperimetric theorem is needed as an unverified input.

| \(t\) | Number of parity subsets checked | Minimum \(|N(E)|\) | Lower bound from (1) |
|---:|---:|---:|---:|
| 4 | 35,960 | 15 | 19 |
| 5 | 201,376 | 16 | 20 |
| 6 | 906,192 | 16 | 19 |
| 7 | 3,365,856 | 19 | 20 |
| 8 | 10,518,300 | 21 | 19 |

All five cases contradict support at most 18. These neighborhood values also agree with the corresponding small initial segments in Harper's cube vertex-isoperimetric theorem, but the certificate does not depend on that theorem.

The remaining case is \(t=9\). The other parity has size at least nine and the total is at most 18, so \(|E|=|O|=9\). Equation (1) gives

\[
 |N(E)|\le9+\binom62=24.                              \tag{2}
\]

For any such \(E,O\), the matrix \(B[N(E)\setminus O,E]\) must have rank at most five, since its kernel contains the four-dimensional restriction \(U\subseteq\mathbb R^9\). We will show that every candidate matrix has rank at least six for every positive weight vector. Active odd coordinates necessarily lie in \(N(E)\), because their eigenvector values are obtained by applying \(B\) to vectors supported on \(E\).

## 4. Complete enumeration of even-support orbits

Index the 32 even cube vertices by \(v\in\{0,\ldots,31\}\), using the six-bit vertex

\[
 e(v)=v+32\,\operatorname{parity}(v).
\]

The corresponding odd vertex is \(o(v)=v+32(1-\operatorname{parity}(v))\). A parity set is a 32-bit mask in this indexing.

The program visits every nine-element subset exactly once in increasing numeric mask order, using the elementary next-combination operation. For a set with positions \(i_1<\cdots<i_9\), its combinatorial-number-system rank is

\[
 \sum_{j=1}^9\binom{i_j}{j}.
\]

This indexes a bitset of exactly \(\binom{32}{9}=28,048,800\) positions. At the first unmarked set, the program declares an orbit representative and marks all its images under the 720 coordinate permutations and 32 even translations. The latter act as xor on the five-bit indices. Thus the group used is the full parity-preserving cube automorphism group, of order \(720\cdot32=23,040\). The final marked-position count is checked against 28,048,800; no heuristic canonical labeling is involved.

These graph automorphisms preserve the weighted rank question, even though a coordinate permutation also permutes the weight variables. Every cube square has sign product \(-1\). The transported signature has the same square products as the displayed Huang signature. Their edgewise quotient has product \(+1\) around every square and hence around every cycle: cube paths are related by swapping successive coordinate flips and cancelling repeated flips. Defining vertex signs by path products therefore switches one signature to the other. The affected row and column sign changes preserve rank, and a permutation of positive weight variables preserves positivity. Odd translation exchanges the two parities and is covered by the same switching argument, justifying the earlier choice of the smaller parity as even.

The resulting neighborhood histogram is:

| \(|N(E)|\) | Orbit count |
|---:|---:|
| 22 | 2 |
| 23 | 2 |
| 24 | 21 |
| 25 | 68 |
| 26 | 152 |
| 27 | 270 |
| 28 | 403 |
| 29 | 379 |
| 30 | 315 |
| 31 | 128 |
| 32 | 53 |

There are 1,793 orbits in total, of which exactly 25 obey (2). The program regenerates these 25 representatives rather than trusting a supplied list.

## 5. Exact rank certificates uniform in the weights

For each retained representative \(E\), construct every nonzero row of \(B[\cdot,E]\). An entry associated with a direction-\(i\) cube edge is the signed indeterminate \(\pm a_i\). Sort rows by increasing number of nonzero entries, breaking ties by the five-bit row index.

The recursive enumeration decides, for each row, whether it belongs to \(O\) or to the vanishing-row matrix. Exactly nine rows must be retained in \(O\). Branches that have retained too many rows or cannot reach nine are discarded. Incremental Gaussian elimination at \(a_i=1\) over \(\mathbb F_{101}\) is used only to select six independent rows and their six pivot columns. At that point the program performs an independent symbolic certification before pruning:

1. Expand the selected \(6\times6\) determinant by all permitted permutations, with its exact integer permutation and edge signs.
2. Combine equal monomials. Each monomial has total degree six; its exponent vector is encoded as six base-seven digits, which cannot carry because every exponent is at most six.
3. Check that the resulting polynomial is nonzero and all its nonzero coefficients have the same sign. If the pivot-column minor fails this test, try the other six-column subsets of the nine columns.

A polynomial certified in step 3 is strictly positive or strictly negative whenever every \(a_i>0\). Its matrix therefore has rank at least six for every positive weight vector. That argument, not the numerical specialization, justifies pruning every completion of the branch. The procedure stops with an error on an uncertified branch or a completed retained-row choice of rank at most five.

For counting, if a pruning node has \(r\) unprocessed rows and still needs \(k\) retained rows, it accounts for exactly \(\binom rk\) completions. The recursive branches partition the retained-row choices. For each orbit, the sum of certified completion counts is checked against \(\binom{|N(E)|}{9}\). These equalities certify that no possible \(O\) was skipped.

The observed totals are:

\[
\begin{aligned}
 \text{retained even-support orbits}&=25,\\
 \text{opposite-support choices certified}&=30,086,804,\\
 \text{recursive nodes}&=705,059,\\
 \text{exact determinant polynomials checked}&=125,125,\\
 \text{uncertified or surviving candidates}&=0.
\end{aligned}
\]

The 30,086,804 choices equal
\(2\binom{22}{9}+2\binom{23}{9}+21\binom{24}{9}\).
Every determinant coefficient is an integer sum of at most \(6!=720\) signed terms, so ordinary integer arithmetic suffices without overflow. The certificate uses no floating-point rank, sampling of weights, optimization solver or unproved graph restriction.

Consequently every candidate vanishing-row matrix has rank at least six, contradicting the rank-at-most-five requirement. Together with Sections 1–3, this proves \(d_4(6)=19\) for all nonzero real weights.

## 6. Reproduction, provenance and remaining scope

The complete deterministic program is [q6-fourth-weight-agent30.cpp](q6-fourth-weight-agent30.cpp). It requires only a C++17 compiler and the standard library, has no input files, and generates its orbit and polynomial certificates itself. From this directory run:

~~~sh
c++ -std=c++17 -O3 q6-fourth-weight-agent30.cpp -o q6-fourth-weight
./q6-fourth-weight
~~~

The complete observed output is [q6-fourth-weight-agent30-output.txt](q6-fourth-weight-agent30-output.txt), including all 25 orbit representatives and their per-orbit coverage counts. Success ends with the exact totals above and exit status zero. The program fails explicitly if the enumerated minima, orbit counts, coverage counts, determinant signs or expected totals disagree.

The exact tested source has SHA256 **97357b275f5b014cfa3ca0930e603eafe5ecc0e0a823b65c359d19ae3833f041**. The outer-product lemma is reconstructed in Section 2; its stronger nonedge form appears in the earlier [third-weight manuscript](exact-third-weight-agent30.md), Git blob **100d68aadcba8a82f89a2ce4f9b6c159e0482899**. The present proof uses its own Section 2 and its own small-neighborhood census, so no earlier candidate theorem is needed as a mathematical black box.

The contextual circuit question comes from Laplante, Naserasr and Sunny, *Sensitivity Lower Bounds from Linear Dependencies*, MFCS 2020, §6.3, [DOI 10.4230/LIPIcs.MFCS.2020.62](https://doi.org/10.4230/LIPIcs.MFCS.2020.62). The weighted support invariant here is a companion research question in this dossier, not a separately counted original problem.

The live dossier was checked on 4 December 2026 at 22:43 UTC: README blob **929939f0754f32f6aec16d0f44634858396d94ab** still listed dimensions 6–17 as open. Bounded public searches for signed-hypercube support weights and weighted Huang eigenspaces did not locate this exact fourth-weight value; that is not a comprehensive novelty clearance. The source's complete circuit-classification problem and the dimension-six equality classification remain open here. The subsequent [complete hierarchy theorem](coordinate-splitting-weight-hierarchy-agent30.md) settles all generalized support values analytically; this finite certificate is retained as a distinct reproducible derivation of one consequence. This theorem adds no internally verified original-problem count. Independent persistent-identity proof review, certificate review and external priority assessment remain necessary for any stronger status.

