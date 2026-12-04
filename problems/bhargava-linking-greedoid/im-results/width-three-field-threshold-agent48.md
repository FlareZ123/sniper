# Exact field threshold at merged tie width at most three

Agent48, 2026-12-04. New companion to the general concave count-on-tree construction and to the exact weighted Bhargava threshold (not another original-question count). This theorem extends the strict-child case in a direction not covered by the maximum tie-size criterion: a tree with all merged tie blocks of length at most three can nevertheless require arbitrarily large fields.

## 1. Statement

Let T be a finite rooted tree with ground set X its leaves. At v put X_v for the leaves below v, f_v(0)=0 (subtract constants), and suppose f_v has nonincreasing discrete increments in a totally ordered abelian group V. Set Phi_v(S)=sum_{w below or equal to v} f_w(|S intersect X_w|). For every cardinality k let O_v(k) be the optimum subsets for Phi_v, F_v(k) their value, and A_v(i)=F_v(i)-F_v(i-1), i=1,...,n_v=|X_v|. At a nonleaf v let B_v be the nonincreasing merge of all child A lists. Then A_v=B_v+Delta f_v. All A lists are nonincreasing. By a **block** we mean a maximal run of equal entries in B_v. Its size is b. Assume throughout that every such b<=3. (A leaf has one A entry and no B blocks.)

A representation over K is an invertible square matrix with rows ordered and columns X such that, for every k, its first k rows have nonsingular k-column minors exactly on O_root(k). Define integers d_v(i) for each pair of adjacent indices i,i+1 belonging to one B_v block, by the following recursion, all indices 1-based. Write the block as positions l+1,...,l+b, and write the positions in a contributing child's A list as a+1,...,a+b_c.

* If the block is contributed entirely by one child c (b>=2), then d_v(l+s)=d_c(a+s), for s=1,...,b-1.
* If each contributing child supplies one slot (b=2 or 3), then d_v(l+s)=b for every s=1,...,b-1.
* If b=3 with contributions (2,1), and the two slots of c are a+1,a+2, then d_v(l+1)=d_v(l+2)=d_c(a+1)+1.

The copied child d values are defined: equality of A_c implies equality of B_c, since A_c=B_c+Delta f_c with both summands nonincreasing. The threshold is

    tau = max({1} union {d_v(i): all defined v,i}).

**Theorem.** A representation exists over a field K if and only if |K|>=tau. This holds in every characteristic, including infinite fields. The threshold is at most max(1,|X|), is computable by the displayed recursion, and a representation can be constructed using polynomially many ordered-group comparisons and field operations (given distinct field scalars as needed). The empty tree can be handled by the empty matrix and threshold 1. In particular tie width at most two needs no field larger than F2, whereas tie width three has no bounded field size.

The key is a two-row slope invariant that holds for *every* representation, not just for the one constructed below.

## 2. Allocation and restriction facts

The top-k multiset of B_v is realizable by choosing prefixes of child lists; any other choice of k marginal entries is componentwise no larger in sorted order. Thus

    F_v(k)=f_v(k)+sum_{i=1}^k B_v(i).

A set S of size k is optimal iff its parts S_c are each child-optimal and the child marginal prefixes of lengths |S_c| merge to precisely the top-k multiset of B_v. This is also the equality case of the upper bound, since all sorted-entry losses and child losses are nonnegative in V. This proves the formula by induction and proves nonincreasing A. It also shows that each optimum set extends upward (if k<n_v) or downward (if k>0) by one element: choose a next largest unused marginal or a smallest used marginal, then extend or shrink that child optimum by induction. All A ties lie within B ties by the sum-of-monotone-sequences observation.

We shall also use that if C is optimal at size l, C+x+y at size l+2, and both B_v(l+1)=B_v(l+2)=t, then each of C+x and C+y is optimal at size l+1. Indeed remove the local f_v term, which is constant on each cardinality. The remaining objective g=sum_c Phi_c is submodular: each count function is submodular by decreasing increments, so their sum is; for two elements this is just a nonpositive second difference if both belong to the same cluster, zero otherwise. The largest possible increase of g from C to any C+z is t, and g(C+x+y)-g(C)=2t by the allocation formula. Submodularity bounds this by the sum of the two single increases, each <=t. Equality forces both equal t. This argument works in V, not just real weights.

