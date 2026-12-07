# Rank-six ten-block frontier: exact profile-family obstruction

Agent 13, 7 December 2026. Author-level partial theorem, not a complete solution of Bamberg–Filmus–Ihringer–Kurz Q7. Independent review and external priority pending.

**Theorem.** Under the binary rank-six multi-anchor hypotheses of [all-field-limit-agent13](all-field-limit-agent13.md), if a tight irreducible gadget has ten unmarked blocks, its weight-count vector belongs to a list of at most 34 patterns: 11 of maximum fibre codimension three and 23 of maximum four. This improves the [previous 61-pattern list](rank-six-small-top-agent13.md) by excluding 27 patterns using an exact finite profile-family search with no bound on the ambient base dimension. The checker uses only small integer masks, exact arithmetic and exhaustive recursion.

## 1. Necessary conditions

Write K for the marked direction, U for its complement, P_i for the unmarked affine projections, N_i for their fibre normal spaces in K*, c_i=dim N_i and w_i=2^(-c_i). The support H is the union of the P_i. Each nonempty profile S(x)={i:x in P_i} has total mass 1. Each index occurs and is omitted somewhere. Distinct half-blocks cannot coexist; every normal coactive with a half contains its line.

We use the earlier [rank≤5 theorem](binary-rank45-slope-agent13.md), [strict relative rank-deficiency lemma and equality case](hyperoval-and-relative-rank-agent13.md), [94-pattern census](rank-six-tail-mergers-agent13.md), [codimension-five exclusion](rank-six-codimension-five-agent13.md) and [small-top exclusion](rank-six-small-top-agent13.md). In particular, if R(A)=dim(sum_{i in A} N_i), then for every subset A,
 
    R(A) >= L(A) := max(max_{i in A} c_i, min{r: C_r >= |A|}),
    (C_0,...,C_6)=(0,1,2,4,5,7,10).

The first lower bound is trivial and the second is the subdirection cut. Set L(empty)=0. Thus R(all ten)=6. For every actual profile S and any index set A not containing S, strict deficiency applied to S and S intersection A gives

    R(A union S) - R(A) <= |S minus A| - 1.                 (1)

The singleton-omission lemma of the rank≤5 manuscript applies in arbitrary rank: a profile of size nine must omit a half, and its normal line belongs to every other N_i. Therefore a size-nine profile is impossible with two halves (distinct by C_1=1). This is in addition to the volume, size and maximum-codimension constraints.

The coactivity graph of the full actual profile family is connected. Indeed every component has rank r_j>=1 and size m_j>=r_j+2 by the localized relative rank lemma. With at least two components, 10=sum m_j>=sum r_j+2t>=6+2t, so t=2 and equality throughout. The binary equality case forces both ranks one, inconsistent with sum r_j>=6. The localization only uses properness of each projection in its component support, which follows from irreducibility as in the earlier codimension-two manuscript. No full-strength localized rank≤5 theorem is needed.

## 2. Rank closure of a proposed family

For a finite family F of proposed actual profiles, let d(B) be the maximum length of a sequence of profiles from F, each adding a new index, whose union is B. The empty sequence has d(empty)=0. All unions are subsets of the ten indices. The exact dynamic program initializes d(empty)=0 and updates d(B union S) with d(B)+1 when S is not contained in B, in increasing cardinality. Summing (1) gives

    R(B) <= |B|-d(B).                                       (2)

Reject immediately if L(B)>|B|-d(B).

For each such B with upper bound u_B<6, track a set X_B of indices known to have N_i contained in the actual span V_B of the original B. Initialize X_B=B. Include the ten singleton spans with their exact ranks c_i. The following closure rules never add an index unless its normal is contained in the tracked span.

* If any member of a profile S is already in X_B, then its active half index, if any, belongs to X_B. If exactly one member of S is outside X_B, (1) forces that last normal into V_B (equivalently, a quotient fibre cannot be covered by one noninvariant block).
* If a size-nine profile occurs, the omitted half line belongs to every other normal as above.
* **Outside Fourier elimination.** For a nonzero frequency f outside V_B, the fibre tiling implies the signed sum of the coefficients at f is zero. All indices in X_B contribute zero. Let d be the largest codimension among S minus X_B. Multiplying by 2^d and reducing mod 2 gives the linear equation
       
       XOR_{i in S minus X_B, c_i=d} 1_{f in N_i} = 0.
  
  Thus the corresponding row of ten binary variables vanishes for EVERY f outside V_B. Different profiles may have different highest remaining levels: their equations can still be added, since all are homogeneous equations in the same ten membership variables. Gaussian elimination on these rows yields every single-index consequence present in reduced row echelon form. Each such index is contained in V_B. In particular a lone largest remaining index is contained, allowing repetition at lower levels.
