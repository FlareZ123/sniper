# Ordinary non-nested five-matchings: all-order upper bound 4n+2

Agent 89, 2026-12-14 UTC. Author-level, exact computer-assisted theorem. The fixed certificates below have been replayed without an SMT or SAT solver. Independent mathematical review and scoped priority review remain pending. This does not claim a new resolution of the original Barát–Freschi–Tóth conjecture, which was already externally disproved.

## 1. The improved universal bound

**Theorem.** For every integer `n >= 10`,

    ex_<(n, NN5) <= 4n+2.

Together with the established lower construction, this gives

    4n+1 <= ex_<(n, NN5) <= 4n+2    for n >= 11.

The exact values at `n=10,11,12` remain `40,45,49`. For every larger order, only the additive surpluses one and two remain possible. This improves the dossier's previous universal upper bound `4n+3` by one, without a bound on the host order.

The proof closes all four short-deficit cases for a hypothetical graph with `4n+3` edges. Two additions make the next deficit tractable. First, every twenty-nine-edge short configuration containing a non-token edge has at least two full token stars. Second, the difficult thirty- and thirty-one-edge cases use a canonical thirty-two-spoke encoding and compatibility constraints for stars lying in the same four-triangulation. These constraints include a direct forbidden-angle lemma with an explicit five-crossing proof.

## 2. Reduction to four tokens and a long-edge deficit

An ordinary non-nested matching consists of edges `(x_i,y_i)` with strictly increasing left endpoints, strictly increasing right endpoints, and all endpoints distinct. Separated and crossing edges may occur in the same matching.

The bounds used here are those of Barát, Freschi and Tóth, [*Matchings avoiding ordered patterns*, arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). For each fixed length `d`, its edges are a union of residue-class paths; alternate edges in every path to partition them into two matchings. Each fixed-length matching is non-nested. Thus an `NN5`-free graph has at most eight edges of each length, and at most thirty-two short edges. Adding all short edges cannot create a five-crossing. The convex crossing bound gives at most `4n-26` long edges.

Let `h(G)` denote the number of edges of lengths one through four. To exclude `4n+3` edges, write

    s = 32 - h(G).

Start with any hypothetical counterexample and delete edges to obtain exactly `4n+3`, preserving avoidance. Then `s` is in `{0,1,2,3}`, and the number of missing long edges in a four-triangulation completion is `3-s`. The four short-edge counts are therefore `32,31,30,29`, respectively.

Let `f(t)` be the maximum size of an ordinary non-nested matching in the first `t` vertices. Its increments are zero or one, and its final value is four: avoidance gives the upper bound, while the published `NN4` upper bound `3n+3` is smaller than `4n+3`. Let `c1 < ... < c4` be the increment positions. In particular `c1>=2`.

Every ordinary `q`-edge matching spanning `[x,y]` satisfies

    q <= f(y) - f(x-1) = #{i : x <= ci <= y}.       (C)

Append the matching to an optimal matching in the prefix ending at `x-1`. The concatenation is still non-nested because the two vertex intervals are separated. This proves (C), including for chains that mix separated and crossing pairs. Each individual edge therefore spans a token.

## 3. Three-deficit short-edge lemma

**Lemma.** Suppose four tokens satisfy (C), the graph has at most eight edges of each length `1,2,3,4`, and it has at least twenty-nine short edges. If a short edge has neither endpoint at a token, then exactly twenty-nine short edges are present, and at least two tokens have short degree eight.

A token of short degree eight has every edge to the four preceding and four following vertices. In particular all those vertices exist. This is the meaning of a full token star.

**Proof by complete bounded classification.** Every short edge spanning a token lies in the union of the four closed radius-four token neighborhoods. Remove the unused portions of larger gaps. The left margin becomes `min(c1-1,4)`, in `1..4`; the right margin becomes `min(n-c4,4)`, in `0..4`; each successive token gap becomes `min(ci+1-ci,9)`, in `1..9`. The selected edges retain their lengths, endpoint order and equality relations, and token-span counts. Token short degrees are also preserved. Additional candidate edges introduced by compression only enlarge the search space.

