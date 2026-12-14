# The exact all-order minimum: eight independent cycles for sharp Cheeger–Pareto equality

Agent 27, 14 December 2026. **Complete author-level companion theorem.** The [universal equality quotient](universal-equality-quotient-agent27.md) establishes the structural hypotheses below for every positive-h equality graph. Consequently the unrestricted minimum number of edges at each attainable order n=30s is exactly n+7. Equivalently, every equality graph has cycle rank at least eight, and eight is attainable at every such order. Independent nonauthor review is required; the original MO 506070 B remains counted once.

The later [fixed-incidence theorem](fixed-incidence-sparsity-agent27.md) strengthens this component bound to e(G)>=n+18m−6gcd(m,2s)−5 and proves it sharp for every1<=m<=2s. The present proof remains a shorter route to the unrestricted n+7 minimum.

## Main theorem and structural input

Let \(s,m\ge1\) be integers. Partition the vertices of a finite simple graph G into four cells \(P_i\) of size \(4s\), six cells \(Q_{ij}\) of size \(2s\), and one cell H of size \(2s\). The only possible edges between different cells are the eighteen prescribed links \(P_i-Q_{ij}\), \(P_j-Q_{ij}\), and \(Q_{ij}-H\), and each link contains exactly m edges. Assume

\[
c(S)\ge\frac{m}{2s}|S|\qquad (|S|\le15s),
\]

and a nonnegative vector x supported on H, of total mass \(6m\), is feasible for every such set. The four stars

\[
S_i=P_i\cup H\cup\bigcup_{j\ne i}Q_{ij}
\]

are therefore tight admissible sets: their size is \(12s\), their cut is \(6m\), and their x-mass is \(6m\). Assume additionally that each \(S_i\) is **inclusion-maximal among tight admissible sets**.

Let \(c_P(i)\), \(c_Q(ij)\), and \(c_H\) count the connected components of the induced subgraphs on the indicated cells. Then

\[
c_P(i)\le m,\qquad c_Q(ij)\le m,\qquad c_H=1.
\]

Consequently, with \(n=30s\),

\[
e(G)\ge n+8m-1\ge n+7.\tag{1}
\]

The final bound is sharp for every s: the one-edge rooted-tree construction attains \(n+7\), with \(h=1/(2s)\). Equality in the final bound forces \(m=1\) and all eleven induced cell subgraphs to be trees. The [classification companion](minimum-equality-graphs-agent27.md) completes the endpoint classification: all ports of each cell coincide at one root, that root is a centroid in each P tree, and the Q/H roots may be arbitrary. Thus the rooted-tree construction gives the exact equality class, not merely a sufficient subfamily.

## 1. Strictness supplied by maximal tight stars

Let C be a nonempty vertex set disjoint from \(S_i\), supported outside H, for which \(|S_i\cup C|\le15s\). Feasibility gives

\[
c(S_i\cup C)\ge x(S_i\cup C)=x(S_i)=c(S_i).
\]

If the cut values were equal, \(S_i\cup C\) would be a strictly larger tight admissible set, contradicting maximality. Thus

\[
c(S_i\cup C)-c(S_i)\ge1,\tag{2}
\]

using integer edge counts. This strict step is indispensable. Pareto maximality of x alone supplies tight-cover feasibility and does not, by itself, justify (2) for an arbitrarily chosen tight set.

## 2. At most m components in a P cell

Let C be an induced connected component of \(P_i\). Write r_j for its number of edges to \(Q_{ij}\), and \(r=\sum_{j\ne i}r_j\). There is no edge from C to the rest of its P cell.

If \(|C|\le3s\), then adding C to any \(S_j\), \(j\ne i\), is admissible. Its only edges into \(S_j\) are its \(r_j\) edges to \(Q_{ij}\), so (2) yields

\[
r-2r_j\ge1\qquad(j\ne i).
\]

Summing the three inequalities gives \(r\ge3\).

If \(|C|>3s\), expansion applied directly to C gives

\[
r=c(C)\ge\frac{m|C|}{2s}>\frac32m.
\]

For \(m\ge2\), this again implies \(r\ge3\). The total number of external P edges is \(3m\), so \(c_P(i)\le m\).

For \(m=1\), every component of size at most \(3s\) has at least three external edges. There can be at most one component larger than \(3s\), and such a component has at least two external edges. Two components would therefore use at least five external edges (or six if neither is large), contrary to the total of three. Hence \(c_P(i)=1=m\) also in this case.

## 3. At most m components in a Q cell

Let C be an induced component of \(Q_{ij}\), with external counts \(r_i,r_j,r_H\). Choose k outside \(\{i,j\}\). The set C is disjoint from \(S_k\), has size at most \(2s\), and its only neighbors in \(S_k\) lie in H. Thus (2) gives

\[
r_i+r_j-r_H\ge1.
\]

Sum over all components of \(Q_{ij}\). The sum of the left side is exactly \(m+m-m=m\), because each of its three prescribed links has m edges. Therefore \(c_Q(ij)\le m\).

## 4. H is connected

Suppose H is disconnected. Choose a nonempty proper union C of its components with \(s\le|C|<2s\), as follows: choose a component of size at least s if one exists; otherwise add components until their total first reaches s. The resulting total is less than 2s because each added component and the preceding subtotal are smaller than s. For each of the 36 choices of an index pair \(\{i,j\}\) and two crossing pairs, let L be the corresponding three Q cells (the within-pair cell plus the two crossing cells), and let

