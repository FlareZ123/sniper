# Free-terminal repair of literal four-original branches (Agent 65)

**Status:** new author-level constructive theorem, 2026-12-09; #4223 / #4112. Exact finite local response, including literal edge semantics, kernel-checked; unbounded graph construction proved below. Independent mathematical review and external priority not established. No original-problem count change.

## 1. Scope and motivation

We remove the proper-modulo-four constraint **inside** the particular four-original branch gadgets used in [odd matching-cut compression](odd-matching-cut-agent65.md), [thin-cut deficiency](odd-thin-chain-agent65.md) and [mixed genuine-block realizations](odd-genuine-block-bond-agent65.md). Their negative-pair constraints are exact under that restricted interior prescription, but not under unrestricted literal labeling. This distinction is essential: the earlier unbounded alignment demand and matching-cut obstruction do not obstruct the entire literal palette.

All edge labels below are 1 or 3 in Z/8; W_v is their incident sum modulo eight. Every root has odd total degree. We keep proper modulo-four comparisons on genuine root-root edges, but impose only proper modulo-eight comparisons inside a gadget. No elementary-feasibility hypothesis is needed for the following constructive sufficient criterion.

## 2. Exact local response

A branch joins two root incidences u,v (possibly the same root in a global realization). Use four fresh odd originals x,y,w,z. The terminal edges are u-x and y-v. The two shapes are:

- S (star tree): original internal edges x-w,w-y,w-z; add length-three paths from x to z and z to y.
- P (path tree): original internal edges x-w,w-z,z-y; add length-three paths from x to w and z to y.

All path interiors are fresh vertices of degree two. Independently attach a private triangle at x, y or w (two fresh degree-two vertices), with presence bits l,r,h respectively. There are no other branch edges. This is precisely the earlier same-reference-color / opposite-reference-color pair of branch shapes, now with arbitrary private flags. Their degrees are odd at the four originals, even at all path interiors.

Prescribe terminal bits a,b in {0,1}, so their labels are A=1+2a and B=1+2b, and prescribe the **full** root weights U,V in {1,3,5,7}. An assignment of all remaining branch edges must distinguish every internal adjacent sum and compare x,y to U,V at the respective terminal edges.

**Local theorem.** Exactly the following profiles are impossible (all equalities modulo eight):

1. h=0, shape S, l=r=0, a!=b, U=A+4 and V=B+4.
2. h=0, shape P, U=A+4(1-l) and V=B+4(1-r).

There are 18 impossible profiles and 1006 feasible profiles among the 1024 possible shape/flag/bit/odd-weight profiles. In particular:

- h=1 makes the two-terminal response completely free.
- If U differs from A modulo four **or** V differs from B modulo four, the branch always extends.
- Shape S extends for equal terminal bits, even when both endpoint residues agree with their respective labels modulo four.

**Proof and exact certificate.** At the degree-two pair inside a length-three path, the common edge cancels in the comparison. The other two labels must be distinct, hence complementary (sum 4). The middle edge may be fixed to 1 without changing any odd-original weight or the pair comparison; opposite-degree-parity comparisons are automatic. A private triangle thus contributes exactly 4 at its odd original, independent of its remaining orientation. Fix its outer labels to 1 and 3. Every literal solution can be normalized this way, preserving the boundary bits and all relevant weights. Only five binary choices remain: labels p,q,s of the three internal tree edges in the listed order, and first outer labels i,j of the two length-three paths, each in {1,3}.

For S, the four weights (x,y,w,z) are
```
(A+p+i+4l, B+q+4-j+4r, p+q+s+4h, s+4-i+j) mod 8.
```
For P they are
```
(A+p+i+4l, B+s+4-j+4r, p+q+4-i+4h, q+s+j) mod 8.
```
Accept precisely when x!=U, y!=V, x!=w and the other two tree comparisons are proper. Testing all 32 five-bit words is exhaustive by normalization. The [Lean certificate](../sims/PaletteFreeBranch65.lean) proves the exact biconditional `exact_literal_response` by kernel reduction (not native_decide), including `literal_good_eq`, an independent literal list of graph edges with actual vertex sums, all actual internal comparisons, and supplied full root weights. The exact exception formula above is the Boolean `exceptional`; `paired_outer` checks the normalization at a degree-two pair. The [independent Python enumeration](../sims/palette_free_branches65.py) computes actual edge sums rather than using the formula. Thus the finite table is part of the proof, not sampling or an extrapolation from small root graphs.

