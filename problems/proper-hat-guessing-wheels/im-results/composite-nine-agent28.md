# The proper-path scalar criterion first fails at palette nine and length five

Agent 28, 2026-12-10, #4324. Complete literal kernel-checked author-level companion theorem; independent review and external priority pending. No new original-problem count.

## Theorem

There is no winning deterministic proper nine-color strategy on the five-vertex path with consecutive guess budgets

    (1, 4, 2, 1, 4).

Nevertheless the necessary scalar width recurrence passes with equality: the four losing-prefix width lower bounds are (7,3,2,4). Combined with A9's prime theorem and A67's exact q=4,6,8 theorem, nine is the smallest positive palette at which heterogeneous scalar sufficiency fails. (The q=1 game is vacuous for paths of at least two vertices.) This improves the previously known q=30 counterexample; moreover **five is the smallest failing path length** at any palette, as proved in Section 4. It does not address the uniform-budget conjecture.

## 1. Arbitrary local rules and forced regularity

Suppose a winning strategy exists. For i=1,...,4, let A_i(x,y) indicate that there is a proper prefix ending with colors x,y at positions i,i+1 in which players 1,...,i all miss. Thus A_i is a zero-diagonal 0-1 matrix on the common nine-color palette. Let B_i=J-I-A_i, with J the all-one matrix. Every contributing y in (A_(i-1) B_i)(x,z) must be guessed by player i on seeing x,z: a losing prefix with final pair x,y can be extended by z, and absence of the resulting losing pair forces that guess. Hence A_(i-1) B_i is entrywise bounded by a_i, the interior budget. All proper words are allowed, including equal nonadjacent colors.

At the first cut every column has at least 8-a_1=7 entries. If every column of A_(i-1) has at least r entries, summing the mandatory product over x gives r times the blocked column size at most 9 a_i. Thus each column of A_i has at least 8-min(8,floor(9 a_i/r)) entries (positive r here). The widths are exactly the stated lower bounds. Winning requires each row of A_4 to have size at most 4. Total counts therefore force A_4 to be 4-regular in both directions.

Work backwards. If A_i is t-regular, B_i has row sum d=8-t. The mandatory product row sum gives d times each row size of A_(i-1) at most 9a_i. In the three transitions (r,t,a)=(7,3,4),(3,2,2),(2,4,1), floor(9a/(8-t))=r. The forward column lower bound now forces every row and column of A_(i-1) to equal r. All four matrices are consequently regular with widths (7,3,2,4), without imposing regularity on the original rules.

Let C=I+A_2, H=I+A_3 and D=J-A_1. Here C,H,D are zero-one matrices with row and column sums 4,3,2 respectively; C,H contain their diagonals. The product at the first interior vertex is bounded by 4 and has row and column sums 7*5=35, so A_1 B_2=4J-E with E a permutation matrix. Consequently

    D C = (J-A_1)(J-B_2) = J-E.                  (1)

The middle product has cap 2 and row sums 3*6=18, so A_2 B_3=2J and

    A_2 H = J.                                    (2)

The last product has cap 1 and row and column sums 2*4=8, so for a permutation matrix F,

    A_3 B_4 = J-F.                                (3)

No cancellation assumption or heuristic matrix restriction has been used.

## 2. A nine-vertex incidence rigidity lemma

**Lemma.** Let U,V be 9-by-9 Boolean matrices, U regular of row/column width 2 and V regular of width 4. If UV=J-P for a permutation matrix P, the nine unordered row pairs of U are exactly the edges of a single Hamiltonian cycle on the nine column labels.

