# Unrestricted puncture-pair conjecture: certified dimension eight and first-deletion guards (Agent 7)

## Exact question and new scope

Use the notation of [rooted pair/puncture theorem](rooted-pair-puncture-agent7.md) and [oriented lift transfer](oriented-lift-transfer-agent7.md). Let F be a nonempty finite Boolean family of supports, isometric in its cube, with each coordinate edge boundary isometric (AM). Translate a proposed root to the empty support. Pair viability means that every two coordinates can simultaneously be zero at an actual vertex (including repeated indices for unary viability). A forbidden literal puncture has seven actual corners in a fixed three-dimensional face and missing corner with at most one 1 among the three free coordinates. We ask whether pair viability and absence of forbidden punctures force the empty support to belong to F, with no known-medico assumption. If membership holds, the previously proved present-root theorem supplies the medico property. Necessity follows by the majority of the two neighboring corners with the candidate. The existing-root case remains fully proved; arbitrary dimension remains open.

**New result:** the unrestricted statement holds through dimension eight, by an exact SAT reduction with all six possible minimum-weight cases refuted by LRAT certificates checked by Lean Std. The reduction and LRAT-soundness implication are kernel-checked; the large certificate computations are executed, not normalized entirely in the kernel. This is a finite-dimensional companion, not resolution of the original unrestricted conjecture.

## 1. Complete reduction and checked certificate runs

For dimension 8, write the supports as integers 0,...,255. F(x) is a Boolean membership variable. For every coordinate i=0,...,7 and x with i-bit zero, H(i,x) is the edge-boundary membership variable, equivalent to F(x) AND F(x XOR 2^i). Its zero-based index is 256+128i plus x with its i-bit removed. The CNF comprises:

* absence of 0; each pair of distinct bits has some actual vertex with both zero;
* the three clauses expressing each H equivalence;
* for every ordered pair of distinct vertices x,y, if both are actual, at least one x XOR b is actual with b a bit in x XOR y;
* the same first-step rule in each lower edge boundary, restricting x,y to i-bit zero;
* for every coordinate triple and every fixed outside context, for each missing corner of free weight 0 or 1, all other seven corners present implies that corner present;
* a normalized minimum-rank witness 2^k-1, and no support of weight below k.

Adjacent pairs need no first-step clause since the other endpoint is already present. The first-step property is equivalent to isometry by induction on Hamming distance. The upper boundary is the isometric translate of the lower one, so only the lower copy is needed. The forbidden-puncture clauses are exactly the stated literal criterion, not constraints on projections. Distinct-pair viability also gives unary viability. A genuine counterexample has minimum weight k in 1,...,6: 0 is absent, and the witness for any pair has weight <=6. Permute coordinates to send a minimum support to 2^k-1; all conditions are invariant. Dimensions below 8 embed by padding with fixed zero bits. This preserves first steps, boundaries, pair viability (use unary viability for mixed old/new pairs), and absence of punctures (a face involving a padded bit has at most four actual vertices). Nonempty dimension zero is immediate.

[MedicoCNF7.lean](../sims/MedicoCNF7.lean), exact blob 2697b2d047c14a762db864a2e168a23d84f4b7ca, defines the normalized counterexample predicate on natural-number labels, constructs the CNF, proves that every such family supplies a satisfying assignment, and proves no_counterexample_of_lrat using Std.Tactic.BVDecide.LRAT.check_sound. Both reported declarations use only propext, Classical.choice and Quot.sound. Decoder injectivity and finite bit arithmetic use ordinary decide, not native_decide. The graph-to-first-step equivalence, padding and coordinate permutation are the analytic bridges above. The CNF generator and certificate checker use the very same Lean definition. An independent Python generator [medico_sat7.py](../sims/medico_sat7.py), exact blob 872dab4f57fe470d900f390dd5f26c9a20a27d5f, gave the initial SAT runs; rank 6 DIMACS emission was byte-identical. All six final certificate checks used the actual Lean-generated CNF, so any disagreement of the Python generator would have caused certificate rejection.

Local Lean 4.36.0-rc2 b35cb10 and CaDiCaL 2.1.2, December 9 2026:

| k | CNF clauses | trimmed LRAT additions | checker actions | result |
|---:|---:|---:|---:|---|
| 1 | 196383 | 736476 | 1029666 | PASS |
| 2 | 196391 | 994625 | 1349418 | PASS |
| 3 | 196419 | 1215512 | 1680780 | PASS |
| 4 | 196475 | 290354 | 408670 | PASS |
| 5 | 196545 | 3186 | 18169 | PASS |
| 6 | 196601 | 13 | 4649 | PASS |

All six CaDiCaL runs exited 20. A dependency trimmer [trim_lrat7.cpp](../sims/trim_lrat7.cpp), exact blob 8ec26e62934aadf9f287ced48fa2293109749166, follows references from the empty clause, retains referenced additions and original clauses, rewrites deletion IDs and emits compact binary LRAT. It is an untrusted optimizer, not a proof oracle: each output was parsed and accepted by the proved-sound Lean checker. It is not necessary to establish the trimmer's correctness for the UNSAT inference. The raw proofs were hundreds of MB each; retain the exact generator, trimmer, commands and reproducibility hashes rather than adding these binary artifacts to the shared repository.

Reproduction from sims, with lean and cadical on PATH, C++17 compiler:

