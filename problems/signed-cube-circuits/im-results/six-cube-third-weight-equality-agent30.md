# Complete third-weight equality classification in the weighted six-cube

Agent 30 — 4 December 2026. **Analytic companion; independent persistent-identity review and scoped external priority remain pending.** This continues the [five-cube equality theorem](five-cube-weight-equality-agent30.md), using the same established nonedge-refined missing-row lemma. The proof below is uniform over all nonzero real direction weights and uses no enumeration.

## 1. Statement and notation

Let \(A=A_6(a)\) be the weighted Huang cube matrix, \(\lambda^2=\sum_{i=1}^6a_i^2\), and \(V_\sigma=\ker(A-\sigma\lambda I)\), where every \(a_i\ne0\) and \(\sigma=\pm1\). Write
\[
 s_v^\sigma=(A+\sigma\lambda I)e_v.
\]
The complete hierarchy gives \(d_3(6;a)=16\).

**Theorem.** Every three-dimensional subspace of \(V_\sigma\) with support sixteen is one of the following:

| Family | Space | Parity support sizes | Number |
|---|---|---:|---:|
| A | Three stars centered at three distinct neighbors of a vertex \(z\) | \(3+13\) | \(64\binom63=1280\) |
| B | The star at \(z\) and stars at two distinct neighbors of \(z\) | \(6+10\) | \(64\binom62=960\) |

There are exactly 2240 such spaces for each fixed weight vector and eigenspace.

Use parity form
\[
 A=\begin{pmatrix}0&B^{\mathsf T}\\B&0\end{pmatrix},
 \qquad BB^{\mathsf T}=B^{\mathsf T}B=\lambda^2I.
\]
For a minimizing space, let \(E\) be its smaller parity support, \(O\) the other, \(t=|E|\), and \(U\subseteq\mathbb R^E\) its rank-three restriction. Every coordinate of \(U\) is active. Set \(V=U^\perp\), and let \(p_x\) be the projection of \(e_x\) to \(V\). An index with \(p_x=0\), equivalently \(e_x\in U\), is called a loop of the projection columns.

For every projection basis \(I\), the nonedge-refined missing-row lemma states
\[
 |N(E)\setminus O|
 \le\binom{t-2}{2}-q(I),
 \tag{1}
\]
where \(q(I)\) counts pairs of vertices of \(I\) at distance other than two. More generally, for a rank-\(r\) restriction on \(b\) active parity vertices the bound is
\[
 |N(E)\setminus O|\le\binom{b-r+1}{2}-q(I).
 \tag{2}
\]
This is the prior [outer-product lemma](exact-third-weight-agent30.md); its proof and geometric interpretation are also recalled in the five-cube note.

The required minimum opposite-neighborhood sizes are
\[
\begin{array}{c|rrrrrrr}
t&2&3&4&5&6&7&8\\ \hline
\min |N(E)|&10&13&15&16&16&19&21.
\end{array}
\tag{3}
\]
For \(t\le6\), these are \(6t-\binom{t+1}{2}+1\). The last two follow from the Harper initial segments in \(Q_5\): all sets of size at most one, followed by one or two pairs, have closed neighborhoods consisting of the sixteen sets of size at most two and respectively three or five triples. These are already consequences of the complete hierarchy and Harper correspondence.

## 2. Facts about cliques, loops, and positive labels

We use four elementary facts, all proved in detail in the five-cube note and with the identical proofs in \(Q_6\).

1. If \(q(I)=0\) for every projection basis and \(|O|<12\), the nonloop indices are pairwise at distance two. An independent bad pair extends to a forbidden basis. A dependent nonzero pair gives an element of \(U\) supported on two vertices with disjoint neighborhoods, forcing twelve opposite coordinates.
2. A distance-two clique of size at least five lies in one \(N(z)\); its size is at most six. A four-clique is either common-center or one parity of an embedded three-cube. Normalize a clique vertex to the empty set and classify pairwise-intersecting two-element sets to prove this.
3. For \(y\notin N(z)\) of the parity of \(N(z)\),
   \[
   |N(y)\cap N(N(z))|\le3.
   \tag{4}
   \]
   If \(y\) is at distance three from \(z\), only its three moves toward \(z\) can lie in \(N(N(z))\); at larger distance none can.
4. On \(C\subseteq N(z)\), normalize \(u_{z\oplus e_i}=B_{z,z\oplus e_i}v_i\). Pair rows are multiples of \(v_i-v_j\), and the center row is \(\sum_iB_{z,z\oplus e_i}^2v_i\). For a full-support rank-\(d\) restriction, partition coordinates by equality of these normalized functionals. If there are \(k\) classes of sizes \(b_i\), missing pair rows number \(\sum_i\binom{b_i}{2}\). A retained center requires \(k\ge d\); a missing center requires \(k\ge d+1\), since it supplies a positive linear relation. The largest sum at fixed \(k\) is \(\binom{|C|-k+1}{2}\).