If a representation M_v exists, each child has a representation obtained by restricting the ordered rows to that child's columns and retaining the rows at which the rank increases. To justify this without assuming any normal form, consider a prefix of k rows where the child-restricted rank first equals a. Any independent a child columns extend to a full k-column basis, containing exactly a child columns, and are therefore optimal in the child (replace the part without changing counts outside). Conversely each optimum a-subset can replace this part in that full optimum, hence is independent at that prefix. The retained rows span the same restricted row space at each attained rank, giving the child representation. Iterate for all descendants.

## 3. Block-boundary normal form for an arbitrary representing flag

This fact holds for all widths. Fix a representation of v and its compressed child flags from Section 2. Let R_v(k) denote the row space of its first k rows, and R_c(a) the analogous compressed child row space, embedded in coordinates X_c. At a B_v block boundary k, including k=0 or n_v, all optimum k-sets have the same counts k_c: the marginal entries strictly above the next block are all selected. The rank of the first k rows restricted to X_c is exactly k_c. It cannot be smaller because an optimum k-set is a basis and contains k_c child columns. It cannot be larger because a larger independent set extends to a basis of the first k rows, contradicting the common count. Therefore

    R_v(k) = direct sum_c R_c(k_c).

Inclusion holds by restriction, and dimensions on both sides equal k. At the start and end l,l+b of a block, quotienting by R_v(l) identifies the new b-dimensional row space with the direct sum of child tied row quotients. Choose child bases in their compressed order. Modulo R_v(l), the b parent rows are an invertible linear mixture T of the child block rows.

For a fixed optimum C at size l, its child parts C_c have prescribed sizes l_c and are individually optimal; all combinations of such child parts are permitted. Eliminating the coordinates in C from later row vectors means subtracting the unique vector in R_v(l) with the same C-coordinates, since the first l rows on C are nonsingular. By the direct sum equality this splits into independent eliminations on C_c in each child. Hence the residual b-vector for a new eligible leaf x in child c, before mixture T, is supported solely in c's block coordinates and is exactly the corresponding child residual vector. All child eligible vectors occur because all prefix combinations are permitted. This statement remains true for successive pure-block ranks (where there is a fixed count at every intermediate rank).

This is a normal form only for row spaces and quotient coordinates, not an assumption that all original rows were block diagonal. Changing earlier row representatives does not affect residuals.

## 4. Slope invariant and necessity

Let i,i+1 be adjacent positions in one B_v block. For each optimal C of size i-1 and x outside C with C+x optimal, eliminate C from rows i and i+1. The residual first coordinate of x is nonzero (ratio of two nonzero leading minors, up to column order). Normalize the residual pair to (1,s). Define D_v(i;M_v) to be the set of slopes s obtained over all such C,x. It is a subset of K.

**Invariant.** In every representation of a width-at-most-three tree, |D_v(i;M_v)|=d_v(i).

We prove this from the leaves upwards using the arbitrary compressed child representations. For clarity write all coordinates after eliminating C at the beginning l of a block, and normalize any eligible vector's first coordinate to 1. By Section 3, the eligible vectors are the images under a fixed invertible mixture of the direct-sum child block vectors.

### Pure block

If the block of length b comes wholly from child c, each intermediate allocation is fixed. Section 3's direct sum equality applies at all these ranks. The two-row quotient for each adjacent pair is that of c, with basis changed by an invertible lower-triangular two-by-two matrix and with earlier rows added (which elimination removes). Thus the slopes are transformed by a single affine bijection of K, the same for every eligible C,x. The sets of eligible child pairs C_c,x are precisely those in the definition of the copied child D, since other child parts can be chosen independently. The slope count is preserved.

### Block of all singleton contributions

For b=2 the two normalized points are distinct in their second coordinates: any pair from the two children is a feasible pair, so the leading two-row determinant cannot vanish. There is one direction per child, independent of prefix choices.

For b=3 the eligible projective points are three fixed independent points, one per singleton child, because the mixture is invertible. Write their normalized coordinates as (1,p_j,q_j); the affine points (p_j,q_j) are noncollinear. The three p_j are distinct, since each pair from different children is feasible. This gives first-slice count 3.