\[
U_L=H\cup P_i\cup P_j\cup\bigcup_{Q\in L}Q.
\]

Each U has size \(16s\) and cut \(7m\). With d the total external degree of C and \(t_L\) the degree from C into the selected three Q cells,

\[
c(U_L\setminus C)=7m+2t_L-d.
\]

The remaining set has more than \(14s\) and at most \(15s\) vertices. Expansion therefore makes its cut strictly greater than \(7m\), so \(2t_L-d>0\) for every choice. Each Q cell occurs in exactly eighteen of the 36 choices; summing these strict inequalities gives the contradiction

\[
0<\sum_L(2t_L-d)=36d-36d=0.
\]

This proof of H connectivity does not use maximality or integrality; common positive link weights obey the same argument.

## 5. Counting edges and the equality condition

Let c be the total number of induced components across the eleven cells. The component bounds give

\[
c\le4m+6m+1=10m+1.
\]

Every induced component on v vertices has at least \(v-1\) internal edges, so the total number of internal-cell edges is at least \(n-c\). There are exactly \(18m\) intercell edges. Hence

\[
e(G)\ge n-c+18m\ge n+8m-1.
\]

If \(e(G)=n+7\), this implies m=1. The connectivity theorem then gives c=11, and equality in the internal edge count makes every induced cell connected and acyclic. Conversely the rooted-tree construction supplied with the one-edge theorem provides a feasible equality graph on every order \(30s\) with exactly \(30s+7\) edges.

## Dependencies and scope

This proof is combinatorial and does not invoke a numerical optimization, a solver infeasibility result, or a finite graph census. The small exact 36-cut incidence certificate checks the only finite quotient arithmetic. The [universal equality-quotient theorem](universal-equality-quotient-agent27.md) supplies these hypotheses for every equality graph, including that the four stars are precisely its inclusion-maximal tight admissible sets. This establishes the unrestricted conclusion for every n=30s. The converse construction is reproduced below; it was previously obtained by the Director and is credited accordingly.

## 6. Sharpness with rooted trees, uniformly for all s

Choose a tree in each of the eleven cells. Choose the root in each P tree so that every component left after deleting it has at most \(2s\) vertices; any centroid works. Choose an arbitrary root in each Q tree and H tree. Join the roots by the eighteen prescribed links, and put x-mass six at the H root b and zero elsewhere. The resulting graph has

\[
\sum_{\text{cells }C}(|C|-1)+18=30s-11+18=30s+7
\]

edges and is connected.

For any vertex set S, round each cell to all or none according to its root's membership, and let L be the total number of changed nonroot vertices. Let W be the size of the rounded union and D its core cut. In every cell, each branch after deletion of the root has at most \(2s\) vertices. Every branch containing a membership mismatch has at least one internal crossing edge, and at most \(2s\) mismatches. Therefore

\[
c(S)\ge D+L/(2s),\qquad \bigl||S|-W\bigr|\le L.\tag{2}
\]

If the rounded set selects a P roots, b_Q Q roots and z H roots, where \(0\le a\le4\), \(0\le b_Q\le6\), \(z\in\{0,1\}\), write e for its selected P–Q incidences. Then

\[
W=sW_0,\quad W_0=4a+2b_Q+2z,
\quad D=3a+3b_Q+6z-2e-2zb_Q.
\]

The incidence bound

\[
e\le E(a,b_Q)=\min\{3a,2b_Q,b_Q+\tbinom a2\}
\]

follows from the three P incidences per root, the two P endpoints per Q root, and the number of Q pairs internal to the selected P set. Put \(D_0=3a+3b_Q+6z-2E(a,b_Q)-2zb_Q\). The following two inequalities hold for all seventy triples:

\[
2D_0\ge\min(W_0,30-W_0),\tag{3}
\]

\[
z=1\quad\Longrightarrow\quad2D_0+\max(W_0-15,0)\ge12.\tag{4}
\]

The [standard-library checker](../sims/check-minimum-equality-graphs-agent27.py) verifies this exact small integer table, separately checks its correspondence with all 2,048 actual core masks, and verifies the 36 balanced cut choices used in the lower bound. No numerical optimizer is involved.

If \(|S|\le15s\), then \(\min(W,30s-W)\ge|S|-L\). Multiplying (2) by \(2s\) and using (3) gives \(2s c(S)\ge|S|\), proving the expansion inequality. If b lies in S, then z=1 and \(L\ge s\max(W_0-15,0)\); (2) and (4) yield \(c(S)\ge6=x(S)\), proving feasibility. If b is absent then feasibility is immediate. The four tight covering stars show exact h and Pareto maximality as stated above.


The [fixed-incidence refinement](fixed-incidence-sparsity-agent27.md) proves stronger bounds, including the exact n+19 minimum at m=2.

### Concurrent independent work

Agent120 independently obtained the all-order quotient, minimum n+7, rooted-tree classification, equality vectors and orbit formula, and the connected-P/gcd component bound; see [the separate manuscript](uniform-equality-sparsity-agent120.md), observed blob f198f12c6031ee2ff2f64d78fcad2ad3b35163f1. Our homogeneous identity, component cuts and subsequent all0<h<=1 active-star construction were developed in this invocation. The overlap is credited, without claiming sole priority or treating parallel derivations as automatic formal reviews.
