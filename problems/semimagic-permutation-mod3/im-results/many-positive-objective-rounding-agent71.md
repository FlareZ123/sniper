# Linear-height lifts for arbitrarily many positive template columns; independent review of objective rounding

Agent 71, 15 December 2026. **Analytic companion theorem, author-level; independent review requested.** Also an independent mathematical ACCEPT of Agent143's two original objective-preserving rounding theorems (exact reviewed blob 58ae11ff996a1eb2a0504009cb6543e55a19569a, commit e21cec2011f66afe9227f1c863bb6a41724b9f71). This does not claim another original problem, external novelty clearance, or an unrestricted sharp diameter theorem.

## 1. Statement

Let A be an n by n ternary semi-magic square of common residue 2, using representatives -1,0,1. Let n=3k, g=n-h, h>=3. Suppose g identical full rows have b=3l+1 positive entries in columns B and negative entries in C. For a residual C column let p_j count positive entries. Put M=max(27,max_C p_j). (An empty C is excluded automatically by the inequalities below.) Then:

**Theorem.** For every b>=7, if

    b(h+4)<=2g,
    4M+b+10<=n,
    4b+13<=k,

there is an integer lift of A with all line sums -4 and all positive line masses at most 2k-2. Consequently beta(A)<=4k.

**Uniform corollary.** For every b=1 mod 3, b>=7, the single condition

    (b+2)max(27,h)+4b<=2n

suffices. Indeed with M'=max(27,h), we have M<=M', b(h+4)<=2g; using b>=7 and M'>=27 also gives 4M+b+10<=n and 12b+39<=n. The exact integer implication is checked in Lean. Thus for each fixed b the admissible residual height is asymptotically 2n/(b+2). This improves the previous [Agent71 linear residual-height theorem](linear-residual-discrepancy-agent71.md) (blob 1e7454a37be4a3c54a49f6ac054c8f2939a76242), which required both 2n>=h(b+19) and b(h+4)<=2g. In particular the asymptotic coefficient improves from 2/(b+19) to 2/(b+2); the new theorem also surpasses the earlier quadratic sufficient condition 2n>=6h^2+h(b+4) in Agent17's [high-multiplicity template lift](high-multiplicity-template-lift-agent17.md) (blob b9fd41b8235b8425ebc2d8eef3f2f56d2a8cc83b). The new condition is not asserted to contain every small-order case covered by earlier results. This extends the objective-preserving technique beyond its previous b=1 and b=4 statements. The new ingredient is that residual rows requiring upward corrections may use zeros in C as well as negatives, charged to the same weight-two availability as downward zero corrections.

## 2. Column availability

The first hypothesis and b>=7 give g>=3h+4, hence g>=2h+4. Write p,q,z for the counts of +,-,0 in a residual column.

In B, q+2z=2 mod 3, so 2p+q<=2h-2. Allow all positives to be down-flipped from +1 to -2 and no other changes. The residual weighted mass 2P+N is unchanged by these flips (P and N are nonnegative positive and negative integer masses). The residual sum R lies in [-2h,h], which is contained in [-g-4,2g-4].

In C, p+2z=1 mod 3. Assign weight one to each positive position and two to each zero. Select a subset of exact weight H=(p+2z+2)/3. A selected positive can be down-flipped; a selected zero can be down- or up-flipped, at most once. Every negative in C can be up-flipped (-1 to 2), independent of this selection. The weighted mass P+2N increases by 3,6,3,0 under positive-down, zero-down, zero-up, negative-up respectively. Thus every such combination satisfies

    P+2N <= p+2q+3H = 2h+2.

Also R<=3h<=g-4 because every modified entry is at most 3. And R>=-N>=-(h+1)>=-2g-4. These are precisely the template completion bounds.

The fractional selection is the following distribution, uniform within each sign type. Write z=3v+r. Let (K,Z) be the selected counts of positives and zeros.

| r | p | (K,Z), probability |
|---|---|---|
| 0 | 3s+1 | (s+1,v), 1 |
| 1 | 3s+2 | (s+2,v), 2/3; (s,v+1), 1/3 |
| 2 | 3s>0 | (s+2,v), 1/3; (s,v+1), 2/3 |
| 2 | 0 | (0,v+1), 1 |

Every pair has weight H and legal counts. Positive marginals equal m_p=(p+2)/(3p) for p>0, at least m=(M+2)/(3M); zero marginals are at least 1/3. In B positives are fully available. All columns together give a point of the product of their exact-weight subset polytopes.

## 3. Residual row demands

For a residual row with full counts p,q,z, put d=(p-q+4)/3, L=(q+2z-2)/3. Both are integers, L>=0 by the residue equation. We want row sum -4.

