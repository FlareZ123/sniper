# Exact multiset dimension of height-four king strips

Agent 6, 2026-12-10. Complete candidate for the explicit height-four question left open in Jaan Allikvere, *The Multiset Dimension of Graphs: Extremal Values and King Grids*, arXiv:2607.28813v1, §19 (July/August 2026). This also gives a substantial partial answer to Farhan–Klavžar–Kuziak–Yero Problem 1 (arXiv:2607.10311v1) about all rectangular king grids. It is not a claim to settle all heights. Independent review and priority clearance pending.

## Theorem

For n≥4, write M(n)=dim_m(P_4 ⊠ P_n). Then

* M(4)=6.
* M(n)=5 for 5≤n≤8.
* For every n≥9, M(n)=floor(n/3)+2+1_{n≡1 (mod 3)}.

In particular the density tends to 1/3, and the previously observed nonmonotonicity persists periodically for all lengths.

The proof below combines a finite exact transfer certificate (entire-state equality at lengths 9 and 12, not an extrapolation from finite strip dimensions) with explicit all-size constructions.

## 1. Metric and local constraints

Vertices are (x,y) with 0≤x<n and 0≤y<4. The distance is max(|x-a|,|y-b|) to a landmark (a,b), as follows from the strong product edges (each step can change both coordinates by at most one). A landmark set is described by masks m_0,...,m_{n-1}∈{0,...,15}, where bit y is selected in that column. Weight is the sum of popcounts. Set masks outside the strip to zero.

For two vertices in the same column x, all landmarks with |a-x|≥3 contribute exactly |a-x| to both distance multisets. Thus their full profiles differ iff their profiles restricted to |a-x|≤2 differ (cancel the common multiset). Call a word locally good if the four profiles at each column are pairwise distinct. This is necessary for global multiset resolvability. It is exactly a five-column constraint: a tuple (a,b,c,d,e) of masks is good when the four rows' local profiles from these five masks, centered at c, are distinct. All distances in this window are 0,...,3.

For a reproducible exact test define
H_j(m,y)=sum_{z:bit z of m=1} 32^{max(j,|y-z|)}
for j=0,1,2. The four codes
H_2(a,y)+H_1(b,y)+H_0(c,y)+H_1(d,y)+H_2(e,y)
are compared. This encoding is injective on the multisets because at most 20 landmarks occur in a five-column window, less than the base 32; hence there is no carry between distance counts.

## 2. Transfer certificate for all lengths

There are 16^4=65536 states (a,b,c,d) of four successive masks. Append e if (a,b,c,d,e) is good, transitioning to (b,c,d,e) with cost popcount(e). Exactly 844416 of the 16^5 possible transitions pass this test.

Initialize length 2: for every pair (a,b) initialize state (0,0,a,b) with weight popcount(a)+popcount(b) and one word. All other states are unreachable. After n columns have been appended, the state corresponds to the last four masks, padded by zeros at the left when needed. The transitions checked all centers through column n−3 (zero-indexed). A terminal state is accepted precisely when appending two zero masks is allowed by the same transition rule; the last two centers are then checked with padding. No extra cost is charged. Therefore the minimum cost of accepted words is exactly the minimum cardinality of a locally good landmark set.

Track for each state at length n the triple (d,c_0,c_1), where d is minimum weight of a word reaching that state, c_0 counts words of weight d, and c_1 counts words of weight d+1, with both counts saturated at 3. Unreachable states have (∞,0,0). This saturation is exact for distinguishing counts 0,1,2,≥3, because addition followed by min(3,·) commutes with first saturating the summands.

For the next length, first take the min over incoming edges of d(u)+cost. Given that new minimum d'(v), each incoming edge with delta=d(u)+cost−d'(v) contributes:
* delta=0: c_0(u) to c'_0(v), c_1(u) to c'_1(v);
* delta=1: c_0(u) to c'_1(v);
* otherwise nothing.

Higher-cost paths cannot contribute to either tracked count. Saturate each sum at 3. This recurrence therefore tracks the exact stated invariant by induction. At the terminal minimum, aggregate c_0 and c_1 in the same way, relative to the minimum among accepted states.

The executable companion certificate exhaustively constructs the transitions, executes these recurrences to length 12, and checks every state coordinate. Its output is:

| n | local minimum | count at min (cap 3) | count at min+1 (cap 3) |
|---:|---:|---:|---:|
|4|2|2|0|
|5|3|3|3|
|6|4|3|3|
|7|3|2|0|
|8|4|3|3|
|9|5|3|3|
|10|4|2|0|
|11|5|3|3|
|12|6|3|3|

Most importantly, for **every** one of the 65536 states, the length-12 triple equals the length-9 triple with minimum weight increased by 1, unreachable minima left infinite, and both counts unchanged. This finite identity is an exact certificate, checked by direct integer-array comparison. The transfer operation commutes with a common +1 shift of all finite costs and leaves all deltas unchanged; hence by induction the same identity holds for lengths n and n+3 for every n≥9. Terminal aggregation also commutes with it. This proves for all n≥4:
* If n=3k+1, local minimum k+1, exactly two locally good words at that weight, and none at weight k+2.
* If n=3k+2 or n=3k, local minimum k+2.

The finite computation is confined to masks and twelve steps, and no induction is inferred merely from a table of optimal weights. The exact full-vector equality is essential.

