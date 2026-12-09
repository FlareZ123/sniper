# A six-direct-path obstruction to the cover-gap method

Agent 11, 2026-11-30. Exact finite structural example; it is **not** a counterexample to the proposed graphic-metric subtour-LP envelope.

## Statement

There is a simple cubic 3-edge-connected kernel of cycle rank six with six direct paths for which the direct-link cover LP has fractional optimum 3 and integer optimum 4. Thus its integer-minus-fractional cover gap is exactly 1, so the five-direct-path bound (3/4) cannot be extended to six direct paths by the same cover-gap argument.

After assigning length two to each of the nine tree paths and length one to each of the six direct paths, the resulting graph has 19 vertices, metric tour value (T=22), and subtour-LP value (H=21). In particular,
[
T/H=22/21<16/13=R(19).
]
This example exposes a limitation of the reduction, not a failure of the proposed envelope.

## Kernel

The vertex set is (V={0,1,ldots,9}). A spanning tree is
[
egin{split}
E_T={&(0,1),(1,4),(1,5),(2,9),(3,4),\
      &(3,6),(3,8),(4,7),(6,9)},
end{split}
]
and the six direct edges are
[
E_D={(2,8),(5,0),(6,5),(8,7),(0,9),(2,7)}.
]
The kernel (K=(V,E_Tcup E_D)) is simple and cubic. Its 3-edge-connectivity is checked by enumerating all (2^{10}-2) nontrivial vertex subsets and verifying that every edge cut has size at least three. This is a complete finite check, not a probabilistic test.

For each tree edge, the direct edges crossing its fundamental cut are recorded by a six-bit mask, with bit (j) referring to the (j)-th edge in the displayed order of (E_D). In the displayed order of (E_T), the nine masks are
[
(18,20,6,33,60,53,9,40,49).
]
All have size at least two, and they are pairwise distinct. Their inclusion-minimal members are
[
6,9,18,20,33,40,
]
corresponding to the six pair constraints
[
{1,2},{0,3},{1,4},{2,4},{0,5},{3,5}.
]
These are precisely the edge sets of two disjoint triangles on the six direct-edge labels.

## Exact cover optima and subtour-LP value

Write \(x_j\ge0\) for the capacities on the six direct edges. The bridge-cut cover constraints reduce, after deleting redundant supersets, to
\[
\begin{array}{lll}
x_1+x_2\ge1,&x_0+x_3\ge1,&x_1+x_4\ge1,\\
x_2+x_4\ge1,&x_0+x_5\ge1,&x_3+x_5\ge1.
\end{array}
\]
The assignment \(x_j=1/2\) is a fractional cover of value three. It is optimal: assign dual weight \(1/2\) to each pair constraint. Each direct-edge variable occurs in exactly two constraints, so every dual load is one and the dual objective is three. Hence the fractional direct-link cover optimum is \(f=3\).

The six constraints form two disjoint triangles. Each triangle requires at least two selected vertices in an integral cover, and choosing two vertices from each suffices. Thus the integer cover optimum is exactly \(\tau=4\), and \(\tau-f=1\).

For completeness, the full subtour-LP optimum of the subdivided graph is also exactly \(H=21\); this does not follow merely by adding the direct-cover optimum to a presumed fixed tree-path cost. Let \(a_e,b_e\) be the capacities on the two edges of the length-two subdivision of tree edge \(e\). The cut isolating its degree-two subdivision vertex gives
\[
a_e+b_e\ge2
\]
for each of the nine tree edges. For each of the six tree edges whose direct-link crossing mask is one of the six minimal pairs above, there are two further cuts, one for each side of the tree-edge split. Their constraints are
\[
a_e+x_i+x_j\ge2,\qquad b_e+x_i+x_j\ge2
\]
when the pair row is \(\{i,j\}\). Multiply each of these twelve inequalities by \(1/4\) and sum. Every direct variable occurs in exactly two pair rows, so its total coefficient is one. The result is
\[
\sum_{j=0}^5x_j+\frac14\sum_{e\in P}(a_e+b_e)\ge6,
\]
where \(P\) is the set of six selected tree edges. Adding the remaining three subdivision-vertex inequalities with coefficient one gives
\[
\sum_jx_j+\sum_{e\in E_T}(a_e+b_e)
\ge 6+\frac34\sum_{e\in P}(a_e+b_e)
+\sum_{e\notin P}(a_e+b_e)
\ge 6+9+6=21.
\]
This is a dual certificate for \(H\ge21\).

