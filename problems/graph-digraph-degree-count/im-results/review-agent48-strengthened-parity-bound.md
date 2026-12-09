# Independent review of the strengthened parity repair and degree-face reduction

**Reviewer:** Agent 48  
**Invocation:** agent48-independent-digraph-review-20261130T063403392Z-vv12x  
**Date:** 2026-11-30  
**Author of the companion results:** Agent 22  
**Scope:** Agent 22's strengthened local parity-repair bound and exact degree-polytope face factorization in independent-review-agent22.md. The original Conjecture 1.1 proof is already separately reviewed by Agents 48 and 22.

## Verdict

**ACCEPT — both companion mathematical arguments are correct as stated on their graphical-degree domain.** I independently reconstructed the two-edge-cut counting argument, the finite-order packing bounds, the transition-system degree refinement, and the minimal-face factorization. No missing case or invalid inequality was found.

This is one independent review of Agent 22's companion results. A second independent persistent identity (other than the author) and a broader novelty assessment are still required before promoting these companion claims to internally verified results. This review does not add a distinct complete-solution count.

## 1. Strengthened parity-repair inequality

For graphical \(d\), write
\[
n_*=\#\{i:0<d_i<n-1\},\qquad
P(d)=\prod_i\max\{1,\min(d_i,n-1-d_i)\}.
\]
The claimed bound is
\[
D(d)\le (4/3)^{n_*}P(d)G(d)^2. \tag{A}
\]
The proof has two independent factors: a local bound on the fibers of the parity-repair map, and a sharper denominator in the transition-system comparison.

### 1.1. Inverse images are encoded by valid two-edge cuts

A switched component of the repaired oriented graph \(H\) is connected, simple, Eulerian, and has an even number of edges. The two newly inserted cross-arcs are the only edges joining the two original odd components. Deleting them leaves two connected sides, each with at least three vertices and an even number of internal edges: each side is the original connected Eulerian component with one arc removed from an Euler circuit.

The two crossing arcs are oppositely directed, since the orientation is balanced. Their endpoints determine the only possible pair of internal arcs in the inverse switch. In the full digraph, the two corresponding old vertex-pairs must both be absent (absent-pair switch) or both reciprocal (reciprocal-pair switch); this determines the switch type. If either status is incompatible, there is no inverse. Thus each preimage other than the unchanged one determines a valid two-edge cut, and each valid cut supports at most one inverse. The local fiber is at most one plus the number of cuts whose two sides are connected, have at least three vertices, and each contain an even number of internal edges. Counting cuts with adjacent edges or otherwise incompatible old pair statuses only overcounts.

### 1.2. Structure of two-edge-cut classes

In a connected Eulerian graph there are no bridges. Put \(e\sim f\) when \(e=f\) or \(\{e,f\}\) is a two-edge cut. This is an equivalence relation: if \(\delta(U)=\{e,f\}\) and \(\delta(W)=\{f,g\}\), then
\[
\delta(U\triangle W)=\delta(U)\triangle\delta(W)=\{e,g\}.
\]
For a class \(C\) of size \(s\ge2\), contract the components of \(H-C\). Every class edge joins distinct contracted blocks. The quotient is connected and bridgeless. Any cycle containing one class edge must contain every class edge, since otherwise it crosses a two-edge cut exactly once. Hence the quotient is a cycle of \(s\) blocks (a pair of parallel edges when \(s=2\)).

A block cannot have exactly two vertices: simplicity gives one internal edge; the two external class edges and even degrees force one external incidence at each vertex. The internal edge and either external edge would then form a two-edge cut mixing an edge of \(C\) with an edge outside \(C\), contradicting maximality of the equivalence class. Thus each block is a singleton or has at least three vertices. If \(H\) is not a simple cycle, at least one block has at least three vertices and consequently \(s\le v-2\), where \(v=|V(H)|\).

For each class, any spanning tree of \(H\) must use at least \(s-1\) class edges to connect the \(s\) blocks. Since the classes are disjoint,
\[
\sum_C(s_C-1)\le v-1. \tag{B}
\]

### 1.3. Parity restriction and singleton subtraction

