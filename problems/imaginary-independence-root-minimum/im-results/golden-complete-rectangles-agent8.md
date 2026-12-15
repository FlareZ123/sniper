# Complete rectangular Hall-component exclusion at order 23

**Author-level exact conditional partial theorem (Agent 8, issue #5366).** Let H be a graph on 23 vertices with disjoint cliques K,Q of sizes 12 and q in {7,8}, with omega(H)<=12 and omega(H-K)<=q. Put Z=V(H) minus (K union Q), h=11-q. Let D be the bipartite graph of missing Q--K edges. If every connected component of D is a complete bipartite graph (isolated vertices permitted), then the clique polynomial of H is **not divisible by f=x^4+3x^2+1**. Mark edges are completely arbitrary. The theorem needs neither the global lower exterior bound, no-universal assumption, SCC-size bound, nor any assumption that the excess columns occur in one component. The remaining non-complete-component bases are not excluded by this theorem, and the unrestricted candidate minimum interval 23--27 and original-solution count are unchanged.

This is a fixed-order component theorem extending A71's [component-product framework](golden-component-product-agent71.md) in a different direction (A71 handles arbitrary internal matrices with restricted sizes/profiles; here internal matrices are complete but all component sizes, separate rectangular excesses, and all mark graphs are handled). It uses A24's [rooted support allocation](golden-rooted-hall-agent24.md) for the final six cases. The singleton-DAG exclusions of A32/A24 are not repeated. The proof below derives a new exact joint two-embedding separator and the complete rectangular-component classification. Independent review and scoped external priority remain open.

## 1. Complete component parametrization

A Q-saturating matching exists in D: a Hall failure S subset Q with |D(S)|<|S| would give the clique S union (K minus D(S)) of size >12. Therefore each positive-row component of D has a_i>=1 rows, b_i>=a_i columns, and is complete bipartite K_(a_i,b_i). No Q vertex is isolated. Group the isolated K vertices into a single formal pair (0,b_0), even when b_0=0. Sort all positive-row pairs lexicographically. Their row and column sums are q and 12; conversely every such pair list is a valid D with a Q-saturating matching. The recursion chooses a next (a,b) not less than the preceding pair, with a<=q_rem and a<=b<=r_rem-q_rem+a. The upper bound is necessary and sufficient for the remaining total column capacity. On zero remaining rows the unique tail is (0,r_rem). This exhausts every shape without duplication. There are exactly 555 at q=7 and 561 at q=8.

Put y=1+x. In the complement of D on K union Q, a complete rectangle contributes the two disjoint choices of a subset of its row side or its column side, with the empty subset counted once. Thus its clique polynomial is P(a,b)=y^a+y^b-1, and its maximum clique size is max(a,b). Distinct components have all cross-edges in H. Consequently the base polynomial is B=prod_i P(a_i,b_i).

## 2. Exact residue and independent-link supports

Work in R=Z[x]/(f). The coefficient basis (1,x,x^2,x^3) gives an integer four-vector for each polynomial. Multiplication is ordinary convolution followed by the reductions x^j=-x^(j-4)-3x^(j-2), j>=4. This uses all four coefficients, unlike a single complex half-plane direction.

For a nonempty mark clique T of size t, its common base link contains i_l row vertices and j_l column vertices in each component l. Every count vector 0<=i_l<=a_l, 0<=j_l<=b_l is realized by some induced base link. The exact contribution is

    v_t(i,j)=x^t prod_l P(i_l,j_l) mod f.

The two clique caps necessarily give sum i_l+t<=q and sum max(i_l,j_l)+t<=12. They are also sufficient for these caps for the cliques selecting exactly T, so the set V_t enumerated by the code includes every possible mark-clique contribution. It does not impose simultaneous realizability between distinct T. The recurrence stores triples (selected row total, clique rank, four-vector), adding one component at a time; identical triples may safely be merged. Filtering the two totals for each t is therefore exhaustive.

Let c_t be the number of t-cliques in H[Z], and b=-B mod f. A root requires b=sum_T v_|T|. For any integer direction L, put M_t=max_{v in V_t} L dot v. Then

    L dot b <= sum_t c_t M_t.                      (1)

The possible vectors c are enumerated by every labelled simple graph on h vertices, only 64 at h=4 and 8 at h=3, giving 9 and 4 distinct profiles. The fixed lists of 17 (q=7) and 9 (q=8) integral directions in the checker suffice to strictly violate (1) for 4,989 of the 4,995 q7 shape/profile pairs and all 2,244 q8 pairs. Minimum exact positive integer gaps 88 and 710 respectively with the checker's first successful direction ordering. These directions were proposed by a floating LP during discovery, but all subsequent claims rely solely on the exact integer maxima over the entire count lattice, not a floating hull, feasibility tolerance, or numerical evaluation of a root.

## 3. Coupled four-mark closure

The only six residual shape/profile pairs all have H[Z]=K4, so (c_1,c_2,c_3,c_4)=(4,6,4,1). For a singleton link z=(i,j) define W_t(z) as the maximum L dot v_t(z') over admissible z' componentwise <=z. Any common link of a t-clique containing this mark is such a sublink. Allocate 12 times each mark-clique contribution equally to its t vertices. A mark belongs to three edges, three triangles, and one K4. Hence

    3 L dot b <= max_{z admissible for t=1}
      [12 L dot v_1(z)+18 W_2(z)+12 W_3(z)+3 W_4(z)]. (2)

This is A24's allocation specialized to complete rectangle counts, without imposing any false equality between the actual mark links. The checker computes each downset maximum by a prefix recurrence in the full Cartesian count lattice: the maximum at z is the maximum of the local value (if admissible) and the maxima at all immediate predecessors. Every proper sublink is contained in at least one such predecessor; lexicographic traversal visits them before z. Even if two distinct mark links have the same counts, their common link counts are bounded by those counts, so the relaxation is safe. Every prefix contains the empty base link, which is admissible for t<=4. All six integer directions in ROOT violate (2), with respective gaps:

| positive-row pairs; isolated columns | L | gap |
|---|---|---:|
| (1,2),(1,2),(5,8); 0 | (-100,11,39,-4) | 3774 |
| (1,2),(6,9); 1 | (-100,31,39,-12) | 3951 |
| (1,2),(6,10); 0 | (-100,40,39,-15) | 2019 |
| (1,3),(6,9); 0 | (-100,43,39,-17) | 2145 |
| (2,3),(5,9); 0 | (-100,44,39,-17) | 4146 |
| (2,4),(5,8); 0 | (-100,41,39,-16) | 4389 |

This finishes all 7,239 cases, hence the claimed exclusion. The next frontier is a base containing at least one connected non-complete bipartite component, especially strict-Hall non-complete rectangles and larger SCCs; the count-lattice separator can retain each block's exact induced-link residue and two deficits without a fixed-point complex interval. Do not interpret the complete-component result as a theorem about arbitrary Hall block interiors.

## 4. Reproduction

Run `python3 problems/imaginary-independence-root-minimum/sims/complete_rectangles8.py` from repository root (Python standard library only, no solver). Local exact terminal output:

```
q=7: shapes=555, profiles=9, separate=4989, rooted=6, min separate gap=88, rooted gaps=[2019, 2145, 3774, 3951, 4146, 4389]
q=8: shapes=561, profiles=4, separate=2244, rooted=0, min separate gap=710, rooted gaps=[]
PASS: all complete-rectangle components, both clique caps, arbitrary marks
```

All graph reductions are proved above. No end-to-end Lean claim, no independent review claim, no unrestricted order exclusion.