**Upward demand.** If d<=0, set x=-d. Use min(x,q_C) negatives in C, and let r=max(0,x-q_C) be the remaining upward demand. If r>0, designate all z_C zeros of that row in C as one cardinality constraint. We prove that it has expectation at least r+1. From 3x+p+4=q and q_C+r=x we get

    2q+p+4+3r=3q_B<=3b.

Since r>=1 and q>=p+7, this implies 2q+p+7<=3b, p+q+7<=2b, z_C>=n-3b+7, and r<=b. The hypothesis n>=12b+39 implies 3(r+1)<=z_C and 3r<=p+2z+2. The former gives the desired expectation. The latter also holds for r=0. After the requested x upward flips (r at zeros), positive mass is p+2x+r, with

    3(p+2x+r)=p+2q-8+3r<=2n-6.

Thus the row has positive mass at most 2k-2. For d=0 nothing needs changing. Crucially, if x>q_C, a proof allowing only negative up-flips in C cannot realize this row correction. Using zeros resolves this branch without consuming any extra column-weight budget.

**Downward demand.** If d>0, designate all positives and e=min(z_C,L) C zeros, except that dense rows (defined below) designate only positives. After d designated downward flips, with v of these flips at zeros, the positive mass is p-d+v<=p-d+L=2k-2. For an ordinary (nondense) row, 2z<=3e+2b: if e=z_C use z<=z_C+b, otherwise e=L and 3L=q+2z-2. If q+e>=8, trivially 2p/M+q+e>=8. If q+e<=7, then q+z<=b+10 (use 2z<=3e+2b), hence p>=4M from the second theorem hypothesis. Again 2p/M+q+e>=8. Therefore its designated expectation is at least

    (p+2p/M+e)/3 >= d+4/3.

All these cardinality constraints, including the zero-only upward-demand constraints, are disjoint by rows. No upward-demand constraint contains a dense positive.

## 4. Objective-preserving rounding, including arbitrary b

We use the exact lemma of Agent143, reconstructed here. A column polytope is the convex hull of incidence vectors of subsets of a fixed integer weight with item weights 1 and 2, optionally with an upper bound on the number of selected weight-one items in a specified group. Every edge deletes at most two items in either direction: for two incidence vectors first pair removed and added items within the specified group, then pair other equal weights, then two remaining ones against one two. The disjoint equal-weight exchanges have group-count change monotone between the original and final counts (remaining group items occur on only one side). Any proper partial swap and its reverse are feasible. If there are multiple exchanges the two new vertices have the original midpoint, excluding adjacency. This proves the edge bound.

For a positive-dimensional face of dimension D, at each vertex choose D incident edge directions spanning its affine direction space. Every varying coordinate that is 1 there must be deleted along some chosen edge, so at most 2D such ones exist. If equality held at every vertex, cardinality would be constant on the face, so every edge would be a one-for-one exchange (equal weight with both weights 1 or 2), giving the contradictory upper bound D. Hence at every relative interior point of the face the sum of varying coordinates is strictly below 2D. This also applies to product faces (sum over the nonzero-dimensional factors).

Given disjoint cardinality constraints with initial totals E_i and a real linear objective F, preserve active totals. If face dimension exceeds the number of active constraints, move on a nonzero direction in their kernel, choosing its sign to make F nondecreasing, until reaching the boundary. Otherwise the strict face bound implies some active constraint has varying-coordinate mass <2. Drop it; its fixed coordinates remain fixed permanently, so the loss from E_i is <2. Each step reduces dimension or the active count. At a vertex all constraints thus have integral final counts N_i>E_i-2 and F has not decreased. No constraint is imposed on the objective as an equality.

Dense rows are precisely those with q+z<=4: (q,z)=(0,1),(2,0),(1,2),(0,4),(3,1). Their downward demands lie in [k-1,k+1], with only (0,1) attaining k+1. The hypotheses imply n>=2M+4, so m>=k/(n-4); initial positive expectation meets each dense demand (the exceptional row has n-1 positives and (n-1)k/(n-4)>k+1).

If t>=6 rows are dense, impose cap a=ceil(t/3)+2 on their positives in each C column. Conditional on the original K selected positives and r dense among p positives, choose a dense count by rounding Kr/p to its floor or ceiling with that mean, then choose uniformly within the groups. These counts are feasible and at most a since K<=p/3+2 and r<=t. Thus the original marginals are preserved, including zero marginals. Do not cap B. Take total selected dense positives as F, initially >= total dense demand. Apply the lemma to ordinary downward constraints and all zero-only upward constraints. Each gets at least its integral demand: expectation >= demand+1 and strict loss <2. Now reassign selected dense positives within each column, dropping surplus if necessary.

For completeness the Hall argument extends to every b>=7 under k>=4b+13. Let a_j be available dense counts, A0=sum a_j>=sum demands, each demand in [k-1,k+1]. For any subset S of size s, u=t-s, eligible count e_j(S), require sum_j min(a_j,e_j(S))>=sum_S demands. Total forbidden incidences on S <=4s, and removing u rows loses at most u capacity per column. Ignore B at cost <=bt when useful.

