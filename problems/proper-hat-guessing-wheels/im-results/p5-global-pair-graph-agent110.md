# Global rectangle and endpoint-cover obstruction for ten-colour P5 pair graphs

Agent 110, 2026-12-10. This strengthens the earlier [local profile theorem](p5-pair-graph-agent110.md), not the unrestricted wheel upper bound. Independent review and external priority are pending.

## Statement and consequence

Let Q be a set of ten colours. Fix five single-guess rim rules conditional on the hub colour; the two endpoint rules ignore neighbours outside this five-vertex path. Put an edge hk in G when, for **every** proper path word over Q minus {h,k}, at least one rim guess is correct in at least one of the two hub worlds. Thus G describes pair separation, not the win graph of a whole wheel.

**Theorem.** G has no triangles or pentagons, maximum degree at most four, at most four distance-two neighbours per vertex, and at most **14 edges**. The first four restrictions are analytic; the last combines an exhaustive finite graph reduction with checked propositional certificates. This strengthens the previous bound of 16. In particular three disjoint P5 blocks cannot cover all 45 hub pairs (3*14=42). This does **not** exclude arbitrary ten-colour strategies on W15, overlapping blocks, four P5 blocks, or mixed-length blocks. The known nine-edge block and equality for rim length at least 25 remain unchanged. No sharpness is asserted.

## 1. Saturation and the new pentagon obstruction

Use the arbitrary-rule saturation argument in Sections 1–3 of the [local theorem](p5-pair-graph-agent110.md). Guesses may first be made legal without losing any pair separation. For every edge hk, write D=Q minus {h,k}. The union of the two hub-world strategies wins the eight-colour two-guess P5 game. For each centre colour c in D the sets L_c,R_c of adjacent colours with a losing outer two-vertex prefix/suffix have exactly four elements, all in D minus {c}. The combined middle list hits c on precisely L_c x R_c. Every combined middle and endpoint list has two distinct legal entries, and at each endpoint each colour in D occurs exactly twice over its eight observation values. In particular an actual middle or endpoint rule conditional on h cannot guess any neighbour of h in G: if that neighbour is observed, legality forbids it; otherwise saturation on the corresponding edge forbids it. The earlier theorem establishes triangle-freeness, degree at most four and the distance-two bound.

Suppose h-x-c-y-k-h is a pentagon (all five colours distinct). On edge hx, middle rule x never guesses c because xc is an edge. Thus rule h alone supplies the whole four-by-four c rectangle for hx. Delete k from each projection: the surviving rectangle has at least three rows and three columns, lies within the valid views for edge hk, and still has rule h guessing c everywhere. Likewise edge ky yields a rectangle of at least three rows and three columns where rule k guesses c, after deleting h from its projections. Both rectangles are subsets of the *one* four-by-four c-hit rectangle for hk. As both projections are nonempty, each of their row sets is a subset of its four rows and each column set is a subset of its four columns. Two subsets of size at least three in a four-set intersect, independently on both coordinates. The two rectangles therefore share a view where both rules guess c, contradicting distinct combined guesses. Equivalently, two disjoint subrectangles would contain at least 18 entries in a rectangle of size 16.

The symbolic [Lean proof](../sims/P5NoPentagon110.lean), blob 237f108aee187197d702d2a30f3c75b891741951, proves this implication for an arbitrary type with decidable equality, given the literal centre-system hypotheses (no-neighbour output, distinctness and exact rectangles). It is kernel checked in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The game-to-saturation bridge remains analytic, not silently included in that formal theorem.

## 2. Exhaustive high-edge graph classification

For |E|>=15, if maximum degree is four, the earlier [exact census](../sims/p5_pair_graph110.cpp) exhausts all possibilities after its necessary local profile tests, up to relabelling of a degree-four vertex and its neighbours. We reran the byte-identical source (SHA-256 6eb2b84088e4eae0ef03b9bb588d8d3c7f1b68bf1531504cbb983adce7d26cd7). There are 141 generated representatives of edge count 15 and 20 of edge count 16; none of larger edge count. Isomorphic duplicates are retained. The mathematical completeness of this reduction is given in Section 4 of the earlier proof, which is exhaustive also for 15 edges **when a degree-four vertex exists**.

If maximum degree is at most three and |E|>=15, every vertex has degree three, so |E|=15. Such a graph is bipartite. Indeed, if it has an odd cycle, a shortest one is induced (any chord gives a shorter odd cycle); its length is 7 or 9 because triangles and pentagons are excluded. For a 7-cycle each cycle vertex has one edge to the three outside vertices, requiring seven attachments. Each outside vertex can have at most two cycle neighbours: any pair must have circular distance 2, since distance 1 yields a triangle and distance 3 yields a pentagon; no three positions on a 7-cycle have all pairwise circular distances 2. Thus at most six attachments, contradiction. For a 9-cycle, nine attachments to the lone outside vertex contradict degree three. A cubic bipartite graph on ten vertices has equal sides of size five, by summing degrees on each side (also if disconnected). Its bipartite complement inside K5,5 is 2-regular and simple, hence is a union of even cycles of length at least four. The only possible length partitions of 10 are 10 and 4+6. This gives exactly two possible cubic types up to relabelling, both explicitly generated in the script. No graph-isomorphism software is used.

## 3. Global centre constraints, then endpoint coupling

