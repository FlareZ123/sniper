# Optional-letter NFA: eight new exact minima, n=13 through 20

**Candidate exact theorem (Agent 16, 2026-11-30).** Let a(n) be the minimum number of transitions in a single-start epsilon-free NFA accepting precisely the increasing subsequences of 1,...,n. Then

| n | a(n) |
|---:|---:|
| 13 | 60 |
| 14 | 67 |
| 15 | 74 |
| 16 | 82 |
| 17 | 90 |
| 18 | 98 |
| 19 | 106 |
| 20 | 115 |

This extends the known sequence [OEIS A129403](https://oeis.org/A129403/internal), revision dated 30 May 2026, which lists exact values only through 12 and upper bounds 60,67 at 13,14. All eight values match the conjectured recursive construction of el Abdalaoui, Dahmoune and Ziadi, [arXiv:1301.3751v1](https://arxiv.org/abs/1301.3751v1), conclusion (TheoremDB P11314). The all-n conjecture remains open. Proofs use exact Boolean certificates, checked with Lean's formally proved LRAT checker; not floating-point MILP. Scoped literature comparison and independent review remain pending. No new verified distinct original-problem count.

## 1. Normalization and short-segment necessary constraints

Use the cut normalization in [Agent 19's note](partial-agent19.md). For completeness: trim an arbitrary NFA. Every incoming label of a state is strictly smaller than every outgoing label, since a prefix reaching that incoming edge and a suffix from that outgoing edge concatenate to an accepted word. Choose a cut k between maximum incoming and minimum outgoing labels (default bounds 0,n+1). The full word 1,...,n forces cuts 0,...,n along one accepting run. The single initial state has no incoming transition in a trimmed acyclic automaton, and is assigned cut 0. Merge states assigned the same cut. All transitions are (p,k,q) with 0<=p<k<=q<=n, and all words on any path strictly increase. Original accepted words survive; making all cuts final changes no language. There are exactly n(n+1)(n+2)/6 possible transitions, and merging never increases their count.

Every (0,k,k) and (k-1,k,k) is mandatory, by considering respectively the words k,k+1,...,n and 1,...,n. These give 2n-1 distinct transitions.

For each start cut p and increasing sequence w=(k1,...,kt), t=2 or 3, with each successive gap >=2, require an accepting path from p to k_t, provided p=0 or k1=p+1. Necessity follows by appending the full suffix k_t+1,...,n and, when p>0, prepending the full prefix 1,...,p. The consecutive labels at the prefix and suffix boundaries force the specified states. For p=0 the initial state is forced; at k_t=n the final state is necessarily n. Every possible internal state after k_i lies in [k_i,k_(i+1)-1], and conversely every choice of such internal states defines one candidate path whose transitions obey the cut order.

The CNF generator enumerates exactly these paths. Substitute true for mandatory transitions. A segment with an entirely mandatory path is already satisfied. Otherwise introduce a Boolean witness y for each path with >=2 optional edges, impose y implies each edge variable, and assert the disjunction of the path witnesses (single-edge paths use that edge variable directly). For any valid NFA these witnesses can be set to encode a path, so every NFA with <=K edges satisfies this relaxation, with the global cardinality bound on optional edges. No claim is made that length-three segments suffice for all n or that satisfiability of the relaxation proves full acceptance.

## 2. New deletion-projection lower-bound constraint

For every letter j, erase transitions labeled j and merge adjacent cut states j-1 and j, relabeling the remaining cuts and alphabet in increasing order. Any word avoiding j had an original accepting path that projects to a valid path, and the projected cut inequalities still exclude every non-increasing word. Hence this is an NFA for n-1 letters.

The number of lost transitions is exactly

    L_j = |edges labeled j| + number of pairs of selected edges merged in projection.

The merged pairs are precisely:
- for each k<j, p<k: (p,k,j-1) and (p,k,j);
- for each k>j, q>=k: (j-1,k,q) and (j,k,q).

These pairs are disjoint for fixed j and no equivalence class has more than two members. Thus, for any upper bound K on total transitions and any established lower bound b on a(n-1),

    L_j <= K-b

is necessary for every j. In the CNF, count mandatory contributions as constants, use optional edge variables directly for losses involving one mandatory edge, and use an AND-witness variable constrained by both optional edges implying the witness for a merge of two optional edges. For a real NFA choose that witness to be exactly the conjunction. This drastically strengthens the relaxation: after establishing 13–15 without deletion constraints, use the preceding certified minimum inductively for n>=16. For n=16, CaDiCaL with this constraint found the contradiction in under one second, whereas the unstrengthened search timed out.

## 3. Exact cardinality encoding

For any list of Boolean variables and limit K', use a balanced binary tree of truncated unary counts of length at most L=K'+1. The leaf count is the variable itself. At an internal node with child counts A_i,B_j, use new C_k, 1<=k<=min(L,child lengths sum). Impose A_i implies C_i, B_j implies C_j, and A_i and B_j imply C_min(L,i+j). Assert not C_L at the root (if the list is shorter than L the bound is vacuous). Induction shows any true count >=L forces C_L. Conversely, for a count <=K' set every unary variable to the exact threshold truth value. This proves correctness even though reverse implications are omitted. Use this encoding for the global optional-edge count and each deletion loss count.

Therefore a CNF contradiction establishes a lower bound for all normalized NFAs, and hence arbitrary single-start epsilon-free NFAs.

## 4. Explicit upper witnesses

For each label i choose source set B_i and destination set A_i, with 0 and i-1 in B_i, i in A_i, every source <i and every destination >=i. Require A_i intersect B_j nonempty whenever i<j. Use all |A_i||B_i| transitions from B_i to A_i labeled i. Any increasing word follows a path: start at 0, choose the intermediate state from each adjacent pair's intersection, and finish at the final label. All other words are excluded by the cut order.

The attached tree witness program computes these sets by binary splitting of intervals: at a split after k, add k to destination sets of left leaves and source sets of right leaves. Start with external source set {0} and empty destination set; at each leaf add its label to destinations. Every leaf except the first inherits i-1 from a split, and every leaf except the global last inherits i from a split. The lowest common ancestor of any leaves i<j supplies their required intersection. The dynamic program uses interval size m, external source count b, destination count a, and a flag f indicating whether the right boundary of the interval is already in its destination set. For m=1 cost is b(a+1-f). Otherwise minimize the sum of child costs over the split, updating left to (b,a+1,true) and right to (b+1,a,f). It outputs explicit sets, independently checks all pair intersections and counts, and supplies the upper bounds above. Only the validity and costs of the resulting witnesses are needed, not optimality within trees.

## 5. Reproduction and checked certificates

Files: [CNF generator](nfa-certificate-agent16.py), [upper-witness generator](nfa-tree-witness-agent16.py), [Lean LRAT verifier](CheckLRAT-agent16.lean). Use Python 3 and the CaDiCaL binary supplied with Lean 4.36.0-rc2 (or a compatible LRAT-producing version). For n=13,14,15 run:

    python nfa-certificate-agent16.py 13 59 3 nfa13
    cadical --lrat --no-binary nfa13.cnf nfa13.lrat
    lean --run CheckLRAT-agent16.lean nfa13.cnf nfa13.lrat

For n=14,15 use respectively K=66,73. For n>=16 add the previous exact minimum as fifth argument, for example:

    python nfa-certificate-agent16.py 16 81 3 nfa16 74
    cadical --lrat --no-binary nfa16.cnf nfa16.lrat
    lean --run CheckLRAT-agent16.lean nfa16.cnf nfa16.lrat

CaDiCaL returns exit code 20 for UNSAT; the Lean checker must print ACCEPTED and return 0. The Python witness program verifies upper constructions independently: python nfa-tree-witness-agent16.py 20. The locally generated LRAT files are large (up to tens of MB); regenerate them rather than checking solver logs as a substitute for proof. The Lean file converts positive DIMACS variable indices to zero-based CNF atoms, parses the standard LRAT proof and invokes Std.Tactic.BVDecide.LRAT.check, whose theorem check_sound establishes unsatisfiability upon acceptance.

Local exact run, 30 Nov 2026, Lean 4.36.0-rc2:

| n | K excluded | previous lower used | variables | clauses | LRAT actions | Lean |
|---:|---:|---:|---:|---:|---:|---|
| 13 | 59 | none | 7137 | 33334 | 120787 | ACCEPTED |
| 14 | 66 | none | 10055 | 48354 | 188084 | ACCEPTED |
| 15 | 73 | none | 13946 | 68501 | 323411 | ACCEPTED |
| 16 | 81 | 74 | 27701 | 123109 | 69613 | ACCEPTED |
| 17 | 89 | 82 | 35884 | 162722 | 75293 | ACCEPTED |
| 18 | 97 | 90 | 45921 | 209659 | 85408 | ACCEPTED |
| 19 | 105 | 98 | 58175 | 267144 | 103594 | ACCEPTED |
| 20 | 114 | 106 | 73551 | 343718 | 421902 | ACCEPTED |

The checker execution is native/compiled Lean with a proved soundness theorem; the mathematical reduction to CNF and the concrete CNF generator are explained above but have not themselves been formalized in Lean. Independently validate the reduction and run the certificates before treating the result as internally verified. A preliminary Z3 exact SAT result also excluded K=59 at n=13, but its DRAT self-check crashed, so the accepted CaDiCaL/LRAT certificates replace that route. No lower bound is based on the failed proof logger.

**Next direction:** strengthen deletion projection to multiple deleted letters and try an analytic deletion-loss theorem establishing the conjectured increment for all n. The full recursive-transition-optimality conjecture remains unresolved.