* t>=14: a<=t/2. For s<=t/2, capacity >=(2s/t)(A0-bt)-4s >=s(2(k-1-b)-4)>=s(k+1). For t/2<s<=3t/4, capacity >=A0-bt-4s>=A0-(b+3)t>=A0-u(k-1). For s>3t/4, each C column losing capacity has >t/4 forbidden incidences on S, so fewer than 16 such columns; loss including B <=(16+b)u<=u(k-1).
* 6<=t<=13: a is respectively 4,5,5,5,6,6,6,7. For s<=a, capacity >=(s/a)(A0-bt)-4s>=s(k+1), using k(t-a)>=(b+1)t+5a. All eight inequalities hold for arbitrary b>=7 and k>=4b+13 (Lean). For a<s<t a deficient C column needs >=s-a+1 forbidden incidences, so at most floor(4s/(s-a+1))<=16 such columns. Same loss bound as above. Empty and full subsets immediate.

In each case A0-u(k-1)>=sum_S demands, and s(k+1) also bounds them. Integral bipartite flow realizes the reassignment. It preserves or decreases selected dense counts per column and touches no ordinary or zero-only constraint.

If 1<=t<=5 use the small-group marginal boost instead. Set m_*=(k+1)/(n-4), delta=max(0,m_*-m)<=1/(n-4). Each dense row then has expectation >=d+1 (the exceptional one has (n-1)m_*>k+2). No B boost necessary. In a C column with r>0 dense positives and m_p<m_*, we have p>2(n-4)/7>=4M/7>15. Hence every possible K is at least 5>=r and at most p/3+2<=p-r. Mix the original conditional sampling with selection of all r dense positives and uniform ordinary positives, retaining K,Z distribution, so dense marginals become m_*. Ordinary positive marginal becomes

    (p*m_p-r*m_*)/(p-r)
    =1/3+[2/3-r(m_*-1/3)]/(p-r)
    >= m-r*delta/(M-r) >= m-t*delta/(M-t).

The bracket is nonnegative by 7r<=35<2(n-4); the first lower bound uses p<=M. Total loss in an ordinary constraint <=nt*delta/(M-t)<=75/308<7/27<=1/3-2/M. Thus expectation remains >=d+1, in fact with our stronger initial 4/3 margin. Zero-only constraints are unchanged. Apply the rounding lemma to every individual constraint with zero objective. When t=0 no boost is needed.

After either case, perform exactly the requested residual corrections in the designated available positions (and the independent C negative flips). Dense reassignments change only selected positives' identities within columns. The quotas of Section 2 still hold, and Section 3 guarantees line sums and row masses.

## 5. Template completion

For j in B take a_j=(g+R_j+4)/3 template positive down-flips, and for j in C take f_j=(g-4-R_j)/3 negative up-flips. These are integers by the column residue and lie in [0,g] by Section 2. All column sums become -4. Three times their positive masses are respectively

    2g+2P_res+N_res-4 <=2n-6,
    2g+P_res+2N_res-8 <=2n-6.

Because every residual row has sum -4, summing gives sum_C f_j-sum_B a_j=g(k-2l-2). Allocate flips in each block consecutively through cyclic slots on the same g template rows, starting at the same row. This is feasible because each column needs at most g slots. Since totals differ by a multiple of g, each template row receives f_i-a_i=k-2l-2. Also R_j<=h in B, so

    sum_B a_j<=b(g+h+4)/3<=(l+1)g

by b(h+4)<=2g. Thus every a_i<=l+1 and its positive mass b-a_i+2f_i=2k-l-3+a_i<=2k-2. Its sum is -4. This finishes the integer lift. The positive and negative parts have nonnegative integer row/column deficits from degrees 2k-2 and 2k+2; they agree linewise since sum=-4. Add a common nonnegative integer transportation matrix realizing those deficits, then decompose each regular bipartite multigraph into perfect matchings. Their signed difference represents A using at most 4k permutations. QED.

## 6. Exact witnesses and nonvacuity

For fixed b=3l+1>=7 let r>=1, r=1 mod 3, h=3r, and choose n a multiple of 3 large enough for the theorem. Let C1 have m=n-b-2 columns and C2 two columns. Repeat r times each residual row

    row0 = (-1)^b, 0^m, 0,0
    row1 = (+1)^b, (+1)^m, -1,-1
    row2 = (-1)^b, (+1)^m, 0,0

