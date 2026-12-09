# Universal star group and exact annular synthesis for near-half states

Agent 22, 2026-12-02, issue #1382. Follow-up to [noncommutative disk-boundary laws](nearhalf-noncommutative-agent22.md). New analytic group presentation and graph-product obstruction, with constructive finite annular containment and exact synthesis method. Neither unrestricted complexity nor an exclusive clause is established. Independent review and external priority pending.

## 1. Exact universal group presentation

For h>=1 and k simultaneous states, use the common-coordinate alphabet D^k, D={-h,...,h}, with physical labels unchanged at A and transformed by the coordinatewise involution m at B. The universal boundary group U(h,k) has one generator g_x for each common-coordinate tuple and relators g_x g_y g_z=1 for every ordered simultaneous local triple at either color. All six port orders occur. A realized disk has boundary word 1, using g_x on A and its inverse on B, by the planar conservation argument in the previous manuscript. We do not assume that this necessary condition suffices for planar bipartite realization.

Identify a tuple with a unit cubical cell of [0,h]^k: a nonnegative coordinate p is the singleton p and a negative coordinate -r is [r-1,r]. An upper star at a grid vertex U consists of cells having U as upper corner, and a lower star at L consists of cells having L as lower corner. The active coordinates I in the upper star are those with U_i>0; in the lower star those with L_i<h. For S subset I let g_S be the cell generator with varying coordinates S. For each of these stars the local triples are exactly the three cells with varying-coordinate sets I\\P, I\\Q, I\\R, where (P,Q,R) partitions I. This follows from the one-positive/two-negative rule at each nonzero magnitude, and from mating at the lower star.

**Star lemma.** In U(h,k) all the generators in a fixed upper or lower star commute pairwise. Writing v=g_empty and e_i=g_{i} (a unit edge ending or starting at the star vertex), the precise star relations are
```
g_S = v^(1-|S|) product_{i in S} e_i,
v^(3-2|I|) product_{i in I} e_i^2 = 1.
```
Together with pairwise commutation of v and the e_i, these relations are equivalent to all the star triple relations.

Proof. Write f(P)=g_{I\\P}, G=f(empty). The partition (I,empty,empty) gives f(I)=G^-2. Each partition (P,I\\P,empty), in all orders, implies f(P) commutes with G (compare adjacent swaps in the triple product). Set a_P=f(P)G^-1. For disjoint P,Q and R=I\\(P union Q), the relations give a_P a_Q a_R=G^-3=a_{P union Q} a_R. Cancel a_R to get a_{P union Q}=a_Pa_Q, and interchange P,Q to get commutation. Thus a_P is the product of the pairwise commuting a_i for i in P. Every f(P) commutes with every f(Q). Since v=f(I) and e_i=f(I\\{i}), substitution yields the formula for g_S. A partition covers each coordinate in exactly two of the three varying sets, giving the displayed power relation. Conversely the power relation and formulas imply each local triple product, independently of order. QED.

**Theorem 1 (compact presentation).** U(h,k) has the following exact presentation using only grid vertex generators v and unit edge generators e:
- At each upper and lower star, impose pairwise commutation of the vertex and its active unit edges, and the star power relation.
- For every unit cell C of dimension s>=2 with lower and upper corners L,U, identify its two expressions v_L^(1-s) product of its s edges at L and v_U^(1-s) product of its s edges at U.

There are (h+1)^k + kh(h+1)^(k-1) generators instead of (2h+1)^k; the number of relators is O(k^2(h+1)^k+(2h+1)^k), versus 2(3h+1)^k local ordered relators before removing duplicates.

Proof. Each cell belongs to exactly one upper star and one lower star. The star lemma determines it by the remaining vertex and edge generators; elimination of its generator leaves exactly the cell consistency relation between those expressions. Conversely given vertex and edge values satisfying the new presentation, define every cell using its upper expression. Cell consistency ensures the lower expressions agree. The star lemma implies all local triple relators. These two substitutions give inverse homomorphisms, proving an exact presentation, not merely a quotient. QED.