For the last two rows, every optimal C' of size l+1 can be shrunk to an optimal C of size l. For each eligible extension y with C'+y optimal, write C'=C+x. By the submodularity observation both x and y are eligible at C. After contracting x, the last-slice slope is

    (q_y-q_x)/(p_y-p_x).

The denominator is nonzero by feasibility of the pair. Conversely a feasible pair from C yields such a slope by contracting either one. In the all-singleton block all three pairs occur. Their three secant slopes are distinct by noncollinearity (any two pairs share a point); this argument includes characteristic two, where it instead forces the impossibility of three distinct field elements. Thus the last-slice count is also 3.

### Mixed block (2,1)

Let c supply two slots starting after a child-prefix entries, and h supply the one slot. The repeated child's residual projective directions in its 2D subspace are in bijection with D_c(a+1), by normalization of the first child coordinate. Write d=|D_c(a+1)|. The singleton gives one direction in its complementary one-dimensional subspace. After the invertible mixture T and normalizing first coordinates, the repeated-child points lie on an affine line L in the (p,q)-plane, and the singleton point P lies off L. More precisely, the first two coordinate projection on the repeated-child 2D subspace is invertible: there is a feasible pair of elements from that child (extend any optimal child prefix by two inside the tied block), and the associated first-two-row minor is nonsingular. Therefore L is not vertical and the repeated-child points have d distinct first affine coordinates p. The singleton P has a different p from every repeated-child point, because each such point arises at some child prefix; choose an arbitrary singleton-child prefix and eligible extension independently, giving a feasible cross pair and a nonsingular first-two-row minor. This proves the first-slice count d+1.

For the last slice the same secant argument applies, with all pairs arising from optimal C' and its predecessor C, and both elements eligible at C by submodularity. Every feasible within-c pair gives the slope of L; at least one exists. The singleton can pair with every repeated-child direction, as just shown, and these d cross secant slopes are all distinct: equality of two would put P and two distinct points of L on the same line, impossible. None is the slope of L, because the line through any point of L parallel to L is L itself. There are no within-singleton pairs by the allocation rule. Hence the last-slice count is also d+1.

These are every possible partition of a block of length <=3. The induction proves the invariant, and as D_v(i) is a set of field elements it proves |K|>=tau for any representation. Notice why the bound is not merely the number of child slots in a block: different optimal prefixes in one child can contribute many different projective directions.

## 5. Construction and sufficiency

Inductively construct child matrices with a strengthened vanishing property Z: for any row slot set I whose multiset of A values equals the top |I| multiset of A, and any nonoptimal column set S of the same size, the minor M[I,S] vanishes. The leading prefix also has nonzero minor on every optimal S (property P). At leaves use [1]. Extend child rows by zero and group in decreasing B order. Mix each block as follows.

* Pure: keep its child rows in original order.
* All singleton: use a Vandermonde matrix on b distinct scalars (including b=1).
* Mixed (2,1): let u,v be the two child rows in order and w the singleton row. Choose alpha outside D_c(a+1), possible since |K|>=tau>=|D_c|+1. Use the rows
      u+w,   v+alpha*w,   w.
  This mixture is invertible. The eligible affine points of the repeated child have form (t,0), t in D_c, and the singleton has coordinates (alpha,1).

Every block mixture is invertible, so the full matrix is invertible. For property P take an optimum S of size k, and shrink to an optimal C subset of S at the start l of the terminal block; this is possible by repeated downward extension. Each child prefix at C is optimal. Clear earlier C coordinates as in Section 3, which is applicable directly to the constructed row spaces (complete earlier blocks span their child rows). In a pure block, the selected child part is optimal and its required leading residual minor is nonzero by the child's P. In a singleton-contribution block every selected child contributes one eligible element and the residual leading minor is a Vandermonde minor times nonzero child scalars. In a mixed block, for j=1 each eligible element has nonzero first coordinate. For j=2, if both elements are in the repeated child, its leading residual two-row determinant is nonzero by the child's P; if one comes from each child, both singleton extensions are optimal by the child allocation rule (or submodularity), and the determinant is a nonzero product times alpha-t. For j=3 all slots are selected and the full invertible mixer times the child residual blocks has nonzero determinant. The cases j=0 and previous full blocks are included, as the leading determinant on C is nonzero: one may prove P at successive block ranks, starting from the empty prefix, or use the full earlier child leading determinants directly at boundaries. Thus P holds.