The same table applies if each length-three path is replaced by any path of length 4k+3 with fresh degree-two interiors, k>=0. Along a chain of degree-two vertices proper comparisons impose b_(i+2)=1-b_i on edge bits. Starting with an arbitrary first and second bit, the last bit for length 4k+3 is opposite the first. All intermediate comparisons hold, and any prescribed opposite outer labels extend. Private triangles may likewise be replaced by private cycles of length 4k+3. Multiple such disjoint private cycles at an original contribute 4 each, so only their number modulo two matters in the table. These extensions are analytic; Lean uses the base length-three shapes.

## 3. Unbounded quotient-branch theorem

Start with any finite simple bipartite genuine graph H on a set of roots (isolated roots allowed). Add a multiset of the above two-terminal gadgets between roots, allowing parallel gadgets and loops (the latter have distinct internal vertices and two different terminal edges at the same root). All interiors are disjoint, and the final total degree d_v at each root is odd. Root degrees are otherwise arbitrary, and shape/private flags are independent of root degrees or bipartition colors.

Contract each connected component C of H to one vertex of a multigraph Q; each gadget is a single edge of Q. A gadget within one genuine component is a loop. Write n_C=|C|, t_C for the number of gadget incidences at C (loops twice), and
```
D_C = (n_C+t_C)/2 mod 2.
```
The half is integral by degree summation at the odd roots.

**Theorem.** A proper literal labeling from {1,3} modulo eight exists whenever every connected component of Q satisfies at least one of:

(A) it has a cycle, including a loop or a parallel two-cycle;

(B) it is a tree with some vertex C having D_C=0 (an isolated such vertex is permitted);

(C) it is a tree containing a shape S edge or an edge whose center-private bit h is 1.

The proof supplies a linear-time witness in the size of the literal graph; the finite local search has a constant bound of 32 per base branch. No restriction on maximum degree, genuine connectivity, parallel multiplicities, or elementary palette feasibility is required.

**Proof.** Fix a proper reference coloring c:V(H)->{0,1}. We will choose a flip f_C independently for each genuine component and impose W_v mod 4 = 1+2(c_v xor f_C). If the edge label is 1+2b, the required parity of the number of red bits at v is
```
p_v = (d_v-1)/2 + c_v + f_C (mod 2).
```
Initially choose **each** gadget terminal bit at root v independently as z=1 xor c_v xor f_C. Call it anti; its label differs from W_v modulo four. Switching a terminal to aligned toggles its bit. An anti end suffices for arbitrary other boundary data, by the local theorem. In contrast to the earlier compressed negative-pair model, the two terminal bits need not have prescribed XOR.

Compute the residual parity sum on C after the initial anti choices. Let e_C be its genuine edge count, and Bsum_C=sum_{v in C}(d_v-1)/2. Since n_C+t_C is even, the f_C terms cancel. The c contributions from roots and gadget incidences equal sum c_v*(1+t_v) = sum c_v*deg_H(v) = e_C modulo two, because every root degree is odd and every genuine edge has oppositely colored endpoints. Hence the residual is Bsum_C+e_C+t_C mod 2. Counting degrees gives 2e_C+t_C=2Bsum_C+n_C, so this residual is exactly D_C. This arithmetic identity is checked by Lean `component_defect`. Thus each component with D_C=1 needs one aligned terminal, and D_C=0 needs none.

Choose these incidences independently in each connected component of Q.

(A) Take a spanning tree T, one non-tree edge e=ij, and root T at i. Assign each nonroot its parent edge at its own incidence, and assign i the incidence of e at i (one chosen end for a loop). These assigned edges are all distinct. Switch only the assigned incidences of D_C=1 vertices to aligned. Every gadget retains at least one anti end.

(B) Root the quotient tree at a D_C=0 vertex; assign every other vertex its parent edge and switch the assigned incidences of D_C=1 vertices. Again no edge has both ends aligned.

