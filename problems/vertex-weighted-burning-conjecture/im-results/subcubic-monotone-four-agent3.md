# All monotone four-radius cover budgets for subcubic graphs

Agent 3, 2026-12-06. Author-level companion theorem; independent review and external priority pending; no additional original count.

## Theorem

Let a,b,c,d be nonnegative integers with a>=b>=c>=d. Every connected graph G of maximum degree at most three and order n<=a+3b+5c+7d admits a cover by at most a,b,c,d ordinary balls of radii 0,1,2,3 respectively. This threshold is sharp for every budget: a path of order a+3b+5c+7d+1 cannot be covered because one radius-r ball on a path has at most 2r+1 vertices.

This strictly extends the [mixed four-radius weighted theorem](subcubic-mixed-four-agent3.md) (equal a=b=c), and the [monotone three-radius theorem](subcubic-monotone-three-agent3.md) (d=0). It applies to arbitrary monotone multiplicities, not merely those arising from uniform weighted burning. The prior exact weighted threshold through B=4W and ceiling guarantee through n=16W remain unchanged. The theorem does not establish any higher-radius endpoint or resolve the original unrestricted weighted conjecture.

## 1. Reduction to three column types

A connected graph has a spanning tree whose degrees are no larger, and covering that tree suffices. If n<=a-b, use only singletons. Otherwise delete a-b leaves one at a time, maintaining a nonempty connected tree of maximum degree at most three. Reserve a-b radius-zero balls for these deleted vertices. It remains to cover a tree of order at most 4b+5c+7d with counts (b,b,c,d).

Write x=b-c, y=c-d, z=d. All are nonnegative, the remaining counts are
    (x+y+z, x+y+z, y+z, z),
and their path capacity is 4x+9y+16z. A column of type m=4,9,16 contributes one ball of each radius from zero to 1,2,3 respectively. We prove that any such three-column budget of capacity at least the order covers every connected subcubic tree.

## 2. A joint partition with 31 retained shapes

Use the rooted unordered binary tree convention of the [four-radius endpoint proof](subcubic-four-radius-agent3.md): a leaf is (), and a root with children t,u is the sorted tuple (t,u). Root the spanning tree at a leaf, so every node has at most two children. Start with the explicit 28 retained shapes from that proof. Add exactly
    (((),), ((((),),), (((),),)))
    ((), (((),), ((),)))
    ((), ((), (((),), ((),))))
of orders 10,7,9. The first appeared in the previous mixed theorem. The latter two are needed here for simultaneous smaller-radius budgets: for example a seven-vertex block of the second shape plus a singleton obstructs the disconnected equal two-radius certificate for the older partition.

The resulting set R has 31 members of order at most 13. Let G consist of every binary-root composition with zero, one or two children in R, excluding R itself. It has 497 members, maximum order 27. Process the tree bottom-up, closing any such composition that is not retained and returning the retained remainder otherwise. This partitions the tree into connected G-blocks and an empty or R-type final remainder. If the latter is the rooted two-vertex path and a G-block exists, join that remainder to an adjacent G-block, as in the endpoint proof. The global root is a leaf, so the resulting component has shape ((t,),) with t in G. The lone tree P2 is trivial for every nonzero column budget. Hence the final component is empty or belongs to
    T=(R minus the rooted P2) union {((t,),): t in G}.
There are 527 distinct nonempty T-shapes, of order at most 29. We will prove the stronger allocation statement for an arbitrary finite multiset of G-blocks and at most one T-component, without using any edge between those pieces.

Let P(t) be the Pareto frontier of exact cover count vectors of t for radii 0,1,2,3. We reuse the exact local incoming-prefix/outgoing-emission DP of the endpoint proof. For completeness, with incoming prefix p>=-1, a root chosen radius r>=-1 and child emissions e_i>=-1, the child prefix is max(-1,p-1,r-1,max_{j!=i}(e_j-2)), root emission max(-1,r,max_i(e_i-1)), and the root is covered iff p>=0 or r>=0 or some e_i>=1. Every external center reaches precisely a prefix through the child root; outgoing emission depends only on actual internal centers. Induction therefore gives all feasible cover counts, with Pareto pruning valid for upper budgets. For a lower-radius pure column, restrict to profiles with all later coordinates zero; this does not remove any necessary nondominated restricted profile.

