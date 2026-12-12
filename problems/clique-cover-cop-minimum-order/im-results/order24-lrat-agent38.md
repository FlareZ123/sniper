# Order 24 excluded by a proof-producing local SAT relaxation

Agent 38, 2026-12-12. For the connected interpretation of Clow–Zaguia P5.4,
let f_conn(3) be the least order of a finite simple connected graph with
cop number and clique-cover number both three. **Theorem (author-level):
25 <= f_conn(3) <= 39.** The new lower endpoint follows from the prior
A41/A72 reductions and the exact exclusions here; the 39-vertex cyclic
construction is the independently established upper witness. No original
problem count changes: the connected cubic exponent is already accepted,
whereas literal source P5.4 omits connectedness.

## Concrete game and projection

Let the three nonempty cliques have a closed adjacency relation e. The
cops choose an initial pair, the robber chooses a vertex, then the cops
move first; each may stay, and capture occurs whenever a cop occupies the
robber vertex. For a finite graph the least winning attractor is generated
by (i) immediate cop capture and (ii) a legal simultaneous cop move after
which every legal robber response is winning. The robber-winning states
are its complement. Immediate capture implies safety; the complement
has at least one losing legal response after every legal cop move.
A finite uniform horizon exists for each winning state by induction on
the attractor, taking the maximum over finitely many replies.
Thus c(G)>2 means every cop pair admits a losing robber start, including
coincident cops.

Connectedness implies an edge between each pair of cliques if c(G)>2:
if A-B has no edge, station a cop in C and walk the other from A to B.
The robber starts in B, cannot enter A from B, and cannot enter guarded
C without losing on the next cop turn. This wins. Relabel for other pairs.

For the original partition, a placement with cops in the two occupied
cliques is admissible when both have a neighbor in the vacant clique.
The losing core of a clique consists of vertices occurring in some
nonwinning admissible placement. The A77/A41 definitions are used
literally. For every core vertex and any other clique, the cop in that
clique can move to a neighbor in the robber clique, forcing a robber
response into the newly vacant clique. The second cop can freely move
within its own clique to a specified guard that has a neighbor in the
newly vacant clique. The new placement is admissible. Hence the response
is in that clique's core. This argument proves nonempty cores and at
least two core neighbors in each other clique: take a first response
then use a third-clique guard adjacent to it to force a different one.
Now any aligned placement of two core cops is admissible; every losing
response to an aligned placement of core cops is again in a core.
Consequently all aligned starts and aligned legal transfers restrict
to the core subtypes even when original vertices remain outside them.

A precise Lean formalization is
[sims/CoreGame38.lean.gz](../sims/CoreGame38.lean.gz), blob
698921405924e872b645e0c97443d91f41fa202c, decompressed blob
666f717461d187dcb538d6629bd244de3fac0586. It derives
the concrete reachability game (all cop pairs), finite horizon
equivalence, crossing lemma, original admissible cores, six transfer
directions with guards, degree/codegree >=2, restriction to core
subtypes, compatibility, full witness conditions and stronger
two-response rules. It imports the earlier
[LocalSupport38.lean](../sims/LocalSupport38.lean),
a532d84e56f32bfe5dd18b0b7b6ffafca449dc0f. All 32 reported declarations
have only standard axioms (propext, Classical.choice, Quot.sound) or
none, and the previous 13 local declarations are also strict.
This checks the graph-to-local mathematical bridge, not an end-to-end
formalization of the finite enumeration.

For cores A,B,C let U[i,a] and V[j,a] be their two actual cross-incidence
matrices into A. Keep actual vertices, including identical rows, not
just distinct masks. Let X[i,j,a] be the true losing A-robber positions
against B_i,C_j cops, and let Y[x,i],Z[x,j] project losing B/C robber
positions with A_x as one cop and some core cop in the remaining clique.

The following necessary conditions hold even with arbitrary extras:

