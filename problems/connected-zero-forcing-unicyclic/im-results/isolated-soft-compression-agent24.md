# Mixed-root cycle compression: isolated soft roots

Agent 24, 2026-12-02, independent research. Companion to [general frontier algorithm](general-frontier-algorithm-agent24.md) and [all-hard/equal-singleton compression](general-maximal-frontier-agent24.md). This is an analytic dominance theorem, not a finite-enumeration conjecture. Independent review and external priority are pending; no new original-problem count.

## Statements

Use the earlier shallow satellite reduction, preserving order n, leaf count p and cycle length c. Call an occupied cycle root hard if it has at least two descendant leaves, soft otherwise. A soft root has just one terminal path. Write the occupied roots in cyclic order, with b_i bare vertices between roots i and i+1. Assume k>=3 occupied roots (the k<=2 theorem is already known).

1. If at least two runs b_i are positive and one of them lies between two hard roots, its entire length can be transferred to any other positive run, preserving every arm length, root order and root type, without decreasing any white-size coefficient.
2. If a soft root has two hard neighbors in the cyclic list of occupied roots, and both its incident runs are positive, merge them onto either incident edge. This also preserves all the above parameters and weakly dominates.
3. **If no two soft roots are adjacent in the cyclic list, all bare vertices can be concentrated into one run.** Any originally positive run touching a soft root can be the final run; if none does, any originally positive run can be used. This is valid for unequal soft path lengths, arbitrary hard root weights, and satellites. Hence every globally maximal value represented by this root-pattern class has a consecutive-root, bounded-spread representative, using the earlier transfer theorem. Its exact restricted frontier is obtainable from O_p(n) candidates, not an n-dimensional gap/arm search.
4. More generally, suppose there is at least one hard and one soft root; let s be the soft count, q the number of cyclic soft blocks and q1 the number of singleton soft blocks. There is a dominance-cofinal family with at most max(1,s+q-q1) positive runs. At a fixed root pattern with r terminal parents, this improves the earlier candidate bound from O_p(n^(k+r-1)) to O_p(n^(max(1,s+q-q1)+r-1)). Global compression for soft blocks of length >=2 remains open.

All comparisons below are coefficientwise in the white-size variable x. At each soft root i, its unmarked/marked weights are A_i=U_(ell_i-1), B_i=x^ell_i, P_i=A_i+B_i, where U_j=1+x+...+x^j. Crucially B_i<=x A_i. Fix the marked status of each hard root. Every hard root is mandatory blue; its (nonnegative) off-cycle weight, including satellite factors, can be multiplied back after the comparison. Sum over hard masks at the end. No order comparison between hard-root weights is needed.

## 1. Gap counting and deleting a hard-hard run

The suffix-mask criterion in the earlier manuscript says that the initially white cycle vertices form an empty gap or a contiguous interval of length at most c-2, avoiding mandatory roots. The marks in its closed interval (white gap and its two blue endpoints) must occupy at most two consecutive positions. A soft root in a nonempty gap must be marked. Thus at most two occupied roots can be inside any gap, and if two then they are soft and adjacent on the actual cycle.

Let G(b)=sum_(m=1)^b (b-m+1)x^m and L_b=U_(b-1) for b>=1. The no-interior-occupied-root contribution of a positive run of length b is G(b) times the complete off-cycle weight, minus x^b times the weight of the masks marking both endpoints. For zero runs there is no such contribution. For a,b>=1,

    G(a+b)-G(a)-G(b) = x^2 L_a L_b.                 (1)

This counts the intervals crossing the join in a concatenation of the runs; in particular it contains x^(a+b) with coefficient 1.

Consider a hard-hard donor run of length a and a different positive recipient run of length b. No gap containing an interior occupied root can enter the donor run, since it would have to contain a hard endpoint. Lengthening the recipient does not decrease the number of legal gaps containing an interior occupied root, even for each fixed marked mask: if a gap extends into the recipient run, preserve its interior occupied roots and its extent from the endpoint it contains. The recipient has positive length both before and after the move, so both of its endpoints cannot be inside such a gap. If the old extent reached the other occupied root as a blue endpoint, the new endpoint is bare instead, only removing a possible mark. All other gap extents and endpoint marks are unchanged. The map is injective by the interior-root set and extents; no old gap can have length c-1 and the new length is unchanged. Deleting the donor cannot change marks or distances within the closed interval of these gaps.

For gaps with no interior occupied root, (1) covers the sole possible new negative term, namely x^(a+b) times the indicator that both recipient endpoints are marked. The two old subtractive terms are gains. The empty gap is unaffected. This proves statement 1 even before averaging over soft masks.

## 2. Merging at an isolated soft root

Let the isolated soft root have neighboring hard marks l,r in {0,1}; abbreviate its A,B,P as above. Other soft choices and all hard weights may be factored out. Write w=B/P merely as a bookkeeping symbol: inequalities below are interpreted after multiplication by P. With left and right positive run lengths a,b, the contributions involving the two runs are

    G(a)+G(b) - w(l x^a+r x^b)
      + x w (U_a-l x^a)(U_b-r x^b).               (2)

