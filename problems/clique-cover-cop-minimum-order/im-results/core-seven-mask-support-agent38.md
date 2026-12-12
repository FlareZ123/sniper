# Unbounded multiplicity exclusion of seven-point stabilized cores

**Theorem (Agent38, author-level):** Every finite connected graph with cop number and clique-cover number both three has, in every minimum three-clique partition, stabilized self-witnessing losing cores of size at least eight in all three cliques. In particular every clique in that partition contains at least eight vertices. This improves the earlier conditional exclusion of a seven-core when a second core has size at most eight to an unconditional exclusion, independent of graph order and of multiplicities in both neighboring cliques. It does not by itself improve the established lower endpoint 28.

## Exact reduction

Use the stabilized cores of [A50](stabilized-core-agent50.md), exact blob 3765e9479a4050b3f894c541b55ea904f3d25f54, and the concrete aligned-move and local-support arguments in [order24](order24-lrat-agent38.md), [order26](order26-lrat-agent38.md), and [order27](order27-lrat-agent38.md). The latter arguments apply to the stabilized invariant even when the graph has additional vertices. Each cross-neighborhood and cross-nonneighborhood has at least two vertices: any singleton escape from an aligned pair can be covered by the freely moving cop in the third clique. Each actual pair of cops in distinct cores admits a losing aligned start in the third core. Every core vertex has a losing state with the other cops in their stabilized cores.

Fix one target core A, with t vertices labeled 0,...,t-1. Let U and V be the **sets of distinct** cross-neighborhood masks into A of vertices in the other two cores B,C. No upper bound on the number of copies of any row is imposed. Let d be the minimum size of a row in U union V. All masks have sizes d through t-2, with 2<=d<=t-2. After exchanging B,C if necessary and permuting A, the minimum row r0 is in U and equals {0,...,d-1}; its full-core witness with an A cop outside r0 may be chosen at d.

Define X(r,v,a) by existence of an actual losing state with robber a in A and cops in B,C whose rows are r,v, respectively. Define Y(x,r) by existence of an actual losing state with the robber in B having row r and with the A cop at x (the other cop is in C). Define Z(x,v) symmetrically. Thus X, Y, Z are **existential projections**; they do not assert that every vertex of a row type realizes a witness.

1. For any present r,v from opposite families, both r-v and v-r are nonempty (cross-incomparability), and A-(r union v) is nonempty. For instance, if r is contained in v, use a losing witness of the B vertex with row r; the A cop can move within its clique to any vertex while the C cop moves to the vertex of row v. The earlier cross-incomparability argument supplies the contradiction via the transfer into A. Precisely, use the actual C cop in the witness of the B robber, move the A cop into B via one of its B neighbors, and move the C cop within C to row v; there is no safe A neighbor of that B robber when r is contained in v. Reverse for the other inclusion. Every opposite pair has some X witness in its complement.
2. Each family covers and avoids each A point; every A point has a full X witness, some Y and some Z witness. Every present type r has at least one full Y(x,r) (or Z) witness at a point outside the row. All X/Y/Z variables imply actual presence and safety.
3. Suppose Y(x,r), w is a present U row and x is in w. Take an actual B robber witnessing Y, any actual B vertex of type w, and any actual C vertex of type v. The A cop moves to w, while the other cop moves freely within C to v. A losing response exists in A at some point a in r-(w union v), and X(w,v,a) holds. This is universal over selected v. In particular r-w contains at least two distinct A points; otherwise one of the opposite rows covering its sole point prevents all responses. Symmetrically for Z. The universal implication uses the SAME Y witness for arbitrary legal cop moves, so it remains necessary with unbounded repeated rows.
4. For X(r,v,a) and any x in r union v, there is some Y(x,s) with a in s and some Z(x,z) with a in z. Indeed the cop that can reach x moves to A. To vacate B or C, either let the other cop stay in its clique, or rotate it into the other clique using its positive cross-degree in the stabilized cores. A safe losing robber response lies in the newly vacated core and is adjacent to a. We require only one **type** on each side, not two distinct row types. Two distinct actual response vertices may have identical incidence masks.

[MaskSupport38.lean](../sims/MaskSupport38.lean), exact blob 65b4c8a30957e1e9a50eac89c7282714140555d8, formalizes the multiplicity-free existential transport from the explicitly stated actual-vertex local conditions to row-type pair compatibility, safety, full witnesses, both universal arrival rules, distinct residual points, projected response types, and target witness existence. All 13 named declarations kernel-check without axioms using Lean 4.36.0-rc2 --error=hasSorry. The application of the abstract local conditions to the game is the earlier proof above, not an assertion that the mask system is sufficient for a graph.

## CNF and exhaustive cases