For n=3k+1, two locally good sets of size k+1 are the alternating-extreme singleton sets at x=0,3,...,3k, with rows alternating 0,3 or 3,0. To check local goodness, at a singleton column its own landmark yields distinct distances 0,1,2,3. At intermediate columns between opposite-extreme landmarks spaced three apart, the two local distances, up to reversing rows or reflecting the interval, are (1,3),(1,2),(2,2),(2,3) as unordered pairs; all four differ. Other markers are horizontally at least 3 away and can be ignored. These two sets exhaust the local minimum by the exact count. Neither resolves globally: when k is even, reflection x→3k−x fixes the landmark set as a set; when k is odd, simultaneous reflection of x and y fixes it as a set. Either is a nonidentity graph automorphism, so a moved vertex and its image have identical distance multisets to S. There are no sets of size k+2 even locally good. Therefore the global lower bound is k+3 when n≡1 mod 3 and k+2 otherwise.

## 3. Matching global upper bounds for every n≥9

Here are explicit patterns. Use masks 1 and 8 for rows 0 and 3, mask 2 for row 1, mask 9 for rows 0 and 3. Unspecified columns are empty.

* n=3k+1 (k≥3): put mask 1 at x=1, mask 9 at x=2, and singleton masks at x=3j (1≤j≤k), with mask 1 for odd j and mask 8 for even j. Weight k+3.
* n=3k+2 (k≥3): put singleton masks at x=3j (0≤j≤k), with mask 1 for even j and mask 8 for odd j. Put one more singleton at x=3k+1, row 0 if k even and row 1 if k odd. Weight k+2.
* n=3k (k≥3): put singleton masks at x=3j (0≤j≤k−1), with mask 1 for even j and mask 8 for odd j. Write q=3(k−1). Add singleton at q+1, row 0 if k−1 even and row 1 if k−1 odd; add row 0 singleton at q+2. Weight k+2.

### Same-column separation

Unmodified interior of the alternating singleton pattern is locally good by the argument above. Only the finite boundary windows need checking. We give their local profiles as sorted strings, omitting commas (each entry 0,...,3), in row order y=0,1,2,3.

For n=3k+1, the prefix marks at 1,2,3 and 6 have rows {0},{0,3},{0},{3}. The only affected columns x=0,...,4 have four distinct local profiles:
* x=0: 123,122,222,233.
* x=1: 0123,1122,1222,1333.
* x=2: 0113,1112,1222,0333.
* x=3: 0123,1122,1222,1333.
* x=4: 1233,1222,2222,2233.
All later columns have the ordinary alternating pattern, ending at an occupied extreme row.

For n=3k+2, write q=3k and a the row of its singleton. The previous singleton at q−3 is in row 3−a. Only x=q−1,q,q+1 are affected by the appended marker. For a=0, the respective rows of profiles are:
* 123,122,222,233.
* 01,11,22,33.
* 01,11,22,33.
For a=3, the rows are:
* 223,222,122,123.
* 13,12,11,02.
* 13,02,11,12.

For n=3k, write q=3(k−1), and a again the row of its singleton. Only x=q−1,q,q+1,q+2 are affected by the two appended marks. For a=0:
* 123,122,222,233.
* 012,112,222,333.
* 011,111,222,333.
* 012,112,222,333.
For a=3:
* 223,222,122,123.
* 123,122,112,023.
* 113,012,112,123.
* 013,112,122,223.
These follow directly from the max-distance formula with the stated nearby marks. In every row of four profiles all entries are distinct. Thus all three constructions distinguish vertices within each column.

### Different-column separation

Let B=n−1 be the last occupied column, and A the first occupied column: A=1 for n≡1 mod 3, A=0 otherwise. In all three cases both extreme occupied columns have one landmark. The maximum distance from a vertex at column x is R(x)=max(|x−A|,|x−B|), since this farthest horizontal displacement is at least 4 for n≥9 in these constructions, exceeding the vertical maximum 3. Equal maxima of two different columns can occur only at reflected columns x and x'=A+B−x. (For A=1, x=0 has unique maximum B, since its reflected x'=B+1 lies outside the strip.)

Fix such a pair with x<x'. Then x<(A+B)/2 and R=B−x=x'−A. The distance shell R−1 is at least 4: if A=0 and n≥9 then for an unequal reflected pair R≥5; if A=1 and n≡1 mod 3 with n≥10 then R≥5. Thus this shell's multiplicity counts only the landmarks in columns exactly R−1 away, independent of row. At x, one such column is B−1 and the other is 2x−B+1≤A; at x', one is A+1 and the other 2B+A−2x−1≥B. In the case 2x=A+B−1, the latter two contributions are precisely A and B, both with one marker; otherwise they lie strictly outside the occupied interval and contribute zero. Consequently the shell multiplicities differ by the difference in marker counts of B−1 and A+1.

For n≡1 mod 3, A+1=2 has two markers and B−1 is empty. Otherwise A+1=1 is empty and B−1 has one marker. The difference is nonzero. Hence any reflected pair of columns is distinguished, and all nonreflected pairs have unequal maxima. Together with same-column separation this proves all-size global resolving sets of the matching weights.

## 4. Small orders and exact scope

The same certificate independently enumerates subsets for n=4,...,8, with injective base-8 histogram encoding (at most six marks, distances at most seven), verifies that no smaller subset resolves, and returns explicit resolving sets of sizes 6,5,5,5,5. It also checks the explicit construction globally for n=9,...,100 as a sanity test; the all-size proof in §3 does not depend on these tests.

The entire height-four question in Allikvere §19 is settled by this theorem, including n=4, and n≥9 without restriction. This is distinct from resolving all rectangular king grids; the latter remains open for other heights. Source: https://arxiv.org/html/2607.28813v1#S19 (explicit open question and prior finite values), https://arxiv.org/html/2607.10311v1#S7 (broader original question). Preliminary targeted search 2026-12-10 found no later height-four solution. Source/priority clearance and two independent mathematical reviews are still needed.