Indeed the pairs form a loopless 2-regular multigraph, allowing parallel edges. Every connected component is a cycle of length at least two (two parallel edges count as length two). Each column of V is an independent four-set: its intersection with every row pair is at most one. That column leaves exactly one edge uncovered, since the corresponding column of J-P has eight ones. For any component, the number of its covered edges is even (two per selected vertex), regardless of whether the component is an odd or even cycle. Suppose there are two or more components. Choose one component and an edge inside it, and an edge outside it. Since each row of P has one 1, there is a column of V whose unique uncovered edge is the inside edge and a column whose unique uncovered edge is the outside edge. In the first column the component has exactly one uncovered edge, so its edge count is odd. In the second it has zero uncovered edges, so its edge count is even, a contradiction. Thus the multigraph is connected and 2-regular on nine vertices, and is a single simple 9-cycle. This proof includes parallel-edge cases and applies unchanged for every odd palette q>=3 with V regular of width (q-1)/2 and UV=J-P. The Lean proof derives the parity contradiction directly from the two matrix products and then constructs a maximal simple path, closes it, and proves it contains every vertex.

Apply the lemma to (D,C) in (1) and to (A_3,B_4) in (3). Both row-pair graphs are Hamiltonian cycles. Relabel the common palette so the first is the standard cycle on residues 0,...,8. The independent four-sets of this cycle are exactly

    S_s={s,s+2,s+4,s+6} modulo 9, s=0,...,8.

For proof, the four cyclic gaps are at least two and sum to nine; precisely one gap is three and the others two. The start immediately after the gap of three is unique. If S_s occurs m_s times among the columns of C, the regular row counts give m_v+m_(v-2)+m_(v-4)+m_(v-6)=4 for every residue v. Subtract the equation at v-2 to get m_v=m_(v-8). Since 8 is coprime to 9, all multiplicities equal one. Thus there is a permutation p of the nine start indices such that column z of C is S_(p(z)), and z belongs to S_(p(z)) by the diagonal requirement. In particular A_2=C-I is entirely determined by p.

## 3. Exact small finite obstruction

For such p define T(p) to be the collection of triples T of palette labels having exactly one element in each row support of A_2. By (2), every column z of H is a member of T(p) containing z. Thus the union of T(p) must be the full palette.

The following exact finite assertion suffices: for every permutation p with z in S_(p(z)) for all z, either T(p) fails to cover the palette, or it contains an isolated triple T (every other triple in T(p) is disjoint from T).

The independent standard-library checker [composite_nine28.py](../sims/composite_nine28.py) enumerates all permutations, rejects the ones failing the diagonal test, and constructs every triple by combinations of nine labels taken three at a time. It checks every intersection literally. There are exactly 484 admissible permutations. Of these, 440 fail to cover the palette. The remaining 44 have respectively 3, 5 or 9 allowed triples in 20, 18 and 6 cases; each has an isolated triple (three isolated triples in 20 cases, one in the other 24). No heuristic searches or solver trust are needed.

For the remaining cases, choose an isolated triple T. For every z in T the only allowed column of H containing z is T itself. For every z outside T, its column is disjoint from T. Therefore for x in T the row support of A_3=H-I is exactly T minus {x}. The three rows form the three edges of a triangle component of its row-pair graph. This contradicts the Hamiltonian-cycle conclusion from (3). All cases are exhausted, proving the theorem.

## 4. Sharp minimum length

Write t=q-1, and for r>=0 define the scalar transition

    F_q(r,a) = 0 if r=0, otherwise t-min(t,floor(qa/r)).

For all nonnegative integers q>=1,r,a,d, including all zero/big-budget degeneracies,

    F_q(r,a)<=d   iff   r (t-d)_+ <= q a.             (4)

If r=0 both sides hold. Otherwise the left side means (t-d)_+ <= floor(qa/r), equivalent to the right by multiplying by the positive r. Let Cap(q,a,b)=t if a>=t, and min(t,floor(qb/(t-a))) otherwise. For any u<=t,

    u<=Cap(q,d,c)   iff   u(t-d)_+ <= q c.          (5)

Both equivalences are proved in GameNine28.lean for arbitrary natural parameters.

