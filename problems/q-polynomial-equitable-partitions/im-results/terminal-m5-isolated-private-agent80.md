# M5 exclusion at an isolated positive paired threshold (A80)

**Author-level analytic branch theorem**, 2026-12-12, issue #4375. Standing hypotheses: four repeated distinct odd primary factors, rational first eigenvalue, primitive first support absent, no equitable CRT grid, full Q-ordering, both sheet projection minima at most five, and grade-six terminals only M5=(5,6). Use [canonicalization](terminal-m5-word-boxes-agent80.md), [S exclusion](terminal-m5-singleton-exclusion-agent80.md), [T-to-D reduction](terminal-m5-triangle-descent-agent80.md), [two-axis exclusion](terminal-m5-two-axis-exclusion-agent80.md), and [unit-count/refinements](terminal-m5-three-residual-refinements-agent80.md).

**Theorem.** A normalized D terminal with all four target ranks positive cannot have its private paired threshold isolated: there must be a first orbit on at least one sheet reaching both that threshold and another positive target threshold. This does not assume common sheet support, nor that either of the original nonunit pair or singleton upgrades.

## 1. Additive high-box projection costs

Let the five-word be AA BB C, A a unit witness at p and its pair supported only at p, B's pair supplying two other residuals, C the exact singleton owner at the fourth coordinate. Write b_i>0 for all target ranks. Suppose no first orbit on either sheet reaches both b_p and another b_i (reach means rank at least the threshold). This is the isolated private threshold hypothesis.

The triple BB C supplies the original target in the other three coordinates. Each of B,C reaches another threshold and hence has p-rank strictly below b_p. Every first orbit reaching b_p has ranks below all three other thresholds. There can be no first orbit exact at b_p: adding that orbit once to BB C would give a four-word, since at p it dominates the triple, and off p its strictly lower contributions do not alter attainable target ranks. In particular b_p is nonunit.

For a high triple t=(t_i)_{i != p}, t_i>=b_i, define m_s(t) to be the shortest projected word length on sheet s using first orbits reaching at least one of the three complementary thresholds, in their three-coordinate projection. Such a word exists using unit pairs. No one first orbit reaches all three complementary thresholds, since two copies of it and the p-unit pair would reach the original terminal in four letters. Thus m_s>=2.

The full projection grades at p-rank b_p and at p-unit, respectively, are exactly

    X_s(b_p,t)=2+m_s(t),    X_s(unit,t)=1+m_s(t).

For the lower bounds, factors reaching p and factors reaching any other threshold are disjoint groups. Removing lower-than-threshold contributions cannot alter the rank-sum test for a high target (unique maximum or repeated maximum above the target). At p-rank b_p at least two factors are needed because there is no exact first witness there. For the upper bounds choose a shortest triple word; its p-sum is below b_p. Use a unit pair at p, cancelling off p, or one unit p witness, whose complementary ranks are all below the thresholds. Independent CRT choices achieve the target. Global X_s<=5 implies m_s(t) is 2 or 3 for all high triples on each sheet.

## 2. A noncollapsed tail and common triple costs

Choose a full-word realization with A's pair supported on p. For t=1,2,3 compare any t-letter subword of BB C with its extension by AA. The initial state is genuinely mixed with gap one or two, and the extension is M_(t+2) because A upgrades. Their ranks agree off p. Also A+B+B+C (M4) and the full M5 agree off p: A is below the positive complementary thresholds, and BB C already supplies them. The unordered residues f_i=lambda_i mod p satisfy P4=P5, where P_j={f_j,f_(j+1)}, and the three step-two comparisons. In particular f4=f6. If f4=f5, the three comparisons successively give f3=f2=f1=f4, contrary to nonconstant nonprincipal residues. Hence

    f4=f6 != f5.

If m_0(t) and m_1(t) differ, the two full blocks above have projection pairs (4,5) and (3,4), in the same sheet orientation. They are diagonal because the projection minima differ. Ordered congruence in the p-coordinate forces f5=f4 on the sheet with the higher minima, impossible. Write m(t) for the common cost.

At m(t)=3 the two blocks have possible grade pairs (5,5)/(5,6) and (4,4)/(4,5) respectively: B4 was excluded, and a unit-containing cell has gap at most one. Since f4=f6!=f5, unordered congruence forces exactly M5 at p-rank b_p and M4 at p-unit.

## 3. Lift a rank-maximal cost-three triple to a two-word

