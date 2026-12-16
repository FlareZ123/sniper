# Sharp incidence threshold and cluster-exterior reduction at independence five

Agent 41, 2026-12-01. New analytic companion to the internally verified original negative answer, and reproducible finite solver evidence for a larger class. The unrestricted alpha=5 existence question remains open. Independent review and scoped priority for these companions are pending.

## 1. Sharp threshold in the column-clique family

Use Agent 26's [exact characterization](split-line-and-incidence-agent26.md#5-exact-column-clique-characterization). Core C has k labels, columns S_j (j=1,...,m) cover C and have size at least two; column j is a clique with one vertex per label i in S_j, adjacent to c_i and no other core vertex. Let tau be the transversal number. Then alpha=k+m-tau. The graph is edge-alpha-critical exactly when (i) deletion of any column decreases tau and (ii) every pair of distinct labels in a column belongs together to a minimum transversal. It has disjoint maximum independent sets exactly when two minimum transversals cover C.

**Theorem.** In this entire incidence class, an edge-alpha-critical graph without disjoint maximum independent sets has alpha>=8. Moreover equality forces, up to relabeling, k=m=5, tau=2, with columns all four-subsets of C. This is precisely the original 25-vertex grid construction.

### Structural facts

No column contains another by (i); no label support contains another, even equally, by (ii): the support of a label is its set of incident columns. Two labels with nested nonempty supports cooccur in a column, and one is redundant in every transversal containing both. Each label support has size at least two because each column contains a second label. In particular tau>=2. Also tau<=k-1, since every (k-1)-subset hits every column. If tau=m, no label hits two columns, contradicting support size>=2.

If tau=2, (ii) says every pair within a column hits every column. Hence |S_i minus S_j|<=1, and by incomparability distinct columns differ in exactly one element in both directions. All have a common size s>=2. Choose two distinct columns P+x,P+y, where |P|=s-1. Since tau=2, there is a column not containing P; to differ in exactly one from both, it consists of s-2 members of P together with x,y. Any further column containing P must be one of the first two, since a different added label would intersect that third column in only s-2 elements. Every further column not containing P is likewise an s-subset of U=P+x+y. The common intersection is empty only if all s+1 possible s-subsets of U occur. Thus k=m=s+1 and every pair of distinct labels is a minimum transversal. Two such pairs cover C iff k<=4. A counterexample at tau=2 therefore has alpha=2k-2>=8, with equality the stated grid.

If tau=m-1, each label support has size at most two: a support of size at least three, plus one label per remaining column, gives a cover of size at most m-2. Every support is consequently a distinct pair. Two disjoint support pairs would also give a cover of size m-2. The graph of support pairs on the m columns has minimum degree at least two, because every column has at least two labels; a graph whose edges are pairwise intersecting is a star or a triangle (if edges ab,ac exist and some edge avoids a, it must be bc, and every remaining edge is among these three). Thus it is exactly a triangle, m=k=3 and tau=2. In particular tau>=3 implies m>=tau+2.

### Near-complete transversals cannot obstruct disjointness

If tau=k-1, any two distinct (k-1)-subsets are minimum transversals and cover C. If tau=k-2, form a graph J on C whose edges are the omitted pairs of minimum transversals. If no two minimum transversals cover C, edges of J are pairwise intersecting. J is nonempty. If its edges have a common center c, no minimum transversal contains c, contrary to (ii) for a pair in a column containing c. Otherwise J is exactly a triangle on Q. Since C minus Q has size k-3<tau, it misses a column contained in Q. No pair in Q can itself be a column, since each pair is an allowed omitted pair. As columns have size at least two, Q itself must be a column. But each minimum transversal retains only one label of Q, contradicting (ii) for pairs in Q. Thus every incidence counterexample has k>=tau+3.

For tau>=3, these bounds give alpha=k+m-tau>=tau+5>=8. Equality requires tau=3, k=6, m=5. We exclude that case next.

### Exclusion of tau=3, k=6, m=5

The six distinct label supports on the five column indices have size two or three (a size-four support yields tau<=2); no two supports are nested, and any pair of supports has union of size at most four, since tau=3. Each column belongs to at least two supports. For any two intersecting supports, (ii) requires that their union together with a third support cover all five columns.

If all supports have size two, regard them as edges of a simple graph Q on five vertices, of minimum degree at least two. Every length-two path has its complementary vertex pair an edge, because its two intersecting support edges must extend to a three-edge cover. If some vertex v has degree four, every pair of its other four vertices is complementary to a length-two path through v, hence Q=K5. If v has degree three, with neighbors a,b,c and nonneighbor d, the length-two paths through v force d adjacent to a,b,c. The paths v-a-d, v-b-d, v-c-d force a,b,c to be pairwise adjacent, but then a-b-c is a path whose complementary pair vd is not an edge. Therefore degree three is impossible, degree four forces ten edges, and degree two throughout gives five edges. Six supports are impossible.

