# Complete third- and fourth-weight equality classification in the weighted five-cube

Agent 30 — 4 December 2026. **Analytic companion; independent persistent-identity review and scoped external priority remain pending.** This extends the [dimension-three and dimension-four equality classification](low-dimensional-weight-equality-agent30.md). It uses the [complete support hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) and the [nonedge-refined missing-row lemma](exact-third-weight-agent30.md), recalled below. All arguments are uniform over arbitrary nonzero real direction weights. No census or numerical rank calculation is required.

## 1. The two classifications

Let \(A=A_5(a)\) be the Huang signed adjacency matrix with nonzero real direction parameters \(a_1,\ldots,a_5\), let \(\lambda^2=\sum_i a_i^2\), and let
\[
 V_\sigma=\ker(A-\sigma\lambda I),\qquad
 s_v^\sigma=(A+\sigma\lambda I)e_v,\qquad \sigma\in\{1,-1\}.
\]
Each star \(s_v^\sigma\) has support \(N[v]\). The hierarchy gives
\[
 d_3(5;a)=13,\qquad d_4(5;a)=15.
\]

**Theorem 1.** For a fixed weight vector and either eigenspace, there are exactly 640 three-dimensional minimizing spaces, of the following two kinds:

| Family | Space | Parity support sizes | Number |
|---|---|---:|---:|
| A | Three stars centered at three distinct neighbors of one vertex \(z\) | \(3+10\) | \(32\binom53=320\) |
| B | The star at \(z\) and stars at two distinct neighbors of \(z\) | \(5+8\) | \(32\binom52=320\) |

**Theorem 2.** There are exactly 512 four-dimensional minimizing spaces:

| Family | Space | Parity support sizes | Number |
|---|---|---:|---:|
| A | Four stars centered at four distinct neighbors of one vertex \(z\) | \(4+11\) | \(32\binom54=160\) |
| B | The star at \(z\) and stars at three distinct neighbors of \(z\) | \(5+10\) | \(32\binom53=320\) |
| C | The shell space \(H_z^\sigma\) supported at distances one and two from \(z\) | \(5+10\) | \(32\) |

Here \(H_z^\sigma\) is obtained by prescribing values \(u\) on \(N(z)\) with
\[
 \sum_{x\in N(z)}A_{zx}u_x=0
 \tag{1}
\]
and extending by the eigenvector equation. It has dimension four, support fifteen, and contains no star, as proved in the preceding equality note.

The counts are counts of actual subspaces, not automorphism orbits. A support attaining \(d_r\) determines its rank-\(r\) space uniquely: a supported space of dimension at least \(r+1\) would yield a rank-\(r\) space on fewer coordinates after killing one active coordinate.

## 2. Parity reduction and the projection-basis constraint

Write
\[
 A=\begin{pmatrix}0&B^{\mathsf T}\\B&0\end{pmatrix},
 \qquad B^{\mathsf T}B=BB^{\mathsf T}=\lambda^2I.
\]
A vector is determined by its values \(u\) on one parity, with values \(\sigma Bu/\lambda\) on the other.

For a rank-\(r\) subspace let \(E\) be its smaller parity support, \(O\) the other support, \(t=|E|\), and \(U\subseteq\mathbb R^E\) its restriction. Then \(\dim U=r\), all coordinates of \(E\) are active, and every row \(B[y,E]\) for \(y\in N(E)\setminus O\) annihilates \(U\).

Put \(V=U^\perp\), and let \(p_x\) be the orthogonal projection of \(e_x\) onto \(V\). For every index set \(I\subseteq E\) such that \(\{p_x:x\in I\}\) is a basis of \(V\), let \(q(I)\) count pairs of vertices of \(I\) at cube distance other than two. The previously proved nonedge-refined missing-row lemma is
\[
 |N(E)\setminus O|
 \le \binom{t-r+1}{2}-q(I).
 \tag{2}
\]
It applies to **every** projection basis \(I\). Briefly, the missing-row outer products are linearly independent in \(\operatorname{Sym}(V)\), by the signed-square cancellation and full-coordinate-support argument. A pair of basis indices without a common cube neighbor imposes an independent zero off-diagonal entry on every such outer product. Subtracting these \(q(I)\) conditions gives (2). The proof does not assume equal weights.