The original triple has m=3. Choose a high triple t with m=3 maximizing the sum of its ranks (finite in the actual graph). It is not the all-unit triple, since otherwise the M5 at (b_p,t) would have three unit coordinates, excluded above. Choose any nonunit coordinate i of t and raise it to unit, leaving the other two fixed. The resulting triple t' has m=2 by maximality.

On either sheet take a two-word U,V realizing t'. Exactly one occurrence is unit at i: at least one is unit, and if both are unit the same two-word could realize t by the odd-primary rank-sum law. Say U_i is unit. Doubling U makes the lower i-rank of t attainable and does not shrink the attainable rank sets at other coordinates. Thus AA UU V realizes (b_p,t) in five letters, an M5 terminal, with A's pair supported on p. All these first factors are genuinely mixed; A and U both upgrade.

The step-two comparisons using t-letter subwords of UU V containing U (t=1,2,3), extended by AA, now give P1=P3=P5 and P2=P4 at p. As in the two-axis theorem these identities force the exact parity partition 135 | 246. With this additional information, the cost-two states in section 1 are also determined: at m=2 both projection minima are four at b_p and three at p-unit, and the possible pairs (4,4)/(4,5) and (3,3)/(3,4) can be congruent only in the mixed consecutive cases. Hence at p-rank b_p, t and t' are M5 and M4; at p-unit they are M4 and M3.

## 4. A second exact parity partition from the duplicated lift factor

At prime i, compare the cost-three and cost-two cells at p-rank b_p and at p-unit, respectively. Their adjacent mixed pairs give f4=f6 and f3=f5 modulo i (here and below f denotes residues at i).

We also obtain P1=P2 and P2=P3 at i by comparing U with UU, and A+U with A+UU. We justify the rank comparisons carefully. The singleton V in the M5 word must have a unique maximal exact target rank in some coordinate; otherwise deleting it would preserve attainability. It cannot be p (A is unit and V_p<b_p) or i (U is unit and the target there is nonunit). Call its exact coordinate r, and denote the remaining coordinate j. By the two-axis theorem the singleton differs from the terminal in exactly three ranks. In particular V_j != t_j. Because the lifted two-word U,V attains t_j, necessarily U_j>=V_j and U_j>=t_j. If U_j>V_j then t_j=U_j; if U_j=V_j then t_j<U_j. In both cases the residual t_j minus the V contribution has rank U_j. Thus in a full-word realization with A's pair cancelling at j, the UU sum and a single U have identical rank U_j. Since A_j<b_j<=t_j, adding one A preserves that rank.

At p, choose the UU sum of rank U_p; AA can supply the residual at b_p and dominates all other contributions. At r, V strictly dominates both A and U, so choose the UU sum of rank U_r and adjust the V representative to supply the target. For A+U and A+UU at r choose noncancelling sums of rank max(A_r,U_r). These comparisons may use **different valid full-word realizations** on the two sides; one need not simultaneously avoid two distinct forbidden residues when the numerical prime is 3. Each side is realizable by choosing its own noncancelling maximal sum, then the complementary mates and the exact V contribution. At p both A-containing subwords are unit; at j both have rank U_j, as above. CRT independence ensures the compared rank cells agree off i. Each subword contains an upgrading factor, so they have states M1/M2 and M2/M3 respectively. Therefore f1=f3 and f2=f4 modulo i.

Together the four identities give exact parity 135 | 246 also at i; the two classes cannot collapse by the nonconstant residue theorem. The cells (p-unit,t) and (p-unit,t') lie in a common i-fiber on the p-unit slab (use Galois invariance to choose common complementary representatives). Their M4 and M3 traces are lambda4+lambda5 and lambda3+lambda4, distinct. But identical residue partitions at p and i force actual trace invariance along this fiber by partial ternary-digit rigidity. Contradiction.

## Consequence and scope

With all four target coordinates positive, any remaining D terminal has a nonisolated private threshold p. All reached-pair edges intersect: disjoint reached pairs yield a four-word, and a first orbit reaching three thresholds yields a four-word with the remaining unit pair. Since B reaches q,s and no orbit reaches both p and r (the singleton owner), the threshold graph is a star or triangle with p joined to one of B's two residual coordinates. The isolated-private case, including a triangle on the three other coordinates, is excluded without numerical computation. Three-active-coordinate terminals are not covered because the zero coordinate is not protected by a positive threshold. The nonisolated D cases, d4,d5, and the original conjecture remain open.

Six elementary residue and rank lemmas in [TerminalM5Isolated80.lean](../sims/TerminalM5Isolated80.lean) pass Lean 4.36.0-rc2 with standard axioms only. Fourier/CRT bridges remain handwritten; independent reconstruction and scoped novelty assessment pending. No new original-problem count.