Two loops force at least \(2\cdot6-2=10\) opposite coordinates; three force at least thirteen. Thus at \(|O|=10\) there are at most two loops, and at \(|O|=8,9\) there is at most one.

## 3. Parity sizes three through seven

We have \(3\le t\le8\). Substituting (3) into (1), without its nonnegative \(q(I)\), excludes \(t=4,5\):
\[
 t=4:\quad |E|+|O|\ge4+15-1=18;
 \qquad
 t=5:\quad |E|+|O|\ge5+16-3=18.
\]

For \(t=3\), restriction is all of \(\mathbb R^E\) and \(|N(E)|=13\). Three same-parity vertices have this neighborhood exactly when all pair distances are two, hence when they share a unique neighbor. This gives family A.

### 3.1 Size six

Here \(|O|=10\), and (1),(3) force \(q(I)=0\) for every basis. Nonloops form a clique and there are at most two loops.

If all six vertices form \(N(z)\), the sixteen opposite neighbors must have exactly six missing rows. The positive-label rule forces a retained center and class sizes \(4,1,1\): a missing center permits at most \(1+\binom32=4\) missing rows. The resulting restriction is the weighted all-neighbor vector and the two singleton coordinate units, giving family B.

If there are no loops, the clique fact already puts all six vertices in this case. If there is one loop, the other five vertices form a common-center clique \(C\), and
\[
 U=\mathbb R e_y\oplus U_C,\qquad \dim U_C=2.
\]
The set \(C\) has sixteen opposite neighbors. A rank-two space on it can miss at most six, so its opposite support has at least ten coordinates. To fit in \(O\), equality is necessary. The positive-label rule gives classes \(4,1\), with the center retained, forcing a coordinate unit in \(U_C\). This contradicts the definition of the five nonloops.

If there are two loops \(X=\{y_1,y_2\}\), they are at distance two and
\[
 O=N(y_1)\cup N(y_2),\qquad
 U=\mathbb R^X\oplus U_C,\quad |C|=4,\quad \dim U_C=1.
\]
The four nonloops form a clique. An exceptional three-cube clique has twelve private opposite neighbors outside that face, already exceeding \(|O|=10\). Thus \(C\subset N(z)\) is a common-center four-clique.

It has fifteen opposite neighbors, and its full-support line has at least \(15-\binom42=9\) opposite active coordinates \(O_C\). If both loop vertices lie outside \(N(z)\), (4) allows at most six vertices of \(O_C\) inside their neighborhood union, a contradiction. If exactly one lies outside, its contribution is at most three. The inside loop, belonging to \(N(z)\setminus C\), meets \(N(C)\) in exactly the center and the four pair vertices joining it to \(C\), a total of five. Thus at most eight coordinates of \(O_C\) are covered, again a contradiction. Both loops therefore lie in \(N(z)\setminus C\), and \(E=N(z)\), already classified as family B.

### 3.2 Size seven

Here \(|O|=9\) and \(|N(E)|\ge19\), so (1) forces \(q(I)=0\) for every basis. At most one loop occurs, and at most six nonloops can form a clique. Therefore exactly one loop \(y\) occurs and the other six indices form \(C=N(z)\).

Write \(U=\mathbb R e_y\oplus U_C\), with \(\dim U_C=2\). A rank-two restriction on six neighbors has at least six opposite coordinates: the maximum missing count is \(\binom52=10\) out of sixteen. If its opposite support is \(O_C\), (4) gives
\[
 9=|N(y)\cup O_C|\ge6+|O_C|-3.
\]
Equality \(|O_C|=6\) is forced. The positive-label rule then gives retained center and class sizes \(5,1\), forcing a coordinate unit in \(U_C\), a contradiction.

Only \(t=8\) remains.

## 4. Five-column dependencies and the last parity split

Assume \(|E|=|O|=8\). Now \(\dim V=5\), and (1),(3) give
\[
 q(I)\le2\qquad\text{for every projection basis }I.
 \tag{5}
\]
There is at most one loop. Let \(C\) be the set of nonloops, so \(k=|C|\) is seven or eight.

### 4.1 Every four nonloop columns are independent

A minimal dependence among at most four nonzero projection columns gives a nonzero vector in \(U\) with actual parity support of size \(b=2,3,\) or \(4\). By (2) at rank one and (3), its opposite support has size at least
\[
 b=2:\ 10-\binom22=9;\qquad
 b=3:\ 13-\binom32=10;\qquad
 b=4:\ 15-\binom42=9.
\]
All exceed eight. Hence every subset of at most four nonloop columns is independent.

### 4.2 A dependent five-set must be a common-center clique

First observe that any five-element parity set \(F\) in \(Q_6\) which is not a common-center clique has at least eighteen opposite neighbors.