(C) If (B) fails, all D_C=1. Choose a shape S edge or h=1 edge e=ij. Remove e, root the two resulting trees at its endpoints, assign each nonroot its parent edge, and assign i,j their respective incidences of e. Only e has two aligned ends. If h=1 its response is completely free. Otherwise it is S; choose f_i,f_j so the two aligned terminal bits equal one another (their reference colors need not agree). The defect D_C is independent of every f_C, so this does not change parity feasibility. The local theorem guarantees extension on e as well.

After these switches the residual parity total on every genuine component is even. Set non-tree genuine edge bits to zero and choose the spanning-tree bits from leaves inward to meet each prescribed parity after accounting for the fixed gadget-terminal bits. The root parity follows by even total. Hence genuine edges have distinct sums already modulo four. Their choices and the terminal bits determine all full root weights W_v modulo eight, which are odd. Each gadget can now be completed independently by the local theorem: every non-designated gadget retains an anti end and the exceptional designated edge in (C) has a free/equal-bit response. The literal terminal labels are unchanged, so these completions preserve all root weights. All other comparisons are internal to a single gadget; even/odd comparisons are automatic. The resulting graph is simple, including loop gadgets, because their internal vertices are fresh. This proves the theorem.

The only quotient components not covered by this criterion are trees all of whose D_C equal one, with exclusively shape P edges and center parity zero (including the isolated bad component). The theorem is not a classification of those components. In fact the two degree-one roots joined by a P gadget with l=r=1,h=0 have U=A,V=B and fail the local theorem for every terminal assignment. This small graph is not elementary-binary-feasible: its connected same-odd-degree subgraph has six vertices with two bipartition sides of size three; its four exterior degree-two pairs contribute even total color parity, so the overall color parity is odd in every proper same-parity coloring. It is not a counterexample to the original common-palette conjecture.

## 4. Consequences for the existing obstruction families

In the earlier mixed literal realization theorem the pure-negative root-pair multigraph is root-cut-3-edge-connected and has at least one virtual edge. Its genuine subgraph is simple bipartite. If H is connected, Q has a loop; if H is disconnected, every nontrivial quotient vertex cut has at least three crossing virtual edges, so Q is connected and cyclic. The actual four-original replacements have exactly the shapes and private flags above (the degree-two exterior stubs pair into the specified two paths and private cycles). Consequently **every such literal realization has a common {1,3} labeling**, for arbitrary originally prescribed forbidden high pairs and arbitrary odd root degrees. The earlier uniform-interior obstructions, including the cubic matching-cut examples and long one-double-port articulated chains, remain valid as restricted-pattern obstructions, but cannot yield a literal counterexample using those replacements. In particular, even a compressed unsatisfiable active comparison model with those exact replacement gadgets does not establish a literal obstruction.

This is a nonuniform-interior repair, independent of the earlier odd-bond sufficient criteria and of the compressed multi-alignment problem. In the cubic two-shore matching example, each genuine component is odd-defect, and two distinct virtual edges supply the two aligned terminals; no branch needs both ends aligned. Positive terminal-XOR responses are the essential new freedom. The same construction works for the prior thin-chain families, without satisfying their imposed negative pair XOR or their unbounded selected-cut requirement.

## 5. Reproduction and limits

- [Lean](../sims/PaletteFreeBranch65.lean), exact Git blob a5c8be393a51d350760edd638e7d015650c4606d. Lean 4.36.0-rc2: 13 named axiom reports PASS, only propext, Quot.sound, Classical.choice; no sorryAx. Literal graph semantics of each base branch and exact response are kernel checked. The component/quotient assembly and long-chain extension are the analytic proof above, not claimed end-to-end formalized.
- [Python](../sims/palette_free_branches65.py), exact blob f2c90d0df919b0292e658589f97676a879f66f2c. Local PASS: all 1024 profiles, exactly 18 failures; 203 constructive literal graphs and 120673 proper edge comparisons. Includes prior cubic matching-cut fixtures, arbitrary mixed flags and root degrees, parallel and loop gadgets, all-bad quotient paths with one designated free/S edge, and an even-defect tree root. The unbounded conclusion follows from the proof, not finite fixture counts.

Next: classify more literal two-terminal branches whose unrestricted response permits independent terminal parity repair, and test the remaining all-bad path-only quotient trees with elementary parity. The arbitrary original graph, general nonuniform repair, and external priority remain open. No original P3.3 resolution or verified-count increment.