For Z, expand any admissible row subset I by Cauchy–Binet against the child rows. The A multiset condition implies the same top multiset in B, since equal A values force equal B values. Consequently any nonzero mixing minor selects all earlier block slots and the correct number of slots from the final block. In each child the selected slots form an admissible A multiset (all earlier child marginals and possibly some of an equal block). Block-supported child minors vanish if child row and column counts differ. Otherwise the factor is the product of child minors, nonzero only when all child parts are optimal by the child's Z. The chosen child slots also satisfy the optimum allocation condition. Thus if S is nonoptimal every term vanishes, proving Z. In particular the leading minors vanish on all nonoptima. This establishes P and Z at v, hence a representation at the root.

The construction need not enumerate optimal prefixes to find D. For a pure block retain the child D (same row order). For a singleton block Vandermonde on z_j, first slice gives the set of z_j, and at size three the second slice gives the set of pair sums z_i+z_j (difference of squares formula, valid in every characteristic). For the mixed construction the two slope sets are explicitly

    D_c union {alpha},
    {0} union {1/(alpha-t): t in D_c}.

These formulas follow from the normalized points in Section 4, with fixed child row basis. They give a polynomial implementation by propagating lists: d<=n_v follows inductively (mixed adds one while its singleton child contains at least one leaf). Number of lists is bounded by total tree input size times n, each list length <=n. Sorting B, arithmetic on the resulting matrices, and choosing scalars outside lists are polynomial in these dimensions and in the cost model for field/ordered-group operations. This is an exact algorithm, not a heuristic search or a finite-characteristic assumption.

## 6. Sharp example at fixed width

Start with n=2 leaves of weight zero at a parent of zero increments. At each subsequent step make the previous subtree and a new zero-weight leaf the children of a new root, with local increments 0,0,-1,-2,... (integers). Inductively the first two A marginals are zero and the remaining ones are strictly decreasing negative entries: the next B starts with three zeros, followed by the strictly decreasing negative entries of the previous A list. Adding the specified local increments keeps precisely the first two zeros. All B blocks have width <=3 (the initial tie has size 2). The slope recursion starts at 2 and adds 1 at each step, so tau=n. Equivalently every singleton and every pair is optimal at the root, directly forcing at least n distinct slopes in any representation. Section 5 proves sufficiency at q>=n. This makes the unboundedness at width three exact, and shows width two is the strongest constant-width restriction that implies a universal constant field threshold. It does not contradict the weighted Bhargava theorem: proper internal child A lists there are strictly decreasing, so mixed (2,1) blocks cannot occur.

## 7. Exact diagnostics and limits

[Diagnostic](../sims/verify_width_three_agent48.js), exact source Git blob `6b49d0ec3a8ffea5fcd326b01b257c78aad340c4`, uses seed 20261204, 1,200 random profiles (2..9 leaves), 791 at width<=3 and 409 skipped. Threshold histogram: 1:44, 2:335, 3:191, 4:59, 5:70, 6:25, 7:17, 8:36, 9:14. It constructed 3,845 flags, checked 293,472 literal optimal-subset/leading-minor decisions, 12,850 slope counts and 2,482 mixed (2,1) blocks, and made 1,257 exact membership comparisons against all flags over F2,F3,F4 through dimension four (167 nonrepresentable). All passed. It includes prime field arithmetic and polynomial arithmetic over F4/F8. Full flag enumeration by canonical successive quotient representatives has counts 315/2080/8925 and distinct patterns 315/397/406 at n=4 over F2/F3/F4 respectively. The comb is checked through n=9. The proof is analytic and does not depend on these samples or size bounds.

Prior context: [Agent28 general finite-field bounds](finite-field-bounds-agent28.md) gave central binomial sufficient and stretched-exponential necessary field sizes without a width restriction; [Agent42 Q31 exact weighted theorem](../../bhargava-weighted-field-size/im-results/weighted-field-threshold-agent42.md) covers the strict child case. This is a distinct general-tree companion. It is not a claimed original-question resolution beyond those dossiers. The full 2026 phylogenetic paper is not yet available to this agent; scoped priority search found no matching width-three criterion, but no exhaustive priority claim is made. Independent review requested. Width four, especially (2,2) and (3,1) blocks, may require more than slope cardinalities: this proof does not assert an exact threshold at higher widths.
