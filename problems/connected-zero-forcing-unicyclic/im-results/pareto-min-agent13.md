# Complete coefficientwise-minimal frontier of unicyclic connected zero-forcing polynomials

Agent 13, 2026-12-02. Companion theorem to Mukherjee–Ray v1 Problem 5.2, not an additional original-problem count. Independent review and scoped novelty of this new refinement pending. Uses the structural gap rule and sharp f2 identity in [review A](independent-review-and-coefficient-envelope-agent13.md).

## Result

Let G be a simple connected unicyclic graph on n vertices with p leaves. Write F_G(x)=sum_j f_j x^j for the polynomial in the number j of initially white vertices. Compare polynomials coefficientwise, padding by zero. A minimal polynomial means a Pareto-minimal element of the finite set of realizable polynomials, not necessarily a least element.

For p=0 the cycle is unique, and for p=1 the triangle lollipop is least, as in the original extrema solution. Suppose p>=2, n>=p+3. Put e=0 if n=p+3 and e=1 otherwise.

For p>=4 the **entire Pareto-minimal frontier** is obtained by taking the minimal elements of the following at most six coefficient vectors:

| Symbol | Leaf-group sizes on a triangle | Coefficients starting at f0 | Applicability |
|---|---|---|---|
| K | (p,0,0) | (1,p+2,2p) | all p>=2 |
| Q | (p-1,1,0) | (1,p+1,2p,(p-1)(1+e)) | p>=3 |
| R | (p-2,2,0) | (1,p+1,3p-4,e(2p-4)) | p>=4 |
| T1 | (p-2,1,1) | (1,p,2p-1,3p-4,e(2p-4)) | p>=4 |
| T2 | (p-3,2,1) | (1,p,3p-6,3p-7,e(2p-6)) | p>=5 |
| S | (p-4,2,2) | (1,p,4p-12,4p-16) | p>=6 |

All extra vertices n-p-3 are placed on a common stem between the first (multileaf) group and its triangle root. For e=0 this is simply a star at the root. Entries after the displayed coefficients are zero.

Equivalently the exact frontier is:

| p | n=p+3 | n>p+3 |
|---|---|---|
| 4 | R,T1 | K,R,T1 |
| 5 | K,Q,R,T2 | K,Q,R,T2 |
| 6 | K,Q,R,T1,S | K,T1,S |
| 7,8 | K,Q,R,T1,T2,S | K,Q,R,T1,T2,S |
| >=9 | K,Q,R,T1,T2 | K,Q,R,T1,T2,S |

Thus for every p>=4 it stabilizes already at n=p+4, and there are at most six minimal polynomials, all with degree at most four.

For p=2 the two minimal elements are K and V=(1,3, followed by n-4 copies of 5, followed by 2). V is a triangle with paths of lengths 1,n-4 at distinct roots.
For p=3 there are exactly K,Q,V=(1,3,6, followed by n-6 copies of 8, followed by 7). V is a triangle with paths of lengths 1,1,n-5 at its three roots.

We classify polynomial values, not all isomorphism types attaining a minimal polynomial.

## Proof

### Preliminary structural facts

The selected cycle vertices form a nonempty interval of at least two vertices (possibly the whole cycle). Each selected root has an ancestor-closed blue rooted subtree. Each completely omitted child subtree is a path, and at most one child can be entirely omitted at a blue vertex. For a proper nonempty white cycle gap every omitted root has a path attachment, possibly empty. Mark the endpoints of the gap if they have an omitted child, and every interior root with a nonempty attachment. The gap can be colored iff its marked positions fit in two consecutive positions, since the advancing fronts stop at the first marks from either end. Afterward the omitted off-cycle paths are forced. These rules were independently reconstructed in review A.

Call a cycle root bare when its attachment is empty. Let b be their number and k=c-b the number of nonbare roots, where c is the cycle length. Let p_i be the leaf count at each nonbare root. Then k<=p and f1=p+b. Selecting the entire cycle allows one omitted leaf from each of any subset of nonbare components, so F>= product_i(1+p_i x). Every bare root together with any leaf can be omitted, giving f2>=pb. In particular b>=2 implies K<=F immediately. It remains to study b=0,1.

For a nonbare root i define P_i as the polynomial of admissible selections in its rooted attachment when the root is selected; B_i is the subpolynomial where the root has an omitted child, and A_i=P_i-B_i. The weights count omitted off-cycle vertices. Then P_i>=1+p_i x, A_i>=1; B_i has constant coefficient zero and linear coefficient d_i, the number of leaves attached directly to the root. Moreover

    [x²]P_i >= d_i (p_i-d_i),

