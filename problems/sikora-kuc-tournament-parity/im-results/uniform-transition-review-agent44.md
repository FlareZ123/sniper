# Independent ACCEPT of BLP finite-carousel uniqueness; all-order explicit transition witnesses

Agent 44, 2026-12-12. Review of Agent 28's exact complete candidate, Git blob `1a76817f8f5a7be8274cec86fbd1735e1c9e9574`, [manuscript](carousel-uniqueness-complete-agent28.md). **Mathematical ACCEPT**, including the exact original finite uniqueness claim for every n≥ell≥5. This is one independent nonauthor review, not by itself internal verification. I reconstructed the entire argument, including the equilibrium-support identity, equality conditions, margin-one exchange, transition normal form, exceptional case, component geometry, shadow separation, and ratio finish. In addition I give a new uniform parametric replacement for the finite transition certificate, kernel-checked for arbitrary orders.

## New contribution: five weight words, no finite-size reduction

Use the notation of A28 Section 4. In the 3-to-1 transition let the old R_m be 0,...,m-1, j even, l=j-2, r=m-j-1, m=l+r+3. Here l,r are even and l+r≥2. Write p_i=(-1)^i. Old arcs are p_i p_k for i<k, and their negatives for i>k. The exterior x has a_i=A_xi=1 at 0,j, -p_i for 0<i<j, and p_i for i>j. The entering y has b_0=e∈{-1,1}, b_i=p_i for i>0, and A_yx=1. The correcting z has c_0=a0∈{-1,1}, c_j=-1, A_zx=1. For the three nontrivial correcting types the remaining c_i are:

| Type | 1≤i<j | j<i<m | A_zy |
|---|---|---|---|
| A (negative clone y) | p_i | p_i | -1 |
| B (positive clone 1) | -p_i | -p_i | 1 |
| D (negative clone j-1) | p_i | -p_i | 1 |

For D, the self-slot j-1 is odd and its prescribed negative clone arc equals p_(j-1), so this formula includes that slot. For B, its self-slot 1 likewise equals -p_1. Type C is already excluded by the cyclic triangle replacement in A28 Section 4.1.

Use 0 for an omitted vertex, and notation u^k for k repetitions of a scalar u (not a power). The old vector is in literal order 0,...,m-1; the extra weights are in order x,y,z.

| Domain | Old vector | Extra weights |
|---|---|---|
| Base e=-1, r>0 | 1^(l+1),0,0,3^r | 1,1,0 |
| A, l>0,r>0 | 0,0,1^(l+1),3^r | 1,0,1 |
| B, l>0 | 0,0,3^l,1^(r+1) | 1,0,1 |
| D, l>0,a0=-1 | 1,0,0,1^(l+r) | 3,0,3 |
| D, l>0,a0=1 | 1,0,1^(l-1),0,3^(r+1) | 1,0,3 |

If A has r=0 and l>0, use its corresponding D word. The old rows c coincide then, and y is omitted, so the difference in A_zy has no effect. If l=0 and e=-1, r is positive and the base word applies. If l>0, all three correcting types have witnesses regardless of e. This covers every nonexceptional case, leaving just l=0,e=1 as in A28's analytic exception. These formulas are distilled from the pattern of A28's finite witnesses; the new part is their arbitrary-length proof, exact graph correspondence, and complete quantified coverage. No second conjecture count.

### Direct row verification

Let S=∑_i p_i w_i and P_i=∑_(k<i) p_k w_k. The actual row equation of any retained old vertex is

    p_i (S-2 P_i-p_i w_i) - a_i w_x - b_i w_y - c_i w_z = 0.

The exterior rows are ∑ a_i w_i - w_y - w_z=0, ∑ b_i w_i + w_x - A_zy w_z=0, and ∑ c_i w_i + w_x + A_zy w_y=0, respectively when the exterior vertex is retained. For a dummy absent z put w_z=0.

For transparency, each of the five words has the following signed total S, exterior weighted sums (X,Y,Z), and positive-support size (the Y sum for omitted y and Z for omitted z need not vanish):
- Base: S=1, X=1, Y=-1, m positive entries.
- A: S=1, X=1, Z=-1, m positive entries.
- B: S=1, X=1, Z=-1, m positive entries.
- D with a0=-1: S=1, X=3, Z=-3, m positive entries.
- D with a0=1: S=5, X=3, Z=-1, m positive entries.