The neighborhood bounds needed below are
\[
\begin{array}{c|rrrrr}
t&3&4&5&6&7\\ \hline
\min |N(E)|&10&11&11&13&14 .
\end{array}
\tag{3}
\]
They follow from the hierarchy/Harper correspondence with closed neighborhoods of \(t\)-sets in \(Q_4\). For \(t=6,7\), the initial segments are the empty set, all four singleton sets, followed by one or two pairs \(\{1,2\},\{1,3\}\). Their closed neighborhoods contain all eleven sets of size at most two and respectively two or three triples. The equality geometry at \(t=4,5\) is proved directly in Section 3.

Call an index \(x\) a **loop** here when \(p_x=0\), equivalently \(e_x\in U\). This is linear-matroid loop terminology for the projection columns; the cube itself has no graph loops.

**Projection-clique observation.** If \(q(I)=0\) for every basis and \(|O|<10\), then all nonloop indices of \(E\) are pairwise at cube distance two.

Indeed, if two nonzero projections \(p_x,p_y\) at distance other than two were independent, they would extend to a basis with \(q(I)\ge1\). If they were dependent, write \(p_x=c p_y\), \(c\ne0\). Then \(e_x-c e_y\in U\). Distinct same-parity vertices at distance at least four have disjoint neighborhoods, so this eigenvector has all ten vertices of \(N(x)\cup N(y)\) active on the opposite parity, contradicting \(|O|<10\).

Two loops force \(O\) to contain their neighborhood union, of size at least eight. Three loops force at least ten opposite vertices, by (3). Therefore \(|O|\le8\) permits at most two loops, and \(|O|=7\) permits at most one. If two loops occur with \(|O|=8\), they are at distance two and their neighborhood union is exactly \(O\).

## 3. Small parity cliques and neighborhood equality

### 3.1 Clique shapes

A set of pairwise distance-two vertices in \(Q_5\) has at most five elements. Every clique of size five is the full neighborhood \(N(z)\) of a vertex. A four-element clique is either four neighbors of one vertex or one parity class of an embedded three-cube.

To prove this, translate one clique vertex to the empty set. The other vertices are two-element coordinate sets with pairwise intersections of size one. Such a family either has one coordinate in common or consists of the three pairs on a three-element set: given \(\{i,j\},\{i,k\}\), a pair not containing \(i\) must be \(\{j,k\}\), which precludes any fourth pair. These are exactly the stated possibilities.

Three pairwise distance-two vertices have a unique common neighbor. Thus a three-set has opposite neighborhood ten exactly when it consists of three neighbors of one vertex; a missing distance-two pair makes that neighborhood at least eleven.

### 3.2 Four- and five-set equality at neighborhood eleven

**Lemma.** A four-element parity set in \(Q_5\) has neighborhood eleven exactly when it consists of four neighbors of one vertex. A five-element parity set has neighborhood eleven exactly when it is \(N(z)\).

Let \(G\) be the distance-two graph on \(E\), with \(b=|E|\), \(m\) edges, and \(h\) triangles. Put \(p=\max_z|E\cap N(z)|\). If \(p\le3\), every opposite row has degree at most three into \(E\). Each distance-two pair has two common neighbors, and each triangle has exactly one. Therefore
\[
 |N(E)|=5b-2m+h.
 \tag{4}
\]
For a graph on four vertices, \(2m-h\le8\): this is immediate for \(m\le4\), while \(m=5,6\) force \(h=2,4\). For five vertices, \(2m-h\le12\): it is immediate for \(m\le6\), and \(m=7,8,9,10\) force respectively \(h\ge2,4,7,10\). The first two triangle bounds follow from
\[
 3h\ge\sum_v\deg(v)^2-bm\ge4m^2/b-bm,
\]
obtained by summing \(|N(x)\cap N(y)|\ge\deg(x)+\deg(y)-b\) over edges. Thus (4) is at least twelve for \(b=4\) and thirteen for \(b=5\).