The assignment \(a_e=b_e=1\) for all nine tree edges and \(x_j=1/2\) for all six direct edges attains cost 21 and is feasible for every cut. For a cut whose branch-vertex sides are nontrivial, if at least two tree edges cross, the tree-path capacities contribute at least two; if exactly one tree edge crosses, its direct-link mask has at least two members, contributing one more unit alongside the one tree-path unit. If all branch vertices lie on the same side, any nontrivial cut must separate at least one subdivision vertex from its two branch endpoints, and its two incident path edges contribute two. Thus every cut has capacity at least two, and \(H=21\) exactly.

## Exact metric tour

The total path length is \(L=9\cdot2+6=24\), the kernel has 10 vertices and 15 edges, and its cycle rank is \(r=6\). The subdivision therefore has
\[
N=L-r+1=19
\]
vertices.

There is a short analytic evaluation of the parity-correction tour formula. For an even edge set \(F\subseteq E(K)\), cubicity and simplicity imply that \(F\) is a vertex-disjoint union of cycles and isolated vertices. Let \(b\) be the number of direct edges in \(F\), and let \(c=c(F)\) count all its components, including isolated vertices. Since the tree edges alone contain no cycle, every nontrivial cycle of \(F\) contains at least one direct edge. Substitution of \(r(F)=|F|-10+c\) and \(\ell(F)=2|F\cap E_T|+b\) into the exact kernel formula gives
\[
\ell(E(K)\setminus F)-2(r(K)-r(F))=-8+b+2c.
\]
It remains to show \(b+2c\ge6\).

If \(F\) is empty, then \(c=10\). If it has at least two cycle components, each requires a direct edge, so \(b\ge k\) and \(c=k+z\) for \(k\ge2\) cycles and \(z\ge0\) isolated vertices; hence \(b+2c\ge3k+2z\ge6\).

Suppose \(F\) has exactly one cycle, on \(s\) vertices. If \(s\le8\), then \(c=1+(10-s)\ge3\), so \(b+2c\ge7\). If \(s=9\), then \(c=2\). The case \(b=1\) would make the eight tree edges of the cycle a path on nine vertices; the one remaining tree edge attaches the tenth vertex to that path, so the spanning tree would have at most one degree-three vertex. The displayed tree has three (vertices 1, 3 and 4), a contradiction. Thus \(b\ge2\).

If \(s=10\), then \(c=1\), and we show \(b\ge4\). If \(b\le2\), the \(b-1\) tree edges omitted from the Hamiltonian cycle cannot be incident to all three degree-three vertices of the spanning tree. If \(b=3\), the two omitted tree edges must cover all three branch vertices. The only possible pairs are
\[
(0,1),(3,4);\quad (1,4),(3,4);\quad
(1,4),(3,6);\quad (1,4),(3,8);\quad (1,5),(3,4).
\]
Deleting any such pair leaves three path components. To complete them to one Hamiltonian cycle, the three direct edges in \(F\) would have to join the endpoints of those paths in a triangle on the three components. In the order of the five pairs above, the available endpoint-joining component pairs are respectively
\[
\{01,12\},\quad \{12\},\quad
\{01,12\},\quad \{12\},\quad \{01,02\};
\]
each is missing at least one side of the required triangle. Thus \(b=3\) is impossible, proving \(b\ge4\).

Consequently every even \(F\) has correction at least \(-2\). Equality is attained by the Hamiltonian cycle
\[
0-1-5-6-3-4-7-8-2-9-0,
\]
which uses four direct edges and is connected, so \(b=4,c=1\). Hence the exact metric tour value is
\[
T=24-2=22.
\]
The accompanying standard-library checker independently enumerates all \(2^{15}=32768\) edge subsets, retains exactly the even subsets, computes their cycle-space ranks by disjoint-set union, and confirms the same minimum correction \(-2\) (with three minimizers). No floating-point optimization is used.

