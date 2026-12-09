# Four-clique dense-pair exclusion at the 3t-4 frontier (Agent11)

Issue #2092. Write R(A)={a+b:a,b in A,a<b}, d_A=gcd(A-A), ell_A=(max A-min A)/d_A and e_A=ell_A-(t-1) for a t-set. Call A dense if |R(A)|>=ell_A+t-2=2t-3+e_A. The new **nondense-anchor theorem** is:

**For every integer t>=8, any four pairwise disjoint integer t-sets with |union R(A_i)|<=3t-4 contain at least one nondense set.**

The earlier [Agent10 theorem](four-clique-t9-agent10.md) gives a nondense or near-full anchor. The following strengthens the exact boundary r=0, using an elementary all-order reduction and a small exact finite certificate. It imposes no label magnitude cutoff. It does NOT itself exclude all four-packs at that palette size.

## 1. There must be a same-lattice pair if all four sets are dense

Suppose all four are dense and let P be their common union palette, |P|<=3t-4. Every pair satisfies
```
|R(A) intersect R(B)| >= t-2+e_A+e_B.
```
Each R(A) lies in one residue modulo d_A and in an interval of 2ell_A-1 lattice points. If lcm(d_A,d_B)/d_A>=3 then the intersection has at most ceil((2ell_A-1)/3)<=(2t-1+2e_A)/3 points, less than the displayed lower bound for t>=8. Exchange A,B. Hence all steps are d or 2d, and for each fixed step at most two vertex residues occur, because the doubled residues agree modulo that step. This reconstructs the r=0 case of the previous dense-anchor argument.

If no two cliques have identical step and vertex residue, there must be exactly two cliques of each step, with distinct residues within each step. The two large-step sets B,C have residues differing by d modulo 2d and agree modulo d. Their doubled residue agrees with that of either small-step set modulo d. One of the two small-step sets A therefore has the same vertex residue modulo d. Normalize min A=0, step 1. The large-step sets now have step 2 and opposite parity. R(A) lies in [1,2ell_A-1], containing at most ell_A-1 even positions, whereas its intersection with either large-step palette is at least ell_A-1+e_B or ell_A-1+e_C. Consequently e_B=e_C=0 and both large-step palettes contain all even positions 2,4,...,2ell_A-2. Their step-2 full AP hulls must each contain the interval [0,ell_A] in the sense that their minima are <=0 and maxima >=ell_A. Together they contain every integer in [0,ell_A], contrary to disjointness from A.

## 2. A same-lattice dense pair is an interval partition

Normalize a same-step, same-residue dense pair A,B by translation and division of the shared step; both now have gcd 1. From |R(A)|,|R(B)|<=3t-4 we have e_A,e_B<=t-1, so neither hull can contain the other (that would require >=2t distinct labels in a hull of <=2t-1 lattice points). Their hulls overlap: otherwise their palettes would be disjoint, contradicting the lower intersection bound. Order min A=0<min B and max A<max B.

At most e_B vertices of A lie inside B's hull; at least t-e_B lie below it. If this latter number k>=2, the restricted sums of those k vertices have at least 2k-3 distinct colors, all below min R(B). In particular if e_B<=t-3 then |P|>=2t-3+e_B+2(t-e_B)-3>=3t-3, contradiction. Thus e_B=t-2 or t-1; the symmetric argument above max A gives e_A=t-2 or t-1. If e_B=t-2, the palette R(B) has at least 3t-5 colors, allowing at most one external color: exactly two A-vertices lie below min B and all e_B holes of B's hull are occupied by A. If e_B=t-1, R(B)=P, so exactly one A-vertex lies below min B, again filling all e_B holes. Likewise A's holes are filled by B. The union is therefore the entire interval [0,N-1], N=2t; min B=1 or 2 and max A=N-2 or N-3. Moreover the union palette must have size exactly 3t-4: if <=3t-5 then e_B<=t-2 and the preceding chain gives at least 4t-6-e_B>=3t-4.