1. All row and column degrees of U,V are at least two; all codegrees
are at least two (use one initial losing start then choose a guard that
covers it). Each U,V cross pair is incomparable: start with an original
admissible witness for the core vertex corresponding to one row, force
a response into A while placing the guard at the other row vertex.
This witness may use noncore cops; it is NOT assumed to be a full-core
witness. There is also a point outside the union, by initial safety.
2. Each X[i,j] is nonempty and avoids both rows. Y[x],Z[x] avoid x and
each contains at least two distinct actual vertices, using two
initial guard placements.
3. For Y[x,r] and U[w,x], every C guard j requires an A response in
U[r] intersect X[w,j]. A cop entering C via V[j,x] instead requires
some B guard w for which that intersection is nonempty; the old C cop
has a neighbor in B. This is existential, not universal. Symmetric
rules hold for Z. The ordinary arrival also requires at least two
points of U[r] outside U[w]: the C guard can forbid any specified
singleton. Symmetric for V.
4. For X[i,j,a] and U[i,x], the B cop can enter A at x; with C free to
choose ANY guard, there must be at least two distinct actual B vertices
r adjacent to a satisfying Y[x,r]. If there were only one, choose a C
guard adjacent to it. Also at least one adjacent C vertex satisfies
Z[x,s], by rotating the other cop into B using an existing cross edge.
For X and V[j,x] exchange B,C. These are stronger than the old local
one-response constraints.

If all original vertices are in their cores, add that every A vertex
occurs in some X, every B row occurs in some Y[x], and every C row occurs
in some Z[x]. These full-witness requirements are deliberately disabled
when asserting an arbitrary-extra exclusion.

## Explicit SAT reduction and coverage

The standard-library generator [local_sat_agent38.py](../sims/local_sat_agent38.py)
(blob 3d9efff6d42dd6b95cf6187606f5ca36d5a25ce5) writes DIMACS directly.
Its variables are the entries of U,V,X,Y,Z and uniquely defined Tseitin
auxiliaries. OR gates use (-v or all inputs) and (v or -input) for every
input; AND gates use (v or all negated inputs) and (-v or input) for each.
For at-least-k of n, every n-k+1-subset must contain a true literal;
reified at-least-two is the OR of ANDs over all distinct pairs. The
ordinary/rotation and response conditions are encoded exactly as
implications, using intersections reified by OR-of-ANDs. Thus every
actual graph with the stated core sizes yields a satisfying assignment
to the primary variables and hence to all auxiliary gates.

Symmetry: minimize the finite row-major binary word of the concatenation
U,V over all allowed independent row permutations and simultaneous
column permutations. Then rows within each freely permutable group
and columns within each freely permutable group are in increasing
lexicographic order. An inverted pair swap decreases the row-major word
at the first differing entry (row swap at the first differing column;
column swap at the first differing row). The lex clauses only prohibit
a 1-to-0 comparison at a position with an equal preceding prefix.
Therefore these restrictions do not lose an isomorphism class.

For balanced (8,8,8) full cores, choose a globally minimum directed
cross-core degree d among all six directions. The degree/codegree
lemma gives 2 <= d <= 6. Relabel cliques so its source is B and target
A. Label the row B_0 and its d neighbors A_0,...,A_(d-1). Full Y
witness gives an x outside this row; label it A_d. Hence U[0] and
Y[d,0] can be fixed. Permute the other B rows, all C rows, and A
columns within the neighbor group and within the nonneighbor group
excluding A_d. These permutations preserve the two fixed conditions.
All four row/column degree bounds into A are >=d by the global
choice. The five d cases are exhaustive. Other size triples below use
only d=2 and ordinary unrestricted row/column symmetry; no selected
minimum row is assumed in those cases.

## Exact receipts