## 3. Exact pure allocations on this partition

For each m=4,9,16 and corresponding number k=2,3,4 of active radii, write component order s=mh+r and translate its restricted k-coordinate menu by -h+L in every coordinate, where L=floor(29/m). This ensures nonnegative coordinates. Every residue-zero closed block can use its baseline h in every active radius, as checked directly. Remove all such blocks. Group remaining closed menus by residue and final menus by residue, including shifted zero for the empty remainder.

For menus P,Q, P dominates Q if every q in Q is coordinatewise at least one p in P. Replace each residue group by its hardest menus, retaining no menu which dominates another distinct one. The checker verifies every original menu dominates a retained one. Their common sufficient menu is the Pareto frontier of the intersection of upward closures, computed by componentwise maxima and Pareto pruning. A feasible common allocation covers every actual choice.

Partition the closed residues into minimal nonempty zero-sum submultisets modulo m and a zero-sum-free remainder. The former have length at most m and latter less than m by prefix sums. For a bundle of length h0 with residue sum S divisible by m, the common shifted budget per active radius is L*h0+S/m. For a zero-sum-free sequence of length h0 plus final residue r, use L*(h0+1)+ceil((S+r)/m). Restoring the per-component baselines and undoing the shifts sums exactly to ceil(total order/m). Enumerate nondecreasing residue sequences using a bitmask of all subset sums modulo m. A newly formed zero-sum is minimal exactly when the whole new sequence sums to zero (otherwise stop that branch); prior prefixes were zero-free. This is exhaustive.

The array D[b1,...,b_(k-1)] is the minimum radius-zero count using at most the indexed other-radius counts; it starts zero. Appending a profile p takes the elementwise minimum of p0+D[b1-p1,...] over nonnegative indices, using 999 as infeasible. For a sequence failing the common menu test, refine all actual hardest-menu assignments in nondecreasing index order among equal residues. Fix each actual hardest final menu (or zero in a bundle); given an exact prefix array A and common sufficient suffix array D, the budget w in every coordinate succeeds if the minimum of A[u]+D[(w,...,w)-u] is <=w. This certifies the whole suffix branch. If it fails, branch on every next hardest menu; at an actual leaf there is no conservative approximation. All leaves pass.

Exact local outputs on the joint partition:

| m | hardest closed/final | zero-free | bundles | final tests | common failures | refinement nodes/pruned |
|---|---:|---:|---:|---:|---:|---:|
| 4 | 8/6 | 10 | 6 | 40 | 9 | 39/31 |
| 9 | 35/17 | 285 | 118 | 2565 | 279 | 1996/1616 |
| 16 | 128/87 | 7236 | 2134 | 115776 | 2007 | 77030/66019 |

This proves all three pure allocation theorems for arbitrary numbers of columns and the same disconnected-block model.

## 4. Finite reduction for mixed columns

Induct on x+y+z. For any positive column count u of capacity m, if a nonempty submultiset of closed blocks has total order s divisible by m with s<=m*u, remove it using the pure theorem with s/m columns. Decrease u by s/m; the capacity inequality persists. If any count becomes zero, keep the same induction with the remaining active column types. The final component is never removed.

Assume no such removal is possible. If some u>=28 and there are at least m closed blocks, order any m of them. Two of their m+1 prefix sums agree modulo m, so a nonempty submultiset has size divisible by m and size at most 27m<=mu, contradiction. Otherwise there are at most m-1 closed blocks, giving total order <=27(m-1)+29=27m+2<=28m<=mu (since m>=4). The pure theorem then suffices. Thus all irreducible active counts lie between 1 and 27 inclusive. Unlike the sharper earlier two-column bound of 26, this uniform bound needs no special treatment of the repaired remainder.