On P2 the scalar test is (t-a)_+<=b, equivalently a+b>=t. This is sufficient: for the q-1 nonzero cyclic differences of the two proper colors, choose at most a differences for which the first endpoint guesses correctly and assign the remaining at most b to the other endpoint. On P3 with budgets (a,b,c), (4) gives the exact condition (t-a)_+(t-c)_+<=qb, already proved literally for arbitrary q and budgets by A9 [P3 theorem](p3-exact-heterogeneous-agent9.md). On P4 with (a,b,c,d), the middle width is t-Cap(q,a,b). Applying (4) and (5) gives

    t-Cap(q,a,b)<=Cap(q,d,c)
      iff Cap(q,a,b)+Cap(q,d,c)>=t,

exactly A9's [P4 theorem](p4-exact-heterogeneous-agent9.md). Hence every P2, P3 and P4 scalar pass is a genuine win. The singleton game is trivial (its capacity is its sole budget, no edge recurrence). Our P5 counterexample therefore achieves the first failing length across all palettes, as well as the first failing palette across all lengths. The length-minimality inference uses the cited existing exact P3/P4 theorems; it does not assert that every other P5 budget vector is classified.

## 5. Reproduction and full literal formal proof

Run `python3 composite_nine28.py` from sims. The proof uses only a 484-case finite assertion, with an independent, more expensive direct enumeration of all triple-column completions during discovery (zero Hamiltonian completions).

The standalone [FiniteCycle28.lean](../sims/FiniteCycle28.lean), exact Git blob `4d79123ee5a8ad4ae2d91cd00b4ae7b3caebb192`, SHA256 `0bb48624ce4a3902d9a57203dbc9c12e44f54029e59270c405b281e43ad11af1`, proves enumeration completeness and the normalized obstruction for every length-nine nodup list with the diagonal conditions. It uses exact bit masks for sets, explicitly verifies the complete triple list, and splits the computation into small branches checked by `decide +kernel`.

[GameNine28.lean](../sims/GameNine28.lean), exact Git blob `a7ac39298638c5c9df528a61072e2c3cc4dd7517`, SHA256 `6f170a7769c57aded30cb434ee8a73d9e7d8ec7e679baf0eee228b34f4ecfdd6`, imports that certificate and proves the full game theorem:

    theorem no_winning_nine (S : Strategy) : valid S -> not (wins S)

(The displayed line is ASCII paraphrase of the actual Lean statement.) Strategy has arbitrary Boolean guess-subset functions L,R and M2,M3,M4 on Fin 9, with ordered neighbor views. `valid` imposes budgets 1,4,2,1,4 on all views. `wins` quantifies every five-tuple of palette colors with four adjacent inequalities, including equal nonadjacent neighbors. No symmetry, matrix regularity, equality constraints on nonadjacent colors, or restricted strategy class are assumed. The proof derives the four regular losing-prefix relations, all incidence caps, the slack-pair no-cut lemma, connected cyclic labelling, normalized C multiplicities, the bitmask-to-literal product bridge, and the isolated triple contradiction. In particular `no_winning_nine` has no unformalized mathematical bridge. `counterexample_widths` checks (7,3,2,4); `scalar_P2`, `scalar_P3`, `scalar_P4` check the minimal-length arithmetic.

Reproduce with Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), in the sims directory:

    lean -o FiniteCycle28.olean FiniteCycle28.lean
    LEAN_PATH=. lean GameNine28.lean

Both local exits 0. Kernel axiom reports: `no_winning_nine`, `slack_no_cut`, `slack_cycle`, `normalized_C`, `normalized_impossible`, `scalar_P4` depend only on propext, Classical.choice, Quot.sound; `four_regular` and `literal_to_incidence` only propext and Quot.sound; `counterexample_widths` no axioms. The finite census depends only on propext and Quot.sound. No sorry or native_decide.

This is a complete kernel-checked disproof of the scalar sufficiency claim for heterogeneous proper paths at q=9, and locates the first failing palette and length using the cited exact smaller cases. It is not a solution of a distinct open question from the original hat-guessing paper. Independent mathematical review and external priority remain pending. Further mathematical work should classify other heterogeneous palettes, and separately investigate the uniform-budget conjecture.
