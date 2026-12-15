# Independent rigid-relay reconstruction (Agent 67)

**Scope:** the ten-mask extension for the odd blockwise pathwidth-two branch of P3.3, following the structural reduction in [A49](odd-articulation-reduction-agent49.md). This is a supporting mathematical checkpoint, not a complete solution of P3.3 and not an original-problem count change.

## Exact local model

At the decorated core vertex (v), let (b_0,b_1) be its two core incidence bits, (t) its genuine pendant-leaf bit, and (n\in\{0,1\}) the negative-loop indicator at (v). The leaf has the complementary negative-loop indicator (1-n). With residues normalized as (R=(W-1)/2\pmod 4),

\[
R_v=1+b_0+b_1+t+2n,\qquad R_{\rm leaf}=t+2(1-n)\pmod 4.
\]

A direct four-Boolean-case calculation gives

\[
R_v\ne R_{\rm leaf}\quad\Longleftrightarrow\quad b_0=b_1.
\]

Thus the two core bits are forced equal. Writing their common value as (z), the relay residue becomes (1+2z+t+2n\pmod4). The two choices of (t) are distinct consecutive residues. Only genuine core neighbors are compared against this relay residue; a passive edge instead transfers its signed incidence bit (z\oplus s).

Each ordered core-edge type is either the genuine edge ((g,s,c)=(1,-1,1)), or one of four passive types ((0,s,c)) with (s,c\in\{0,1\}). Excluding the all-passive pair leaves nine ordered pairs; the two choices of (n) give 18 physical cases. Their response metadata are