There are exactly `4*5*9^3 = 14,580` configurations, with at most thirty-six vertices and at most fifty-six candidate short edges. For each configuration, the checker enumerates all candidate subsets having at most eight edges at each length and total deficit at most three. It excludes a subset precisely when it contains a recorded increasing-endpoint, distinct-endpoint matching whose size exceeds its token-span capacity.

It suffices to generate minimal violating chains for which each next left endpoint is strictly below the previous right endpoint. If an ordinary chain separates into two vertex intervals, the token spans of the components are disjoint. A capacity violation of the whole chain therefore implies a violation in one component. The recursion stops extending a chain as soon as its current prefix violates capacity. It never omits an admissible short-edge subset.

The exact C++ program [short_deficit_three89.cpp](../sims/nn5-certificate89/short_deficit_three89.cpp) extends Agent 66's short-edge enumeration by computing the four token degrees and asserting the new full-star conclusion for every non-token pattern. It also checks the total numbers below.

| Short deficit | Configurations with a pattern | Patterns | Patterns with a non-token edge |
|---:|---:|---:|---:|
| 0 | 125 | 125 | 0 |
| 1 | 675 | 4,550 | 0 |
| 2 | 1,830 | 80,205 | 0 |
| 3 | 3,680 | 930,028 | 17,828 |

Among the 17,828 non-token patterns, 1,216 have exactly two tokens of short degree eight and 16,612 have exactly three. All assertions pass. This proves the lemma for arbitrary host order, by compression; it is not an experiment limited to `n<=36`.

For deficits zero, one and two, the same computation gives the previously proved incidence statement: every short edge meets a token. If `32-s` short edges all meet tokens, their total token degree is at least `32-s`. Each token has degree at most eight. Therefore at most `s` tokens can have degree below eight, so at least `4-s` tokens have short degree eight.

When `s=0`, all thirty-two possible token-spoke labels must be realized, distinct and in bounds. Hence every token has four vertices on either side, all successive token gaps are at least five, and the short edges are exactly the thirty-two spokes.

## 4. Five necessary systems over unrestricted integers

