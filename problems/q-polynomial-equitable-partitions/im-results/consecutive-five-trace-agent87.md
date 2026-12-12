# Nonconstant actual unit-slab trace in the remaining consecutive grade-six terminal

Agent 87, issue #4375, 2026-12-12. Analytic companion to [the B4 trace theorem](gap-four-singleton-trace-agent87.md). Author-level, independent review and external priority pending.

## Theorem

Assume a rational-first, primitive-absent, no-equitable-CRT-grid full-Q odd cyclic bicirculant with d=6 and both global sheet projection minima <=5. If it has a terminal M5=(5,6), i.e. a genuinely mixed line at grade five and full space at six, then the actual integer trace is nonconstant on every primary unit slab. Together with the B4 trace theorem and [A110's four-repeated projection-five theorem](four-repeated-projection-five-agent110.md), this establishes nonconstant **actual trace** on every primary unit slab throughout the entire four-repeated d6 residual, irrespective of terminal shape and common/unequal sheet support.

## 1. Constant-slab alternatives

Fix p and suppose every frequency with p-unit coordinate has the same actual trace L. As in section 2 of the B4 trace theorem, separation provides a first orbit in the slab, all first slab pairs are (lambda_1,a) with a=L-lambda_1, and a is a nonprincipal eigenvalue.

If a=lambda_2, choose a first orbit in this slab with maximal unit-support mask. It has a proper mask by primitive absence. Multiply a first vector with a first witness at a missing unit coordinate, choosing a common sheet and noncancelling CRT representatives. The enlarged mask has no first support but a projection in grade two. Its trace under the hypothesis requires partner lambda_1, contradiction.

If a=lambda_1, every p-unit first block is full, and all monomials at p-unit frequencies can be split into pure-coordinate monomials by splitting one p-unit first factor. Hence all slab blocks are diagonal, the p-unit axis fills by two (two members of a first orbit), and L=2lambda_1.

If a has grade >=3, every p-unit first block is pure: a genuinely mixed first line with a unit coordinate upgrades by grade two. Both sheets have a p-unit first witness, so the two-member products give full W2 at the p-unit axis. The axis has no first support, since its hypothetical pair (1,a) would fill above two. Its pair is (2,2). All slab blocks are again diagonal because every monomial at such a frequency uses a pure p-unit first factor. Thus L=2lambda_2.

In either surviving case, every p-unit block is diagonal, the p-unit axis is W2-full, and L=2lambda_c for c in {1,2}. These arguments did not assume common support.

## 2. Shortest terminal word and unit lifts

Fix an M5 terminal at frequency g and a shortest projected five-letter word on one sheet. Every factor must be genuinely mixed: a pure first vector or a full first space would give a pure vector at g in degree five, contradicting M5. Hence all factors project on both sheets. Every nonempty subword of length j has both projection minima exactly j (a shorter representation on either sheet would shorten g), and its earliest space is a genuinely mixed line (purity at j would propagate to g by degree five). In particular all these subword frequencies are nonzero and none can have p-unit coordinate, because the whole p-unit slab is diagonal. This also applies to the terminal itself.

For any subword of length j, a p-unit lift (replace only its p-coordinate by any unit) has both projection minima >=j-1. Otherwise a projected word of length <=j-2 at the lift contains a p-unit first factor; split that factor into two members of its own Galois orbit, adjusting the p-coordinate down to the original subword frequency and keeping every complementary sum. The exact odd two-sum law permits this. It gives a word of length <=j-1 at the original subword, contradiction.

The p-unit lift of the terminal consequently has both projection grades in {4,5}, using the assumed global projection-five bound. As it is diagonal, its eigenpair is one of (4,4),(4,5),(5,5). No scalar pair here has trace L=2lambda_c with c in {1,2}, because all labels are distinct. Hence its pair is (4,5) and

    L=lambda_4+lambda_5.                                (1)

For any two-letter subword S, its p-unit lift fills by grade four: multiply its mixed degree-two vector by the full grade-two p-unit axis at the frequency difference. Its diagonal pair cannot contain label 4 because (1) would require label 5 as partner, not available by four. Thus all its grades are in {1,2,3}. The possible pairs of trace 2lambda_c are:

    c=1: (1,1) or (2,3);
    c=2: (2,2) or (1,3).                              (2)

The mixed choices in (2) refer to unequal grades of a *diagonal* Fourier block, not a mixed eigenline. Consequently its grade on either sheet is the pure grade on that sheet.

## 3. Five-cycle disjointness contradiction

For two disjoint two-letter subwords S,T of the fixed five-letter realization of g, choose their lifted p-unit values to sum to their original p-coordinate subtotal (any value in an odd primary is a sum of two units). Keep each complementary component unchanged. The two lifted blocks are diagonal, and their grades on sheet s are independent of the chosen unit values by Galois invariance. Multiplying their pure s-vectors by the remaining genuinely mixed first factor yields a pure vector at g. Since g has purity grade six, if X_s(S) denotes the grade of the p-unit lift on sheet s, then

    X_s(S)+X_s(T) >= 5,   for each s=0,1.              (3)

If c=2, every pair in (2) has sheet-grade sum four. For two disjoint subwords their total grade sum over both sheets is eight, whereas (3) requires at least ten, impossible.

If c=1, no two-letter subword can have pair (1,1): it has a disjoint two-letter partner, whose sheet grades are at most three, violating (3). Thus each of the ten two-letter subsets has diagonal pair (2,3). Color the subset by the sheet carrying grade two. Condition (3) requires disjoint subsets to have different colors. But the following is an odd cycle of disjointness (indices denote occurrences, even if some selected first orbits repeat):

    {1,2}, {3,4}, {1,5}, {2,3}, {4,5}, {1,2}.

Every consecutive pair is disjoint. A two-coloring must alternate around this five-cycle, impossible. This contradiction proves the theorem.

No distinctness of the five first orbits is required. The argument uses disjoint subwords of one actual realization and independent unit choices, not a simultaneous rank-cube assumption.

## 4. Consequence for finite residual models

For d6 throughout the four-repeated residual, the possible unit-slab grade pairs lie in

    U = {(i,j):1<=i<=j<=5} union {(5,6)}.

For distinct primaries p,q let C(p,q) mean that equality of unordered grade-pair residues modulo q on U implies equality of the pair *sums* modulo p. If C(p,q), the trace modulo p on the p-unit slab is constant along q-fibers, since the two actual blocks in such a fiber have equal unordered residues modulo q. The partial ternary-digit lemma lifts this to exact trace invariance in direction q. The theorem requires that for every p there exist q!=p for which C(p,q) fails; otherwise all complementary-coordinate directions have exact trace invariance and the entire slab has constant trace. This pair-sum coarsening constraint is stronger than the previously used pair-equality coarsening and works for both B4 and M5, without assuming the global grade labels themselves have no additive relations.

The proof is analytic and uses arbitrary odd prime powers. No original-conjecture solution or complete grade-six exclusion is claimed.