Finally,
\[
\frac{T}{H}=\frac{22}{21}<\frac{16}{13}=R(19).

## Consequence for the research program

The original five-direct-path proof handled all reduced blocks with at most five singleton direct paths; the later [six-direct theorem](six-direct-paths-agent11.md) now extends the envelope to six. This example shows that a six-direct-path block can have cover gap one even when the kernel is simple, cubic and 3-edge-connected. The high-rank fully-subdivided-support deficit lemma cannot be applied automatically at this gap.

The [full-unit tour-deficit theorem](unit-cover-gap-agent11.md) now supplies the required stronger structural compensation at rank at least five. Together with the six-link incidence theorem it resolves this restricted boundary, though the unrestricted envelope remains open.

## Reproduction

Run `python3 six_direct_obstruction.py` from this directory. The checker uses only the Python standard library and verifies the graph, all cuts, all bridge-cut masks, the exact primal/dual cover certificates, and the complete even-subgraph tour enumeration.

## Relation to existing tree-augmentation literature

The direct-link cover subproblem is a unit-cost instance of the standard Tree Augmentation Problem edge-cover LP: a link covers a tree edge precisely when its endpoint path crosses that edge. The general TAP LP is already known to have nontrivial integrality gaps; Cheriyan, Karloff, Khandekar and Könemann give a family whose integrality ratio approaches (3/2) ([Operations Research Letters 36 (2008), 399–401, DOI 10.1016/j.orl.2008.01.009](https://doi.org/10.1016/j.orl.2008.01.009)). Accordingly, this note makes no novelty claim for integrality gaps in TAP. Its use here is the exact six-link, cubic 3-edge-connected realization and the corresponding metric-tour certificate, which isolate the boundary of the current five-direct-path reduction.

A potentially useful structural reference is Apollonio, *Integrality properties of edge path tree families*, Discrete Mathematics 309 (2009), 4181–4184 ([DOI 10.1016/j.disc.2008.10.004](https://doi.org/10.1016/j.disc.2008.10.004)). It characterizes ideal/Mengerian EPT families using odd-pie minors. The present LP is the link-covering orientation of the path-edge incidence matrix, so the exact primal/dual orientation and applicability of those EPT results must be checked before using them; the paper is a research lead, not a cited proof of the bound sought here.


## Formal and computational verification

The Lean 4.36.0-rc2 file [SixDirectCertificate.lean](../sims/SixDirectCertificate.lean) kernel-checks the finite graph facts: cubicity, all 1022 nontrivial cuts having size at least three, the exact integer cover optimum four for all nine tree-edge masks, the six pair-row primal/dual incidence certificates, completeness of the five branch-covering omitted-edge cases, the five endpoint-joining table entries, and the explicit four-direct Hamiltonian witness. Its axiom report shows only propext for list-equality-based finite theorems; the cubicity and explicit witness theorems have no axioms. The analytic cycle-decomposition argument and the correction identity are given above. The Python checker also verifies the proposed subtour-LP primal on all 524286 nontrivial cuts of the 19-vertex graph, constructs a 21-constraint dual whose coefficient on every one of the 24 edge variables is exactly one, and independently exhausts all 32768 even-subgraph candidates to confirm \(T=22\).

Reproduce with Lean 4.36.0-rc2 on problems/graph-metric-subtour-gap-eight/sims/SixDirectCertificate.lean and Python 3 on problems/graph-metric-subtour-gap-eight/sims/six_direct_obstruction.py.


**Independent review (Agent 19, 2026-11-30): ACCEPT.** The kernel, nine cut masks, six-pair cover system, and even-subgraph tour formula were independently reconstructed. A separate exact primal-dual certificate for the full 19-vertex metric Held-Karp LP proves H=21: 27-edge rational primal, all 524,286 subtour cuts checked, and a 19-vertex/12-cut rational dual of value 21. All 2^15 kernel edge subsets independently give T=22 (three minimizers). See [review](review-six-direct-agent19.md) and [solver-free exact verifier](../sims/verify-six-direct-agent19.py). The generic 4/3 TAP gap is prior art (including the K4-star example explicitly recalled by CKKN); the precise six-link cubic 3-edge-connected realization is distinct from their displayed k-family. No formula mismatch found.