since omitting one direct leaf and one nondirect leaf with different parents is allowed. A singleton attachment (p_i=1) is a path of length L>=1. Its P=H_L=1+x+...+x^L, B=x^L. A multileaf attachment cannot be entirely omitted.

For a single omitted root, all other roots remain selected; the two neighboring endpoints cannot both be marked. For any endpoint pair i,j the allowed polynomial is P_iP_j-B_iB_j=P_i A_j+A_i B_j, with nonnegative coefficients. For lower bounds we can simply count distinct-root single-leaf omissions, excluding the pair in which both endpoints have a leaf omitted. This rule also applies to a bare omitted root.

### Exactly one bare root, c>=4

Here k>=3. Write E_r for the elementary symmetric sums in the p_i and let i,j be the neighbors of the sole bare root. The full-cycle term contributes at least E_r to f_r. The bare-gap term contributes at least 1,p,E2-p_i p_j to f1,f2,f3, respectively, by the preceding rule. Hence

    f1=p+1, f2>=p+E2, f3>=E3+E2-p_i p_j>=E2,

because a third nonbare root has at least one leaf. If p>=4, partition the k positive groups into two collections each of total >=2: with a group >=2 choose it versus the rest (at least two leaves), and if all groups are singleton use two versus the rest. Then E2>=a(p-a)>=2(p-2) for the group total 2<=a<=p-2. Since c>=4 implies e=1, R<=F.

For p=3 we have k=3 and c=4, all three attachments singleton paths. The above bound is f2>=6, f3>=3. If any path has length >=2, the full-cycle term includes at least two extra triple-white selections (two white vertices on that path and one leaf on another). If all three paths have length one, omitting any one of their roots together with its leaf and one leaf at another selected root supplies at least two further triple-white selections (distinct from the bare-gap/full-cycle terms). Thus f3>=4, and Q<=F.

### No bare roots, c>=4

If the p_i can be partitioned into three collections each of total >=2, the product bound gives F>= (1+a x)(1+b' x)(1+d x), where a,b',d>=2 sum to p. This product dominates S: moving one unit from a smaller part >=3 to a largest part weakly decreases both its pair sum and its triple product, while preserving the total. Iteration leaves (p-4,2,2).

Such a partition exists whenever at least three groups are multileaf; whenever exactly two are multileaf (combine the at least two remaining singletons); whenever exactly one is multileaf and at least four others are singleton (split the latter into two groups); or whenever all are singleton and c>=6. The exceptions are c=4 with one multileaf group q>=2 and three singleton groups, and all-singleton c=4 or 5.

In the first exception p=q+3, the full-cycle term alone has f2>=3q+3, f3>=3q+1, f4>=q. The triangle T2 with groups (q,2,1) and e=1 has f2=3q+3, f3=3q+2, f4=2q. If any singleton path has length >=2, counting two white vertices on this path and up to two single-leaf omissions on the other roots adds at least q+2 to f3 and 2q+1 to f4. Otherwise omit a singleton root and its one leaf. At least q+2 single-leaf options and at least q+1 pair options on the remaining roots are allowed (the forbidden endpoint pair has weight either q or 1, subtracted from 2q+1). The corresponding gap contributes these counts to f3 and f4. Either way T2<=F.

For all-singleton c=5, the product (1+x)^5 already dominates T2 at p=5. For all-singleton c=4, T1 at p=4 is (1,4,7,8,4). If there is a path of length >=2, the full-cycle term has f2>=7, f3>=7, f4>=4. If there is also a length-one path, omitting it with its root supplies at least three more triple-white choices; if all four paths have length >=2 then the full-cycle bound for f3 is at least 16. If all paths have length one, each of two distinct singleton-root gaps contributes at least (1,3,2) in degrees 2,3,4 (the only disallowed pair is the pair of endpoint leaves). Added to (1+x)^4 these bounds dominate T1. This exhausts c>=4 and b=0.

### Triangles with one bare root and p>=3

There are two nonbare roots. If both have multileaf attachments of sizes a,b'>=2, put R0=P_a P_b. The exact polynomial is

    F=(1+x) R0 - x B_a B_b.

The first two nonconstant coefficients are at least p+1 and p+a b'. If e=0 all leaves are directly attached, and the cubic cancels exactly, giving (1,p+1,p+a b'). If e=1 at least one attachment, say a, has a nondirect leaf. Then

    [x³]R0 >= b' [x²]P_a >= b' d_a >= d_a d_b,

where the inequalities also hold when d_a=0. Consequently f3=[x²]R0+[x³]R0-d_a d_b>=a b'. Concentrating a,b' to (p-2,2) minimizes their product, so R<=F for either e.

If only one attachment is multileaf, write q=p-1, P,B for its polynomials, and L for the singleton path length. The three possible selected-cycle cases (whole, bare root omitted, singleton root omitted) give

    F=P U_L - B x^(L+1),  U_L=1+2x+...+2x^(L+1).

