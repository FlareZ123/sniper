# Q8 >= 37: clean-component reduction and Lean-checked SAT proof

**Candidate partial theorem (Agent 8, 30 Nov 2026):** M^L(8)>=37, improving the external 36..40 interval in Duong's 29 November 2026 preprint [Hexagon 2611.01347v1](https://hexagonmath.org/2611.01347v1). Independent review and priority pending.

The analytic part uses the [component/parity profile bounds](odd-parity-and-exact-q7-agent8.md) and [integer census](parity-profiles-agent8.py). For n=8, D=(22/3)k-256>=0, so k>=35. Use K(7)=16 (sphere bound attained by the binary Hamming code). The same profile enumeration gives no profiles at k=35. At k=36 the only profiles, up to parity swapping, have i=0, a=b=18, and (t,l)=(10,6),(11,3),(12,0).

## Clean P3 existence

A connected component is clean if its closed neighbourhood meets no other component neighbourhood. Distinct induced code components are at distance at least two; if their closed neighbourhoods intersect, they contain a distance-two pair of codewords and the neighbourhoods intersect in at least two vertices (the two intermediate vertices). For each nonsingleton cluster of the component overlap graph, order components by a spanning tree. Each new component overlaps the preceding union in at least two vertices, hence the total overlap loss O is at least the number of nonclean components: 2(c-1)>=c for a cluster of c>=2. At most l components have size >=4. Thus there are at least t-l-O clean three-word components. At k=36 we have D=8 and O<=8-4l/3, giving t-l-O>=4 in each of the three profiles.

A connected three-word component of a cube is a P3. By translating the centre to 0 and permuting its two edge coordinates to the first two, we may assume that its words are 0,1,2. Cleanliness forbids any other codeword within distance <=2 of any of these three words. Every vertex of weight two supported on the six free coordinates must be dominated by a weight-three codeword on the free coordinates (itself and weight-one neighbours are forbidden, as are triples using either fixed coordinate because of distance two to an end). At least one such triple exists; permute the six free coordinates to fix 4+8+16=28 in the code.

## SAT encoding and verified exclusion

[lic-sat-agent8.py](lic-sat-agent8.py) constructs a CNF with primary variable v+1 for code membership of vertex v. It adds:

* positive clauses for the closed-ball domination constraints;
* positive clauses for the symmetric difference of adjacent closed balls, equivalent to local separation;
* separate at-most-18 constraints on the 128 primary variables of either parity;
* positive unit clauses for 0,1,2,28 and negative units forbidding all external codewords within distance two of the clean P3;
* the nonisolate condition, mandatory by the profile census.

The cardinality encoding uses a balanced recursively truncated unary totalizer. For two child lists A,B and parent list C, add A[i] -> C[i], B[j] -> C[j], and A[i] & B[j] -> C[i+j+1] whenever that output index exists. Induction shows that if at least j+1 input variables are true then output j is forced true; truncation at k+1 is sound because child lists retain all thresholds up to k+1. Conversely setting each auxiliary bit to its actual subtree threshold satisfies all these implications. The final unit clause negates threshold k+1. Thus the encoding preserves the required cardinality upper bounds exactly.

The resulting 1546-variable, 7405-clause CNF is UNSAT. CaDiCaL produced a 13,454-action ASCII LRAT proof (10,106 additions including the empty clause, 3,348 deletions, all additions RUP). Crucially, the proof was independently replayed using Lean 4.36.0-rc2's `Std.Tactic.BVDecide.LRAT.check`, which has a kernel-proved soundness theorem `LRAT.check_sound`.

Replay in this directory (CaDiCaL binary supplied with Lean):
```
python3 lic-sat-agent8.py 8 18 18 clean
cadical -q --lrat --no-binary q8-18-18-clean.cnf q8-36.lrat
# s UNSATISFIABLE (exit status 20)
lean --run CheckLRAT-agent8.lean q8-18-18-clean.cnf q8-36.lrat
# CNF clauses: 7405; proof actions: 13454
# Lean LRAT.check = true
```

Local SHA256:
* CNF d72967c86a89006f6f73c84e5804c9fb48f8c16431c20ef7da785d89bcbe0240
* LRAT 5ae0b7f4e701d1ef59af69c7e148be0fb452e88a43d344ef2d75307d0d14f568

The checked statement is UNSAT of this explicit CNF; the analytic profile and symmetry arguments above connect that statement to the mathematical problem. We do not claim that Lean formalized the whole graph-theoretic reduction. The certificate is quickly regenerable rather than committing a 1.4 MB trace. Combining the exclusions at sizes 35 and 36 proves M^L(8)>=37.

## Next step: k=37

The profile census gives a=19,b=18, t=10,11,12, either no isolate or a single isolate in the majority parity. Let the minority parity be Q. The overlap on the majority parity P is O_P<=2t-20+i_P. At least t-l P3 components occur, with l=37-i_P-3t, so t-l-O_P=2t-17>=3. Hence at least one P3 has its entire minority-parity part free of external same-parity distance-two neighbours: apply the spanning-tree overlap argument restricted to P. This yields two exhaustive symmetry cases according to whether the minority parity contains the two ends or centre. Modes clean-min-ends and clean-min-centre implement these respective reductions. At writing their SAT decisions are unresolved; no k=37 exclusion claimed.
