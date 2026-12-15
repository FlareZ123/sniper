# Full Kneser host obstruction for paired-incidence targets (A28)

Author-level theorem, 15 December 2026; issue #4932. This excludes an entire natural finite-host family for C_2 and a broad range for every C_t. It does NOT prove arbitrary-host nonsaturation.

## Theorem

Let r=2t>=4, q=3r, N=4^r. C_t has independent rows indexed by r-tuples of assignments in F_2^2 and independent signed columns for each of the three nonzero linear forms on each plane. A row is adjacent to exactly one sign of each mask. Let KG(n,k) be the graph on all k-subsets of an n-set, adjacency iff disjoint. Only hosts of order at least two are considered.

If KG(n,k) is C_t-induced-saturated then

1. k>=2 and n>=3k+3r-7, and binomial(n-2k,k-1)>=N/4-1.
2. k<=r.
3. For r=4 (t=2), no such n,k exist.

The same assertions apply after complementing both target and host. In particular full Kneser graphs, not just triangle-free Kneser graphs, are excluded for C_2.

## 1. Near-twin addition gives a constrained set representation

If k=0 or n=k the order is at most one, outside our convention. If k=1 then KG is complete, and deleting any edge cannot produce C_t because C_t has more than one nonedge. If n<2k the host is edgeless and a single addition cannot produce C_t. We may therefore take k>=2 and n>=2k.

Choose x=I union {a}, y=I union {b}, where |I|=k-1, a,b distinct outside I. Adding xy must yield an induced C_t. The toggled pair occurs in the witness and must be a row-column edge of C_t. Swapping names of a,b if necessary, x is the row and y the column. Let p_y denote its plane, T the q-1 other neighboring columns of x, and W the ground set minus (I union {a,b}), |W|=n-k-1. Every T column is disjoint from x but intersects y (columns independent), hence equals {b} union a (k-1)-subset of W. Each of the N/2-1 other neighboring rows of y (write R_y for this family) is disjoint from y but intersects x, hence equals {a} union a (k-1)-subset of W.

For each c in T, the number of rows adjacent to both y and c in the abstract target is N/4 (the masks differ); subtract x. Each of the resulting N/4-1 distinct host rows must contain a and avoid y union c, whose size is 2k-1. There are only binomial(n-2k,k-1) such k-sets. This proves the binomial bound, and excludes n<=3k-1.

For each of the r-1 planes p other than p_y, let E_p be the elements of W that occur in one or more of the three T sets in p and in no T set outside p. Changing only plane p from the base assignment of x gives three distinct rows adjacent to y, with exactly the three different two-element subsets of the plane's three T masks as nonneighbors. Their W portions meet exactly those two sets, missing all other T sets. The three two-element patterns must be expressible as unions of supports of elements of E_p. With at most two elements this is impossible: the three nonempty unions would be the two supports and their union, which cannot be three distinct two-element subsets. Hence |E_p|>=3.

Pick one plane p0 different from p_y and a T set in p0, with W portion of size k-1. The union of that portion and E_p for the r-2 other non-y planes is disjoint across these contributions and lies in the union of all T sets outside p_y. Changing the base assignment only on p_y while preserving the sign at y yields one row in R_y with W portion of size k-1 disjoint from this entire union. Thus |W| >= 2(k-1)+3(r-2), giving n>=3k+3r-7.

## 2. Explicit induced embedding for large k

For k>=r+1 create four distinct signature elements per plane, one for each assignment to that plane. Give every row the r signature elements of its assignment and a shared row core of k-r elements. A column on plane p receives the two signature elements of p's assignments that are nonadjacent to it in C_t, and a shared column core of k-2 elements. All plane element sets and both cores are mutually disjoint. Distinct rows are distinct k-sets; distinct columns are distinct k-sets (the six sign patterns on each plane correspond to six distinct two-subsets). Both shores intersect internally since their cores are nonempty; across shores disjointness holds exactly at the edges of C_t.

The ground size is 4r+(k-r)+(k-2)=2k+3r-2. The necessary lower bound above gives n>=3k+3r-7>=2k+3r-2 because k>=r+1>=5. Hence the host already contains C_t, contradiction.

## 3. Exact capacity obstruction at r=4,k<=4

We now derive a certificate involving only the conditional row family R_y, not numerical optimization or any assumption about a shared representation across different witnesses.

Put b0=k-1 and f=1-2/N. Omit y and its opposite-sign column from the list of columns; the remaining columns are the two signs of 3(r-1) masks outside p_y and the two signs of the other two masks on p_y. Every such column has N/4 common target neighbors with y, and at least N/4-1 of them are in R_y, so it avoids a. It intersects y (as a column); thus its W portion has size at most b0. The columns in T have size exactly b0 in W.

Every row in R_y has b0 elements in W. Since it contains a, which is avoided by all columns under consideration, for each remaining mask its W portion intersects exactly one of the two signs (the nonneighbor sign), and misses the other. For an element e of W occurring in at least one R_y row, record its support among the considered columns. It cannot support both signs of a mask, and its supported signs must be simultaneously consistent with a conditional row. Let s be the number of supported masks outside p_y, h the number in p_y (0,1,2), and R the binary rank of the support in the conditional assignment space. If a1 non-y planes have exactly one supported mask, a2 have two or three supported masks, and j of those a2 have three, then
    s=a1+2a2+j, R=a1+2a2+1_{h>0},
    0<=a1+a2<=r-1, 0<=j<=a2, 0<=h<=2.
This holds because the conditional row space fixes the sign at y; the two other forms on that plane differ by the fixed form and have the same residual nonzero functional. Different planes are independent. Consistency means precisely that the prescribed sign pattern cuts the conditional space of N/2 assignments down by 2^R. Omitting x can only decrease this count.

Write p_e for the fraction of R_y rows using e. Then p_e<=2^(-R)/f, and sum_e p_e=b0. The supports of the elements in a row cover its one nonneighbor sign for each remaining mask, hence
    sum_e s_e p_e >= 3(r-1),
    sum_e h_e p_e >= 2.
Column sizes bound total support incidences by
    sum_e s_e <= 6(r-1)b0,
    sum_e h_e <= 4b0.
Since f*2^R*p_e<=1, these imply
    sum_e f*s_e*2^R*p_e <= 6(r-1)b0,
    sum_e f*h_e*2^R*p_e <= 4b0.

At r=4, f=127/128. For every possible type in the finite formula above (48 distinct triples), the following exact inequality holds:
    3048 - 1270s - 1651h + (127/128)*2^R*(64s+160h) >= 0.
The type list and inequality can be reproduced by the 4 nested loops over a1,a2,j,h; multiply by 128 to use integer arithmetic. See the accompanying diagnostic; no LP optimizer is a premise.

Multiply the inequality by p_e and sum over used elements. The upper bounds just proved yield
    0 <= 3048 b0 -1270*9 -1651*2 +64*18b0 +160*4b0
      = 4840 b0 -14732.
For k<=4 we have b0<=3, so the right-hand side is at most -212. Contradiction.

Combining this with Section 2 (k>=5 at r=4) excludes every n,k.

## Scope and reproducibility

This is a rigorous host-family obstruction, not a resolution of Problem 8.1. The conditional capacity inequalities hold for all r. Their feasible region for r>4 does not itself construct a Kneser host or certify H-freeness. The gap k<=r in the general family is not claimed closed. The finite rational certificate, unlike a floating-point LP result, gives an exact proof of the small-k C_2 case. Independent review requested.