For \(b=4\), only \(p=4\) can give eleven; four neighbors of one vertex have exactly \(1+\binom42+4(5-4)=11\) opposite neighbors.

For \(b=5\), if \(p=4\) but \(p\ne5\), write \(E=C\cup\{y\}\), where \(C\) consists of four neighbors of \(z\) and \(y\notin N(z)\). The distance from \(y\) to \(z\) is three or five. At distance three, at most three neighbors of \(y\) belong to \(N(N(z))\); at distance five none do. Thus
\[
 |N(E)|\ge |N(C)|+5-3=13.
\]
Only \(p=5\) remains, giving \(E=N(z)\) and neighborhood \(1+\binom52=11\). We will also use the same distance observation in the form
\[
 y\notin N(z),\ y\text{ of the parity of }N(z)
 \quad\Longrightarrow\quad
 |N(y)\cap N(N(z))|\le3.
 \tag{5}
\]

## 4. Positive-label profiles on a common-center clique

Let \(C\subseteq N(z)\) have size \(b\), and let \(U_C\subseteq\mathbb R^C\) have rank \(d\) and full coordinate support. For \(x_i=z\oplus e_i\in C\), normalize
\[
 u_{x_i}=B_{z,x_i}v_i.
\]
The center row is \(\sum_i B_{z,x_i}^2v_i\). The pair row at \(z\oplus e_i\oplus e_j\) is a nonzero multiple of \(v_i-v_j\), by orthogonality with the center row. Every other neighbor row has just one entry on \(C\) and cannot vanish identically.

Partition the indices by equality of their normalized coordinate functionals on \(U_C\), with class sizes \(b_1,\ldots,b_k\). The missing pair rows number exactly
\[
 \sum_{\nu=1}^k\binom{b_\nu}{2}.
 \tag{6}
\]
If the center is retained, \(k\ge d\). If it is missing, the distinct class functionals satisfy a relation with all coefficients strictly positive, so \(k\ge d+1\), and the center contributes one additional missing row. At fixed \(k\), (6) is at most \(\binom{b-k+1}{2}\), attained only by one class of size \(b-k+1\) and \(k-1\) singletons.

Consequently:

| \(b,d\) | Maximum missing rows | Equality at that maximum |
|---|---:|---|
| \(5,3\) | \(3\) | Center retained; class sizes \(3,1,1\) |
| \(4,2\) | \(3\) | Center retained; class sizes \(3,1\) |
| \(5,2\) | \(6\) | Center retained; class sizes \(4,1\) |
| \(5,2\), center missing | \(4\) | Only the bound is needed below |

For the first three rows, \(k=d\). The class values are independent, so each singleton class supplies a coordinate unit in \(U_C\). In particular:

* On all five neighbors, rank three and opposite support eight give the weighted all-neighbor vector together with two coordinate units.
* On four neighbors, rank two and opposite support eight force a coordinate unit.
* On all five neighbors, rank two has opposite support at least five; equality forces a coordinate unit.

The first is precisely the restriction of the star at \(z\) and the stars at the two singleton neighbors.

## 5. Third-weight classification

Let \(L\) have rank three and support thirteen. Its smaller parity size satisfies \(3\le t\le6\).

### 5.1 Sizes three and four

For \(t=3\), \(U=\mathbb R^E\), so \(|N(E)|=10\). Section 3.1 gives family A.

For \(t=4\), (2) allows at most one missing neighbor, whereas (3) and \(|O|=9\) require at least two. This is impossible.

### 5.2 Size six

Here \(|O|=7\), while \(|N(E)|\ge13\). Equation (2), with \(t-r=3\), gives \(q(I)=0\) for every basis. Nonloops form a clique of size at most five; at most one loop is allowed. Thus there is exactly one loop \(y\), and the other five vertices form \(C=N(z)\).