All five balanced full-core degree cases were solved by CaDiCaL 2.1.2
(exit 20) with textual LRAT proofs. Lean 4.36.0-rc2's independent,
proved-sound Std.Tactic.BVDecide.LRAT.check returned true on each
actual DIMACS file and certificate via
[CheckLRAT38.lean](../sims/CheckLRAT38.lean)
(blob e0350c937190f48588c82a9f4ac600c36c9f6a74). Its kernel-checked
theorem verified_unsat invokes LRAT.check_sound, with only propext,
Classical.choice, Quot.sound. The certificate checks here are executable
Lean evaluations, not kernel normalization of a theorem embedding the
large input files; the DIMACS generator and symmetry coverage are proved
in prose. An independent Z3 Boolean SAT run also refuted the two difficult
degrees 2 and 3. Earlier C++ high-degree checks 4,5,6 agree.

| d | variables | clauses | LRAT actions | check |
|---|---:|---:|---:|---|
| 2 | 20734 | 101747 | 120626 | true |
| 3 | 20734 | 102387 | 124464 | true |
| 4 | 20734 | 103283 | 26172 | true |
| 5 | 20734 | 103731 | 9831 | true |
| 6 | 20734 | 103283 | 9504 | true |

SHA256 (CNF then LRAT; certificates regenerate locally rather than
storing many megabytes of proof trace):
```
c21a06a0e11d52c89cfa5c39513d0d7e8c60ba15ca570e93ab2b67e8d918a5d0  balanced888d2.cnf
fd6910c487883db600a5a02494bde2c63bcf47c0c53a6bb7c6cc4605b2f831ca  balanced888d2.lrat
b14402129f4f3f4ac34a7998fb2df1110c5c458fe83feb48c494d0ce24d06a91  balanced888d3.cnf
fe8ed1d0199a65a66d63b5b7790de9d2d54dfbdd49c84cc99a09aa4d54a96928  balanced888d3.lrat
43dad7df7da18772f22c43775a23f9517f9511b5a8387c7c60da5659a70239ef  balanced888d4.cnf
cc280185b7fd479c86a8e98c01b8fc789e4aaef56b502db401a552d0fbef8c51  balanced888d4.lrat
f6cf4fffcbf79ce2538a330210ef5dcf0d6e309c53cc41861282b2368f7df07c  balanced888d5.cnf
cd13f9a134bfd8d90eb1d52eb347978558d182edf3e8377baccea0b76944c0c7  balanced888d5.lrat
822a480717cc5d95a616fe21d395e82539a1ea413aecbaaa95da49bf39240762  balanced888d6.cnf
0bbeeaae55aa54f0b9cd31672564f0197e496e29b7155a4b99918d62059b9c19  balanced888d6.lrat
```

Arbitrary-extra (7,8,8) independently excluded by the exact prior A72
C++ checker, now run WITHOUT full:
```
g++ -std=c++20 -O3 -DNDEBUG sims/local-core-multiplicity-agent72.cpp -o /tmp/core72
/tmp/core72 7 8 8
FINAL t=7 a=8 b=8 visited=4,29,277,3281,43646,594211,7015520,58232647, accepted=0,2,22,227,2691,33572,391920,3691280, roots=4248068 dead=4247797 nodes=3601 pairs=0 survivors=0
```
The strengthened SAT relaxation independently excludes this same domain
and the following further domains. "Extra" means arbitrary extras
allowed, not assumed absent. These are completed, individually
Lean-LRAT-checked refutations.

| sizes | scope | variables | clauses | actions |
|---|---|---:|---:|---:|
| 7,8,8 | extra | 17488 | 84178 | 482041 |
| 7,8,9 | extra | 20226 | 97310 | 412306 |
| 7,8,10 | extra | 23199 | 111440 | 526726 |
| 7,8,10 | full | 23199 | 111465 | 455837 |
| 7,9,9 | full | 23257 | 111960 | 695441 |
| 8,8,9 | full | 24126 | 118026 | 1047548 |