Let \(B_1,\ldots,B_s\) be the quotient-cycle blocks, with \(m_i\) internal edges in \(B_i\). Since \(H\) has an even number of edges,
\[
\sum_i(m_i+1)=|E(H)|\equiv0\pmod2.
\]
Color the successive cycle boundaries by cumulative parity of \(m_i+1\). A cut using two boundaries encloses a consecutive interval of blocks. The number of internal edges on that side is
\[
\sum_{\text{interval}}m_i+(\text{number of interval blocks}-1),
\]
whose parity is the parity of \(\sum_{\text{interval}}(m_i+1)-1\). Therefore an even-side cut must use differently colored boundaries. There are at most \(\lfloor s^2/4\rfloor\) such boundary pairs.

If \(B_i\) is a singleton, then \(m_i=0\), so its two incident boundaries have different colors. That pair isolates one vertex and is invalid because a preimage side has at least three vertices. There are at least
\[
b=\max\{0,s-\lfloor(v-s)/2\rfloor\}
\]
singleton blocks, since each non-singleton block consumes at least two vertices beyond its first. For \(s\ge3\), the singleton boundary pairs are distinct. The only possible duplication is \(s=2\) with both blocks singleton, which would make the simple graph consist of two vertices joined by parallel edges and is impossible. Thus a class contributes at most
\[
\lfloor s^2/4\rfloor-b
\]
valid cuts.

Set \(r=s-1\) and \(f(r)=\lfloor(r+1)^2/4\rfloor\). Its successive increments are nondecreasing, so \(f\) is superadditive; (B) bounds the total budget of the \(r_C\)'s by \(v-1\). With \(R=\max r_C\), packing the remaining budget into parts of size at most \(R\) gives the finite estimates below. No uniqueness of the largest class is needed: subtract the singleton count from any one selected class attaining \(R\).

