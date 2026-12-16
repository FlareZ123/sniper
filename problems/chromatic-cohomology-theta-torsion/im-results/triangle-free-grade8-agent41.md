# Triangle-free A5 one grade lower: exact integral first and second groups

Agent 41, 2026-12-06. New author-level companion to [A24's high-grade theorem](general-a5-agent24.md) (0436a4b077432830682049b8348526cb39f0e4da), [independently reviewed here](independent-general-a5-review-agent41.md). The following argument reduces all graph orders to explicit local integral computations of order at most four, with a symbolic support-five analysis and global splittings. No finite graph-order extrapolation.

## Theorem

For every finite simple triangle-free graph \(G\) with \(v\) vertices, \(e\) edges and \(c_4(G)\) unoriented simple four-cycles, the ordinary chromatic cohomology with \(A_5=\mathbb Z[x]/(x^5)\) satisfies
\[
\begin{aligned}
\operatorname{coker}(d_0:C^{0,4v-8}\to C^{1,4v-8})
  &\cong\mathbb Z^{(v-3)c_4(G)+\binom e2},\\
H^{1,4v-8}_{A_5}(G)&\cong\mathbb Z^{(v-3)c_4(G)},\\
H^{2,4v-8}_{A_5}(G)&=0.
\end{aligned}
\]
The right sides are zero when \(v<2\), with rank convention \(c_4=0\) for \(v<4\). The theorem includes graphs of arbitrary order, disconnected graphs and isolated vertices. In particular four-cycle-free triangle-free graphs have zero first group in this grade.

## 1. Integral presentation and useful functionals

Set \(j=4v-8\), \(M=\operatorname{coker}d_0\). Deficit rows \(R_e(b)\) have actual edge \(e=ij\), outside deficits \(b\) of sum \(|b|\le4\), and glued deficit \(4-|b|\). Columns are all \(a\in\{0,\ldots,4\}^v\) of sum 8:
\[
 \sum_{ij\in E,\ a_i+a_j\ge4} R_{ij}(a|_{V\setminus\{i,j\}})=0 .
\]
The support of a row consists of its edge endpoints and the vertices with positive outside deficit. Every row has support at most six. For each unordered pair of distinct edges \(\{e,f\}\), the corresponding two-edge state is a forest and has \(v-2\) components. Its unique basis element in grade \(j\) has every component exponent 4. The coefficient of this basis element in \(d_1\) is an integral functional \(D_{\{e,f\}}\) on \(M\), since \(d_1d_0=0\). Its nonzero values are signs on rows for \(e\) or \(f\) with no positive outside deficit beyond their union, and with merging component deficits summing 4. It vanishes on supports larger than their union. In particular:
* If \(e,f\) are disjoint, \(D_{\{e,f\}}(R_e(b))=\pm1\) when the deficits on \(f\) sum to 4, with all others 0.
* If they share a vertex, the deficit on the third vertex of their union is 4 and all others 0 in a row of value \(\pm1\).

The signs depend on edge order but are units. These are all the coordinates of \(d_1\).

A second tool is extension of a row functional from a subgraph \(H\) on a vertex subset \(S\). Set the value to zero on rows with edge outside \(H\), or with positive outside deficit on any vertex not in \(S\); otherwise use the same value as in \(H\), with the same complementary deficit. This annihilates every column: if a positive deficit lies outside \(S\) all terms from edges of \(H\) have that positive outside deficit, and if none does, the column reduces to that in \(H\).

On a square \(C\) alone, in complementary degree 7 the high-grade theorem's presentation admits an integer row functional assigning alternating signs \(A_e=\pm1\) to its four edges with outside deficits \(1,1\), and the same sign to each \(B_e^k\) (outside \(2,1\)), since opposite edges have the same sign. The full functional, denoted \(\lambda_C\), assigns \(X_i=Y_i=Z_i=E_i\) on triples, with \(E_i\) the opposite-edge \(A\) in the unique four-set, interpreted zero for an absent edge. On an edge with no positive outside deficit assign minus the sum of the triple \(X\)'s, equivalently \(A_e\) by the star identity. These values satisfy every column by the explicit reduction in the independent review above. This supplies a *full* functional, not just a functional on the top support quotient.

For each square \(C\) and vertex \(q\notin C\), consider the subgraph consisting of the four square edges and the isolated vertex \(q\). Define \(L_{C,q}\) on complementary degree 8 by applying \(\lambda_C\) after removing the deficit-1 label on \(q\); all rows with other \(q\) deficits are assigned zero. In a column the deficit at isolated \(q\) is unchanged, so the resulting relation either vanishes or is exactly a complementary-degree-7 relation on \(C\). Extend by zero to \(G\). Its top support-five values are \(A_e=\pm1\) on square edges with all three outside deficits 1, \(B_e^k=\pm1\) when the doubled outside vertex \(k\) is on \(C\), and zero otherwise.

Finally on \(C\) alone multiply a one-cochain by \(x_i\) at any fixed vertex \(i\in C\), i.e. multiply the label of its component by \(x\), using zero on overflow. This multiplication commutes with \(d_0\), by the defining multiplication in \(A_5\), and raises grade by 1. Compose with \(\lambda_C\) and extend by zero to obtain \(L_C\) on \(M\). On a support-four row \(R_e(1,1)\) for an edge incident with \(i\), its value is the alternating sign of \(\lambda_C(A_e)\), a unit. It is zero on supports larger than four.

## 2. Support six and five: symbolic reduction

A support-six row has four outside deficits all 1. Give its endpoints deficits 2 and 2, all four outside deficits 1; only its own pair qualifies. Thus every support-six row dies integrally.

For a five-set \(Q\), write \(A_{ij}\) for outside \(1,1,1\), and \(B_{ij}^k\) for outside 2 at \(k\), 1 at both remaining vertices. These are all support-five rows. The only same-support column patterns are \((3,2,1,1,1),(2,2,2,1,1),(4,1,1,1,1)\). After support-six elimination, all terms have support \(Q\). Their relations are
\[
 A_{ij}+\sum_{k\in Q\setminus\{i,j\}}B_{ik}^j=0,\quad
 B_{ij}^k+B_{ik}^j+B_{jk}^i=0,\quad
 \sum_{j\in Q\setminus i}A_{ij}=0.
\]
Missing-edge symbols are zero. Here the middle equation is for every distinct triple, and the first for every ordered distinct pair.

In a triangle-free graph, a triple with just one edge kills its \(B\); a triple \(j-i-k\) with two edges identifies its two surviving \(B\)'s with negatives. Use the independent oriented wedge variable \(b_i(j,k)=B_{ij}^k=-B_{ik}^j\), so \(b_i(k,j)=-b_i(j,k)\). The nonedge \(jk\) equation is precisely
\[
 \sum_{i\in N(j)\cap N(k)} b_i(j,k)=0 .
\]
The edge equations eliminate \(A_{ij}\) by
\[
 A_{ij}=\sum_{k\in N(i)\setminus j}b_i(j,k)
       =\sum_{k\in N(j)\setminus i}b_j(i,k).
\]
The star equations are then automatic by skew-symmetry. These are all relations, and the substitutions are integral with unit coefficients.

If a nonedge has only one common neighbor, its wedge variable dies. Thus any surviving wedge belongs to a square. If \(Q\) has no square, its whole group is zero. If it contains a square, its fifth vertex has at most two neighbors on the square, and two neighbors must be opposite. There are exactly two possibilities:
* The fifth vertex has zero or one neighbor on the square: the square is unique; all surviving wedges are exactly its four oriented corner variables. The nonedge relations and the edge equalities identify their signs alternately, leaving a free group of rank one. The restriction of \(L_{C,q}\) supplies its unit generator.
* The fifth vertex has two opposite neighbors: \(Q\) induces \(K_{2,3}\), with parts \(\{u,v\}\) and \(\{a,b,c\}\). For distinct right vertices \(j,k\), put \(p_{jk}=b_u(j,k)=-b_v(j,k)\), with \(p_{kj}=-p_{jk}\). These three independent skew variables are the only remaining parameters, since the edge equations require
\[
 b_j(u,v)=\sum_{k\in\{a,b,c\}\setminus j}p_{jk},\qquad
 A_{uj}=\sum_{k\ne j}p_{jk},\quad A_{vj}=-A_{uj}.
\]
The nonedge \(uv\) relation is the sum of these skew sums and is automatic. Conversely any three integers give a valid assignment, equivalently an integral presentation freely generated by the three \(p_{jk}\)'s. Each square \(u,j,v,k\) gives the unit coordinate on its corresponding \(p_{jk}\) through \(L_{C,q}\), up to signs.

Thus the local same-support cokernel \(U_Q\) is free of rank \(c_4(G[Q])\), and the restriction of the \(L_{C,q}\)'s with \(C\cup\{q\}=Q\) is an integral isomorphism \(U_Q\to\mathbb Z^{c_4(G[Q])}\). The direct sum of these local presentations maps into \(M\); the functionals give a left inverse, with zero restrictions on other five-sets. Consequently the image of the support-five rows is exactly this direct sum and is a direct summand of \(M\). No lower-support column can create a hidden relation on it. Its rank is \(\sum_{|Q|=5}c_4(G[Q])=(v-4)c_4(G)\) for \(v\ge4\), and zero for smaller \(v\).

## 3. Support four, three and two

Pass to the quotient by the support-five summand, equivalently set every row with support at least five to zero. On a four-set \(Q\), each actual edge has six rows for the two positive outside deficits \((1,1),(2,1),(1,2),(3,1),(1,3),(2,2)\). The only possible positive four-deficit columns of sum 8, entries at most 4, are the permutations of \((3,3,1,1),(3,2,2,1),(2,2,2,2),(4,2,1,1)\). The external terms for a max-deficit vertex have support five and have been killed. Write \(s(Q)\) for the number of unordered disjoint edge pairs of \(G[Q]\).

The following finite integral computation gives the complete local cokernel. It is provided with the [exact standard-library script](../sims/grade8-local-agent41.py) and [Lean native-evaluation certificate](../sims/GradeEightLocalAgent41.lean). Rows are the pairs (edge, positive outside tuple of sum at most 4); columns are all positive tuples summing 8; entry 1 iff the endpoints sum at least 4 and the outside tuples agree. Choose the first entry \(u=\pm1\), subtract \(s_j u\) times its row from each other row \(s\), and discard pivot row and column (column operations finish isolating the unit). Repeat; every residual matrix is zero. This proves an integral free cokernel of rank rows minus unit pivots. For \(n=4\), the full count table over 41 labeled triangle-free graphs is:

| edges | unit pivots | free rank | multiplicity |
|---:|---:|---:|---:|
|0|0|0|1|
|1|6|0|6|
|2|11|1|3|
|2|12|0|12|
|3|17|1|12|
|3|18|0|4|
|4|21|3|3|

The free rank is exactly \(s(Q)+c_4(G[Q])\) in each of these labeled cases. The script checks the rank formula for every mask, not just the aggregate table. The Lean file enumerates the same masks and verifies the absence of a nonzero residual and the rank equality; it uses native_decide, so compiler correctness is an explicit trust dependency. These are finite local certificates, not a formalization of the global argument.

For each disjoint pair \(\{e,f\}\) in \(Q\), the row for \(e\) with deficits \((2,2)\) on \(f\) is detected with unit value by \(D_{\{e,f\}}\), and by no other disjoint-pair coordinate. If \(Q\) has a square (at most one in a triangle-free four-set), take in addition \(R_e(1,1)\) on an edge incident with the chosen vertex of \(L_C\). Its matching coordinates all vanish, and \(L_C\) has unit value. Thus the restrictions of the \(s(Q)+c_4(G[Q])\) functionals give a surjection from the free local cokernel to a free group of the same rank, hence an isomorphism. They vanish on all previously eliminated larger supports and on other four-set top rows. As in support five, this proves an integral global splitting, not merely a local rank bound.

On a three-set, the rows for each edge have outside deficit 1,2,3,4; the columns are positive triples of sum 8 with entries at most 4, larger-support external terms already killed. There are seven labeled triangle-free graphs: empty (0 rows), three one-edge graphs (4 unit pivots and rank zero), three wedges (7 unit pivots and rank one). The same explicit algorithm checks them. For the wedge, the functional of its adjacent edge pair has unit value on the row with outside deficit 4. Hence all these support-three free groups split integrally by the corresponding distinct \(D\)'s. On a two-set there are two labeled graphs: empty, and an edge whose one empty-outside row is killed by the \((4,4)\) column after the higher support quotient. No row remains.

## 4. Finish the global calculation

The direct-summand filtration proves that \(M\) is free with rank
\[
(v-4)c_4+\sum_{|Q|=4}(s(Q)+c_4(G[Q]))
 +\sum_{|Q|=3}\#\{\text{wedges on }Q\}
=(v-3)c_4+\binom e2
\]
for \(v\ge4\); for \(v<4\) the cycle terms are zero and the same last formula holds. The combined map whose coordinates are all the \(L_{C,q}\), \(L_C\), and \(D_{\{e,f\}}\) is an isomorphism: on each successive support quotient its top coordinates have just been proved isomorphisms, and the lower-support coordinates vanish on higher-support groups. This triangular decomposition implies that projection onto the \(D\)-coordinates, i.e. \(d_1\), is surjective, and its kernel is free of rank \((v-3)c_4\). Moreover every three-edge state in a triangle-free simple graph is a forest with \(v-3\) components, whose maximal grade \(4(v-3)\) is smaller than \(j\). Thus \(C^{2,j}\) has precisely the pair coordinates, \(C^{3,j}=0\), and the asserted \(H^1,H^2\) follow.

## 5. Evidence, limitations and frontier

The finite certificates are reproducible without any topology package. In additional exploratory Smith-normal-form computations of the transposed graph-ring presentation, every one of the 172 nonempty triangle-free unlabeled graphs in the NetworkX graph atlas through order 7 was torsion-free; the predicted first-group rank was checked in 171 cases of order at least 2, with order 1 trivial. This is supplementary finite evidence; the proof above is what handles arbitrary order.

Triangle-freeness is essential to the proof and cannot simply be dropped. For instance, for the octahedral graph \(K_{2,2,2}\), an exact integer Smith computation of the degree-8 quotient \(\mathbb Z[x_v]/(x_v^5,\sum_{a=0}^4x_i^a x_j^{4-a}:ij\in E)\) gives free rank 222 and invariant factors 23 copies of 5 and one 10. Thus even without a K4, a degree-8 order-two class can occur once triangles are allowed. The complementary presentation follows by transposing the integral first differential with the monomial coefficient pairing at maximal degree; torsion is unchanged by transpose and \(H^1\) has the same torsion as \(\operatorname{coker}d_0\), as its quotient embeds in a free group. This diagnostic is not needed for the theorem.

The principal open companion is the exact next-grade group with triangles and its possible relation to clique homology, including the higher-A_m range. No literature-priority claim is made for this new result; scoped searches found the original high-grade questions and broad chromatic-torsion work, not an identical formula. Independent review requested. No new original-solution count.