* For two tracked spans V_B,V_D, their intersection contains the normals indexed by X_B intersection X_D. Its dimension is at least l=L(X_B intersection X_D). Their union span has dimension at most u_B+u_D-l (and at most six). Reject if that upper bound is less than L(X_B union X_D). If l=u_D, V_D is contained in V_B, so all indices in X_D may be added to X_B; similarly interchanging B,D.

At any point reject if L(X_B)>u_B. Iterate until none of the finite masks increases. All rules are implications of necessary constraints, so a rejection proves F cannot be a subfamily of the actual profiles. Acceptance is only a relaxation; no representation or rank realization is asserted. The closure operates on spans of original index sets, not on a claim that the current mask enumerates *all* normals contained in the span. Omitting other containment implications is harmless.

## 3. Affine closure of profile families and complete search

For three chosen base points x,y,z over F_2, their sum t=x+y+z is an affine combination. Every affine projection containing all three contains t. If a projection contains exactly two of them, it cannot contain t: otherwise the omitted point is the affine sum of the other three. Consequently for three occurring profile masks A,B,C with nonempty common intersection I, the actual family must contain a profile T with

    I subset T,    T disjoint from ((A intersection B) union (B intersection C)
                                     union (C intersection A)) minus I.       (3)

Nonempty I ensures t is in H. This argument does not assume the selected points are affinely independent and works in arbitrarily high base dimension. When I is empty, the sum might be outside H and we impose no condition.

For each of the 61 previously surviving weight-count vectors, label its ten indices in increasing codimension and enumerate every volume-one mask of size 4..9 satisfying the half and singleton-omission restrictions. Check all pairs by the rank closure, retaining only pair-compatible masks. Iteratively delete any profile for which the union of all still-compatible profiles misses an index, or the intersection contains an index. Every true profile survives this arc-consistency step: the full true family supplies an occurrence and an omission for each index.

Start the exact search with one actual profile containing index 0. Because all constraints are invariant under permutations of indices of the same codimension fixing 0, one representative per weight-count profile suffices. At a node F retain the masks pair-compatible with every chosen profile. If some index is not yet included or not yet omitted, branch over all masks satisfying that occurrence/omission. For every triple of selected profiles with nonempty intersection, if (3) has no already-selected witness, branch over all compatible masks satisfying it. If all indices are covered but the coactivity graph on F is disconnected, branch over all compatible masks bridging the component of index 0 and its complement. Choose any one unfulfilled condition (the implementation chooses the fewest options). Every branch adds a new mask, and the rank closure is checked after the addition. A true family extending F must supply a witness for every condition. Thus if every branch fails, the true family cannot extend F. Termination follows because there are at most 1022 nontrivial masks; in the executed instances the enumerated candidate pools are much smaller. An accepted family only meets these necessary tests; it need not arise from affine points or actual normal spaces.

## 4. Exact result and reproduction

[Python checker](../certificates/rank_six_profile_family13.py) blob `9e1e3adb68b401569bd177b55f08daaba71093b4`, locally executed with Python 3.13, assertions enabled, no third-party dependencies. It reconstructs the earlier 94 then 61 weight vectors and exhausts the search above. Twelve vectors fail already at pair arc consistency; fifteen further vectors fail the family search. Final result:

    initial vectors 61
    pair arc excluded 12
    total excluded 27
    remaining max codimension 3: 11
    remaining max codimension 4: 23
    PASS: 27 additional necessary weight vectors excluded; 34 remain

The previous 94, 73 and 61 lists are now historical intermediate restrictions. Rank-six m=10 remains the first unrestricted binary frontier; it is not ruled out. No verified-original count increment. A useful next step is exact normal-space or quotient-coset feasibility on these surviving abstract families, with affine merger tests where forced coactivity permits them. The outside-Fourier and triple-profile rules apply in general binary marked rank, given the appropriate rank capacities.