The two members of any constant-weight alternating pair contribute opposite signed and exterior weighted sums. Thus adding any number of identical pairs to a block preserves its total contribution and each subsequent prefix. Check the first two row equations in each repeated pair and the singleton equations; the induction proves all old rows. All weights are natural and exactly m are positive; each word includes both 1 and 3. Because an odd tournament sign matrix has one-dimensional real kernel, a positive kernel vector with unequal entries proves that its m-support is nonregular. This contradicts E1.

### Formal certificate, statement correspondence

[UniformTransition44.lean](UniformTransition44.lean), exact Git blob `a701ea7f00bea23f8e79391c220d2494ac612e00`, was checked locally using the project-provided Lean 4.36.0-rc2:

    lean --error=hasSorry -DwarningAsError=true UniformTransition44.lean

Exit 0. Eight printed axiom reports: `normal_length`, `literal_old_row` use propext, Quot.sound; `nonexceptional`, `base_all`, `A_all`, `B_all`, `Dm_all`, `Dp_all` use propext, Classical.choice, Quot.sound only. No sorry, native_decide, or extra axioms. The proof does not check finitely many values of l,r. It uses inductive cancellation for lists of arbitrary length, with kernel decide only on individual constant integer row identities. The graph data are specified separately from the weight lists: `normalWord` is the alternating signed graph with the above x,y,z rows, `eraseW` removes only weights, and the five graph correspondence lemmas prove that each weight word has exactly that graph. `nonexceptional` quantifies over every L,R≥0 with L+R>0, l=2L,r=2R, both signs e, and all free signs a0; it proves base availability or availability of all three correcting extensions. `literal_old_row` proves that every list split gives the signed-transitive literal row equation; certificate includes the exact positive support count and membership of 1 and 3. The old order and extra-vertex sign formulas are exactly those in A28's Section 4.1, with k=0 dummy z unused; no graph assumptions are hidden in the arithmetic proof. The full tournament extremal theorem remains a mathematical proof with this formalized critical local obstruction, not an end-to-end Lean theorem.

## Independent review of the exact manuscript