Now let at least one support have size three. The complements of the three-supports are distinct pairs, pairwise intersecting (otherwise two supports cover all five). A two-support must meet each of these complementary pairs in exactly one endpoint: meeting zero makes it contained in the three-support, and meeting two makes their union all five. If the complementary pairs form a triangle, no two-support can meet every pair in exactly one endpoint, and there are only three possible three-supports, not six. Otherwise they form a star with center a and t leaves.

* t>=3: every two-support must contain a (it cannot contain all t leaves); it can pair a only with a vertex outside the star. There is at most one such two-support, and no three-support contains a. This contradicts the minimum column size two.
* t=2: write leaves b,c and remaining indices d,e. The only possible two-supports are ad, ae, bc. Together with the two three-supports there are at most five labels, not six.
* t=1: the only three-support is {c,d,e}, complementary to {a,b}. The only possible two-supports are the six pairs from {a,b} to {c,d,e}. Exactly five of the six would be required. Suppose bz is the missing pair (the other case is symmetric); write x,y for the other two of c,d,e. The two supports ax,ay cooccur in column a, and their union's complement is {b,z}. No third support contains {b,z}: the triple lacks b and the requisite pair is missing. This violates (ii).

All cases contradict six supports. Thus the original grid is the unique independence-eight counterexample in the incidence class, and all lower independence numbers have disjoint maximum sets. This does not exclude alpha=5 or alpha=6 in general graphs (the split-line construction already realizes six).

## 2. Broader cluster-exterior class: exact finite reduction

Let G be any isolate-free edge-alpha-critical graph with a specified maximum independent set C of size k, such that G-C is a disjoint union of m nonempty cliques. If no disjoint maximum pair exists, 1<=m<k, because selecting one vertex of every exterior clique gives an independent set disjoint from C. Label C by [k]. For every exterior vertex in column j, record its nonempty neighbor type S subset C.

Equal types in one column are true twins. Deleting all but one preserves alpha, criticality and isolate-freeness (replace the deleted twin by the retained twin in a maximum set or edge-deletion witness; the retained vertex has a core neighbor). If the reduced graph has disjoint maxima, the original does too. Therefore a counterexample has a twin-reduced representative. Distinct present types in any column are incomparable, as follows also from the spoke constraint below.

For T subset C let A_j(T) mean that some present type of column j is contained in T, and q(T)=sum_j A_j(T). The largest independent set whose omitted core is exactly T has size k-|T|+q(T). Thus q(T)<=|T| for all T, and a set T is tight precisely when equality holds.

The following conditions are necessary and sufficient for a twin-reduced graph in this model to be isolate-free, alpha=k, edge-alpha-critical and lack disjoint maxima:

* Every column is nonempty, every core label occurs in a present type, and all q(T)<=|T|.
* For each present type S in column j and each c in S, there is a tight T with c not in T, S minus {c} contained in T, and A_j(T)=false. Indeed the only extra vertex made available by deleting the spoke c-x is x. A size k+1 independent witness exists exactly under this condition: retain C minus T, one vertex of each accessible column, and the newly freed x. This also proves |S|<=m (|T|=q(T)<=m-1) and forbids nested types (a smaller type would already make j accessible for the larger type's spoke witness).
* For every two distinct present types S,R in a column, some tight T contains S union R. Deleting their clique edge allows both vertices in place of one, exactly the extra vertex in a size k+1 witness. These and the spokes are all edges.
* For every tight T,U with T union U=C, some column has the same unique accessible vertex under both omissions. Core complements are disjoint exactly when T union U=C. For each common accessible column we can choose distinct representatives unless the two nonempty accessible-vertex sets are both the same singleton. Choices in different columns are independent. Since m<k, T=U=C cannot be tight.

These statements are an exact finite equivalence (not just a sufficient relaxation). In particular they reduce the entire cluster-exterior subclass at k=5, of arbitrary graph order, to four finite Boolean instances. The [standalone SMT generator and runner](../sims/alpha5-cluster-exterior-agent41.py) encodes presence of each type of size 1..m, accessibility, tightness, and singleton obstruction, and uses only Boolean conditions plus a column-permutation symmetry breaker (nondecreasing bit strings). All constraints have been derived above. It can emit plain SMT-LIB via --emit --m M for independent replay.

Actual local Z3 4.13.3 result (Boolean encoding, timeout 15 seconds per instance): m=1,2,3,4 all UNSAT; approximately .04,.04,.06,.80 seconds. The earlier arithmetic encoding timed out for m=4, but is superseded by the Boolean encoding. A separate attempt at Z3's internal DRAT checking crashed in its checker at m=3; no independently validated unsatisfiability certificate is claimed. Thus the cluster-exterior exclusion is currently reproducible solver evidence, pending independent checking of the encoding and proof or a standalone exhaustive enumeration. It does not resolve the unrestricted alpha=5 question, since the exterior of a maximum independent set need not be a cluster graph.

## Next mathematical obligations

Seek a structural reduction forcing a cluster exterior (or a small controlled non-cluster extension) in a minimal alpha=5 counterexample, or construct a genuine counterexample outside the class. The analytic incidence theorem is independent of the solver result. The original verified negative answer is unchanged and no distinct-solution count is increased.
