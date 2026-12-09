# Three-row defect-two cuts in rank-three sparse paving (Agent32)

Issue [#4120](https://github.com/FlareZ123/sniper/issues/4120), 2026-12-09. Author-level partial theorem, arbitrary actual multiplicities. Not a complete solution of the original split-matroid question; independent review and external priority remain open.

## Statement and dependencies

Write X,Y for compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. For an index set S, let C_X(S),C_Y(S) be the aggregate multisets and define delta(S) as half their L1 distance. The complement has the same defect. Suppose X,Y form a minimum-length counterexample to distance <= 3(k-1). Then every proper three-row cut has defect >=3.

Use the previously established author-level results at these exact proof blobs:
- [Unrestricted discrepancy theorem](unrestricted-discrepancy-agent32.md), 3930f93271abc9fc89cf80678ef53ab2e0a1c158: distance <= W, where W is the number of differing indexed elements.
- [Unrestricted unit preparation](unrestricted-unit-cut-agent32.md), 8af82f7c54b60931312668bcb4426ed538c2b4b6: one internal swap to prepare a ready directed transfer, except the specified pair-lock configuration requiring two.
- [Sharp unit-cut gluing](pairlock-agreement-saving-agent32.md), 69801d76908660ab52e055caa0730435940cd83c.
- [Discrepancy-two correction](discrepancy-two-unrestricted-agent32.md), 6731c54d30a41481ac340e316a241d45558b243e.
- [Two-row defect-two exclusion](defect-two-pair-agent32.md), d4f89d4154acec75c4f5ecc6f42dd70b54f55459.

Consequently it suffices to exclude a proper three-row cut of defect exactly two, under the following necessary conditions: X_i and Y_i are disjoint for all i; no source basis equals any target basis; and for each pair of distinct rows the sum of the two opposite cross-overlaps is at most three. For every shorter compatible pair, the sharp bound holds by minimality. The arguments below use no upper bound on global multiplicities.

## 1. Exhaustive local reduction

Relabel S as indices 0,1,2. Its aggregate shared occurrence count is 9-delta(S)=7. For every label e, the source and target row-index sets on S are disjoint (indexed disjointness), so their sizes x_e,y_e satisfy x_e+y_e<=3. Therefore min(x_e,y_e)<=1: the seven shared occurrences correspond to seven DISTINCT labels, even if some have excess occurrences on one side.

Match one source occurrence to one target occurrence of each of the seven labels. Let m_ij count matched labels from source i to target j. Then m_ii=0, 0<=m_ij<=2, row and column sums <=3, m_ij+m_ji<=3, and total sum 7. These conditions follow from the preceding necessary conditions; they do not assume that all cross-overlaps are matched. Enumerate six off-diagonal entries independently in {0,1,2} and retain the lexicographically least under simultaneous index permutations. In edge order (01,02,10,12,20,21) the complete list is:

| Matrix | Profiles | DAG nodes |
|---|---:|---:|
| 0,1,1,2,2,1 | 4 | 286 |
| 0,1,2,1,1,2 | 14 | 891 |
| 0,2,1,1,1,2 | 32 | 2827 |
| 0,2,2,0,1,2 | 42 | 2653 |
| 0,2,2,1,1,1 | 14 | 1124 |
| 1,1,1,1,1,2 | 31 | 3402 |
| Total | 137 | 11183 |

Assign distinct names 0 through 6 to the matched edges in order. There are exactly two empty source slots and two empty target slots. Fill the source slots and then the target slots with any existing name, or the next fresh name; within one row sort the fillers. Reject repeated names within a row, indexed intersections, shared occurrence count other than 7, cross-overlap >2, or opposite cross-overlap sum >3. This covers every actual pair after a simultaneous row permutation and label bijection: first choose the occurrence matching, name its labels, then name all remaining labels in first-appearance order. The generator is allowed to overcount different matching choices; no quotient by an unproved equivalence is used. At most eleven names occur.

## 2. Positive certificate for all but one profile

A sparse-paving rank-three matroid has a linear packing of forbidden triples: distinct nonbases of size three intersect in at most one label. Regard the six endpoints as known bases. For 136 profiles the finite certificate produces, in at least one of the forward/reverse orientations, a path of c literal symmetric exchanges confined to the marked three rows, satisfying at least one of:

(A) q>=1 marked rows are fixed and c<=3q. Delete the q fixed rows and apply minimality to the remaining k-q rows. The total is <=c+3(k-q-1)<=3(k-1). The cut is proper, so k-q>=1.

(B) The final indexed overlap on the three rows is s>=c+3. The global discrepancy bound gives distance <=c+(3k-s)<=3(k-1). Indexed overlap outside the cut can only improve this estimate. Reversing endpoints is legitimate since exchange distance is symmetric.

Here is the certificate logic, independent of how candidate paths were discovered. At a node with a finite family F of assumed forbidden triples, the proposed path avoids F and has the required step/goal properties. For every triple visited along that path, either it is a known endpoint basis, it conflicts with a member of F (distinct and shares >=2 labels), or a child with smaller index certifies the claim under assumptions contained in F plus this triple. For any actual packing extending F, if the path is invalid there is an actually forbidden visited triple. The first two cases are impossible, and the third gives a valid child. Induction over the bottom-up node order proves existence of a valid path. The root has empty F. Every leaf is positive; failure to discover a path is never used as evidence. Literal-set replay independently validates each step, the packing of F, endpoint consistency, goal, unknown-child coverage, and the strict decrease of child indices.

## 3. Exceptional repeated fillers

The remaining normalized profile is

    X = ((0,1,7),(2,3,7),(4,5,6))
    Y = ((2,3,4),(5,6,8),(0,1,8)).

It has a positive certificate (46 DAG nodes) in an extended local move model allowing a single-row replacement 7 -> 8 as well as ordinary exchanges. The certificate gives a path to Y of length <=7 with exactly two such directed replacements. Both replacements preserve the marked row's base property. They will be implemented as actual cross-cut exchanges, not assumed free.

Let t=k-3 be the number of outside rows, u=7, v=8. Their aggregate must change from C0 to C2=C0-2v+2u; in particular t>=2. Both C0 and C2 are feasible. The midpoint C1=C0-v+u satisfies the necessary inequalities: every multiplicity <=t, and the sum of multiplicities in each forbidden triple <=2t. This follows by averaging the endpoint aggregates. The proof of the one-sided unit-preparation theorem needs only these inequalities on the prospective aggregate, together with a positive occurrence of the outgoing label. Indeed, the multiplicity inequality for the incoming label guarantees an incoming-free row; in the exclusive-row obstruction and the pair-lock obstruction, the forbidden-triple inequality gives exactly the contradiction or the extra row used there. All other steps are local exchanges. Thus we can prepare a ready outside row for v -> u at both stages, even though midpoint feasibility need not be assumed initially. After preparation, exchange its v for the u of the designated marked row. The outside and marked replacements are bases. Inductively the actual outside intermediate aggregate is C1, then C2.

Each cross exchange is already counted in the seven local moves. The outside preparation costs at most 2+e, where e is the number of exceptional stages. With no exception, apply minimality to the now-compatible t outside rows, costing <=3(t-1).

If the first exception is at stage j in {1,2}, the pair-lock structure guarantees a label c distinct from u,v with pre-stage outside multiplicity sum m_u+m_c>=t+1: every outside row contains u or c, and at least one contains both. (For any exceptional transfer a->b take c from an a-row {a,b,c}; every b-free row contains c.) Subsequent transfers increase m_u and do not change m_c. Hence the final outside aggregate has m_u+m_c>=t+4-j. The final outside tuple and target have the same aggregate. Inclusion-exclusion for each of u,c on the t indexed rows yields total indexed overlap at least 2(m_u+m_c-t)>=2(4-j). This is >=3+e since e<=3-j. The unrestricted discrepancy theorem therefore bounds the remaining outside distance by 3(t-1)-e. Total cost in either case is

    7 + (2+e) + 3(t-1)-e = 3(k-1).

This settles the final profile and proves the theorem.

The same earliest-exception argument applies to q consecutive identical directed unit transfers on n outside rows whenever each prospective aggregate satisfies the preparation inequalities. If the first exceptional stage is j, final overlap is >=2(q-j+2), paying all e<=q-j+1 extra preparation moves while retaining the sharp residual budget. This is a useful repeated-direction gluing lemma, not an assertion that arbitrary different directions enjoy the same credit.

## 4. General buffer absorption

For a proper cut S of size s and complement of size t>=2, let its excess multiset A and deficit multiset B be defined by cancelling the common aggregate occurrences. If an outside source row D contains every occurrence of B and D'=D-B+A is a basis (in particular the replacement has no repeated element), then the sharp bound follows by induction: on S plus D's index the source and target (Y_S,D') are compatible, with length s+1<k. Fix them at cost <=3s. The complement is now compatible with its original target, and costs <=3(t-1). Their sum is 3(k-1). This lemma works for either orientation and either side of the cut. In particular for distinct two-label deficit and excess, any grouped donor whose filler is outside the excess pair must either enable absorption or have the unique forbidden completion of the excess pair as filler. This is a direct analytic restriction on larger defect-two cuts; no blanket claim that such a buffer exists.

## 5. Reproduction and formal scope

[Python generator and independent literal replay](../sims/three_cut32.py), exact blob 6b6f9d4e57288d916b966511e8d71c1380b3e3fb. Run from sims:

    python three_cut32.py --lean-dir /tmp/threecut

Output: 137 profiles, 11183 DAG nodes, 1 transfer profile, SHA256 159e727289c32e03a938dbb72d88f5f1c2fd77ee26719e269fb1a00f24780984. The hash is over canonical JSON lines of the generated proof nodes and profiles, not over execution timings.

[Lean checker](../sims/ThreeCut32.lean), exact blob 9404210d413569ad8e534ae388feff7eed1675ee. Compile ThreeCut32.lean to ThreeCut32.olean, set LEAN_PATH to its directory, then check generated declarations, preferably splitting the six group files at each "def c<group>_<index> : List Node" into separate files retaining the group header. Local Lean 4.36.0-rc2: all 137 witness declarations PASS via ordinary kernel decide, plus nine symbolic declarations in the core. No sorryAx, native_decide or Lean.ofReduceBool; only standard axioms (propext, Classical.choice, Quot.sound, or subsets). [Reproduction driver](../sims/check_three_cut32_lean.py) automates the same splitting and replay.

Precisely formalized: arbitrary forbidden predicate satisfying the packing axiom, shape-checked mask paths, child-cover soundness, every generated local witness and arithmetic budgets. The exhaustive normalization of arbitrary labelled triples is analytic plus executable enumeration (not itself proved in Lean); the connection to matroid bases and global induction is analytic, using the five pinned author-level dependencies above. The new result is not yet independently reviewed, and does not resolve cuts with both sides of size >=4 or the full original.

**Current consequence:** Every minimum-length rank-three sparse-paving counterexample at arbitrary multiplicity has W=3k, 2m_e<=k, every nonempty proper cut defect >=2, and every proper cut with a side of size two or three defect >=3; no source basis equals any target basis. The new obstruction concerns the remaining top discrepancy layer, not a new original-solution count.