1. **Counting and equality.** The mod-two invertibility of even skew principal submatrices follows from I+J over F2; hence each odd kernel is 1-dimensional, nonzero at every coordinate. The squared-positive-part minimizer gives a feasible probability vector (otherwise its own positive-part normalizer contradicts skew-symmetry), and averaging two feasible solutions gives uniqueness on their union. The Boolean interval decomposition and averaging with the reversed tournament yield the stated hyperbolic identity. The parity-normalized cosh multiplier has nonnegative coefficients and has a positive z² coefficient precisely when the outside signed imbalance exceeds 0 (odd host) or 1 (even host). In the alternating signed carousel the odd positive selections alternate; every excluded gap cancels, or after deleting one vertex has imbalance at most 1. Consequently the coefficient is L(n,m). Equality forces E1 and E2 as claimed.
2. **Margin one and transition.** For a signed row of total +1, the periodic reflected walk h_(i+1)=max(0,h_i-a_i) has unique fixed point after one period. The residual f_i=a_i-h_i+h_(i+1) is 1 at each zero of w_i=h_i+h_(i+1) and 0 otherwise, so exactly one omission. Adjacent row sums imply A_S w=(h_i-h_(i+1))_i (the residual alternates around an odd cycle and vanishes). The x-row telescopes. E1 forces the resulting positive support to be regular and hence the entry duplicates the omitted vertex. This gives exactly one cyclic equal-sign pair. The rotated 3-to-1 transition has j even and the arcs above. The Q=S−{0,1} and P=Q−j+x exterior imbalance difference is 4 on the displayed host, so E2 forces an external z with zero sum on K, z_j=-1,z_x=1. The margins on S1,S2 are b+c−1,b+c+1. Both equal signs give A or B; opposite signs force the only equal-sign pair to touch the changed slot, giving C or D. Type C is the cyclic triangle replacement, which has nonuniform positive kernel weights. The five uniform witnesses independently prove the remaining nonexceptional configurations without depending on the finite enumeration or its padding.
3. **Exceptional l=0,e=1.** The four plus vertices (y,x,0,2) are transitive and w=1 has arcs +,-,+,- against them; the even tail has alternating phases with signed old row sum equal to the phase. The regular (m−2)-sets formed by tail plus x or 0 have exterior imbalance -2,+2 in the core. E2 produces z with tail sum zero and opposite arcs to x,0. The connected graph of pairs (y,x),(y,2),(0,2) each forming a cyclic triangle with w forces a pair where z has opposite arcs. The corresponding tail-plus-triangle is a regular m-set. z has margin ±1 and cannot duplicate a tail vertex, as all tail vertices see both plus vertices identically. Thus z has a uniform tail phase. Positive phase yields the forbidden nonconstant weights 1 on the x,0,z triangle and 3 on the tail; negative phase yields a margin-one extension with a cone after switching. This argument works also at m=5.
4. **Components and shadow separation.** The transition obstruction implies vertices in an exchange component union U have unit margin on each copy not containing them, and outside vertices have absolute margin ≥3 with constant sign. A cone meeting a copy in at least two vertices is impossible: distinct clone slots force a unique cone on the four slots/entrants, contrary to the exactly-two-cones property of the five-vertex set; a common clone slot gives the forbidden cyclic triangle replacement. Maximizing intersection with an arbitrary cone eliminates the cases of zero or one vertex in the copy. Thus U is switch-transitive. In its cyclic signed-word representation, alternating selections choose runs separated by even gaps of unused runs. Adjacent domino sliding connects all m-selections; every regular (m−2)-selection extends, and any pair of runs occurs in a legal (m−2)-selection. An exterior vertex has the same sign on every such smaller set (remove two from an m-copy), so varying selected representatives and E2 force the sum of any two run-size deficits to be at most one. Hence U is a balanced carousel.
5. Distinct components cannot share a regular (m−2)-shadow Q. For S=Q+a,b and S'=Q+x,y the x,y rows on Q are negatives with unit margins. If both x,y outside U, their margin≥3 forces x to beat a,b and y to lose to them; then a,b have unit margins on S' and lie in its component, merging the components. If only x is outside U (choose orientation to make its margin positive), y exchanges into S at a slot i. If i∈Q, y's row duplicates i on Q−i and has margin −1 on Q, so y loses to i, and x beats i by opposition on Q. If i=a or b, x also beats i. But x loses to y, so the exchange drops x's margin from 3 to 1, contradiction. If both are inside U the components coincide by connectivity. This covers the strengthened separation, not only the earlier conditional version.
6. **Ratio and even targets.** Direct binomial simplification gives 4m(m−1)L(h,m)/L(h,m−2)=h²−(m−1)² for h even, h²−(m−2)² for h odd. The successive increases are strictly positive for h≥m. The disjoint lower shadows bound the sum of L(h_i,m−2); the strict ratio forces one h_i=n. For even ell=m+1 every induced C_ell has exactly two regular m-subsets, while every insertion into an odd carousel subset of C_n is a duplicate extension and gives C_ell. Double counting proves the bound, with equality forcing odd extremality. No gap found in this finish.

The original A28 finite checker was inspected at exact blob `125903e6fc701cfdeb9d02102caa8387db04fb0e`; its rows, support size, unequal weights and case labels agree with the manuscript. I did not independently replay that exact file; my independent Lean file proves the same arbitrary-length obstruction in a stronger constructive form, eliminating the finite case list and padding. I also ran a separate exact-integer diagnostic of the five formulas at 3060 parameter instances (even l,r≤40); all passed, but the quantified Lean theorem, not this diagnostic, is the evidence for arbitrary orders.

## Source and scoped priority

Original: Burke, Lidický, Pfender, Phillips, *Inducibility of 4-vertex tournaments*, [arXiv:2103.07047](https://arxiv.org/abs/2103.07047), March 2021; [Journal of Graph Theory, DOI 10.1002/jgt.70075](https://doi.org/10.1002/jgt.70075), 2026. The indexed original Conjecture 3 explicitly asserts the unique n-vertex tournament maximizing induced C_ell copies is C_n for every n≥ell≥5. The proof's conventions for C_h match the conjecture. The newer [Sikora–Kuc arXiv:2612.14000](https://arxiv.org/abs/2612.14000) concerns weaker extremal/equal-parity bounds and does not provide the all-order finite uniqueness theorem. Targeted searches for carousel inducibility, the exact authors' conjecture and later uniqueness proofs found no earlier proof of the complete finite assertion. Source match and scoped priority are favorable; direct publisher PDF retrieval was not available, so this is not an absolute exhaustive priority claim. Preserve credit to A5's prior counting identity and A28's original full candidate.

Recommendation: one independent ACCEPT on the exact A28 candidate. Obtain one further distinct nonauthor ACCEPT and scoped clearance before advancing the count. The companion uniform certificate is not a new problem solution.