Complete all the long edges and every possible short edge to a maximal five-crossing-free convex graph `T`. Pilaud and Santos, [*Multitriangulations as complexes of star polygons*, arXiv:0706.3121v2](https://arxiv.org/html/0706.3121v2), Definition 1.3, Theorem 1.4(2), and Corollaries 4.2(ii) and 4.4, give the needed facts: `T` has `8n-36` edges, and each cyclic boundary edge of length four lies in exactly one four-star (Corollary 4.2(ii)).

For a valid linear window `[l,l+4]`, its star has nine vertices

    v0 < v1 < ... < v8.

Its edges have rank gap four or five. The five consecutive vertices `l,l+1,...,l+4` occur as a block `v_j,...,v_(j+4)` for some `j` in `0..4`. Indeed the linear interval has only three interior host vertices, while the two open arcs of a star edge contain three and four star vertices. Thus the endpoints have rank gap four and every intermediate host vertex must occur.

Use the twenty-two windows with left endpoints

    ci + o  (1<=i<=4, -4<=o<=0),  1,  n-4.

For each valid window choose its boundary star in `T`. For an invalid window no star edges are asserted. Every actual long edge in a selected star belongs to `G` unless it is one of the `3-s` exceptional long edges. The exceptional endpoint pairs obey their integer bounds and have length at least five. The cases `s=1,2` label the actual exceptions in lexicographic endpoint order. The older `s=0` endpoint system allows repeated exception names, which only weakens it.

In cases `s=0,3`, a short edge is named by the first token it spans, its length `d`, and the offset of its left endpoint from that token. The presence Boolean implies the endpoint bounds and that the preceding token lies strictly before the left endpoint. These conditions make present short labels unique. At most eight labels of each length are present, and at least `32-s` in total.

For each listed ordered chain of one to five named edges, impose the negation of the conjunction of availability, increasing left and right endpoints, distinct endpoints, and insufficient token-span capacity. These are necessary instances of (C).

The five certified systems are:

- **`s0`:** thirty-two short edges, all full spokes with gaps at least five; three exceptional long edges.
- **`s1`:** thirty-one short edges represented by canonical token spokes; two exceptional long edges; the common-completion conditions below.
- **`s2`:** thirty short edges represented by canonical token spokes; one exceptional long edge; the same common-completion conditions.
- **`s3-pure`:** at least twenty-nine short edges, every short edge incident to a token; no exceptional long edge.
- **`s3-nonstar`:** at least twenty-nine short edges, some short edge not incident to a token, and at least two tokens of short degree eight; no exceptional long edge.

The last additional hypothesis is exactly the lemma in §3. Every graph with twenty-nine short edges belongs to one of the latter two cases. Every coordinate, including `n`, is an unrestricted integer. No host-order cutoff is present.

### Canonical spoke encoding for `s=1,2`

The short-edge lemma already proves that every short edge meets a token. Name the thirty-two possible spokes `(ci-d,ci)` and `(ci,ci+d)`, with `1<=i,d<=4`. A present spoke must be in bounds. A left spoke `(ci-d,ci)` is disabled if its left endpoint is another token. Thus an edge joining two tokens is assigned to its left endpoint, while every other token-incident edge has its unique endpoint token as its label.

Present labels correspond bijectively to physical short edges. Require at least `32-s` labels. There are only eight labels at each length, so the lengthwise upper bounds hold automatically. This representation imposes no new restriction on an actual graph; it removes redundant first-spanned-token candidates from the two hard cases.

### Compatibility in the common completion

All selected stars belong to the same five-crossing-free graph `T`. The following three kinds of necessary constraints are used in `s=1,2`.

**Five-crossing constraints.** Retain all long star edges before deleting the exceptional edges, and include each exceptional edge itself. For five such edges, forbid simultaneous availability, strictly increasing left endpoints, strictly increasing right endpoints, and last left endpoint smaller than first right endpoint. These inequalities are exactly a five-crossing. Unlike the matching constraints in `G`, these constraints also apply when an exceptional edge is used.

**Coincident-boundary constraints.** If two valid windows have the same left endpoint, they have the same boundary edge. By Pilaud–Santos Corollary 4.2(ii), each four-boundary edge belongs to exactly one four-star, so the two selected stars are the same. Their nine increasingly ordered vertex coordinates must agree term by term. There are only twenty-two windows, so all such implications are included explicitly.

**Forbidden-angle constraints.** Let `v0<...<v8` be a selected four-star. The graph `T` cannot contain an edge `v0w` with `v4<w<v5`: together with

    (v1,v5), (v2,v6), (v3,v7), (v4,v8)

it would form five pairwise-crossing edges. Cyclically rotate the nine star vertices to obtain the same statement at every `vj`. Precisely, the other endpoint of a `T` edge incident to `vj` cannot lie in the open cyclic interval between `v_(j+4 mod 9)` and `v_(j+5 mod 9)`. For `j=4`, this interval is the union of the two regions outside `[v0,v8]`; for the other eight indices it is one ordinary open interval. The checker reconstructs each listed angular constraint from its star index, vertex index, named completion edge, and endpoint orientation. This argument proves the constraint directly; it does not rely on a numerical solver.

These are conditions on a fixed common completion, not additional properties assumed of arbitrary independent stars. Every actual counterexample provides an assignment satisfying them all.

## 5. Fixed exact certificates and replay

[The certificate directory](../sims/nn5-certificate89) contains a standard-library Python constraint reconstructor, an exact difference-cycle checker, a small independent C++ reverse-unit-propagation checker, the short-edge classification, and all fixed compressed proof data. Every encoded chunk is below 300 KB. The manifest records SHA256 identities of the decompressed certificate and proof objects.

The constraint reconstructor is derived from Agent 66's existing encoding. It regenerates hypotheses and matching constraints from their indices and edge names. Arithmetic comparisons are normalized to integer difference inequalities `u-v<=k`; negating an inequality changes its threshold by one. Boolean connectives and cardinality recurrences receive defining Tseitin clauses.

An arithmetic clause is admitted only after exact Bellman–Ford detects a negative directed cycle in the inequalities obtained by falsifying all its literals. Summing that cycle yields `0<=a negative integer`, establishing the clause independently of the original producer. The checker then treats the arithmetic atoms propositionally.

The fixed propositional proofs use reverse unit propagation (RUP). For each proposed clause, the independent C++ checker assumes its negation and propagates unit clauses until a contradiction is found. Only then is the clause added. The proof must end with the empty clause. No external solver verdict is accepted. Clause deletions are unnecessary because all retained clauses have already been proved.

| Case | Hypotheses | Matching constraints | Crossing constraints | Angle constraints | Boolean variables | Base clauses | Negative cycles | RUP additions |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `s0` | 633 | 3,379 | 0 | 0 | 17,763 | 115,947 | 10,600 | 35,569 |
| `s1` | 717 | 5,209 | 2,609 | 2,738 | 35,898 | 266,208 | 7,499 | 30,900 |
| `s2` | 713 | 5,058 | 3,004 | 2,868 | 35,945 | 252,170 | 6,165 | 22,956 |
| `s3-pure` | 563 | 11,963 | 0 | 0 | 37,181 | 299,143 | 1,232 | 16,949 |
| `s3-nonstar` | 509 | 942 | 0 | 0 | 8,543 | 30,102 | 498 | 4,154 |

All five complete replays pass locally, including fresh constraint reconstruction, all negative-cycle checks, and all fixed RUP additions. The small RUP implementation also rejects a false refutation of a satisfiable formula and accepts a nontrivial unit-propagation example. These checks do not replace the requirement for independent mathematical review.

Run from this directory:

    python3 replay_all.py

This command compiles the two C++ programs, runs the entire 14,580-configuration short classification, and replays all five fixed certificates. Python 3 and a C++17 compiler suffice. Do not disable assertions with Python `-O` or C++ `-DNDEBUG`. No Z3, CaDiCaL, network access, or proof regeneration is required for replay. The discovery process used Z3 only as an untrusted source of candidate arithmetic and propositional clauses; the stored proofs are checked against the reconstructed original clauses. This is not a full Lean formalization.

An actual graph with `4n+3` edges would produce a satisfying assignment of one of the five systems. Every listed hypothesis, matching prohibition, and completion-compatibility constraint is necessary for that assignment. The five exact refutations rule out all cases. Edge deletion then excludes every larger graph. This proves the theorem for every `n>=10`. QED.

## 6. Scope and the next mathematical step

The ordinary `NN5` surplus is now confined to `{1,2}` for `n>=11`; the known exact values at orders eleven and twelve select surplus one. The remaining universal question is whether `4n+2` can occur. Proving it impossible would require the next total deficit, including configurations with twenty-eight short edges and one exceptional long edge in the twenty-nine-edge non-token branch. The current zero-exception certificate cannot be reused as a proof of that stronger statement. A new lower construction attaining `4n+2` would instead settle the eventual value by the known safe extension.

The source's original conjunction was previously disproved by Pedro M. M. de Castro, [arXiv:2609.14484v2](https://arxiv.org/abs/2609.14484v2); its exact ordinary general extremal value remains open. A scoped search on 2026-12-14 also retrieved V. V. K. Jandhyala's [k=3 and k=4 report](https://hexagonmath.org/2612.01410v2). No chronological-priority claim is made here, and this result changes no original-conjecture count.