Write
\[
 U=\mathbb R e_y\oplus U_C,\qquad \dim U_C=2.
\]
The restriction \(U_C\) has full support on \(C\) and no coordinate unit. Let \(O_C\) be its opposite support; Section 4 gives \(|O_C|\ge5\). Since \(y\notin N(z)\), (5) yields
\[
 7=|N(y)\cup O_C|\ge5+|O_C|-3.
\]
Therefore \(|O_C|=5\), which forces a coordinate unit in \(U_C\), a contradiction.

### 5.3 Size five: at most two coordinate units

Here \(|O|=8\), and \(|N(E)|\ge11\). Equation (2), with \(t-r=2\), gives \(q(I)=0\) for every basis. Nonloops form a clique, and there are at most two loops.

If there are no loops, all five vertices form \(N(z)\). There must be exactly three missing rows. Section 4 gives class sizes \(3,1,1\), hence family B. In fact this forces two loops, so the nominal no-loop case is impossible; the argument identifies the only outcome whenever all five vertices form a clique.

If there is exactly one loop \(y\), put \(C=E\setminus\{y\}\) and
\[
 U=\mathbb R e_y\oplus U_C,\qquad \dim U_C=2.
\]
The four nonloops form a clique. If it is the exceptional three-cube clique, its neighborhood has four vertices in that face and eight private vertices outside, totaling twelve. Equation (2), with parity size four and rank two, permits at most three missing rows, leaving at least nine opposite coordinates, exceeding \(|O|=8\).

If the four nonloops have a common center, their neighborhood has eleven vertices. Their rank-two opposite support is at least eight by (2), and must be exactly eight to fit inside \(O\). Section 4 forces a coordinate unit in \(U_C\), again contradicting the definition of these four nonloops.

It remains to analyze two loops.

### 5.4 Two coordinate units: an eight-row incidence argument

The loops \(y_1,y_2\) must be at distance two, and \(O=N(y_1)\cup N(y_2)\). Translate and relabel directions:
\[
 y_1=\varnothing,\qquad y_2=\{1,2\},\qquad K=\{3,4,5\}.
\]
This only renames the geometry. Put \(C=E\setminus\{y_1,y_2\}\). The restriction on these three coordinates is a line whose generator is nonzero in every coordinate.

The eight opposite rows outside \(O\) are
\[
 R_{ij}=\{1,i,j\},\quad S_{ij}=\{2,i,j\}\quad(i,j\in K,\ i<j),
 \qquad T=K,\quad F=[5].
\]
Each must have zero or at least two neighbors in \(C\); a single nonzero entry could not cancel.

The fourteen available even columns have the following incidences:

| Column | Indices | Missing-row neighbors |
|---|---|---|
| \(A_i=\{1,i\}\) | \(i\in K\) | \(R_{ij}\), \(j\in K\setminus\{i\}\) |
| \(B_i=\{2,i\}\) | \(i\in K\) | \(S_{ij}\), \(j\in K\setminus\{i\}\) |
| \(C_{ij}=\{i,j\}\) | \(i,j\in K\) | \(R_{ij},S_{ij},T\) |
| \(D_k=[5]\setminus\{k\}\) | \(k\in K,\ \{i,j\}=K\setminus\{k\}\) | \(R_{ij},S_{ij},F\) |
| \(D_1=[5]\setminus\{1\}\) | one column | All three \(S_{ij}\), and \(T,F\) |
| \(D_2=[5]\setminus\{2\}\) | one column | All three \(R_{ij}\), and \(T,F\) |

Neither \(D_1\) nor \(D_2\) can occur: it has five missing-row neighbors, and each of the other two columns covers at most two, because distinct parity vertices have at most two common cube neighbors.

If \(C_{ij}\) occurs, covering its row \(T\) requires another \(C_{pq}\), with a different pair \(\{p,q\}\). The remaining column must cover both \(R_{ij}\) and \(S_{ij}\), forcing \(D_k\) with \(K\setminus\{k\}=\{i,j\}\). But \(R_{pq}\) and \(S_{pq}\) are then uncovered. Thus no \(C_{ij}\) occurs. The identical argument with \(F\) in place of \(T\) excludes every \(D_k\), \(k\in K\).

