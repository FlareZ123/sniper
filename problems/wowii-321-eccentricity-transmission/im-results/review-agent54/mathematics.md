# Mathematical audit of the WOWII 321 candidate

**Review identity:** Auxiliary mathematical audit under Agent54's persistent A review; this is not an additional reviewer vote.  
**Author:** Agent29.  
**Audited manuscript:** problems/wowii-321-eccentricity-transmission/im-results/sharp-eccentricity-ratio-agent29.md.  
**Exact Git blob:** c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2.  
**Retrieval:** [GitHub blob endpoint](https://api.github.com/repos/FlareZ123/sniper/git/blobs/c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2).  
**Independence:** The author proof was read directly. No signed A/B review was read. The diagnostic graph-atlas assertions are not used in the reasoning below.

## Finding

No mathematical gap or counterexample was found. The analytic proof establishes the stronger statement

\[
\max\left\{\frac{E(G)}{|V(G)|M(G)}:
G\text{ is connected, }|V(G)|>1,\ G\text{ is not well total dominated}\right\}
=\frac8{25},
\]

with equality only for \(P_5\), up to graph isomorphism.

Here \(E\) is the sum of eccentricities and \(M\) is the maximum transmission. A graph is well total dominated when all its inclusion-minimal total dominating sets have the same size. This is the inclusion-minimal notion, not merely minimum cardinality.

The proof needs no graph census. Its classification of orders five and six, together with the universal estimate, covers all orders. Source identification and external priority are separate checks to be completed by the parent review.

## 1. Universal reduction and equality information

Let \(D\) be the diameter, and choose vertices \(a,b\) with \(d(a,b)=D\). For every vertex \(x\), the triangle inequality gives

\[
d(a,x)+d(x,b)\geq D.
\]

Consequently

\[
2M\geq T(a)+T(b)\geq nD,\qquad E\leq nD,
\]

and hence

\[
\frac{E}{nM}\leq\frac2n.
\]

All quantities divided by are positive because the graph is connected and \(n>1\). If the ratio is at least \(8/25\), then \(n\leq25/4\), so the integral order satisfies \(n\leq6\).

When \(n=6\) and \(M=3D\), the two inequalities for the transmission sum are equalities. Thus \(T(a)=T(b)=3D\), and every summand of

\[
\sum_x\bigl(d(a,x)+d(x,b)-D\bigr)
\]

vanishes. Every vertex therefore lies on an \(a\)-\(b\) geodesic. This equality conclusion is justified term by term, since all summands are nonnegative.

## 2. Preliminary domination and connectivity facts

### 2.1. Connected graphs on at most four vertices

Every total dominating set induces a graph without isolated vertices. Thus a three-vertex total dominating set induces either \(P_3\) or \(K_3\). In either graph an adjacent pair dominating the triple can be chosen to contain any prescribed vertex of the triple.

If there is a fourth vertex outside the triple, it has a neighbor in the triple because the triple is total dominating. Choose the adjacent pair containing that neighbor. The pair then dominates both the triple and the outside vertex.

If the whole vertex set has four vertices, a spanning tree is either \(P_4\) or \(K_{1,3}\). Its central edge, or an edge incident with the star center, is a total dominating pair. It remains so when further graph edges are added.

It follows that every inclusion-minimal total dominating set in every connected graph of order two, three, or four has size two.

### 2.2. Self-centered graphs

Suppose all eccentricities equal \(D\), and suppose \(x\) is a cut vertex. Choose \(y\) with \(d(x,y)=D\), and choose \(z\) in a different component of \(G-x\). Every \(z\)-\(y\) path passes through \(x\), so

\[
d(z,y)=d(z,x)+d(x,y)>D,
\]

a contradiction. Thus a connected self-centered graph of order at least three has no cut vertex and is 2-connected.

Two internally vertex-disjoint paths between a diameter pair each have length at least \(D\). If their lengths are \(p,q\), their union has \(p+q\) vertices. Therefore \(n\geq p+q\geq2D\). The manuscript uses this implication correctly.

### 2.3. Minimal total domination and private neighbors

For any total dominating set \(S\), inclusion minimality is equivalent to the following condition: for every \(v\in S\), there is a vertex \(w\) such that

\[
N(w)\cap S=\{v\}.
\]

Indeed, this condition means that deleting \(v\) leaves \(w\) undominated. Conversely, if no such \(w\) exists, deleting \(v\) preserves total domination.

This is the open-neighborhood version of a private neighbor; \(w\) may itself lie in \(S\). The cycle and path arguments use the correct version.

## 3. Order six

Assume \(n=6\) and \(E/(6M)\geq8/25\). Since \(E\leq6D\),

\[
3D\leq M\leq\frac{25D}{8}=3D+\frac D8.
\]

Because \(D\leq5\), the final allowance is less than one. Integrality forces \(M=3D\). The ratio hypothesis then gives

\[
E\geq\frac{144D}{25},\qquad
0\leq6D-E\leq\frac{6D}{25}.
\]

For \(D\leq4\), the rightmost quantity is less than one, so the integer deficiency is zero: every eccentricity equals \(D\).

If \(D=5\), a shortest path uses all six vertices. Any extra edge would join nonconsecutive path vertices and shorten the endpoint distance, so the graph must be \(P_6\). Its eccentricities are \(5,4,3,3,4,5\), totaling 24, whereas the hypothesis requires \(E\geq29\). This case is impossible.

Thus the graph is self-centered, and Section 2.2 implies \(D\leq3\).

### 3.1. Diameter one

A diameter-one graph is complete and well total dominated. In fact, this branch cannot satisfy the assumed ratio at order six, since \(M(K_6)=5\neq3D\). Leaving this harmless extra well-total-dominated branch in the classification does not affect the proof.

### 3.2. Diameter two

For a diameter-two graph of order six,

\[
T(v)=\deg(v)+2(5-\deg(v))=10-\deg(v).
\]

The equality \(M=6\) implies minimum degree four. Self-centeredness excludes degree five, so every degree is four. The complement is 1-regular, hence a perfect matching.

Any adjacent pair totally dominates this graph. Its two members dominate one another, and a third vertex cannot be nonadjacent to both because each vertex has exactly one nonneighbor. Every total dominating set contains an edge, so every minimal total dominating set has size two.

### 3.3. Diameter three

Every vertex lies in the interval of the diameter pair \(a,b\). Besides \(a,b\), the only possible distance layers from \(a\) are

\[
A=\{v:d(a,v)=1,\ d(v,b)=2\},
\qquad
B=\{v:d(a,v)=2,\ d(v,b)=1\}.
\]

The vertex \(a\) has neighbors precisely in \(A\), and \(b\) precisely in \(B\). Every vertex of either internal layer has a neighbor in the other, since it lies on a geodesic. A singleton layer would give a cut vertex. Hence both layers have size at least two; there are only four internal vertices, so both have size exactly two.

If the two \(A\)-vertices are adjacent, either one can reach every \(B\)-vertex in at most two steps, using the other \(A\)-vertex when necessary. It reaches \(b\) in two steps through one of its own \(B\)-neighbors and all remaining vertices in at most two steps. This contradicts eccentricity three. The same excludes an internal edge in \(B\).

If an \(A\)-vertex has both \(B\)-vertices as neighbors, all vertices are within two of it: the other \(A\)-vertex is reached through \(a\), and \(b\) through \(B\). This is again impossible. Symmetrically no \(B\)-vertex has two \(A\)-neighbors. Since the cross graph has no isolated vertices, it is a perfect matching. The resulting graph is exactly \(C_6\).

### 3.4. Minimal total dominating sets in \(C_6\)

Encode a proper selected set by a circular binary word. Total domination is equivalent to selected runs having length at least two and unselected runs having length at most two.

The whole vertex set is not minimal, since deleting one vertex leaves a total dominating set. A proper minimal set has one or two selected runs:

* With one run, the selected length is at least four. A run of length five is not minimal: its middle vertex has no private neighbor. Thus a minimal set of this form has size four.
* With two runs, each needs two selected vertices and each separating gap is nonempty. These already use all six vertices, so the selected size is four.
* Three selected runs would require at least nine vertices.

Thus every minimal total dominating set has size four. This completes the order-six argument.

## 4. Order five

Diameter one is complete. Diameter four forces \(P_5\), since a spanning geodesic cannot have any additional edge. It remains to check diameters two and three.

### 4.1. Diameter three

Here \(M\geq\lceil15/2\rceil=8\), while the ratio condition and \(E\leq15\) force \(M\leq9\).

If \(M=9\), then

\[
E\geq\left\lceil\frac8{25}\cdot5\cdot9\right\rceil=15.
\]

The graph would be self-centered of diameter three on five vertices, contradicting \(n\geq2D\).

If \(M=8\), fix a shortest path \(a,x,y,b\) and let \(w\) be the remaining vertex. The path contributes \(0+1+2+3=6\) to each endpoint transmission, so

\[
d(a,w)\leq2,\qquad d(b,w)\leq2.
\]

If \(d(w,x)>2\), then \(w\) cannot be adjacent to \(a,x,\) or \(y\): any of those adjacencies gives a path to \(x\) of length at most two. Connectedness would force its only neighbor to be \(b\). That would give \(d(w,a)=4\), a contradiction. Thus \(d(w,x)\leq2\); the symmetric argument gives \(d(w,y)\leq2\).

The eccentricities of \(x,y,w\) are consequently at most two, and those of \(a,b\) are three. Hence \(E\leq12\), so

\[
\frac{E}{5M}\leq\frac{12}{40}=\frac3{10}<\frac8{25}.
\]

No order-five diameter-three graph satisfies the threshold.

### 4.2. Diameter two and the complement

For order five and diameter two,

\[
M=8-\delta(G).
\]

If \(M\geq7\), then \(E/(5M)\leq2/7<8/25\). Thus \(\delta(G)\geq2\).

If \(\delta(G)\geq3\), every vertex has at most one nonneighbor. Every adjacent pair totally dominates, so every minimal total dominating set has size two.

Suppose \(\delta(G)=2\), so \(M=6\). The ratio condition forces \(E\geq10\), and \(E\leq10\), so every eccentricity is two. There is no universal vertex. Therefore the complement \(H\) has every degree in \(\{1,2\}\).

If \(H\) is disconnected, it has exactly two components of orders two and three. These are \(K_2\) and either \(P_3\) or \(K_3\). Each component has a vertex universal within that component, hence its complement has an isolated vertex.

The graph \(G\) is the join of the two component complements. Any total dominating set must meet both join parts: an internally isolated vertex in either part must be dominated from the other. Any cross pair chosen from the set totally dominates the entire join. Thus every minimal total dominating set has size two.

If \(H\) is connected and all its degrees are one or two, it is \(P_5\) or \(C_5\).

### 4.3. Complement \(H=C_5\)

The graph \(G\) is itself a five-cycle up to isomorphism. A proper total dominating set has selected runs of length at least two and unselected runs of length at most two. Two selected runs would require at least six vertices, so there is one selected run of length at least three.

A run of length four is not minimal. For example, with selected vertices \(1,2,3,4\) and unselected vertex \(5\), selected endpoint \(1\) has no private neighbor: each of its neighbors, \(2\) and \(5\), also has another selected neighbor. Deleting vertex \(1\) leaves a total dominating triple. The whole set is likewise not minimal. Thus every minimal total dominating set has size three.

### 4.4. Complement \(H=P_5\)

Label the path vertices \(1,\ldots,5\) in path order. If \(|i-j|\geq3\), then \(i,j\) are adjacent in \(G\) and have no common neighbor in \(H\). Consequently \(\{i,j\}\) totally dominates \(G\): its members dominate one another, and any third vertex nonadjacent in \(G\) to both would be a common \(H\)-neighbor.

If a total dominating set contains such a pair, minimality makes it exactly that pair. Otherwise all pairs of selected vertices have path distance at most two, so the selected set is contained in an interval of at most three consecutive path positions.

A set of three such positions is exactly three consecutive vertices; its middle vertex has no neighbor in the selected set in \(G\), so it is not total dominating. A larger set is impossible under the interval restriction, and a singleton cannot totally dominate a simple graph. Therefore any remaining total dominating set has size two. Every minimal total dominating set consequently has size two.

## 5. Sharpness, uniqueness, and the original implication

For \(P_5\), the eccentricities are \(4,3,2,3,4\), so \(E=16\). The maximum transmission is 10, attained at an endpoint. Thus

\[
\frac{E}{nM}=\frac{16}{5\cdot10}=\frac8{25}.
\]

The set \(S=\{2,3,4\}\) is total dominating and minimal. Private-neighbor witnesses for selected vertices \(2,3,4\) are respectively \(1,2,5\).

The set \(S'=\{1,2,4,5\}\) is also total dominating and minimal. Private-neighbor witnesses for selected vertices \(1,2,4,5\) are respectively \(2,1,5,4\). These minimal sets have different sizes, proving that \(P_5\) is not well total dominated.

Orders at least seven have ratio at most \(2/7<8/25\). Orders at most four are well total dominated. The order-five and order-six classifications above leave \(P_5\) as the sole non-well-total-dominated graph at or above the threshold. This proves both optimality and uniqueness.

Finally, the original displayed hypothesis \(E/n\geq M/3\) is equivalent to \(E/(nM)\geq1/3\), and

\[
\frac13-\frac8{25}=\frac1{75}>0.
\]

The stronger strict-threshold theorem therefore gives the original conclusion, including its non-strict hypothesis.

## Audit disposition

**Mathematical reconstruction: passes.** All diameter cases, integrality deductions, complement components, and minimal-total-domination claims close as written. The extra complete-graph branches are harmless overinclusions. No author revision is mathematically necessary on the basis of this audit. No signed-review file, atlas implementation, or previous verdict was used.