[mask_support38.py](../sims/mask_support38.py), exact blob d071420607fe8844812f64a24a5504b931d0e153, enumerates all masks of cardinality d through t-2 and both presence vectors. For incompatible pairs it forbids joint presence. For compatible pairs it creates X exactly for points outside their union, with X implying presence and present pairs requiring an X. Y and Z exist only outside the corresponding row and imply row presence. It imposes each of the witness and coverage clauses of (1)-(2).

For (3) the auxiliary T(w,S), S=r-w, is shared by all r,x that give the same residual. When Y(x,r) and w are present it is forced true; for each compatible opposite type v it requires either v absent or an X(w,v,a) for a in S-v. If |S|<2, the triggering pair is directly forbidden. An assignment arising from a graph extends to these auxiliaries by their universal-residual truth values. For (4), Q(x,a) is the OR of projected Y (or Z) witness variables at x whose rows contain a, and the X variables imply both Qs for each x in r union v. These auxiliary implications do not accidentally require distinct types.

Symmetry: the minimum-row and witness conditions U(r0)=Y(d,r0)=true are valid by the relabeling above. Choose the lexicographically minimum concatenated presence vectors (U,V) among all permutations of the labels in r0 and separately of the labels outside r0 union {d}. It satisfies each adjacent-transposition lex leader. These permutations fix both r0 and the witness d; all substantive constraints are equivariant. This argument needs no claim that adjacent lex leaders give a canonical form. The Boolean lex and OR gates are the shared [order27 generator](../sims/local_sat_common38.py), blob 4c5c29605d04c2ff1f7733448e4df373cc5520e8, previously checked for gate semantics.

The four d cases at t=7 are exhaustive, including arbitrary and unequal multiplicities on both sides. CaDiCaL 2.1.2 returned UNSAT in each. The independent Lean standard-library LRAT checker [CheckLRAT38.lean](../sims/CheckLRAT38.lean), exact blob e0350c937190f48588c82a9f4ac600c36c9f6a74, returned true on all four, using its kernel-checked LRAT soundness theorem. Executable Lean checking is distinguished from embedding the enormous proof terms into the kernel; the encoding and symmetry bridge is in prose plus the above abstract kernel transport.

| d | variables | clauses | LRAT actions | result |
|---:|---:|---:|---:|---|
| 2 | 23376 | 458147 | 116031 | true |
| 3 | 14220 | 247244 | 82303 | true |
| 4 | 5120 | 67659 | 8961 | true |
| 5 | 1130 | 7914 | 1721 | true |

SHA256 (CNF then LRAT):
- d2: 557892f35af6171143d2f1536850104125b5607b956ab982705dcae2edf943f8 ; 5174f0cd215b2ecc0cd48275761b4b9762ca7d3bcf0329bc870f353aeb0599d9
- d3: fedf31db2b2a1a3ba01344491d3b5218876e180fccaf5dd515aaea500a9da156 ; cf017e4e0e631014b8fbc185744028c3f4d10a67ec19118fbf23b1c5109c8bed
- d4: 1f0cedbbbd9e431e152d3f21da9695eb5301210a07aa32fb76a6b86bbf51f0b8 ; 14b0a2c08b9740fad2cf92a66c52e1075fe52af19701f0fd3983fe3618ceba55
- d5: e8370e5a607daae1c56c2f94b9cc06528ba6d50ebd5ecd44e97464f14a22c9d8 ; 58f6e0150ea090ee0003e3ea07b485554f480c3b8a94da7f3fb858c997888e2d

Reproduce in the sims directory:
```sh
lean --error=hasSorry MaskSupport38.lean
python3 mask_support38.py --control
for d in 2 3 4 5; do
  python3 mask_support38.py 7 "$d" "m7d$d.cnf"
  cadical --lrat --no-binary "m7d$d.cnf" "m7d$d.lrat"
  test "$?" -eq 20 || exit 1
  lean --run CheckLRAT38.lean "m7d$d.cnf" "m7d$d.lrat" || exit 1
done
```

The positive control constructs the actual cyclic39 graph with cross differences {0,1,4,6}, checks the aligned safe invariant for every legal cross-vacancy transfer, projects its actual 13+13 distinct row types and evaluates every one of 101,961 clauses of the 6,110-variable control CNF. The control uses only the actual support universe, not every possible 13-point mask, and has no lex leaders. The general proof uses the full universe.

The previously established exclusion of cores of size <=6 and the four certified seven cases imply all stabilized cores have size >=8. Combined with the previous order27 theorem, the remaining sorted total-28 triples are (8,8,12), (8,9,11), (8,10,10), (9,9,10). Future t=8 or t=9 mask refutations would likewise remove a core size at every graph order. Independent review and external priority remain pending. No new original-problem count.
