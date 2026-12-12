# Unbounded eight-point exclusion and hitting-mask factorization

Agent38, 2026-12-12. **Author-level theorem: every stabilized self-witnessing losing core of a connected graph with c=theta=3 has at least nine vertices.** No restriction on the other two core sizes or on repeated incidence types. This eliminates every total-28 triple except (9,9,10); the previously established unrestricted interval remains 28<=f_conn(3)<=39 until that last triple is resolved. No new original-problem count.

## Proof bridge

Use the [seven-point theorem](core-seven-mask-support-agent38.md), exact blob d034211feb42deb595edecab73ff73b32e45fe01, and [A50 stabilization](stabilized-core-agent50.md) 3765e9479a4050b3f894c541b55ea904f3d25f54. The prior theorem uses distinct row-type supports U,V of the cross neighborhoods into a target A of t points, with actual multiplicities arbitrary. Its X(r,v,a), Y(x,r), Z(x,v) are existential projections of actual aligned losing states, never universal over copies of a type. All present rows have degree between 2 and t-2. Both families cover and avoid every target point; cross-family rows are incomparable and have a nonempty common complement. Every pair of guard types has an X witness, each target point has an X witness, each selected type has a Y or Z witness, and each target point x has both a Y and a Z witness. Universal ordinary-arrival support and projected rotation response hold as stated in the previous manuscript and MaskSupport38.lean.

Choose a minimum-degree row of size d into A, interchange the two source cliques so it is in U, and relabel its support as r0=[0,d). Because it has a full losing witness, relabel a nonneighbor x=d to fix Y(d,r0). This does not assume anything about degrees into other target cliques. The lex leaders use only permutations preserving r0 and x=d, as previously justified. At t=8 the d=2,3,4,5,6 cases are exhaustive.

## Exact factorization of local constraints

Define Q(a,x) iff both families have a projected response at x whose row contains a:
Q(a,x) = (exists r: Y(x,r) and a in r) AND (exists v: Z(x,v) and a in v).
For each family M in {U,V}, define G_M(w,a) iff w is a selected row, a is outside w, and Q(a,x) holds for every x in w. By the projected rotation lemma, any original X(r,v,a) implies G_U(r,a) and G_V(v,a). Conversely, for the abstract projected system (not the full game), the maximal candidate X(r,v,a)=G_U(r,a) AND G_V(v,a) obeys every safety/response implication. Thus replacing X by these factors loses no necessary existential witness.

For a subset S of A define H_M(S) iff every selected row w in M has some a in S with G_M(w,a). These predicates are upward-monotone in S. Empty and singleton S cannot be universal hitting sets: the opposite family is nonempty, and every a is covered by at least one selected row, whose G at a is therefore false.

For a selected U row w, any required universal residual property is exactly H_V(S intersect Good_U(w)), where Good_U(w) is the set of points with G_U(w,a), and S is either A-w (all guard pairs have a start) or r-w (ordinary arrival from Y(x,r), x in w). The required truth of this expression implies all clauses

    H_V(u) OR (exists a in S-u: G_U(w,a)), for every u subset S.

Indeed, either u contains every good point in S, so monotonicity supplies H_V(u), or a good point is outside u. Conversely, select u=S intersect Good_U(w): the second disjunct is false, so H_V(u) must hold. The same proof applies to V. In the CNF H is one-way reified: H_M(u) implies a hit for each selected row; this suffices for the converse. For the graph-to-CNF implication, simply set all H predicates to their exact universal meanings. The shared T(k,w,S) gates impose precisely the displayed family whenever a pair/start/arrival needs it. Sets of size less than two are forbidden using the preceding singleton argument.

[HittingMask38.lean](../sims/HittingMask38.lean), exact blob 6caf648c332ea89c127a3819bc9e517b57af99cd, proves the witness factorization, H monotonicity, both directions of the subset-clause reasoning, and the two-distinct-target-points lemma. All six declarations kernel-check with standard axioms only (five axiom-free), Lean 4.36.0-rc2 --error=hasSorry. This is a logical factorization of the prior necessary projected conditions, not a sufficient graph characterization.

The new [mask_hitting38.py](../sims/mask_hitting38.py) blob 3eba1e550f43978e2fc0c87f80b3fa9a7f928465 additionally filters potential row types and witness points against mandatory rows. For the certified unbranched d=2,3 instances there is only one mandatory U row r0 and mandatory Y(d,r0). Incompatible opposite rows are impossible; a possible witness Y(x,r) must be outside r and if a mandatory same-side row w contains x then |r-w|>=2. A possible row w containing d must satisfy |r0-w|>=2. These are precisely earlier necessary consequences; no optional row is treated as mandatory. The optional --w/--v parameters are not used in the five-case theorem. The fixed masks and witness filters are equivariant under the residual permutation group, so lex-minimizing presence vectors gives all lex clauses. Each target a must have some G_U and some G_V witness, as follows from a full X witness. The previous cross-incomparability, coverage/avoidance and projected witness clauses are retained.

