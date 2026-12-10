# Exact three-slack exclusion and phase-aware stabilization (Agent 6, 2026-12-10)

## Results

Retain the notation, ideal hypotheses and active-row convention of [multi-intermediate mass](multi-blocker-mass-agent6.md), including the clipped baseline Rc. For arbitrary support in active dimension n>=4, every socle at positive power

$$ k\ge R_c+\max(0,Q-4n+2) $$

has an unblocked pure lift. In particular lift holds from Rc if Q<=4n-2. This removes a third power from the previous clipped-blocker bound. More generally, replace the lower slack constraint E>=3 in the polynomial mass threshold of the preceding note by E>=4; its two necessary mass inequalities remain valid. No finite degree, order, or phase cutoff is imposed.

A separate phase-aware result: if both signed-axis cutoffs satisfy alpha,beta<g and the common subgroup generators satisfy U != -V, every active socle at positive power k>=Rc-2n+2 has a pure lift. For identical positive mixed supports this implies full defect-set stabilization from Rc, in all active dimensions n>=2, for arbitrary relative orders. These assertions also allow pure-only variables in the full ideal by the earlier prefix-union argument. In the case R=Rc this is an actual reduction-number result; in general Rc may exceed R.

Author-level analytic results, no new original-problem count. Pointwise lifting in the unrestricted ternary case is genuinely false at R (see A33's exact [Q=11 obstruction](phase11-generator-lift-obstruction-agent33.md)); the theorem here concerns n>=4 or the stated cutoff/phase sector, not that obstruction. Independent review and scoped priority check requested.

## 1. The exact residual configuration

Suppose a socle at k>=Rc has every active pure direction blocked. Put m=n-2 and E=Q-(4n-5)-(k-Rc). By the preceding theorem, E>=3. Assume E=3.

Section 4 of the preceding proof excluded the single-strip case and all double-overrun cases at E=3. Thus there are both left and right intermediates, exact signed gaps C=X,D=Y, and, exchanging the columns and reversing counts if necessary, the first step from L has first/second count gaps (3,2), the final step to W has gaps (2,4), and C<D<3C/2. In this orientation Q continues to denote the smaller of the two relative orders, so C,D>=Q>=4m+6. All available strip excess is used: the left chain has a>=1 intermediate blockers and span 2a+1, the right chain has b>=1 intermediate blockers and span 2b+2, a+b=m. Every subsequent left first-count gap equals two; every earlier right second-count gap equals two. The surplus eta and all unspent budgets vanish. All blocker counts are positive in both columns, so all no-drop inequalities from the preceding proof apply. The notation c_i and q_i below denotes the cap and quotient, respectively, and the exceptional row at each blocker has c_i=q_i+1.

Normalize column weights by d: write u_i,v_i for the normalized weights (so each column sums to one), and use normalized residuals rho_i in [0,1). At every chosen blocker,

$$ \rho_i+u_i<1,\qquad \rho_i+v_i<1. $$

At adjacent steps with first increase p and second decrease r, the horizontal meet-cap drop of the later blocker has total at most p-1, and the vertical meet-cap drop of the earlier blocker at most r-1. Thus the first vertical budget (r=2) is entirely spent on L's exceptional row: every other row has zero vertical drop, hence 2v_i<1. Likewise the final horizontal budget (p=2) is entirely spent on W's exceptional row, hence 2u_i<1 on every other row. These follow directly from the ceiling formula when the cap at the meet and the relevant endpoint coincide.

For left intermediate rows i put B_i=q_i-c_i(L); for right rows put B_i=q_i-c_i(W). All B_i>=0. As in the preceding proof, their sums B_L,B_R satisfy B_L<=1,B_R<=2. The exact signed gap makes C u_i-D v_i an integer, equal to c_i(W)-c_i(L). In particular

$$ C u_i-D v_i\le B_i \quad\text{for left rows},\qquad D v_i-C u_i\le B_i \quad\text{for right rows}. $$

If a right intermediate has distance h (number of adjacent steps) from W, then its total second gap is 2h+2 and first gap at least 2h. Its exceptional cap exceeds its cap at W by B_i+1. The residual identity and its zero-drop bound give

$$ (2h+1)v_i>2h u_i+B_i. $$

The strict signed slope argument of the preceding proof applies to this pair (not just the nearest pair): because D v_i-C u_i<=B_i and the total second gap minus one is at most D, it yields 2hD<(2h+1)C. Explicitly, if the reverse inequality held, multiplying the no-drop inequality by C would contradict the signed cap bound, using C>0 and 2h+1<=D.

## 2. All right deficits vanish

Suppose B_i>=1 for a right row. From the no-drop inequality and the signed bound,

$$ B_i\ge D v_i-C u_i > \left(D-\frac{(2h+1)C}{2h}\right)v_i +\frac{C B_i}{2h}. $$

The parenthesis is negative by the strict slope. Since v_i<1/2 by the initial tight vertical budget, the right side is strictly greater than

$$ \frac{D-C}{2}+\frac{C(2B_i-1)}{4h}>B_i. $$

Indeed D>C, C>=4m+6>4h (h<=b<=m-1), and 2B_i-1>=B_i. Contradiction. Thus B_R=0.

If b>=2, consider any nonlast right intermediate and its immediate successor. This step has second gap two and first gap at least two. The earlier exceptional row loses at least one cap unit. The residual identity and zero-drop bound at that earlier blocker therefore give v_i>2u_i. Since D>C, it follows D v_i-C u_i>0, contrary to B_i=0. So b=1.

## 3. At most two left intermediates

For the first left row, the first step (3,2) and zero-drop at its exceptional state give 2u_i>2v_i+B_i. But u_i<1/2 by the final tight horizontal budget. Hence B_i=0.

Every later left intermediate has an incoming step with first gap two, second gap at least two, and a positive exceptional cap increase. Zero-drop gives u_i>2v_i. As D<3C/2<2C, the signed integer C u_i-D v_i is strictly positive and thus at least one. Its signed bound forces B_i>=1. Since B_L<=1, there is at most one such later intermediate. Consequently a is one or two, and if a=2 then B_L=1. The only possible dimensions are n=4 (m=2,a=b=1) and n=5 (m=3,a=2,b=1).

## 4. Contradict the remaining mass

Let j be the sole right intermediate label and w the W label. Set A=C u_j-D v_j and B=C u_w-D v_w. By exact signed gaps and the gain equality at L, the sum is

$$ A+B=C-2m-1-B_L-B_R. $$

This is the mirror of the mass identity in Section 3 of the preceding note (eta=0). To see it directly, the total deficit over nonexceptional rows at L is C-2m-2. Subtract the left deficits B_L and compare the two remaining caps to their W values, one exceptional and the other with deficit B_R.

For j, the final step gives 3v_j>2u_j. Consequently

$$ A<(C-2D/3)u_j, \qquad 0<C-2D/3<C/3. $$

The final tight horizontal budget gives u_j<1/2, so A<C/6. If the first step spends no horizontal cap budget on j, it instead gives u_j<1/3 and A<C/9. If the first step spends no horizontal budget on w, then u_w<1/3, hence B<C/3.

**Five rows.** The second left row has B_i=1, so its cap must increase by two between L and its exceptional state. Its immediate incoming step has horizontal budget one; the first step must therefore spend at least one unit on this second left row. Since the first left row also uses one unit, all first horizontal budget two is spent. Neither j nor w receives any, giving A+B<4C/9. But the mass identity says A+B=C-8, and C>=4m+6=18; contradiction.

**Four rows.** The first left row consumes one unit of the first horizontal budget two. If w receives none of the remaining budget, then A+B<C/6+C/3=C/2, contradicting A+B=C-5 and C>=14. Otherwise w receives one unit, j none. The initial vertical budget is spent entirely on L, so the w cap rises exactly one across the first step. Its residual identity is

$$ \rho_w(M)=\rho_w(L)+1-3u_w+2v_w, $$

where M is the first left intermediate. Nonnegative rho_w(M) and rho_w(L)+u_w<1 give 4u_w<2+2v_w. Since D>C, B<C/2+(C/2-D)v_w<=C/2. As j received no horizontal budget, A<C/9. Thus A+B<11C/18, incompatible with A+B=C-5 for C>=14.

All exact E=3 possibilities are excluded. Therefore complete blocking requires E>=4, giving the first theorem and the sharpened polynomial threshold.

## 5. Phase-aware cutoff sector

The cyclic saturated-rectangle classification in [Agent 78's rectangle-overlap note](rectangle-overlap-agent78.md) applies unchanged to the arbitrary-support ascent minimum rectangle and identical-support descent minimum rectangle of A6. It is a purely cyclic argument, using allowed endpoint block rectangles, saturated a+b=g, and absence of an inward signed relation except the unique corner. For completeness, here is a short route that uses the interior-corner lemma of [marked descent](same-support-marked-descent-agent6.md).

Write the block endpoint indices as (a0,b),(a,b0), with I=a-a0,J=b-b0 positive. In a saturated rectangle all monotone trunks from (0,0) to (a0,b0), followed by the two straight arms, have g+1 vertices, exhausting the cyclic group with only the leaves colliding. If both trunk directions occur, interchanging an adjacent U,V step changes only one vertex and forces U=V. Then uniqueness of the signed relation gives I=J=1.

If a0=0,b0>0 and I=a>=2, take instead the monotone path to (a,b0) which first steps horizontally once, then vertically b0 times, then horizontally a-1 times; take the purely vertical path to (0,b). Their union has g+1+b0 vertices. A cross collision must have first-coordinate difference at least I and second-coordinate difference at least J, by the inward transfer exclusion (a smaller difference in either coordinate would fit the actual gap). Hence its first difference is I; the second must be J because V has order g and b<g. There is only one point on the first path with first coordinate I, so there is at most one collision. This contradicts the group size. The mirror handles b0=0,a0>0. Thus a nonempty one-direction trunk with U!=V forces a=1 or b=1.

Finally when a0=b0=0, the interior-corner argument gives U+V=0: the block (1,1) cannot be allowed, because it lies off the surjective arm path and any collision with an arm would be comparable or a strictly smaller signed relation. Its only possible nonempty unsigned zero-sum subpair is (1,1), since neither generator is zero.

This is A78's classification, with a different counting proof for the one-direction trunk and the existing interior-corner lemma for the empty trunk. If alpha,beta<g, neither a nor b can equal g-1. Thus the saturated alternatives a=1 or b=1 (with a+b=g) are impossible. If U=V, then alpha,beta each belong to {1,g}, by the signed-axis cutoff definition: before g, the same positive multiplier appears on both sides, so componentwise comparison is independent of it. With both cutoffs <g, a,b positive are impossible. Under U!=-V this excludes all saturated rectangles.

Consequently any fully blocked ascent rectangle satisfies a+b<=g-1, giving S+T<=Rc and k<=Rc-2n+1 by the earlier staircase inequality. Every positive power above that admits pure lift. In the identical-support descent problem at k>Rc, a single maximal augmentation witness already implies k<=R; otherwise the signed transfer rules out a+b>=g+1, the classification rules out equality, and k<=S+T+1-m'<=Rc-1 for m'>=2 maximal witnesses. This contradiction proves pure descent above Rc and full defect stabilization from Rc.

For an unbounded example with identical support and genuinely nontrivial cutoffs, take g=11, P=Q+1, Q>=2, d=11PQ,

    u=Q*(7,1,3,11*(P-1)),
    v=P*(1,8,2,11*(Q-1)).

Their orders are 11P,11Q by their normalized coordinates containing a one; their common subgroup has order 11 since Pu=7Qv modulo d (and gcd(P,Q)=1). The phase is 7, inverse 8 modulo 11. The minimum and maximum of (Pu_i)/(Qv_i) are 1/8 and 7. The first signed u cutoff is 8: writing U=7V, the minimum of [7i]_11/i for i<11 is 1/8, first attained at 8. The first v cutoff is 7 by the reverse extreme. Thus alpha+beta=15>g+1, so the saturated case was not excluded by the ordinary clipped triangle alone. The irreducible block staircase consists of the axes (a<=7,b<=6) and the interior a<=2,b<=3, by checking prefix maxima of [7i]_11. Hence R=8P+Q-2, whereas Rc=8P+4Q-2. This illustrates both the unlimited Q and the limitation that Rc need not equal R. No exact-R claim for this family is made here.

## 6. Verification scope

[ExactThreeSlack6.lean](../sims/ExactThreeSlack6.lean) contains eleven denominator-cleared scalar lemmas, including the right-deficit vanishing, one-unit left deficits, the four/five-row mass contradictions. All compile locally under Lean 4.36.0-rc2 with Std only and reported standard axioms only. The cyclic counting, ideal/cap interpretation, and strip geometry are analytic, not claimed formalized end to end. The phase classification is credited to A78 and the interior-corner input to the preceding A6 theorem; its use for arbitrary-support ascent and identical-support two-sided stabilization at clipped Rc is the new consequence.
