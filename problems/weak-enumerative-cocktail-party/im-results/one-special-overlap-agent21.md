# One arbitrary part with overlapping pairs: all-order weak enumeration

**Agent 21 — 2026-12-02. Candidate partial theorem for the unrestricted one-triple problem; complete proofs of the stated restricted results. Independent review and external priority assessment pending.** No additional original-problem count.

The original setting is Allred et al., [arXiv:2611.28340v1](https://arxiv.org/abs/2611.28340), especially their Proposition 14 and clique-join result for K(2,2,3). The earlier [exact weak K(2,2,3) certificate](one-triple-weak-agent21.md) handles that graph without any local-overlap restriction. The present theorem treats arbitrarily many pairs, arbitrarily large palettes, and (in the first case) an arbitrarily large exceptional part. The unrestricted one-triple question remains open here; this is not a new complete solution of the paper's cocktail-party original, already counted once.

## 1. Statements

Let G=K(s,2^m) be the complete multipartite graph with one distinguished independent part X of size s>=1 and m parts of size two. Set k=m+1. Every vertex receives a list of exactly k colors, from an arbitrary palette. For pair i write d_i=k-|A_i intersection B_i|, where A_i,B_i are its endpoint lists. Let t be the size of the intersection of ALL lists in X and D=k-t.

**Theorem A.** If every d_i<=1, then P(G,L)>=k!, for every s>=1. This restriction on the pairs is essential to the scope: G need not itself be k-choosable for large s.

**Theorem B.** If s=3 and every d_i<=2, then P(G,L)>=k!, for every m>=0. In particular every k-assignment of K(3,2^m) on a palette of at most k+2 colors satisfies the weak bound.

Both bounds are sharp (identical lists). Both extend to a clique join K_p join G at its chromatic number k'=p+m+1, with the same within-pair deficit restrictions measured relative to k' and no restrictions on clique or distinguished-part lists. The count is then at least k'!.

**Theorem C (exact minimizers in A).** For m=0 every assignment has one coloring. For m>=1 the minimum k! is attained exactly in the following cases:
1. All vertex lists identical.
2. There is a common m-color core I, and two distinct colors a,b outside I. Every pair has endpoint lists I+a and I+b (either order); every list in X is I+a or I+b and both types occur.
3. The pairs are as in case 2. Exactly one vertex of X has list (I minus {r}) union {a,b} for some r in I. All other vertices of X have lists I+c, and both c=a and c=b occur among them. For m>=2 every such c is in {a,b}; for m=1 additional c outside I union {a,b} are permitted.

For s=1 only case 1 is possible. These conditions do not purport to classify the minimizers of B with a deficit-two pair.

## 2. Two counting facts and deletion reduction

If a set U of k-1 distinct colors has already been used outside X, then all residual distinguished lists have size at least 1. For D>=1, at most t=k-D of the colors of U appear in all s lists of X; each other removed color occurs in at most s-1. Thus the sum of residual list sizes is at least
  sk - [(s-1)(k-1)+t] = s+D-1.
For positive integers z_v, product z_v >= 1+sum(z_v-1). The number of extensions on the independent part X is the product of its residual list sizes, hence at least D. This lower bound also holds trivially for D=0.

For two residual lists A,B each of size >=1, the number of ordered distinct choices is
  |A||B|-|A intersection B| = (|A|-1)(|B|-1)+|A union B|-1.
If they are obtained by deleting k-1 colors from original k-lists of pair deficit d, their residual union has size at least 1+d, so at least d ordered split choices remain.

An identical-list pair (d=0) can be required to be monochromatic, in k ways. Delete it and its color from the rest. Remaining lists have size at least k-1, and every remaining pair intersection has size >=k-1-c if the initial cap was c=1 or 2. One can truncate both endpoint lists to exactly k-1 preserving intersection at least max(0,k-1-c): select that many shared colors first and fill independently. Truncate distinguished lists arbitrarily. Induction at k-1 gives at least (k-1)! extensions per branch. Base m=0 is the independent graph with one-color lists. Hence it suffices to prove both assertions when every pair deficit is positive.

## 3. Proof of A (arbitrary distinguished part size)

In the all-positive case each pair has deficit exactly 1 and common list size m=k-1.

Class 0: require every pair to be monochromatic, with distinct colors across pairs. Greedy choice gives at least m! ways. Their m used colors leave at least D independent extensions on X by Section 2. Count at least D m!.

Class 1: fix one pair i to split and require X monochromatic. Choose the common color of X in t ways. Choose distinct monochromatic colors on the other m-1 pairs; each common list initially has size m, so after deleting the distinguished color, greedy choice gives at least (m-1)! ways. We have used m colors; the fixed pair has at least one ordered distinct choice by Section 2. This gives t(m-1)! per pair and hence t m! in total. Class 1 for different i is disjoint, and every such coloring is disjoint from Class 0.

The sum is at least (D+t)m!=k!. This proves A without using the earlier paired full-ECC theorem or a finite base beyond m=0.

## 4. Proof of C (equality)

If some pair has identical lists S, the preceding deletion induction counts at least (k-1)! for every c in S. Suppose another vertex w has a list different from S; choose c in S missing at w. Its residual list then has k colors. For each color a in this residual list, there is a truncation to (k-1)-lists excluding a at w that preserves cap 1: if w belongs to X this is immediate; otherwise c was absent at w, so its overlap with its partner has not decreased from >=k-1 before truncation, and removing a leaves >=k-2 shared colors for the pair. Every such truncated system has at least (k-1)! colorings by A. If the full residual system had exactly (k-1)! colorings, all its colorings would survive every truncation, avoiding every possible color at w, a contradiction. Thus the branch c is strict and the original count exceeds k!. Consequently equality with a deficit-zero pair forces every list identical.

Now all pairs have deficit 1. Equality requires D>=1 (Class 0 otherwise has positive uncounted mass). In Class 0 the number of mono choices must be exactly m!. For m>=2, if two pair common lists of size m differ, choose those pairs first: their two-color count is m^2 minus their intersection size, strictly greater than m(m-1). Greedy completion gives strictness. For m=1 there is only one common list. Thus all pairs have the same core I of size m. Each pair's two distinct extra colors lie outside I.

Every Class 0 assignment uses precisely I. Write delta_v=|I minus L(v)| for v in X, h=|union_v(I minus L(v))| and u=|intersection_v(L(v) minus I)|. We have
  D=1+h-u,  and Class 0 extension count = product_v(1+delta_v)
       >=1+sum_v delta_v >=1+h >=D.
Equality forces u=0, sum delta_v=h, and at most one positive delta_v. Hence either every list in X is I+c_v with at least two distinct c_v, or exactly one exceptional vertex e omits h>=1 colors of I and has h+1 outside colors E, while all other lists are I+c_v.

There must be no coloring with exactly one split pair and X nonmonochromatic, since it is absent from both counted classes. To exploit this, fix any pair i, split it using its two extra colors a_i,b_i, and color all other pairs monochromatically with I minus {r}, for any r in I.

If h=0, all vertices of X retain r; any c_v outside {a_i,b_i} would allow a nonmonochromatic extension (there are at least two vertices because u=0). So every c_v belongs to {a_i,b_i}; both must occur. This forces the same unordered extra pair {a,b} at every pair and gives case 2.

If h>=1, choose r omitted at e. If E is not contained in {a_i,b_i}, then e can use a surviving outside color while all other vertices of X use r, a forbidden extra coloring. Thus E is contained in every two-element extra pair; since |E|=h+1>=2, necessarily h=1 and E={a,b} is the common extra pair. For m>=2 choose instead r in I not omitted by e. Then an ordinary vertex with c_v outside {a,b} permits a nonmonochromatic extension, with e using r. Thus all c_v are a or b; u=0 forces both types. For m=1, split its single pair using r and b (or a and r), rather than both extras. If no ordinary list has extra b (respectively a), all ordinary vertices can use their surviving extras and e can use a (respectively b). This produces an extension; it is nonmonochromatic because u=0 implies not all ordinary extras equal the surviving extra. Hence both a and b must occur among ordinary vertices. Other outside extras cause no contradiction in this m=1 case.

Conversely, in cases 2 and 3 with m>=2, the entire palette is I union {a,b}, of size k+1, so at most one pair can split; if a pair splits, X must be monochromatic (at least k colors are needed for the k parts). No-pair-split colorings use I on the m pairs, leaving respectively one or two distinguished extensions. In a one-pair-split coloring, if one extra and one core color is used by the split pair, the other pairs use the rest of I and some ordinary distinguished vertex has no available color. Both core colors cannot be used since the other m-1 pairs would exhaust more than m core colors. Therefore the split pair must use both extras, and the distinguished part uses the leftover core color; this gives exactly t(m-1)! per pair. In case 2 t=m, D=1; in case 3 t=m-1, D=2. Total exactly k!. The same reasoning applies to case 2 at m=1. In case 3 at m=1, the pair's common color is r, leaving two distinguished extensions. Its three split choices use (r,b), (a,r), or (a,b), respectively blocked by an ordinary vertex with extra b, an ordinary vertex with extra a, or the exceptional vertex. This proves sufficiency even with additional outside extras. All identical lists always give k! because exactly k colors must be used on k nonempty parts.

## 5. A four-choice rectangle lemma for three distinguished vertices

Suppose a pair of rows has residual lists A,B of sizes >=2, union size >=4. Choose disjoint two-element sublists A0,B0; Hall's condition for these four selection slots holds (or select two from each, since each size>=2 and total union>=4). Let X1,X2,X3 have sizes x_i>=2, arbitrary intersections. For each of the four choices (a,b) in A0 x B0, count the independent distinguished extensions after deleting {a,b}. Their sum F satisfies
  F >= max(2,x1+x2+x3-4).                                      (R)

Here is a short exact proof. Fix x_i and the four rectangle colors. The product sum is coordinatewise nonincreasing under enlarging the intersection of each X_i with these four colors, keeping x_i fixed (replace outside colors); therefore the worst mask size is min(4,x_i). For x_i=2,3,4 the possible masks number 6,4,1 respectively. The exact minima under these masks, for sorted sizes, are:
| sizes | min F |
|---|---:|
| 2,2,2 | 2 |
| 2,2,3 | 3 |
| 2,2,4 | 4 |
| 2,3,3 | 6 |
| 2,3,4 | 10 |
| 2,4,4 | 16 |
| 3,3,3 | 12 |
| 3,3,4 | 16 |
| 3,4,4 | 24 |
| 4,4,4 | 32 |

The table can be checked by the explicit four-term formula
  F=sum_{a in {0,1},b in {2,3}} product_i(x_i-1_{a in M_i}-1_{b in M_i}),
where M_i runs over subsets of {0,1,2,3} of size x_i. It is a finite 6^3-or-smaller test per row; the standalone checker below evaluates it exactly. Each entry is >=max(2,sum x_i-4). For x_i>4 the worst mask is all four colors, so its factor is constantly x_i-2. Increasing x_i by one increases F by the sum of the products of the other two row factors. Each other row can have zero factor at no more than one of the four rectangle choices (only a size-two list equal to that choice can vanish); thus at least two choices have both factors positive and the increase is at least 2. Induction extends the table bound to all sizes. This proves (R), without a bound on the residual palette.

We also need the following two-pair SDR fact: four lists of size >=2, grouped into two pairs with union sizes >=2+d_i, d_i in {1,2}, admit an SDR if at least one d_i=2. Hall holds for <=2 rows from the individual sizes, for three rows because they contain a full pair, and for four rows because the deficit-two pair's union is >=4. If both d_i=2, at least two SDRs exist: given one SDR, an unused color in any row gives another by changing that row; otherwise every row has an alternative matched color, and a directed cycle of such alternatives yields another SDR. Thus the number is at least 1 for mixed deficits and 2 for both deficit two.

## 6. Proof of B (arbitrary palettes, deficit cap two)

Use Section 2 to remove identical-list pairs inductively. Suppose all m pair deficits are 1 or 2. Put r=# deficit-two pairs and l=m-r=# deficit-one pairs. Common-list sizes are m-1 and m, respectively. If r=0, use A. If m=1 and r=1, use (R) with the original 2-lists, giving at least 2=k!. Assume henceforth m>=2.

We count DISJOINT classes. The first collection permits any coloring on X. Its two components are:
* No pair split. Order the r smaller common lists first. At least (m-1)! l monochromatic assignments result, including zero lower bound if r=m; after the m used colors, at least D distinguished extensions remain by Section 2.
* Exactly one split pair, chosen among the r deficit-two pairs. First assign distinct monochromatic colors to the other m-1 pairs, smaller lists first. At least (m-1)!(l+1) choices result. Delete those m-1 colors. The selected pair has list sizes >=2 and union size >=4. Each distinguished list has residual size >=2. If t<=m-1, the total removed incidence across the three lists is at most 2(m-1)+t, hence the residual size sum is >=3k-2(m-1)-t=D+4. If t>m-1 then D<=1 and size sum >=6. Lemma (R) therefore supplies at least max(2,D) extensions, with this pair split. Summing these disjoint classes gives at least
  D (m-1)! [l+r(l+1)] = D m! + D (m-1)! r l.                 (6.1)

The second collection requires X monochromatic and reserves only different split sets. Choose its color in t ways. The remaining mono common-list sizes are at least m-2 for a deficit-two pair and m-1 for a deficit-one pair. Again order by the smaller lower bound first.
* Exactly one split deficit-one pair. For each such choice there are at least (m-2)!(l-1) mono assignments on the other pairs and one split extension. The term is interpreted as zero when l=0.
* Exactly two split pairs, one of each deficit. For each such choice there are at least (m-2)! l mono assignments on other pairs. The two residual pairs have list sizes >=2 and union sizes >=2+d_i, so there is at least one SDR by Section 5.
* Exactly two split deficit-two pairs. For each such choice there are at least (m-2)!(l+1) mono assignments and at least two SDRs.

These greedy factors are obtained by multiplying the size lower bound minus the number of previously assigned mono colors; for the two-split classes there are exactly m-2 remaining mono pairs. For example, with r' deficit-two pairs among those m-2, the product is (m-2)_{r'}(m-1-r')_{m-2-r'}=(m-2)!(m-1-r'). The single-split factor follows by the same calculation with m-1 mono rows, and is zero if all m-1 are deficit-two. The second collection totals at least
  t (m-2)! [l(l-1)+r l^2+r(r-1)(l+1)]
       = t m! + t (m-2)! r l (m-3).                          (6.2)
For m>=3, (6.1)+(6.2) >= (D+t)m!=k!. If m=2 and r=2 or r=0, the product rl vanishes and the same bounds suffice. For m=2,r=l=1, keep max(2,D) in the first collection: its count is at least D+2 max(2,D), and the second collection contains at least t colorings (both pairs split, X mono). Their sum is >=D+t+4=7>6. This completes the proof at every m. No hypothesis on the palette, no induction on the cap, and no use of the unrestricted paired ECC candidate is required.

For either A or B, a clique join at k'=p+k can be colored on its clique in at least (k')_p ways; delete its distinct colors and truncate to k-lists preserving the pair cap as in Section 2. This gives at least (k')_p k! = k'! colorings. A common k'-color palette yields equality.

## 7. Exact diagnostics and remaining research

The dependency-free [checker](../sims/one_special_overlap_agent21.js) evaluates the rectangle masks (1,085 mask/size cases, including all ten exact base minima), and compares actual proper-coloring counts by used-color-set subset DP against the bounds and the exact equality criterion. The exhaustive q=4 small graphs and 8,000 seeded arbitrary-palette trials gave 72,300 accepted systems, including 68,441 cap-one equality comparisons and 2,469 predicted/actual equalities; all PASS. The unrestricted large-size part and all m proofs are analytic except the transparent ten-entry rectangle table; the finite coloring diagnostics are not extrapolated. No Lean claim.

For s=3, a potential next step is to treat arbitrary pair deficits using residual Hall counting with a three-row distinguished part, and transfer between split classes. The four-choice lemma supplies genuine compensation across split sets; this is why the earlier failure of the pairwise virtual transfer does not obstruct the present result. The full weak and full-ECC one-triple questions beyond the stated overlap region are not resolved. Independent review, exact source question scope, and broader external priority remain pending.