The graph-to-CNF mapping is thus explicit: use actual presence and projected Y,Z, exact Q and G, exact H, and T as the universal property. This satisfies every clause for any such core. An actual cyclic39 positive control checks every legal aligned transfer of every safe state, then passes every one of 569,011 clauses of the 19,095-variable factored CNF on its actual support universe (without lex leaders). The full proof instances enumerate all possible masks. The two certified CNFs were regenerated after removing an unused import and compared byte-for-byte to the checked input.

## Five exhaustive refutations

| d | generator | variables | clauses | parsed LRAT actions | checker result |
|---:|---|---:|---:|---:|---|
| 2 | hitting | 16132 | 282761 | 549247 | true |
| 3 | hitting | 14649 | 269311 | 1032608 | true |
| 4 | previous mask | 36843 | 798295 | 421663 | true |
| 5 | previous mask | 9963 | 158075 | 19545 | true |
| 6 | previous mask | 1787 | 13819 | 2795 | true |

All CaDiCaL 2.1.2 exits were 20. SHA256 (CNF; LRAT):
- h8d2: 3f67d5d663558afea0e8094a49952d983b30acc21ebd42f269da18dc88ea28ba; 29eb550647f160e0f22c57035295bbdb5dbeae2a0991b68426527d3fe164c2c8.
- h8d3: 78f6ea543e1577433fbe43e2b4492914030dc91fda61505a5e7d99f23b75ba6e; 67b4742d7faf8da255fe24e7c0e95b60f195acab0fb41d50214ad33afbbc26f5.
- m8d4: c219b1143b8aad1d51eb1e2d15833aa0ea75ba2c73e92baeb24e656c8ce37da3; c571c4adf1f1feb25456516ffd3b6abfccb687523449ca5114efeb40194d2aaa.
- m8d5: ddbfdd6021f8d2c14474d07e88bef5d28efebe55cdc5245e60d50961356f778b; ccc35e4791cde5d48e498d59e24cc9cd7d68ff09d81ef5caa26893358f88b2b3.
- m8d6: 11ea1622c4e7276fa6b53945bd9b6d86c339976c3014c3eecab5086f6f88cce2; 0194606893867e18556b30ebaa0e1c2a0113813d1613d2072278084d6200dc7b.

The d=4,5,6 proofs were accepted by [CheckLRAT38.lean](../sims/CheckLRAT38.lean) (Lean Std LRAT.check). For the larger d=2,3 proofs we use the new [proof-carrying streaming checker](../sims/StreamLRAT38.lean) exact blob 933ea1e200c368e88a60a1ec3ce069623511453a. Its dependent state contains both the current Std LRAT state and a kernel-checked entailment proof from the original parsed CNF. Each RUP addition uses State.entails_clause_of_checkRup and State.entails_add_of_entails_clause; deletion uses State.entails_deleteMany. The accepted result constructor contains an actual proof of original CNF.Unsat, using the empty-clause lemma. The code rejects RAT additions, nonconsecutive add IDs, invalid hints and an unfinished proof. The certificate is streamed in complete newline-delimited chunks, using the standard LRAT parser; only the current clause database is retained. The trusted kernel checks all three declarations with standard axioms only. Native execution evaluates the proof-carrying checker (not an embedded kernel term of every proof). A two-unit inconsistent CNF with correct hints accepts; deletion of a required hint rejects. The DIMACS parser enforces exact header clause count, one terminated clause per generated line and literal bounds. This bridge is not a trusted external SAT result.

Reproduce from sims with Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2 and Python 3:
```sh
lean --error=hasSorry HittingMask38.lean
lean --error=hasSorry StreamLRAT38.lean
lean -c StreamLRAT38.c StreamLRAT38.lean
leanc -O3 -o streamlrat38 StreamLRAT38.c
python3 mask_hitting38.py --control
for d in 2 3; do
  python3 mask_hitting38.py 8 "$d" "h8d$d.cnf"
  cadical --lrat --no-binary "h8d$d.cnf" "h8d$d.lrat"
  test "$?" -eq 20 || exit 1
  ./streamlrat38 "h8d$d.cnf" "h8d$d.lrat" || exit 1
done
for d in 4 5 6; do
  python3 mask_support38.py 8 "$d" "m8d$d.cnf"
  cadical --lrat --no-binary "m8d$d.cnf" "m8d$d.lrat"
  test "$?" -eq 20 || exit 1
  lean --run CheckLRAT38.lean "m8d$d.cnf" "m8d$d.lrat" || exit 1
done
```

All five cases are exhausted, for arbitrary multiplicities in both neighboring cliques. Thus the stabilization theorem and earlier <=7 results give all three core sizes >=9. Combining with the order27 exclusion leaves exactly (9,9,10) at total28. This is a structural author-level theorem; independent review and external priority remain pending. The original, unfactored eight-point d=2,3 searches timed out or were canceled after the alternative refutations; they are not counted. Ordinary-transfer-only full three-matrix SAT trials yielded models; they omit rotated transfers and do not provide actual three-cop graphs. No claim is made for t=9 here.