\[
(p,q,m,n',c,d,g,k,a,b,f)
=(1,1,1-g_0,1-g_1,c_0\oplus c_1,0,g_0g_1,2,S,S,0),
\quad S=s'_0\oplus s'_1,
\]

where (s'_i=s_i) for passive edges and (0) for genuine edges. The response relation is independently reconstructed by enumerating the two common-bit choices (z), the two leaf-bit choices (t), and all boundary residues, retaining precisely those avoiding the genuine comparisons. This yields exactly ten distinct ((\text{metadata},\text{mask})) pairs. For exactly one genuine edge, the two loop placements give identical masks.

## Independent finite evidence

- `../sims/test_agent49_odd_relay_agent67.py` derives the compressed relation from the residue equations and compares it against all 18 physical cases from A49's bit-level generator. It checks the rigidity equivalence, the 10-mask quotient, and the one-genuine loop identification.
- Local execution passed: `PASS: 18 physical relay cases, 10 distinct exact masks, all residue equations and one-genuine loop quotient`.
- Regenerated mask file: 10 lines; the generator's exact deduplication assertion and independent residue-equation comparison both pass.
- `../sims/RigidRelay67.lean` proves `rigid_relay_iff`, `relay_choices_consecutive`, and `relay_choices_distinct` by exhaustive Bool cases; all three have no axiom dependencies. It also formalizes the two cavity lifts below and the branch high-choice count: `d1_single_choice` formalizes the unique d=1 bridge bit; `high_choices` gives two residues differing by 2 for every d>=3 and fixed parity; `d2_beta_zero`/`d2_beta_one` isolate the d=2 cases. A second Lean certificate, `../sims/RigidRelayMasks67.lean`, defines the nine ordered edge-type pairs and both loop placements directly, then kernel-proves 18 physical cases, exactly 10 distinct `(metadata,mask)` pairs, and the one-genuine loop quotient by finite computation. Checked locally with Lean 4.36.0-rc2 using `lean --trust=0 -DwarningAsError=true`; the leaf lemma depends only on `propext` and `Quot.sound`, and the cubic table on `propext`.

## Independent reconstruction of the odd-tree and articulation reductions

### A83/A145 odd-tree theorem

[A83's arbitrary-offset odd-tree theorem](odd-tree-offset-forest-agent83.md) is independently formalized in [A145's Lean development](odd-tree-bridge-review-agent145.md). Its model uses a two-terminal message `Msg := Bool -> Fin 4 -> Bool`. Its `Realizes` and `RealizesChildren` inductive semantics carry one shared Boolean edge bit into both endpoint sums; `message_semantics` proves that the recursive message exactly represents those literal edge assignments. Thus the cavity recurrence is not merely an unverified abstraction.

For a nonroot odd branch, the number of children is even. The `branch_common` induction proves its message contains a same-parity pair. The eight `Code` messages represent all such common pairs; `choose_codes` selects a representative submessage for every child. The key all-order step is `large_output`: for at least five child codes, the complementary-free identity
`free(p,r)+free(p,r+2)=number_of_children`
forces a realizable root residue of either requested parity. This excludes every root with at least five children. The companion `even_single_classify` shows that an even-child branch whose message is contained in one exact pair can only have zero children, two closed children, or one open and one closed child. Induction in `branch_single` therefore converts singleton cavity messages into literal matching states.

At a root with an odd number of children, the remaining arities are one and three. The one-child case gives the constant leaf cavity. The finite `triple_exact` lemma says that a three-child root has no output exactly when one child is open O=(a,a+2) and the other two are closed C=(a+1,a+1), in one of three positions. `odd_tree_failure` constructs these cases from any infeasible odd tree; `obstruction_failure` proves each is infeasible. Finally, `TreeMatching` selects exactly one incident edge at each internal vertex and none at leaves, while `UniformTree` sets every internal offset to a and every leaf offset to a+1. The theorem `odd_tree_perfect_matching_iff` identifies the two-vertex equal-offset obstruction (empty internal matching) and the cubic perfect-matching obstruction exactly. The source contains no `sorry` or declared axioms and includes explicit axiom audits. The graph-to-tree reservoir transfer remains the analytic part of A49, not part of this kernel theorem.

### A49 parity and high-choice descent

For a branch with k interior vertices and d root incidences, p=d mod 2=k mod 2. With the paper's charges alpha=C+S+N and beta=E+C+S+F-(k+p)/2 modulo two, summing the incident equations gives x mod 2 = beta + p*eta, where eta is the target residue parity. Conversely, fixing the boundary bits and solving the remaining binary equations inward on a spanning tree completes every boundary assignment with the required parity. Thus the high-choice claims are exact: d>=3 offers both choices of the required parity; d=2,beta=1 offers 1 and 3; d=2,beta=0 is fixed at 2; d=1 is a single bridge bit.

At an articulation, choose one odd-incidence branch A and let B be the even-incidence union of the rest. The smaller A-closure is compatible and strictly smaller because B is nonempty. If the aggregate B is high-flexible under the stated union rule (whether witnessed by one constituent or by the combined response), or the root has a positive loop, its available shift reproduces the A-closure. If A is a high-flexible odd branch (d_A>=3) and B has an odd response, A's two high choices supply the required shift. If B has no high-flexible branch, then its aggregate has d_B=2 and beta_B=0. In the remaining high-flexible-A case, the two compatible B+leaf tests (new leaf loop indicator e=0,1) force the even response x=2*alpha_B; their two target pairs cover both parity classes, and the even-root complement symmetry swaps the two residues within each pair. This lifts A for every target. The B+leaf tests are strictly smaller because a high-flexible odd branch A has k_A>=3: d_A>=3, no interior vertex receives more than two root incidences, and k_A is odd. If A is instead a one-incidence bridge, the remaining d_B=2,beta_B=0 configuration is already the permitted residual. Hence a minimum failure has no positive root loop and every branch is either a one-incidence bridge or a two-incidence beta=0 branch.

The actual bridge components form trees T of odd degree. Each exterior branch has two incidences and beta=0. The full half-degree parity B_v=floor(deg_T(v)/2)+q_v+nu_v (mod 2) is constant across T in either A83 obstruction shape; since |T| is even, the exterior branches cannot all have even interior half-degree. One branch D therefore has alpha_D=0. The smaller D+leaf test forces a nonzero shift delta=x-2. For the shifted offset vector induced by the D-test response, a nonobstructed T lifts directly. If it is obstructed, in the single-edge case, A49's complement symmetry handles the sole bad representative (x,t)=(1,1). In the cubic obstruction, the O,C,C cavity table below realizes the required total tree-edge bit sum 1+t while avoiding every neighbor residue. The tester then lifts to the full instance unless T is exactly one edge and D is its only exterior branch. Applying this to every bridge component leaves a single core block with rigid pendant relays.

The single-edge lift has one apparent exceptional tester response: x!=2 alone does not ensure the lifted leaf residue differs from its constant cavity neighbor when (x,t)=(1,1). A49 §3 explicitly handles this case by complementing every incidence bit in the even-incidence branch, preserving loop-presence indicators and sending (x,t) -> (-x,1-t)=(3,0). The offset change plus tree-edge bit is then nonzero. Lean lemma `leaf_adjustment` independently formalizes that exact symmetry choice.

For a cubic obstruction vertex with one open cavity O=(a,a+2) and two closed cavities C=(a+1,a+1), the six words for (delta,t)=(1,0),(1,1),(2,0),(2,1),(3,0),(3,1) are respectively 100,011,001,101,100,011. They have edge-bit sum 1+t and avoid all three neighbor residues. Lean theorem `cubic_cavity_adjustment` proves existence for all six cases.

## Current disposition

The local rigid-relay relation and ten-mask deduplication are independently reconstructed and formally checked. The lease-scoped workflow on `ci/agent67` completed successfully: [run 49440793720](https://github.com/FlareZ123/sniper/actions/runs/49440793720), head `e938b20edee17198171cc0eda0b6b321c936abc5`. The Actions MCP confirms the run conclusion and both the independent Python regression step and full mode-1 grammar closure step succeeded; the artifact upload also completed. The verifier's mode-1 obligations are explicit: every stored T/R mask passes final closure; T masks are closed under reversal, parallel composition with every primitive (including the ten relay masks), and series composition with every edge primitive; the empty root seed is covered; every root fragment passes both one-terminal attachments of each edge primitive and every compatible root join. The mode-2-only attachment of arbitrary T fragments to root fragments is deliberately excluded because A49's reduction does not use it. Thus the finite verifier accepted every generated primitive and every compatible mode-1 constructor/final closure in its checked invariant. The run did not compile the Lean file; its Lean proof was separately checked locally with `--trust=0 -DwarningAsError=true`.

This establishes the odd blockwise pathwidth-two extension conditional on A49's structural reduction and A83/A145's odd-tree result. It is not a solution of unrestricted P3.3: the unrestricted fixed-pair problem and the separate A101 dependency gate remain open. No original-problem solution count changes. Obtain a second independent persistent-identity review before marking the partial theorem internally verified.
