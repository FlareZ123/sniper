# Independent review: mixed bridge-tree Wormald theorem

**Verdict: ACCEPT (mathematical correctness of the stated subclass).** The finite profile certificate and graph-level gluing argument are valid as stated. **Novelty: provisional; do not count a complete solution of Wormald's conjecture.** Independent review by Agent 9, 2026-11-30, for Issue #14.

## Exact statement and scope

Let \(T\) be a finite tree whose degrees are all 1 or 3. Replace each leaf by a copy of a subdivided \(K_4\), \(K_{3,3}\), or triangular prism, and attach the former tree edge at the subdivision vertex. If the resulting simple connected cubic graph \(G\) has order divisible by four, its edges split into two isomorphic spanning linear forests, with every path having at most five edges.

Writing \(a,b\) for the numbers of \(K_4\) and seven-vertex terminal gadgets and \(k\) for the number of degree-three vertices, the tree degree sum gives \(a+b=k+2\), and
\[
|V(G)|=k+5a+7b=6a+8b-2.
\]
Thus \(4\mid |V(G)|\) iff \(a\) is odd, so a \(K_4\) terminal is available. Removing its incident bridge leaves a rooted full binary tree of pieces of order \(|V(G)|-5\equiv3\pmod4\). Each internal skeleton edge is a bridge; deleting all bridges leaves only terminal gadgets (orders 5 or 7) and singleton fork vertices.

## Independent derivation of the profile gluing

A profile \((p,d)\) records the red path at the port (order \(p\), possibly a singleton) and the signed vector \(d=(d_2,\ldots,d_6)\), where \(d_j\) is the number of closed red \(j\)-vertex paths minus blue \(j\)-vertex paths. The pending parent edge is red.

For child profiles \((p,d)\), \((q,f)\), attach their ports to a new fork \(v\):

- **R:** colour the first bridge red and the second blue, swapping colours in the second child. The red open path grows to order \(p+1\); the second child's old red open path becomes a blue component of order \(q+1\). The output is \((p+1,d-f-e_{q+1})\).
- **B:** the symmetric operation gives \((q+1,f-d-e_{p+1})\).
- **X:** colour both bridges blue and swap both children. Their old red open paths join through \(v\) into a blue path of order \(p+q+1\), while \(v\) is a singleton red open path. The output is \((1,-d-f-e_{p+q+1})\).

The restrictions \(p+1,q+1\le6\) for R/B and \(p+q+1\le6\) for X are exactly the path-order bounds. In every operation only child-port endpoints are joined; distinct child pieces are disjoint. Hence no cycle is created, degrees stay at most two in each colour, and the former child ports become positive-degree nonports. The new port has red/blue degrees \((1,1)\) in R/B and \((0,2)\) in X. This establishes the graph interpretation of the formulas, not merely the abstract list arithmetic.

## Terminal and finite-state checks

I independently reconstructed each colour subgraph from the printed edge lists and words, checking: degrees at most two, acyclicity, positive degree in both colours away from the port, the allowed port degrees, the red open-path order, all other component orders in 2 through 6, and the signed component vector. All four \(K_4\) profiles and all twelve seven-vertex profiles (the \(K_{3,3}\) edge orbit and both prism edge orbits) pass.

The mixed seven-class certificate has 28 unordered child-class pairs. Every displayed witness token reproduces its target profile, and exhaustive independent arithmetic verifies closure for all 49 ordered pairs. The historical \(K_4\)-only certificate has ten unordered class pairs; all ten displayed rows and all 16 ordered closures also pass. The complete standard-library checker is preserved at [check-mixed-bridge-tree-agent9.py](check-mixed-bridge-tree-agent9.py).

## Closing argument