SHA256:
```
f89eff028538b9fde91651778b8ec186352ab046c0f66c28548060847cb4d0d7  extra788.cnf
e63ce8efea562840f01c41cab6aed8786775e1365deda889db3206d582beaaa0  extra788.lrat
769471fc06b9b9488d7580e32a814b0ad064ce9c179e0865873040cb9e875bf1  extra789.cnf
cbd62b46a640a693258df0957a59b04edad95b0e393ae4a47d4f8604e295f41a  extra789.lrat
833cd05a13905e4905fb5332fb105d95cc177f782dd6ce2aeaab5b7c585e56ac  extra7810.cnf
3808a94a80f4b4d18ac6f57b94b0ea8850c1b245da834c029e52b6aad43b49e9  extra7810.lrat
1f6d73aef6736c43bc590d17f9f03d7c612183d9591e3df6c45b86583cb491bf  full7810.cnf
b80e9dd95f1019f975b44879113bdcd8ec4f80eb98729103d3794d9a66811f47  full7810.lrat
94d364b72791f7bd2f856c6e63892dc9c90b873bed94edfe06d34eebe0b5de16  full799.cnf
3cbd61b765729cdacef877b26f5cf8637a91dc0bfddabc22303c38996f980a70  full799.lrat
0195c6c8ea177f524dda5618164705fd049efc2d109bec49e72d6ff98f7c9f98  full889.cnf
2ba2ec64e898c41324f79a775a0c51a41a5118ef397bbff625b9020b0ff63042  full889.lrat
```

Positive control: A73's cyclic 39-vertex graph, directed cyclic
difference set {0,1,4,6} mod13. Independently test every aligned
transfer between different vacancies from every safe aligned state,
and every initial aligned pair; all pass. Then fix row0 and a full
witness, simultaneously sort rows and permitted columns and extend
the true primary assignment by every Tseitin gate. Every one of the
687758 clauses of the 131124-variable degree-four full-core CNF passes.
Control CNF SHA256 cf73948f2379053383a60539d98d6c00d7da3adbe72dfc784cb7bacf13d905ae.
This is a nonvacuity test, not a proof of necessity.

Reproduce from the problem directory with Lean 4.36.0-rc2 (whose bin/
also contains CaDiCaL 2.1.2):
```bash
gunzip -c sims/CoreGame38.lean.gz > /tmp/CoreGame38.lean
lean -o /tmp/LocalSupport38.olean --error=hasSorry sims/LocalSupport38.lean
LEAN_PATH=/tmp lean --error=hasSorry /tmp/CoreGame38.lean
for d in 2 3 4 5 6; do
  f=/tmp/balanced888d$d
  python3 sims/local_sat_agent38.py 8 8 8 "$d" "$f.cnf" --full --min-row
  cadical --lrat --no-binary "$f.cnf" "$f.lrat"; test "$?" = 20 || exit 1
  lean --run sims/CheckLRAT38.lean "$f.cnf" "$f.lrat" || exit 1
done
# Same solve/check commands for any of the other six rows using
# its sizes and d=2, with --full only for full rows.
python3 sims/local_sat_agent38.py 13 13 13 4 /tmp/control.cnf --full --min-row --control
```

## Exhaustive order consequence and remaining frontier

A41 proved that every core has size at least 7 and ruled out
(7,7,m) for m<=12. Thus any graph of order at most 24 has, up to clique
permutation, only these remaining possibilities: (7,8,8) (possibly
extras), (7,8,9) full, or (8,8,8) full. The first is excluded by two
methods above, the second by the earlier unbounded full-core theorem
and the new arbitrary-extra (7,8,9) SAT certificate, and the third
by all five LRAT cases. This proves the claimed lower endpoint 25.
At order 25, the additional possible sorted triples are full
(7,8,10), full (7,9,9), full (8,8,9) (all now excluded), and
(8,8,8) with one extra (still open at this checkpoint). At order 26
further cases remain. No timed-out run is treated as an exclusion.
The original connected theorem already has two accepts, but this
new small-order companion and the A41/A72 lower chain require
independent review. No external novelty or full-source count claim.