The last term chooses the interior soft root (one white cycle vertex), and an extent into each neighboring bare run. If a marked hard endpoint is reached across a positive run, its distance from the interior mark is at least two, hence forbidden. No other occupied root can be in this gap. When both extents reach the hard neighbors, the two endpoints are distinct since k>=3, and there are at least two blue vertices. Thus (2) is exact even at k=3.

Move the right run onto the left (a+b,0). Its corresponding contribution is

    G(a+b) - w l x^(a+b)
      + x w (U_(a+b)-l x^(a+b)).

The right hard neighbor, now adjacent to the soft root, may be marked, but no marked hard endpoint across the left positive run can occur in a valid gap. No other soft interior gap is changed because the neighboring roots are hard.

Use U_a U_b-U_(a+b)=x L_a L_b. Subtract (2) from the new expression and simplify exactly to

    (1-w)x^2 L_a L_b
      + w l x^a U_(b-1)
      + w r x^b [1+x(U_a-l x^a)].                 (3)

All terms are nonnegative after multiplication by P. Reversing left/right proves the other direction. This proves statement 2 regardless of other soft blocks.

## 3. Combining runs at different isolated soft roots

Suppose now every soft root is isolated. By Section 2 make at most one incident run positive at each soft root, preserving a desired positive target if it is incident to a soft root. If there are positive soft-incident runs, remove all hard-hard runs by Section 1 using any such target; otherwise Section 1 alone completes the concentration.

Fix hard marks again. For an isolated soft root, compare its contribution with no positive incident run versus one of length b>=1 on the side with hard mark l; let r be the other hard mark. The zero-run baseline for its interior gap is x w(1-lr), since both marked endpoints at distance two are forbidden together. The extra contribution when introducing the positive run, including the no-interior-occupied-root gaps in it, is

    G(b)+w K_b(l,r),
    K_b(l,r)=x^2 U_(b-1)-l(1+x)x^b+x l r.          (4)

Every other soft root has its own separate contribution of the same kind; although hard neighbors may be shared, their statuses are fixed. Formula (4) follows by replacing the interior-gap count by x w(U_b-l x^b) and subtracting the new double-mark penalty l w x^b.

Two properties suffice:

* K_b is coefficientwise nondecreasing for b>=1. For l=0 it is x^2 U_(b-1). For l=1, K_1=-x(1-r) and for b>=2 it is x^2+...+x^(b-1)+xr (the sum is empty at b=2).
* For every b>=1, B K_b<=P x^2 U_(b-1). If l=0 this uses B<=P. If l=1,b=1 the left side is nonpositive. Otherwise K_b<=x U_(b-2), so B K_b<=x^2 A U_(b-2)<=P x^2 U_(b-1). Here we use B<=x A, the essential compensation for changing the full/partial status of an unequal soft arm.

Take distinct isolated soft roots with positive incident lengths a,b, move b onto the first. Relative to the unchanged zero-run baseline, the difference, with w_i=B_i/P_i and w_j=B_j/P_j, is exactly

    x^2 L_a L_b
      + w_i[K_(a+b)(l_i,r_i)-K_a(l_i,r_i)]
      - w_j K_b(l_j,r_j).                         (5)

Multiply by P_i P_j (and the other nonnegative factors). The second term is nonnegative by monotonicity. The first term covers the last because L_a>=1 and the second property gives w_j K_b<=x^2 L_b after multiplication. Consequently any such merge dominates. Iterate keeping the prescribed recipient; all hard masks are handled simultaneously, and the final root order and arm lengths are unchanged. This establishes statement 3, for arbitrary unequal path lengths and hard-root configurations.

## 4. General cofinal reduction and limits

Statements 1 and 2 can be applied for any mixed cyclic root pattern, not just independent soft roots. If more than one positive run remains, eliminate all hard-hard positive runs and retain at most one positive incident edge at each isolated soft root. A nontrivial soft block of t>=2 has t+1 incident edges; a singleton block has at most one remaining positive run. Their edge sets are disjoint, giving the bound s+q-q1. If no soft-incident positive run remains, concentrate onto the unique hard-hard run. The all-hard case is covered by the earlier theorem.

For each of finitely many fixed-p root/parent patterns choose the positive-edge subset; there are at most T=max(1,s+q-q1) positive run lengths and r total terminal-parent lengths. The vertex-count equation leaves at most T+r-1 free integer variables, proving statement 4. In the independent-soft class, use the general bounded-spread theorem after concentration to get O_p(n) candidates. These transformations preserve the cyclic sequence of root types and allow the same exact maximal filtering. If a globally maximal graph is in the class, its dominating consecutive representative has the same polynomial. Satellites are allowed throughout; no satellite promotion across a soft-root edge is asserted.

This does not prove arbitrary unequal all-soft compression or all mixed patterns with nontrivial soft blocks. In particular it would be incorrect to claim the general consecutive-only algorithm is now complete. The [literal mask replay](../sims/isolated_soft_compression_agent24.py) checks a stronger coefficient cone (all fixed hard masks and all subset monomials after x A_i=B_i+H_i), with 7,460 isolated target comparisons / 223,144 cone coefficients and 1,918 arbitrary-pattern local moves / 135,480 coefficients. These are diagnostics; Sections 1–4 are the proof.