If its maximum intersection with a neighborhood is at most three, let \(m,h\) be the edge and triangle counts of its distance-two graph. As in the five-cube note, \(2m-h\le12\), so
\[
 |N(F)|=30-2m+h\ge18.
\]
If the maximum is four, write \(F=C_0\cup\{y\}\) with four neighbors \(C_0\) of \(z\), and \(y\notin N(z)\). The four-set has fifteen neighbors, and (4) gives \(|N(F)|\ge15+6-3=18\). The only remaining maximum is five, precisely a common-center clique.

Now let five nonloop projection columns be dependent. By Section 4.1, their dependence is a full-support line on those five indices. If they were not a common-center clique, the opposite support bound eight and neighborhood bound eighteen would require at least ten missing rows. For a full-support line on five coordinates, every four-coordinate projection set is a basis of its four-dimensional orthogonal complement. Equation (2), at rank one, forces \(q(I)=0\) for every such four-set. Every pair belongs to one of them, so all five vertices are pairwise at distance two, hence form a common-center clique after all. This contradiction proves the assertion.

In particular, any five nonloop indices containing a distance-nontwo pair are independent and form a basis of \(V\).

## 5. A matching obstruction forces a four-dimensional face

Let \(H\) be the graph on \(C\) joining pairs at distance other than two. If three edges of \(H\) used at most five vertices, extend their endpoints to a five-set. That set is not a clique, so Section 4.2 makes it a projection basis, contradicting (5). Thus any three edges of \(H\) must have six distinct endpoints.

If \(H\) has at least three edges, this implies that it is a matching: any adjacent pair together with a third edge would use at most five vertices.

The alternative \(|E(H)|\le2\) is impossible. Deleting one endpoint from each edge leaves a clique of at least five vertices, lying in a neighborhood \(N(z)\). Every vertex outside \(N(z)\) has at least two nonedges to this five-clique, by the distance observation. There can therefore be at most one such outside vertex. Since \(k\ge7\) but \(|N(z)|=6\), the only remaining possibility is \(k=7\), all six neighbors of \(z\), and one outside vertex. That outside vertex has at least three nonedges to the full six-neighbor set, contradicting \(|E(H)|\le2\).

Thus \(H\) is a matching with at least three edges. It cannot leave a five-clique in \(C\): a five-clique lies in one \(N(z)\), and any vertex outside \(N(z)\) would have at least two incident edges in \(H\), contrary to the matching condition. All of \(C\) would then lie in \(N(z)\), impossible for \(k\ge7\). Since a matching with \(m\) edges on \(k\) vertices leaves a clique of size \(k-m\), we conclude:
\[
 k=7:\quad H\text{ has exactly three edges and one isolated vertex};
 \qquad
 k=8:\quad H\text{ is a perfect matching of four edges}.
 \tag{6}
\]

Both geometries lie in one four-dimensional cube face.

For \(k=7\), translate the isolated vertex to the empty set. The other six vertices are two-element coordinate sets, with disjointness graph a perfect matching. Choose a disjoint pair \(\{1,2\},\{3,4\}\). Each of the other four two-sets must meet both, so these four are exactly \(\{1,3\},\{1,4\},\{2,3\},\{2,4\}\). Thus all seven vertices belong to the four-face on directions \(1,2,3,4\).

For \(k=8\), translate one vertex to the empty set, and call its unique nonneighbor \(w\). The other six vertices are two-sets and are all at distance two from \(w\). The weight of \(w\) is four or six; weight six gives distance four from every two-set and is impossible. Thus \(w\) is a four-set, and the other six vertices are its six two-element subsets. Again the entire set lies in one four-face.

There are two directions outside this face. Each vertex of \(C\) has one opposite neighbor in each outside direction, and all \(2k\) such neighbors are private relative to \(C\). If there is no loop, \(U\) has full support on \(C=E\), so all \(2k\) are active. If there is one loop, remove its coordinate-unit summand:
\[
 U=\mathbb R e_y\oplus U_C.
\]
Then \(U_C\) still has full coordinate support on \(C\), so these private neighbors are again active on the full space. In either case
\[
 |O|\ge2k\ge14,
\]
contradicting \(|O|=8\). This excludes the last parity split.

## 6. Converse, counts, and scope

Three neighbor-centered stars have union support \(3+(3\cdot6-5)=16\). A center star and two neighbor stars have parity support \(6+(2\cdot6-2)=16\). Their parity restrictions prove linear independence.

The smaller parity sizes three and six distinguish the two families. The common center is unique; in family B, the missing pair rows identify the four-element nonsingleton class and hence the chosen two singleton neighbors. Minimum-support uniqueness then gives exactly
\[
 64\binom63+64\binom62=1280+960=2240
\]
subspaces in either eigenspace at every nonzero direction weighting.

This settles the third-weight equality case at dimension six. Together with the preceding notes and the earlier \(n\ge11\) theorem, the remaining third-weight equality dimensions are seven through ten. The fourth-weight equality dimensions six through seventeen remain unclassified by these notes; their values, like all generalized support weights, are already fixed by the complete hierarchy. No complete original circuit-classification claim is made.