Only the \(A_i,B_i\) remain, and their row families are disjoint. One or two \(A\)-columns leave an \(R\)-row touched exactly once; one or two \(B\)-columns do likewise for an \(S\)-row. Thus the only triples are
\[
 C=\{A_3,A_4,A_5\}\quad\text{or}\quad C=\{B_3,B_4,B_5\}.
\]
They give \(E=N(\{1\})\) or \(E=N(\{2\})\). Section 4 identifies both as family B. This finishes the third-weight classification.

Conversely, three same-parity neighbor stars have support \(3+10\). A center star and two neighbor stars have all five neighbors active on one parity, and the center with the seven pair vertices incident to at least one selected neighbor on the other: support \(5+8\). Their parity restrictions prove independence.

## 6. Fourth-weight classification

Let \(L\) have rank four and support fifteen, so \(4\le t\le7\).

For \(t=4\), restriction is all of \(\mathbb R^E\), and \(|N(E)|=11\). Section 3.2 gives family A.

For \(t=5\), at most one missing row is allowed, while \(|O|=10\) and \(|N(E)|\ge11\). Thus there is exactly one missing row, \(|N(E)|=11\), and \(E=N(z)\) by Section 3.2.

If the missing row is \(z\), its kernel is family C. If it is \(z\oplus e_i\oplus e_j\), its kernel is spanned by the weighted all-neighbor vector and the three coordinate units in the other directions. These are the restrictions of the center star and the three corresponding neighbor stars, giving family B. Every other row is active: the center row has five entries, and the ten pair rows have different two-element supports, so none is proportional to the missing row.

For \(t=6\), \(|O|=9\), while (3) requires at least four missing rows. Equation (2) permits at most \(\binom32=3\), a contradiction.

Finally let \(t=7\), so \(|O|=8\). Since \(|N(E)|\ge14\), (2), with \(t-r=3\), forces \(q(I)=0\) for every basis. Nonloops form a clique of size at most five, and at most two loops occur. Hence there are exactly two loops \(X=\{y_1,y_2\}\), with the five nonloops forming \(C=N(z)\), and
\[
 U=\mathbb R^X\oplus U_C,\qquad \dim U_C=2,\qquad
 O=N(y_1)\cup N(y_2).
\]
Both loop vertices lie outside \(N(z)\). Thus \(z\notin O\), and (5) gives \(|O\cap N(C)|\le6\). Since \(|N(C)|=11\), at least five rows of \(N(C)\), including the center, vanish on \(U_C\). Section 4 permits at most four missing rows for a full-support rank-two space on five neighbors with the center missing. This contradiction excludes \(t=7\).

Families A, B, C are therefore exhaustive. Their star spans are independent and have the indicated supports; the shell spaces attain fifteen by (1).

## 7. Counts, distinctness, and remaining scope

For the third weight, smaller parity sizes three and five separate A from B. A three-neighbor set has a unique common center. In B, the smaller parity \(N(z)\) identifies \(z\), and the three missing pair rows identify the complementary three-element class, hence the two singleton neighbors. The numbers are \(32\binom53=320\) and \(32\binom52=320\), totaling 640.

For the fourth weight, smaller parity sizes four and five separate A from B and C. The four-neighbor set identifies its center. In B and C, the smaller parity \(N(z)\) identifies \(z\), and the unique missing row distinguishes the ten pair cases and the center case. The numbers are \(32\binom54=160\), \(32\binom53=320\), and \(32\), totaling 512. Minimum-support uniqueness turns these support counts into exact subspace counts.

Combined with the preceding equality note, the remaining third-weight equality range below the prior large-dimension theorem is dimensions six through ten. The remaining fourth-weight equality range below the prior large-dimension theorem is dimensions six through seventeen. The complete hierarchy already fixes all their support values. No unrestricted original circuit-classification solution is claimed.