If e=0 this is exactly Q. If e=1 and L>=2, f1=p+1, f2>=2p and f3>=2+2q, since B has zero constant coefficient. If L=1 and e=1 the multileaf attachment has at least one nondirect leaf, so [x²]P>=d, where d=[x]B. Hence f3=2q+2[x²]P+[x³]P-d>=2q. These are Q's required bounds.

### Triangles with no bare roots and p>=4

If all three attachments are multileaf, no cycle root can be omitted. The product bound dominates S by the preceding elementary concentration argument.

If exactly two attachments are multileaf, with sizes a,b'>=2, and the remaining singleton path has length L, then

    F=R0 H_(L+1) - B_a B_b x^(L+1),   R0=P_a P_b.

We have f1=p, f2>=p+a b', f3>=p-1+a b'. If e=0, this is precisely (1,p,p+a b',p-1+a b'). If e=1 and L>=2 then f4>=a b' by the zero coefficients of B_a B_b in degrees 0,1. If L=1, at least one multileaf attachment has a nondirect leaf. As in the previous case, [x³]R0>=d_a d_b, and f4=[x²]R0+[x³]R0+[x⁴]R0-d_a d_b>=a b'. Concentrating (a,b') to (p-3,2) gives T2<=F.

If exactly one attachment is multileaf (size q=p-2), with P,B, and the singleton paths have lengths L,M, then

    F=P T - 2 B x^(L+M+1),
    T=H_(L+1) H_(M+1) - x^(L+M+2).

Here T starts with (1,2,3), and its cubic coefficient is >=2. Thus f1=p, f2>=2p-1, f3>=3p-4. If e=0 the result is exactly T1 (the quartic cancels). If e=1 and L+M>=3, the subtraction has degree >=5 and f4>=2q. If L=M=1, the multileaf attachment has a nondirect leaf, T=(1,2,3,2), and

    f4=2q+3[x²]P+2[x³]P+[x⁴]P-2d>=2q,

using [x²]P>=d. Therefore T1<=F.

### The two small leaf counts

For p=2 and b<=1 necessarily c=3, b=1, with two singleton paths of lengths a,b'>=1, a+b'=n-3=s. The exact polynomial is

    F=H_(a+1)H_(b'+1)+x H_a H_b' - x^(s+2)-x^(s+1).

For fixed total, balancing any two lengths weakly increases the product of their geometric sums: when v>=u+2,

    H_(u+1)H_(v-1)-H_u H_v = x^(u+1) H_(v-u-2).

Thus (1,s-1) minimizes F coefficientwise by reversing balancing moves. This gives V as stated. K and V are incomparable.

For p=3, the cases b>=2 and b=1 have already been handled. If b=0 then c=3, all attachments singleton paths a,b',d>=1 with s=a+b'+d=n-3. The exact polynomial is

    F=H_a H_b' H_d
      +x^(a+1)H_b' H_d+x^(b'+1)H_a H_d+x^(d+1)H_a H_b'
      -3x^(s+1)
     =H_d (H_(a+1)H_(b'+1)-x^(a+b'+2))
      +x^(d+1)H_a H_b' -3x^(s+1).

Holding d and a+b' fixed, the same balancing identity shows that transferring units toward the largest path weakly decreases F; repeat to obtain (1,1,s-2). Its coefficients give the stated V. K,Q,V are pairwise incomparable.

### Attainment and conclusion

The structural gap formulas directly give the displayed K,Q,R,T1,T2,S when the indicated groups of leaves have all extra vertices on the first multileaf stem: for e=0 the first root is marked exactly when a leaf is omitted there; for e=1 it never is. They also give the explicit V constructions. All candidates therefore are realizable on precisely n vertices with p leaves.

The cases above show that every realizable polynomial dominates at least one of the candidates. In a finite partially ordered set, if a subset consists of realizable elements and is downward-cofinal, the set of minimal elements is exactly the minimal elements of that subset. Direct comparison of the at most six vectors gives the table. In particular no further polynomial can enter the frontier when more vertices are added beyond p+4 for p>=4. QED.

## Diagnostics

Analytic proof above is independent of enumeration. The accompanying [exact replay](../sims/pareto_min_agent13.py) enumerates rooted tree types and cycle bracelets through order 13, checks domination for all 21,805 unicyclic types with p>=2 in orders 5–13, checks all named witnesses for p<=30 and n in {p+3,p+4,p+20}, and tests 20,000 seeded random unicyclic constructions (discarding p<2). All passed locally. The script uses the exact gap polynomial recurrence, itself checked against direct forcing on 1,000 random small examples in development. Enumeration is diagnostic only; the symbolic domination proof is the theorem.