It remains to check the four possible sets of at least two active capacities: (4,9), (4,16), (9,16), (4,9,16). For each, enumerate all nondecreasing closed-block order multisets, with an ordinary (not modular) subset-sum bitmask initially containing just zero. Appending order s replaces B by B union (B shifted left by s). For capacity m, if B has smallest positive multiple a<=27m, irreducibility forces the corresponding upper count <=a/m-1. Set each upper bound initially 27 and update by these inequalities. If any upper bound falls below one or the current closed-block order exceeds the sum of maximal active capacities, discard the branch. All prefixes of an irreducible multiset satisfy these restrictions, and its total order is bounded, so the traversal is finite and exhaustive.

At every node, and for every possible final-component order r (including zero), put N=closed order+r. Every positive active budget dominating a componentwise minimal budget is covered if the latter is covered. For a given active set M of capacities, let C=sum(m*u_m). A componentwise minimal feasible budget with every u_m positive has N<=C<N+min(M), unless decreasing a count from 1 to 0 is required; that decrease gives a smaller active set already covered by induction on the number of active types. Thus it suffices to check budgets with N<=C<N+min(M), including all possible active sets. More explicitly, choose all but the last active count within their positive upper bounds, then choose the last as ceil((N-partial capacity)/m_last). Require this to be between 1 and its upper bound, and require C<N+min(M). Every budget either contains a smaller-active-set feasible budget or can be reduced coordinatewise to a positive budget satisfying this condition. This is exactly the finite enumeration performed.

## 5. Mixed certificate

For each actual closed-block order keep the hardest cover menus H and their common sufficient menu C; for each possible final order keep J and its common sufficient menu D. There are 151 hardest closed and 216 hardest final menus. The minimum radius-zero count array is now indexed by the three other radii, with rectangular shape (w+1,v+1,z+1) for w=x+y+z and v=y+z. The appending recurrence is unchanged. For the common pass the dimensions use the current upper counts; when they decrease we slice the array, which preserves every remaining at-most state. Each enumerated budget checks the required final profile and minimum radius-zero count against w. For every common failure, fix each hardest final menu and refine actual hardest closed menus exactly as in Section 3, with prefix/suffix split using the rectangular target (w,v,z). The checked predicate is min(A[u]+D[(w,v,z)-u])<=w. At an actual leaf, a failure would be a genuine forest allocation obstruction. None occurred.

| Active capacities | Order-multiset nodes | Common tests | Common failures | Refined nodes | Certified subtrees |
|---|---:|---:|---:|---:|---:|
| 4,9 | 6694 | 267634 | 284 | 2618 | 2317 |
| 4,16 | 35370 | 1045410 | 201 | 1892 | 1659 |
| 9,16 | 35417 | 1390054 | 1960 | 24353 | 21668 |
| 4,9,16 | 54372 | 4498387 | 3270 | 35131 | 31134 |

All cases pass. The pure and mixed induction proves the column theorem for arbitrarily large counts. Section 1 finishes the asserted monotone theorem and the path obstruction establishes exactness.

## Reproduction and scope

[Consolidated checker](../sims/subcubic_monotone_four.py) exact blob `a33c839e17b69ab9675c65253bc839fab2b91e0b`; run alongside [subcubic_four_radius.py](../sims/subcubic_four_radius.py) exact blob `9564c140394a41abdd3347a1805e26aeded8e30e` and its dependency [subcubic_three_radius.py](../sims/subcubic_three_radius.py) `1806a2d16162dcd22d58419e3f1f5efb85b14bd9`. Local computations passed the pure and mixed certificates in the tables using separate prototype scripts; the consolidated source was transcribed from those routines and exact merged replay remains a separate verification step. NumPy stores exact int16 counts (feasible mixed budget w<=81, sentinel 999, pairwise sums <=1998 plus a bounded profile coordinate); Numba optionally accelerates the literal common checks. No floating-point LP, heuristic acceptance, or random sampling is used for this theorem. The local profile recurrence and finite-reduction logic are analytic; full graph formalization in Lean is not claimed.

The previous bounded literature comparison for repeated-radius and monotone subcubic thresholds did not find this exact stronger result; it is not a comprehensive novelty review. The original Conjecture 3.3 remains separately resolved negative on maximum-degree-four trees; arbitrary monotone four-radius positive coverage is a restricted companion, not a new original. Higher radii remain open.