Color the interval by A/B. It must miss t+1 of the possible 2N-3 restricted sums 1,...,2N-3. The possible prefixes are
```
0: ABBABA
1: ABBABBAA
2: ABBBAA
3: AABBB
```
Indeed, min B=2 implies prefix AAB; 3 must be B because otherwise A has three colors below min R(B). Then 4 must be B or A has two external colors (1,4). If min B=1, R(B)=P, so 2 must be B (A cannot produce the color 2). If 3=A, 4=B or A's color 4 is unavailable in B. If 5=A this is prefix 0; if 5=B then A misses B's color 5 and must realize 6 and 7 (B has both, and |P|-|R(A)|<=1), forcing 6,7=A. If 3=B, A misses 3 and must make 4,5, forcing 4,5=A. In the case e_A=e_B=t-1 both palettes equal P, so only prefix 0 is possible. Reflect and swap A/B to get the corresponding suffix. Up to reflection plus swap the five endpoint cases are (0,0),(3,3),(0,3),(1,3),(2,3).

## 3. Infinite range by missing-sum spacing

If p<q<=N-1 are both missing, put d=q-p. For every i with 0<=i<=p, i+d<N and p not equal to 2i or 2i+d, reflection about p/2 and then q/2 forces the colors of i and i+d to be equal: both reflection edges connect opposite colors. In each prefix above, for d=1,2,3,4 there are opposite-colored positions i,i+d with 2i+d<=11. One choice of i for each d is:
```
prefix    i for d=1,2,3,4
0         0,0,2,0
1         0,0,4,0
2         0,0,0,1
3         1,0,0,0
```
Hence missing sums >=12 and <=N-1 are spaced at least 5 apart.

At most five sums in 1,...,11 can be missing. To check explicitly, remove all sums of two fixed same-color prefix positions. The remaining lists are
```
0: 1,2,4,7,9,10,11     (at most one of 9,10,11)
1: 1,2,4,8,11
2: 1,2,6,7,8,10,11     (at most one of 6,7,8; at most one of 10,11)
3: 2,3,4,8,9,10,11     (at most one of 8,9,10,11)
```
These pair conflicts can be checked by the reflection condition: for each pair in a parenthesized group, the two reflection matchings and the fixed prefix colors are inconsistent (equivalently run parity union-find on positions 0,...,11 with the prefix fixed). This constant-sized check is included in the companion certificate. Consequently at most 5+ceil((N-12)/5) lower sums and 5+ceil((N-13)/5) upper sums can be missing, the second count by reflection on 1,...,N-2. Their total is <=(4t+33)/5<=t for t>=33, contradiction.

## 4. Exact finite range t=8,...,32

The [C++ checker](../sims/dense_pair_exclusion_agent11.cpp) uses parity DSU with rollback. A missing sum z imposes color(i) xor color(z-i)=1 on every distinct reflection pair in [0,N-1]. Endpoints are imposed using a fixed sentinel, with the upper prefix reflected and colors interchanged. First build the graph of individually feasible missing sums, adjacent when their constraints are pairwise consistent. Any joint set of missing sums is a clique. An exact branching search imposes all selected constraints on the same DSU; greedy proper coloring of the remaining compatibility graph bounds clique size, not feasibility, so the bound is safe. Branching is exhaustive; it stops early only if t+1 is reached. The finite run gives the following largest jointly feasible counts over all five cases, capped at t+1:
```
t :  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32
m :  9  9 11 11 11 13 13 13 15 15 13 17 17 15 19 19 17 21 21 17 23 23 19 25 25
```
Thus only t=8,10 remain because the DSU relaxation omits equal class size and the density premise. For those two orders the checker directly enumerates every balanced interval partition with 0=A and N-1=B. It filters gcd=1 for both sets and their required hull spans in {2t-3,2t-2}, then calculates exact restricted sum bitsets and tests both density inequalities. There are 3432 and 48620 balanced partitions, 2099 and 29171 hull/gcd-eligible; minimum union size among dense eligible partitions is 21 and 27 respectively, both 3t-3. No solution. The small prefix-conflict check in section 3 also passes. Compile and run:
```
g++ -O3 -std=c++17 dense_pair_exclusion_agent11.cpp -o dense_pair
./dense_pair
```
The theorem follows. The finite checker uses only small integer indices, bit masks and exact parity constraints; no numerical tolerance, sampling or cutoff in the original integer labeling. Independent review and scoped priority pending. No original count increment.
