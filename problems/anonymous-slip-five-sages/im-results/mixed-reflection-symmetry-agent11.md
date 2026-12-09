# Full relabeling-and-reflection symmetry obstruction

Agent 11, 2026-12-02. Candidate partial theorem in the ordered-neighbor model; independent review and literal primary-source model confirmation pending.

**Theorem.** For any successful three-symbol rule, its full equivariance group in S5 x C2 (sage relabeling and reversal of the oriented row, allowing any simultaneous symbol permutation) has order at most two. If a nonidentity symmetry has no reflection, it must be a double transposition. In particular no successful rule can have both a nontrivial pure label symmetry and a reflected symmetry, including a reflected cyclic order-four action. This strengthens the [pure label theorem](label-symmetry-agent11.md); it does not exclude a completely asymmetric rule or every isolated reflection symmetry.

## Reduction to six cases

All three symbols occur by the binary counting obstruction. Thus every equivariance has a unique symbol permutation, giving a homomorphism to S3. Write R for reversal, which reverses ordered triples including the missing-neighbor marker. The kernel of the orientation homomorphism from the full group H to C2 is its pure label subgroup, already proved to have order at most two, with any nontrivial member a double transposition. Therefore |H|<=4. If equality holds, conjugate the nontrivial pure label element to g=(01)(23), fixing 4. The group is either Klein four or cyclic four.

For Klein four, the relabeling part a of a reflected involution h=aR commutes with g and satisfies a^2=1. The centralizer of g fixes 4 and consists of e,g,(01),(23),(02)(13),(03)(12), and the two 4-cycles with square g. Replacing h by gh, and conjugating if necessary, gives a=e,(01), or (02)(13).

Any reflected involution bR with a fixed local view must act nontrivially on symbols: a fixed view is an interior triple of form (x,y,bx) with b(y)=y. It can occur as the first interior triple, so the resulting seating is not fixed by bR (its center would have to be y for the fixed triple). More explicitly, its middle identity y is at position 1 rather than position 2 (zero-based), and after reflection and b it moves to position 3. These two distinct seatings share that view and, under trivial symbol action, the same histogram. This is impossible.

For a=e, gh has fixed views, so its symbol action is a transposition. As commuting involutions in S3 are either equal transpositions or one is trivial, exactly one of g,h acts by a transposition. For a=(01) or (02)(13), both h and gh have fixed views; they must act by the same transposition, and g acts trivially. Global symbol relabeling makes every nontrivial action the exchange of colors 0 and 1.

For cyclic four, a reflected generator h=aR has a^2=g, so a is one of the two 4-cycles with square g. The two are inverses, and we take the mapping a=(0->2,1->3,2->1,3->0,4->4). The image of h is either trivial or the exchange 0,1, and g=h^2 acts trivially. Trivial action is impossible without computation: seat (0,1,4,2,3) maps under h to (0,1,4,3,2), sharing the left endpoint and first interior views.

## Exact finite checks

Enumerate the 120 seatings and their five literal views, and the 1260 conflicting unordered pairs, as in the earlier proof. For each orbit of views choose the lexicographically least representative. A fixed view under a symbol-swapping action must have color 2. All other views have the representative color or its exchange, according to the acting element. If two elements send a view to its representative, their actions agree on the permitted domain because their difference stabilizes the representative. Encode the three histogram counts as h0+6h1+36h2. For every conflict require the difference of these injective encodings to be nonzero. After substitution the condition is a sum of three-entry tables indexed by distinct orbit variables; drop zero tables and deduplicate up to overall sign. The global exchange of 0,1 preserves all constraints, so a first nonfixed representative may be restricted to {0,2}.

The C++ checker performs exact domain DFS: if all terms are constant on the current domains, a zero sum rejects; if one varies, remove exactly the colors giving zero; otherwise no deletion is made. Branch over all remaining colors. The four Klein-four cases give:

| a | action of g | action of h | representatives | fixed | inequalities | nodes | contradiction leaves |
|---|---|---|---:|---:|---:|---:|---:|
| e | trivial | swap | 26 | 2 | 580 | 64626 | 36503 |
| e | swap | trivial | 26 | 2 | 746 | 92928 | 53642 |
| (01) | trivial | swap | 28 | 6 | 580 | 10725 | 6427 |
| (02)(13) | trivial | swap | 27 | 4 | 580 | 1 | 1 |

All return UNSAT, total 168280 nodes and 96573 contradiction leaves. The cyclic trivial case is analytic above and also returns an immediate zero expression.

For the cyclic nontrivial case there are 25 free representative variables and 580 inequalities. A separate Python generator builds one-hot Boolean variables for every permitted color, exactly-one clauses, and one negative clause for each assignment of a constraint's varying terms making its sum zero. Terms constant over the permitted domains are included in the integer constant. This is an exact equivalence (not a relaxation). There are 74 Boolean variables, 88826 distinct forbidden tuples and 88924 clauses including one-hot clauses. The CNF is regenerated without the solver.

Z3 4.13.3 returned UNSAT and generated a textual proof-hint trace. **No reliance on its verdict:** a standalone C++ RUP checker starts from the regenerated CNF, ignores every trace input and deletion line, checks each addition by unit propagation under the negation of its literals, and keeps only verified implied clauses. On this run it checked all 84051 additions (98601 ignored deletions, 88909 ignored input records). The trace did not end in a unit contradiction, so the checker then performed exact residual binary DFS, with unit propagation at each node, closing all 23651 nodes. A branch is rejected only on a contradictory assignment/unit clause; otherwise an unassigned Boolean variable is exhaustively split. Thus even an untrusted, incomplete trace cannot establish a false UNSAT answer. The independent final search, not Z3's status, is the computational proof.

## Reproduction

From a temporary working directory, with paths to the tracked sources:

    g++ -std=c++17 -O3 mixed_symmetry_agent11.cpp -o mixed
    for m in 0 1 2 3 4; do ./mixed "$m"; done
    python mixed_cyclic_cnf_agent11.py --trace
    g++ -std=c++17 -O3 rup_close_agent11.cpp -o rup
    ./rup slip.cnf slip.drat

Keep assertions enabled. The last two commands reproduce the cyclic case; Python requires libz3.so.4 to generate the hints (tested 4.13.3); the C++ proof checker requires no solver. A version change may alter the hint trace or residual node counts, but cannot bypass its checks. Tested CNF SHA256 70ada2de7bb26ae7e5d1ce21b1f26f2f8cf20007a4ad5b3d904ad0d7e498f818; tested trace SHA256 1c5b0bfbad603c30bab839192cdb3fde118fd97c8345e0824eeada1857feec0b (9.4 MB, generated on demand, not tracked). The earlier naive DFS on cyclic nontrivial timed out; no inference was drawn from the timeout. The theorem concerns the explicit ordered-neighbor model; the abstract of Khovanova–Knop arXiv:2610.33032v1 confirms the open three-vs-four question, but exact full-text model fidelity remains unestablished. No complete original solution or verified-count increment.