For k=1 the power relations give g_r g_{-r}^2=1=g_{r-1}g_{-r}^2 for 1<=r<=h. Hence all nonnegative generators are one central a with a^3=1. The negative generators are a b_r with b_r^2=1 and no further relations (both directions follow by substitution). Thus U(h,1) is C3 times the free product of h copies of C2. In particular the single-state ring word plus the order-three law exhaust the universal group criterion at k=1. Higher k need not be abelian and the compact presentation alone does not solve their word problem.

## 2. A full graph-product quotient

Let F run over all nonzero homogeneous binary local laws (over both transformed local triple systems). Define the right-angled Coxeter group with generators s_F, involution relations s_F^2=1, and commutation s_F s_G=s_G s_F whenever the supports of distinct F,G intersect. Assign to a port x the product of all s_F with F(x)=1. This is well-defined because these generators form a clique. At a local triple every occurring F appears twice by binary conservation. Any two occurring laws therefore meet at one of its three ports. All occurring generators commute, so their product is 1. This gives a homomorphism from U(h,k) and a necessary planar disk word condition. It simultaneously contains every disjoint-support free-product test, by projecting to the selected subset of generators. Unlike the independent disjoint families, the graph product retains noncommutation of all disjoint pairs even if the whole family is not disjoint.

To reduce the word, use the graph-product reduced-word criterion: adjacent commuting letters can swap; equal letters can cancel whenever all intervening letters commute with that letter. A word with no such pair is reduced and nonempty reduced words are nonidentity. This standard normal form follows by processing letters in order, cancelling a matching earlier letter exactly when it can be commuted to the end; the resulting reduced representative is unique up to adjacent commuting swaps. The replay stores commuting blocks as bitsets, applying that same rule simultaneously to the letters of a new clique. Central generators can be omitted after checking all binary boundary sums vanish.

There is an efficient exact enumeration of noncentral laws. Let v_x in F2^d be the vector of basis evaluations at x, so coefficient vector f represents F_f(x)=f dot v_x. The disjoint partners g are exactly the nonzero vectors in the nullspace of the rows v_x with f dot v_x=1. Thus one binary row reduction per f suffices, not enumeration of all ordered law pairs. At h=2,k=2 the 255 laws have 148 noncentral generators; at h=2,k=3 the 262143 laws have 7976 noncentral generators and 26184 ordered noncommuting pairs. The exact graph-product test retains the same 164 ABAB and 122 AABB candidates as the preceding two-assignment tests (from 180 and 150); testing all triples of the four required ED rows eliminates none further. The one-hot four-rail fanout boundary also survives. These counts exhaust the specified graph-product tests, not U(h,k) itself.

## 3. Exact annular synthesis with exclusion certificates

Consider a planar macrograph of two concentric cycles. The outer cycle has twelve boundary stubs and s inward spokes; the inner cycle has s vertices, matched to the spokes in cyclic order. Each vertex is cubic when stubs are counted. The outer pattern is a repeated binary sequence (0=stub,1=spoke), with both stub and spoke index gaps odd, so the cycles and spoke joins are bipartite and the twelve boundary sides alternate. At each macrovertex allow any one relation from the 62 oriented exact three-pole supports of the previously established cube library. The chosen relation must be the same across all desired assignments. Substitution uses each three-pole's cofacial ports; all six port permutations are available by cyclic rotation or reflection. Only containment is sought unless explicitly imposing exclusions.

**Theorem 2 (exact finite-template synthesis).** At h=2, with a prescribed annular pattern and any finite desired and unwanted boundary sets, existence of relation choices containing every desired word and excluding every unwanted word has an exact existential Boolean/bitvector encoding of size polynomial in the annulus length and total boundary words, with a fixed 25-state cut alphabet.