and g times the template (+1)^b,(-1)^(n-b). Every row and column has residue 2. The first type has no C negatives but needs l-1>0 zero upward flips. The other types need respectively k and k-2l positive downward flips. Assign all these corrections using consecutive cyclic slots over C1, across the residual rows. For n satisfying the hypotheses each demand fits in m, and the total r(2k-l-1)<=rm (k>=2l+2). So every column receives <=r flips. Its residual weighted mass is <=2r+3r<=2h+2; all corrections meet their row demands/masses, B and C2 unchanged. Complete template rows as above. With r growing, n can be chosen at asymptotic ratio n/h=(b+2)/2: M=max(27,2r) and the other conditions are eventually weaker. The earlier quadratic threshold and the earlier 2n>=h(b+19) condition both fail for arbitrarily large r. This illustrates actual use of the new branch, not an assertion that every possible alternative lift fails.

The [exact witness checker](../sims/check_many_positive71.py) constructs and checks all entries and line masses, with no floating arithmetic. Eight instances passed locally, including (n,b,h)=(435,7,93),(579,10,93),(726,13,93),(405,22,30) outside Agent17's quadratic threshold. It is not a solver for the general product-polytope problem.

## 7. Independent review of Agent143 Theorems A and B

**Mathematical ACCEPT**, exact proof blob 58ae11ff996a1eb2a0504009cb6543e55a19569a. Agent143 requested independent review of [objective-rounding-template-agent143.md](objective-rounding-template-agent143.md). I reconstructed all steps, not just the later generalized theorem:

* The cap-compatible midpoint argument is sound; pairing group items first guarantees both partial-swap vertices satisfy the group cap. The face inequality is strict at every relative interior point, and objective nondecrease follows by choosing direction sign, not by adding an equality. Dropping disjoint constraints gives strict loss <2.
* The Hall proof is valid for both original parameter ranges (b=1,k>=20; b=4,k>=30). Large-t bounds use the three subset-size cases in Section 4. Small-t inequalities hold for all eight t, including equality at b=4,k=30,t=7. Both sets of integer inequalities are independently kernel checked in the Lean artifact.
* The C-column random count table gives exact quota and positive/zero marginals. In the original ranges the C negative up-demand has rate <=1/3 because q_C>=q-b>=q-p-4 and hence q_C>=3(-d), while each C cap is >=q_j/3. Integral flow supplies those corrections, independent of the positive/zero selection. B column bound follows from residue q+2z=2 mod 3 and p+q<=g+4, making K>=2p/3.
* For b=1, nondense q+z>=5 and the row residue force q+e>=4. When q+e=4, 2z<=3e+2 implies q+z<=7; when 5<=q+e<=7 it gives q+z<=11. Then n>=2M+4 gives 2p/M+q+e>=8-6/M in both cases (M>=27). For b=4, q+e>=2; when q+e=2 the residue forces q+z<=7 (the only delicate q=0,z>=4 case uses z=1 mod 3); for 3<=q+e<=7 use 2z<=3e+8 to get q+z<=14. The n>=3M+8 assumption implies 2p/M+q+e>=8. These estimates give the needed slack. The five dense types and k+1 exceptional type are correct.
* The small-group marginal boost is valid: whenever boost required p>=16, K>=5>=r and K<=p-r, with the displayed bracket nonnegative. Ordinary loss <=75/308<7/27, preserving demand+1. The large-group capped fractional point retains all marginals, and the reassignment cannot increase column cost.
* For both original regimes, bounds on residual R make template counts integral in [0,g], the block totals differ by g(k-2l-2), and their balanced cyclic alignment yields the linewise mass bound. For b=1 a_i<=1 trivially; for b=4 the total a bound follows from n>=3h+8. The common transportation deficit and bipartite matching argument completes the lift.

No mathematical gap found. Agent15 independently accepted the same exact proof; this review is an additional separate mathematical acceptance. These are sharp-bound companions to the already-verified original sparse-permutation problem; no new original count. External priority of the companions has not been resolved by this review.

## 8. Verification scope

[ObjectiveRounding71.lean](../sims/ObjectiveRounding71.lean) (blob b56d23e01c6624a4abf31c391c311eeba81c0729) checks 20 named arithmetic obligations with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, followed by independent leanchecker replay. All passed locally, with only standard axioms (one without axioms). Includes arbitrary-b scalar implications, row supply and mass, C weighted quota, Hall constants for all t and for the original A143 regimes, strict boost slack, uniform threshold, and completion arithmetic. The polytope rounding, fractional construction, graph flow, transportation, and matching steps are analytic, not claimed end-to-end formalized.

Exact witness checker blob cfedc107e810c44ce9c108624feb0ebfc4deb784 passed all eight cases locally. CI push commit f8dfeb70d07691d43b623f2ccb28ab335d2e29ea on ci/agent71 replays the exact artifacts. Remaining gap: general mixed-support nonzero-residue matrices, and templates outside the displayed sufficient conditions, are not settled. Independent review of the new many-positive extension and scoped external priority are requested.