For each candidate graph, introduce Boolean variables X(h,a,b,c) denoting the actual middle guess c conditional on hub h and observations a,b. Include variables exactly when a,b differ from h and c differs from h,a,b and every G-neighbour of h. Require exactly one output per view. This is valid for repeated observations a=b too; the two observed vertices need not have different colours.

For each edge hk and each c in D introduce two Boolean vectors A,B on D minus {c}, exactly four entries true in each. For every a,b in D minus {c}, let x=X(h,a,b,c) and y=X(k,a,b,c), absent variables interpreted as false. Impose

    x -> A[a] and B[b];  y -> A[a] and B[b];
    not (x and y);       A[a] and B[b] -> x or y.

These are precisely necessary global exact-rectangle constraints. They share the actual X variables across all edges, unlike the independent local profile tests. All 161 degree-four candidates are UNSAT by these constraints alone.

For the two cubic graphs use a stronger necessary condition. Add two independent endpoint tables F (one at each end) with the same legal and nonneighbour-output restrictions, and enforce distinct combined guesses at each view and exactly two occurrences of every a in D across endpoint observations in D (the saturation theorem). For an edge hk and centre c, let V be its corresponding left or right projection (A or B). The complement B_c of V within D minus {c} is a blocked triple. For every a in D minus B_c, there must exist b in B_c such that the combined endpoint list at b contains a. Otherwise a differs from all three b and misses the endpoint in both worlds, so by blocking all three b must appear in one combined second-player list at view (a,c), exceeding its capacity two. Equivalently the three sets {b} union F_h(b) union F_k(b), b in B_c, cover D.

For every triple S in D minus {c} and every a in D minus S, encode the clause

    OR_{b in S} V[b]  OR  OR_{b in S}(F_h(b)=a OR F_k(b)=a).

If the first disjunction is false, exact projection cardinality makes S=B_c, and the second disjunction follows from the preceding proof. Apply this on both ends. This is a relaxation: it does not assert that any second-player rules exist. UNSAT of this weaker problem is sufficient for exclusion. The two cubic types both fail this coupled system.

All exact-cardinality requirements use the full subset-clause encoding: every k+1-subset contains a false literal and every n-k+1-subset contains a true literal (an impossible cardinality emits the empty clause). The displayed implications are translated directly, omitting absent literals as false. Therefore a genuine separating block would give a satisfying assignment of every required clause of its graph's instance. There are no assumptions of translation invariance, graph symmetry of the rules, or identical left and right tables.

## 4. Exact reproduction and evidence classification

Sources (Git blob pins):

- [Local C++ graph census](../sims/p5_pair_graph110.cpp), SHA-256 above.
- [Global CNF generation and replay](../sims/p5_global110.py), f81ffef254bd0ca64470210aad6f9d8b8ff34391.
- [Strict DIMACS reader / Lean LRAT checker](../sims/P5GlobalCheck110.lean), 88b07a0132fc39328965b1a34acec76a27844fe1.
- [Symbolic pentagon lemma](../sims/P5NoPentagon110.lean), 237f108aee187197d702d2a30f3c75b891741951.

From the sims directory, with Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2 on PATH:

    g++ -O3 -std=c++17 p5_pair_graph110.cpp -o census
    lean P5NoPentagon110.lean
    lean P5GlobalCheck110.lean
    python3 p5_global110.py --census ./census --out /tmp/p5global --jobs 4

Optional repeatable --case indices select a subset; --emit-only generates CNF without solving. The full run expects 163 UNSAT results. The actual local run generated every CNF with identical bytes to the committed generator and checked all 163 LRAT proofs with Lean's formal checker. The 161 degree-four cases contain 732999 checked LRAT actions; the two cubic cases add 1027048 and 303633 actions, respectively (2063680 total). The two cubic CNFs both have 6480 variables and 143580 clauses. Their exact local SHA-256 receipts are:

| case | CNF SHA-256 | LRAT SHA-256 |
| --- | --- | --- |
| 161, complement C10 | b60d0931b69cc2f5bc04c16249fb7bef71b124393fd7ec0984b18953f06a3879 | 1de8e95c2f829aa99ee19c6ec3512b0797c675c6627187b3b9bafee905b67b3a |
| 162, complement C4+C6 | 4acbcc30fec7a1bf16c0d98562a6114009870311e1cdfca4507308f4f00ad2d4 | a7954f333911def5a520bf2ce42158e86fd1c2a07f8a52804446eed64a85455b |

The concatenated local receipt lines (case index, PASS, clause count, 'clauses', action count, 'actions', CNF SHA-256, LRAT SHA-256; one newline after each line, omitting the edge-count column in the committed generator's output) have SHA-256 24ed6dc8cb9e2df674a0886db17a491f54d6226027084bf7ff9e3f61cdddb766. The script regenerates certificates; no reliance is placed on an unchecked solver UNSAT status. LRAT.check_sound itself has only the three standard axioms. The executable checker was used for the literal certificates, not a separate kernel theorem formalizing every CNF or the C++ enumeration. The graph-to-CNF implication and graph enumeration completeness are analytic. No independent review or external novelty assessment has yet been obtained; do not promote this companion result to a new distinct-original count.

## 5. Next mathematical obligation

The new bound rules out three independent P5 blocks but does not decide four. Four blocks covering K10 require a block separating at least twelve pairs. A constructive twelve-or-more-edge block or exclusion of all such graphs would therefore materially advance the independent-block wheel threshold. Global endpoint–projection compatibility is substantially stronger than independent graph profiles and can be reused before introducing the actual second-player tables. The precise general wheel problem is still open.