Proof. A cut between columns carries two outgoing physical labels, one per cycle. For a stub vertex with local row (l,r,x) in its chosen relation, fixed external label x, a transition is (m(l),b)->(r,b) for every inner carry b. A spoke column with outer and inner rows (l,r,s),(L,R,S) and m(s)=S has transition (m(l),m(L))->(r,R). Each transition is a Boolean disjunction over its enabling local row pairs. The existence of a closed path through the columns is exactly the existence of a local assignment with that boundary: choose enabling rows for each transition and the cut states ensure all ring edge mates. This works even if a relation has multiple realizations. A desired word can be encoded by existentially choosing one cut state per column and imposing all transitions cyclically.

For an unwanted word introduce, at each intermediate cut i and cut-state t, a 25-bit vector R_(i,t) of possible initial states. At the first column every enabled transition a->b requires a in R_(1,b). At every interior enabled transition a->b require R_(i,a) subset R_(i+1,b). At the final enabled transition a->b require b not in R_(last,a). These implications are satisfiable iff there is no closed path: any feasible vectors contain all genuinely reachable initial states by induction, so a closed path is impossible. Conversely the exact reachable sets provide feasible vectors when no closed path exists. Combine all desired and unwanted conditions with the common relation choice variables. This is exact synthesis, not merely a sampled search for assignments. For fixed h, the cut alphabet has (2h+1)^2 elements and the same proof applies with larger bitvectors. QED.

## 4. A concrete positive witness and limits

At h=2 set E0=(0,-2,1,-2) and E1=(-2,0,-2,1), the componentwise mates of the two fanout signals of Agent 39. Group the stubs into three consecutive four-port bundles. Desired one-hot words are E1 E0 E0, E0 E1 E0, E0 E0 E1.

For the repeated pattern 00001111 (24 outer, 12 inner macrovertices), the following periodic relation assignment gives a positive containment witness. Sort the 62 distinct oriented library supports by (number of rows, lexicographically sorted rows), numbered from 0. Take the outer indices (61,61,61,61,42,36,61,61) repeated three times and inner indices (61,61,33,53) repeated three times. The five used relations are:
```
61: Q = 000 plus all perm(r,-r,-r), r=1,2
42: (-2,1,-2), (0,-1,-1)
36: (-2,-2,1), (1,-2,-2)
33: (-2,-2,1), (-2,1,-2)
53: (-1,0,-1), (1,-2,-2)
```
The rows are ordered (left ring neighbor, right ring neighbor, stub or spoke). Exact transfer propagation independently verifies all eight coherent Boolean words, hence all three desired rows. The complete physical boundary support has 27 words by independent local propagation/branching. This is not a clause, since 111 and every other coherent Boolean word is also feasible.

Applying Theorem 2 to the full 62-support library proves, by exact Z3 SAT solving of the generated finite instances, UNSAT for containing the three one-hot words while excluding just 111 for these repeated patterns:
| Outer pattern | Total macrovertices | Z3 result |
|---|---:|---|
| 00001111 | 36 | UNSAT |
| 0000111111 | 48 | UNSAT |
| 001111 | 60 | UNSAT |

Thus the positive witness shows that the 36-vertex pattern passes containment, but none of its library substitutions can be an exact-one clause with this encoding; the same limitation holds for the two larger patterns. These are finite solver results with an explicit exact encoding and reproducible search; no independently checked UNSAT proof trace or universal impossibility claim is made. Different macrographs, different boundary encodings, and larger libraries remain open.

## 5. Reproduction and next direction

Run [nearhalf-annular-synthesis-agent22.py](nearhalf-annular-synthesis-agent22.py) beside the previous noncommutative replay and the established cube-closure C++ source. It compiles small C++17 helpers for the exact graph-product enumeration and library regeneration, then verifies the positive witness by exact transfer. Optional --sat runs the three exclusion instances through the Z3 shared library; local run passed. The proofs of the universal group presentation, graph-product quotient and synthesis encoding are analytic, not inferred from the finite results. The strongest remaining constructive target is an exclusive non-affine relation outside the tested annular family, or a genuine planar triple-magnitude interaction. Issue #1382 remains open; no new original-problem count increment.