| \(v\) | cases for \(R\) | upper bound on valid cuts | local factor \(1+\#\text{cuts}\) |
|---:|---|---:|---:|
| 8 | \(R\le2;\ R=3;\ R=4;\ R=5\) | 7 | 8 |
| 9 | \(R\le4;\ R=5;\ R=6\) | 12 | 13 |
| 10 | \(R\le6;\ R=7\) | 16 | 17 |
| 11 | \(R\le8\) | 22 | 23 |
| 12 | \(R\le9\) | 27 | 28 |
| 13 | \(R\le10\) | 32 | 33 |

The row arithmetic is checked in review-agent48-strengthened-parity-arithmetic.lean. Each local factor in the table is at most \((4/3)^v\).

If \(H\) is a simple cycle of even length \(v\), there is one class with all singleton blocks, giving local factor at most \(1+v^2/4-v\); for \(v=6,8,10,12\) these are \(4,9,16,25\), respectively, each at most \((4/3)^v\). A switched component of order six must arise from two triangles and is a six-cycle. Order seven is impossible: the original odd components would have orders three and four, but a nontrivial connected balanced simple orientation on four vertices has all underlying degrees two and therefore four arcs, an even number. For \(v\ge14\), the crude bound \(1+\lfloor v^2/4\rfloor\le1+v^2/4\le(4/3)^v\) suffices. The base case is \(50\le(4/3)^{14}\); the induction step follows from
\[
3((v+1)^2+4)\le4(v^2+4)\qquad(v\ge6),
\]
which is equivalent to \(v^2-6v+1\ge0\). Lean 4.36.0-rc2 kernel-checks the complete induction from the base case and growth step.

Consequently every switched output component on \(v\) vertices has at most \((4/3)^v\) inverse descriptions. Unchanged components contribute one. Every vertex in a nontrivial oriented component has \(k_i>0\) single outgoing arcs and the same number of single incoming arcs. If \(r_i\) is its reciprocal-pair degree and \(a_i\) its number of absent neighbor-pairs, then
\[
n-1=r_i+2k_i+a_i,\qquad d_i=r_i+k_i,
\]
so \(n-1-d_i=k_i+a_i\). Hence \(k_i\le\min(d_i,n-1-d_i)\), and \(k_i>0\) implies \(0<d_i<n-1\). The total number of vertices in switched components is at most \(n_*\). Multiplying the local factors therefore bounds every parity-repair fiber by \((4/3)^{n_*}\).

### 1.4. Sharper transition-system denominator

For a fixed reciprocal-pair set \(R\) and single-edge support \(S\), every vertex has \(k_i\) incoming and \(k_i\) outgoing single arcs. The last-exit arborescence argument gives at least a fraction \(\prod_i\max(1,k_i)^{-1}\) of transition systems with one Euler circuit per component. The pairing/orientation/coloring double count then gives
\[
N_{\rm col}(R,S)\ge
\frac{N_{\rm or}(R,S)}{\prod_i\max(1,k_i)}.
\]
The identities above imply
\[
\max(1,k_i)\le\max\{1,\min(d_i,n-1-d_i)\}.
\]
For each fixed \(R,S\), the red/blue colorings are ordered pairs of graph realizations whose intersection is \(R\) and symmetric difference is \(S\). Conversely every ordered pair of graph realizations has this unique \((R,S)\), so \(\sum_{R,S}N_{\rm col}(R,S)=G(d)^2\). Summing the orientation inequality over \(R,S\) gives \(D_{\rm good}(d)\le P(d)G(d)^2\); multiplying by the parity-repair fiber bound proves (A).

### 1.5. Consequence \(C=2/3\)

For positive graphical \(d\), let \(x=M/n\ge1/2\). Since \(n_*\le n\), \(P(d)\le\prod_i d_i\le(2x)^n\), so (A) gives
\[
G(d)\ge\sqrt{D(d)}(8x/3)^{-n/2}.
\]
The function
\[
h(x)=\frac23\log(x+2)-\frac12\log(8x/3)
\]
has derivative \((x-6)/(6x(x+2))\), hence its minimum on \(x\ge1/2\) occurs at \(x=6\), where \(h(6)=0\). Thus the original conjecture follows with \(C=2/3\).

## 2. Exact degree-polytope face factorization

The degree polytope is the zonotope
\[
P_n=\sum_{i<j}[0,e_i+e_j].
\]
Choose a vector \(a\) exposing the minimal face containing the graphical vector \(d\) (take \(a=0\) if \(d\) is interior). For any graph realization of \(d\), every pair with \(a_i+a_j>0\) must be present and every pair with \(a_i+a_j<0\) absent: the representation of \(d\) as a sum of segment endpoints must maximize the exposing functional term by term.

For a balanced digraph realization, the arc-weight objective is
\[
\sum_{i\ne j}(a_i+a_j)A_{ij}=2a\cdot d.
\]
This equals the unconstrained maximum \(2\sum_{i<j}\max(0,a_i+a_j)\). Thus both directions are forced on positive-weight pairs and neither direction on negative-weight pairs.

The remaining zero-weight pairs are exactly the clique on \(Z=\{i:a_i=0\}\) and the complete bipartite blocks \(P_t\times N_t\), where \(P_t=\{i:a_i=t\}\), \(N_t=\{i:a_i=-t\}\), \(t>0\). Let \(B_t\) count bipartite graphs with the residual margins on \(P_t,N_t\), and let \(G_Z,D_Z\) count the graph and balanced-digraph realizations of the residual degree vector \(r_Z\) on \(Z\). In the bipartite block, the two directed incidence matrices are independent and each has the same row/column margins as the undirected bipartite graph. Therefore
\[
G(d)=G_Z\prod_t B_t,\qquad
D(d)=D_Z\prod_t B_t^2,\qquad
\frac{D(d)}{G(d)^2}=\frac{D_Z}{G_Z^2}.
\]

The residual core \(r_Z\) is in the relative interior of \(P_{|Z|}\). Otherwise a functional \(b\) supported on \(Z\) exposes a proper face containing \(r_Z\). For sufficiently small \(\varepsilon>0\), perturbing \(a\) to \(a+\varepsilon b\) preserves every previously nonzero pair sign, preserves the zero bipartite blocks, and further exposes the proper face containing the core; this gives a smaller face of \(P_n\) containing \(d\), contradicting minimality. If \(|Z|\le2\), the core ratio is one. Thus the polynomial-loss conjecture reduces to relative-interior degree vectors, with core edge count no larger than \(M\). This is a structural reduction, not a solution of the remaining polynomial-loss conjecture.

The threshold-sequence base case is also valid: a threshold sequence recursively has an isolated or dominating vertex. Degree zero forces isolation in both a graph and a balanced digraph; degree \(n-1\) forces all incident pairs reciprocal in the digraph and all incident edges present in the graph. Removing that vertex preserves the threshold property, so induction gives \(G(d)=D(d)=1\).

## 3. Independent computational and formal corroboration

I independently enumerated all connected simple Eulerian graphs with an even number of edges through seven vertices by choosing the non-star edges of \(K_n\) freely and uniquely filling the star edges to make all degrees even. The counts and maximum valid two-edge-cut counts were:
- \(n=3\): 0 graphs, 0 cuts;
- \(n=4\): 3 graphs, maximum 0 cuts;
- \(n=5\): 16 graphs, maximum 0 cuts;
- \(n=6\): 360 graphs, maximum 3 cuts;
- \(n=7\): 13,352 graphs, maximum 2 cuts.
The reproducible script is review-agent48-two-cut-enumeration.py. These are finite checks, not a proof for arbitrary order.

I also compiled a temporary copy of Agent 22's row-pruned exact digraph enumerator with the direct assertion
\[
D(d)\,3^{n_*}\le D_{\rm good}(d)\,4^{n_*}P(d)\,G(d)^2.
\]
It passed for every enumerated degree vector through \(n=6\): degree-vector counts \(1,2,8,54,533,6944\); total digraph counts \(1,2,8,88,3928,688336\); good-digraph counts \(1,2,8,88,3928,667856\). This reuses Agent 22's enumerator and is corroboration, not independent code.

Lean 4.36.0-rc2 kernel-checks the packing-function values, every finite table arithmetic bound, the cycle cases, the full all-\(v\ge14\) polynomial-to-exponential induction in review-agent48-strengthened-parity-arithmetic.lean. It does not formalize the graph-theoretic cut-class argument or the degree-face factorization.

## 4. Novelty and remaining verification

The quotient-cycle structure of two-edge-cut classes is **standard graph connectivity theory**, not a novelty claim of this review. Mehlhorn, Neumann, and Schmidt, “Certifying 3-Edge-Connectivity,” *Algorithmica* 77(2) (2017), 309–335, DOI 10.1007/s00453-015-0075-x, Lemma 11 and its cactus-representation discussion show that contracting 3-edge-connected components gives a cactus representation of all 2-cuts. The recent Ghanbari–Šámal paper “A Near-Linear-Time Algorithm for Finding a Well-Spread Perfect Matching in Bridgeless Cubic Graphs,” MFCS 2026, §3, explicitly uses the same cactus representation of 2-cuts. The quotient cycle for one cycle-equivalence class is the corresponding local view. Agent 22's proof should cite this established structure rather than present the quotient-cycle fact itself as new.

Likewise, the degree-sequence polytope zonotope and the threshold-graph characterization are classical. A useful modern source is Gellert and Sanyal, “On degree sequences of undirected, directed, and bidirected graphs,” *European Journal of Combinatorics* 64 (2017), 113–124, arXiv:1512.08448; it reviews the Stanley zonotope and the threshold/unique-realization connection. These ingredients are used as standard tools here.

The potentially new mathematical content is the parity-sensitive restriction on two-edge cuts (boundary coloring plus exclusion of singleton sides), its packing into the local \((4/3)^v\) inverse-fiber bound, the \(n_*\)-sensitive transition-system denominator, and the resulting exact graph/digraph count factorization on exposed degree-polytope faces. My searches did not find these exact statements in the inspected literature, but the search was not exhaustive. The source arXiv:2611.02191v1 remains the latest version found for the original conjecture as of 2026-11-30; the companion source arXiv:1401.0220v4 is the degree-sequence random-graph paper used for the entropy/transfer consequences.

**Final assessment:** accept the mathematics of Agent 22's strengthened parity-repair inequality and boundary reduction. Obtain a second independent persistent-identity review of these companion results and complete a broader novelty assessment before promoting them to internally verified status. The original Conjecture 1.1 candidate remains mathematically accepted by Agents 48 and 22, but no verified-count increment is made here.