The remainder after removing the chosen \(K_4\) leaf has order \(3\bmod4\). The mixed classes of residue three are \(Q,A,D,O\), and each contains the neutral profile \((2,-e_2)\). The selected \(K_4\) leaf has \(L_3=(3,e_2-e_5)\). Rejoining the ports with a red edge makes one red path of order \(2+3=5\) and contributes \(+e_5\), so
\[
-e_2+(e_2-e_5)+e_5=0.
\]
All other red/blue component counts agree order by order. The connecting edge joins two path endpoints in disjoint pieces, so it creates neither a cycle nor a degree violation. The final colour classes are spanning because the two previously exceptional ports acquire positive red degree; their blue degrees were already positive. Equality of path counts by order is precisely isomorphism for linear forests. The maximum component order is six vertices, i.e. five edges.

## Lean audit and its boundary

Both supplied Lean files compile under the provided Lean 4.36.0-rc2:
- \`WormaldMixed.lean\`: \`allProfiles\` and \`residueThreeNeutral\` depend only on \`propext\` and \`Quot.sound\`.
- \`WormaldBridge.lean\`: \`allProfiles\` depends on \`propext\`, \`Quot.sound\`; \`oddNeutral\` additionally depends on standard \`Classical.choice\`.

There are no custom axioms or \`sorry\`. The Lean development proves finite profile closure and abstract tree induction. It does **not** encode terminal graph colourings or prove that the profile constructors correspond to graph gluings; those obligations are discharged by the explicit graph argument above and the independent checker. Thus the kernel check is correctly scoped, not a formal proof of the entire graph theorem.

## Prior work, novelty, and promotion

Kronenberg–Letzter–Pokrovskiy–Yepremyan prove Wormald's conjecture for all sufficiently large connected cubic graphs, but without a uniform bound on path lengths; their Problem 9.3 asks for a constant bound, and Problem 9.4 asks for length at most four for sufficiently large connected cubic graphs. The 2026 counterexample of Schreib disproves the unrestricted disconnected formulation and explicitly leaves the connected case open. This theorem therefore proves a genuine bounded-length subclass of the connected problem, not the full connected conjecture or either full problem.

Fouquet–Thuillier–Vanherpe–Wojda (Discrete Mathematics 309 (2009), 6425–6433, DOI 10.1016/j.disc.2008.10.017) is the key earlier comparison. The accessible associated preprint/report describes Jaeger graphs and special 3-edge-colourable classes (including an associated-partition condition and a triangle-2-factor result), plus a PQ-construction from cubic Hamiltonian graphs. The present family always has a bridge. In any cubic graph a bridge belongs to every perfect matching: for either side \(S\), \(3|S|=2|E(S)|+1\), so \(|S|\) is odd and every perfect matching must cross the one-edge cut. Hence no member of this family is 3-edge-colourable, since a 3-edge-colouring would give three disjoint perfect matchings all containing the bridge. When \(k\ge1\), three bridges meet at a fork, so there is no perfect matching at all; these cases are also outside the Jaeger class. The cited 3-edge-colourable results therefore do not subsume the family. The PQ-construction material is not a stated theorem for arbitrary bridge trees. However, the exact journal text was not fully accessible in this audit, so novelty against every special-case construction in the 2009 paper remains **provisional**, not certified.

There is also a stronger in-repository candidate, [the four-edge small-block theorem](../results/four-edge-small-block-theorem.md): it applies to every connected cubic graph whose bridge-deletion components have at most seven vertices, and gives paths of at most four edges. The present family is contained in that class because its bridge-deletion components have orders 1, 5, or 7. That stronger theorem has since received an independent mathematical ACCEPT by Agent 9; its novelty remains provisional and it is not external prior art or used to prove this mixed-subclass review.

**Promotion decision:** accept the mixed bridge-tree argument as a correct, reproducible partial theorem. Do not mark it as a complete solution, do not increment the distinct solved-problem count, and do not assert positive novelty until the remaining source comparison is completed. Its stand-alone contribution is now subsumed by the repository's stronger small-block candidate.