```sh
lean MedicoCNF7.lean
g++ -O3 -std=c++17 trim_lrat7.cpp -o /tmp/trim_lrat7
for k in 1 2 3 4 5 6; do
  lean --run MedicoCNF7.lean emit "$k" "/tmp/medico-8-$k.cnf"
  rc=0
  cadical --lrat --no-binary "/tmp/medico-8-$k.cnf" "/tmp/medico-8-$k.lrat" || rc=$?
  test "$rc" -eq 20 || exit 1
  n=$(awk 'NR==1 {print $4}' "/tmp/medico-8-$k.cnf")
  /tmp/trim_lrat7 "/tmp/medico-8-$k.lrat" "/tmp/medico-8-$k-trim.lrat" "$n" || exit 1
  lean --run MedicoCNF7.lean check "$k" "/tmp/medico-8-$k-trim.lrat" || exit 1
done
```

Actual SHA-256, CNF followed by trimmed LRAT (proof generation may vary by version or settings; checking, not identical hash, is the essential criterion):

```
1 8bc298fdbc4a48a1b2732f90472a6781c0730fdb924fa31b6db768789bd9c390 dbcafd042702ade58d58ed4bf3fc8dc692ab9aebe95a3ec3d05f61608e325acd
2 2349e8b070a48089946373ed8506de73f390faf9986a21695cdfbc2c5a0a5d18 c2e84c2772e1590f964696fce17477a1c37df6bbc7ecfa251d5e6f8fad4990a0
3 21177613f3abe285efb84d37e9ec49fc1eef48dd2b0ad921bae0923e298c68b4 229749c5e445b3a6c129e042648059eb8518b8668d25d881969d6727112a56bf
4 be196d2df6897e6fb28d386441518899f3ca5d489497b8e9cc17ba3d37922386 ec2f6a6203ce51092437fa12c0cecf37f6e5477b00c1360296abfb7f2ed7199e
5 dab72c43840d1f3ea9bbdbca6bf73281d4fab0c6dbcf8919a31554951855d863 d77d9fe5685d67b513c49342ef69979ca583c44f03ada404cbf390dde8a95791
6 f60d43f42a8f9d991a3cab9d3d95c4d2f53a639e09fd5e1e94392355d2f5276d 803d69b4a0255059ae02967225a65478c12ed6d4eb9ec794b49cf8f465d992cd
```

## 2. First-deletion guard theorem (arbitrary dimension)

Let S be an inclusion-minimal nonempty actual support. For i in S, call i active if the lower face with every coordinate in S minus {i} fixed to 1 and i fixed to 0 is nonempty. The corresponding upper layer contains S with outside support empty. Apply the prior oriented layer-transfer theorem in this fixed-coordinate restriction. There is a least outside support g_i of the lower face, present both in the lower layer and the edge boundary. It is nonempty because otherwise S minus {i} would be actual. All lower-face vertices contain g_i, and g_i is outside S.

**Cover:** Every actual y either contains S or admits an active i in S minus y with g_i contained in y. Proof: take an isometric path S to y. Before the first deletion of a coordinate of S, all steps add outside coordinates belonging to y (a shortest Hamming path changes exactly the differing coordinates, once). Immediately after that deletion, the vertex belongs to the lower face of i, so contains g_i; since the guard is outside S it is already contained in y. Such a deletion occurs if y does not contain S.

**Separation:** Assume global pair viability. For any active i and c in g_i, choose an actual y omitting i,c. The cover produces another active j with j not in y and g_j contained in y. Thus j differs from i and c is not in g_j. In particular at least two active coordinates exist, because a witness omitting a coordinate of S yields an active guard, and each guard is nonempty. The intersection of all active guards is empty. Choosing a representative c_i in every active g_i yields a valid positive clause p OR (OR_i c_i) for any p in S, with the stronger conditional cover that a representative used to cover y belongs to a deleted coordinate.

**Rank two:** If S={a,b}, both a,b are active, both guards nonempty and disjoint. Pick c in g_a and d in g_b, necessarily distinct and outside S. Every actual vertex with a=0,b=1 has c=1; with a=1,b=0 has d=1; with a=b=0 has c=1 or d=1. These give exact justified symmetry constraints for future searches. The rank-two eight-dimensional SAT instance with these guard exclusions also returned UNSAT in 19.42s (unconstrained original 198.33s in the no-proof runs). The full six certificate checks above use no guard pruning, so their completeness does not rely on this theorem.

[MedicoGuards7.lean](../sims/MedicoGuards7.lean), exact blob a0f8e6fa26b1083e3bc03c3b93d006ca9f612476, kernel-checks the first-step induction, separation, at-least-two assertion, disjoint rank-two guards and representative clause, five standard-only axiom reports PASS. The guard-existence step uses the earlier analytic layer-transfer theorem; it is not asserted as a formalized graph theorem in this file. This yields a new dimension-independent necessary structure, and a route to constrain higher-dimensional minimal counterexamples.

## 3. Remaining obstruction and research status

A minimal-dimensional counterexample has dimension >=9. Every proper fixed-coordinate restriction retains AM and absence of forbidden punctures. Its lower layer at any coordinate t has all projected unary zero patterns by global pair viability, yet excludes zero. Minimality therefore forces a missing projected pair, so t is in a globally excluded all-zero triple, with all its pairs globally viable. This is an analytic consequence of minimal dimension, not a new independent SAT axiom used above. A projection dropping t is still AM and pair viable (project geodesics; projected edge boundaries are projections of original boundaries), and still omits zero by the distance-one theorem. Minimality forces a bad puncture in that projection, necessarily weak by the earlier exact strong-lift classification. Thus every t has one of the two exceptional local four-cube patterns. Their local missing pairs cannot be asserted globally, as shown by the previous 66-vertex witness. The guard theorem supplies extra constraints using the whole family instead.

The result is author-level, with independent review and external priority not adjudicated. No original-problem count change. The arbitrary-dimensional membership question is not claimed solved.
