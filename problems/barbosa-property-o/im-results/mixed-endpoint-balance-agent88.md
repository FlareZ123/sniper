# A88: weighted mixed 3/4 Property O and endpoint balance at 28 edges

Author-level analytic and exact small finite result, 2026-12-13. New companion to the original f(4) question; not a new original solution. Independent mathematical review and scoped priority pending.

**Theorem 1 (mixed cover).** Suppose ordered triples and quadruples, distinct supports within each size, cover every total order by an increasing edge. With p quadruples and q triples put M=p+4q. Then M>=27. If M=27, q is neither 0,1,3 nor 6.

**Theorem 2 (endpoint balance).** In a 28-edge Property O 4-digraph let d(v) count incident edges, f(v) those starting at v, and l(v) those ending at v. Then d(v)<=4f(v)+1 and d(v)<=4l(v)+1. Neither f(v)=3 nor l(v)=3 permits d(v)=13. Given the previously proved author-level 7<=n<=9 and min degree >=10, a nine-vertex candidate necessarily has one degree-16 vertex and eight degree-12 vertices; the high vertex starts and ends four edges, each low vertex starts and ends three. Every good-order split has two eight-vertex active families, each with degree sequence 12,8,6,6,6,6,6,6. The complementary support graph has at least two isolated-edge components among low vertices, and every good order selects one of these components as its two exclusive vertices. No other degree profile or good-order family size is possible at n=9. This does not yet exclude the remaining profile.

## 1. Stable sorting and minimum excess

For an order L and independent uniform bits on vertices, stably sort vertices by bit, retaining their L-order within each bit. Write X for the number of increasing edges afterwards. X>=1. Let a,b,c,d count quadruple descents 0,1,2,3, and u,v,w count triple descents 0,1,2, respectively, in L. Then
```
T = 16 E X = 5a+b+8u+2v,
T' = 5d+c+8w+2v,
T+T' = M+4(A+D), A=a+u, D=d+w.
```
The second statistic is for the reversed order; both A,D>=1. Under a uniform order E(A+D)=2(p/24+q/6)=M/12. Each active (zero- or one-descent) 4-edge has a normalized top Walsh coefficient of magnitude one, since its bit-indicator is either five monotone patterns or one pattern. Distinct 4-supports and smaller edges cannot cancel this top coefficient. Thus T=16 would imply X=1 identically and no active 4-edge. In the remaining pure-3 case the all-zero bits give u=1, and 4u+v=8 forces v=4; each one-descent 3-edge has its nonzero unique top coefficient, again impossible. Consequently T,T'>=17.

When T=17, g=X-1 is nonnegative integer-valued of degree <=4 and mean 1/16. All normalized Walsh coefficients 16 E(g chi_S) are integers: expand the integer multilinear polynomial (its coefficients are integer finite differences) and use the Walsh transform of each monomial of size <=4. Positivity bounds each magnitude by one; any nonzero coefficient is saturated. Their nonzero-character indices, with zero adjoined, form a binary linear code by multiplying the characters constant on the positive support. Its dimension <=4 because no weight exceeds four. Fourier inversion gives g=2^(dim-4) on an affine coset and zero elsewhere; integrality forces dimension four. In systematic form [I_4|B], each column of B is even by the all-one pivot word, and each row has at most one nonzero entry by the word omitting that pivot. Thus the nonzero columns have disjoint even supports, of sizes either none, 2, 4, or 2+2. The weight-four words form exactly one of these families:
- t=1: one 4-set;
- t=3: fixed pair joined to all pairs of a disjoint triple;
- t=5: all 4-subsets of a 5-set;
- t=9: all pair unions across two disjoint triples.
These are exactly the active 4-supports because their normalized top coefficients are odd and all other top coefficients vanish. Their union includes every coordinate used by the code. Every one-descent active triple is contained in an active 4-support: otherwise its normalized top coefficient is +/-2 with no 4-edge contribution; the only other 3-edge possibly on that support is forbidden by support uniqueness. (A zero-descent triple has top coefficient zero.) In particular, if t=1 and A=1 then every active triple lies in the same 4-set: a possible increasing triple using an outside coordinate is the only term involving that coordinate, and its monotone-pattern indicator genuinely depends on that bit, contrary to g depending on the code union alone. Hence at most four active triples when t=1.

## 2. Exclude M<=26

For M<=25, T+T'>=34 implies A+D>=3, contradicting E(A+D)=M/12<3. For M=26 at least 5/6 of orders are good, meaning A=D=1: P(A+D>2)<=E(A+D)-2=1/6. On every good order T=T'=17. Put t=a+b, t'=c+d. Since a=1-u,d=1-w,v=q-u-w,
```
t=13-2q+2(w-u), t'=13-2q+2(u-w), u,w in {0,1}.
```
Both t,t' in {1,3,5,9}. Their difference is zero or +/-4, so the unordered possibilities are (1,1),(1,5),(3,3),(5,5),(5,9),(9,9). The first gives q=6 and the second q=5 with w=0 on the t=1 side. Both violate the bound of four active triples in that side (q-w>=5).

For each remaining pair (3,3),(5,5),(5,9),(9,9), the entire fixed quadruple-support family has a **unique unordered decomposition** into the respective two code shapes. This is a finite support-only statement, verified by the self-contained standard-library [exact checker](../sims/check_mixed_endpoint88.py): fix the first shape canonically, let the second's shared set range over all subsets of the first vertex set, label its outside vertices consecutively, and enumerate every internal partition/shape of the second. Reject shared supports. Enumerate every candidate first shape on the union, testing the exact second shape on the complement, and quotient swapping equal sizes. There are respectively 292,26,280,516 distinct labeled unions in this enumeration, each with exactly one decomposition. Any decomposition on arbitrary labels is isomorphic to one tested since first shape is unique up to labels and outside vertices are freely relabeled. Thus on every good order any two distinct supports in one fixed shape have equal majority class (0/1 versus 2/3 descents).

Two arbitrary oriented distinct quadruples disagree in majority class on at least 7/30 of uniform orders. The same checker fixes the first oriented tuple (0,1,2,3), enumerates every relative second tuple with r shared vertices, and all (8-r)! rank permutations. The exact minima for r=0,1,2,3 are 20160/40320,2108/5040,240/720,28/120 respectively. Therefore a fixed pair cannot agree on 5/6 of orders. This excludes M=26 and proves the bound.

## 3. Exclude specific M=27 compositions

Now at least 3/4 of orders have A=D=1. On each, {T,T'}={17,18}; choose the direction with T=17. Still t=13-2q+2(w-u).

For q=0 this would give t=13, not a code shape. For q=1 it gives t in {9,11,13}; the only possibility is 9 with u=1,w=0, forcing the unique triple to be monotone on every good order, probability only 1/3.

For q=3 it gives t in {5,7,9}, so exactly one of u,w is one: exactly one of the three triples is monotone. This event has probability strictly less than 3/4. Indeed each triple's designated middle is between its endpoints with probability 1/3. For each pair of distinct triple supports the joint probability is at least 1/12, strictly larger if intersection size 0 or 1. Exact counts by the same rank-permutation checker for intersections 0,1,2 are 80/720,12/120,2/24. With p_i the probabilities exactly i monotone, E count=1 and E choose(count,2)>=1/4 imply p_1=1-2p_2-3p_3<=3/4, with strictness if any pair has overlap <=1. If all three pairwise overlap in two, their supports either share a common pair (union size five), or are three triples on four vertices. For each of these two canonical systems, all 27 designated-middle choices and every rank permutation give exact maxima 66/120 and 14/24 for p_1. This proves strictness in the remaining cases. Contradiction.

For q=6 we have p=3 and t in {-1,1,3}. The case t=1 violates q-w>=5 and the four-active-triple bound. Thus t=3,u=0,w=1. The reverse side has no active 4-edge, one increasing triple and five one-descent triples, with E(X'-1)=1/8. Its degree-three integer nonnegative excess has normalized Walsh coefficients of magnitudes at most one; the five distinct one-descent triples saturate their weight-three coefficients. As before all nonzero normalized coefficients form a linear code of dimension <=3. Such a code has at most four odd-weight words (odd parity is a nonzero linear functional), contradicting five weight-three words. This proves Theorem 1.

## 4. Endpoint balance

Fix v first. A 4-edge containing v can be increasing only if v starts it. Delete v from each such edge, discard other incident edges, keep all nonincident edges. The resulting mixed family covers every order on the remaining vertices, with p=28-d(v), q=f(v), and support uniqueness within each size. Theorem 1 gives d(v)<=4f(v)+1, and when f(v)=3 forbids d(v)=13 (M=27,q=3). Reverse orders to obtain the same for l(v).

For n=9 the inherited min degree ten forces f(v),l(v)>=3. Both sums are 28, so each endpoint-count distribution consists of eight threes and one four. The degrees for vertices with f=3 are <=12; the unique f=4 vertex has degree <=17. Since total incidence is 112, at least one degree exceeds 12, so the f=4 and l=4 vertices must be the same high vertex. Total degree forces exactly two possible profiles: (16,12^8) or (17,11,12^7).

## 5. Eliminate the degree-17 profile, and rigidify degree 16

Use the [previous switching theorem](component-switching-nine-vertex-agent88.md), [complete degree-four classification](global-min-degree-ten-agent88.md), [local nine-vertex classification](nine-vertex-tight-classification-agent88.md), and their explicit endpoint disagreement bound. In particular at least 2/3 of orders have a=d=1,b=c=13, called good here. The two 14-support tight families each have 56 incidences, use <=9 vertices, have positive degrees >=4 and no degree seven or common vertex. Any degree-four family is special, with degrees only 4,6,10; any eight-vertex nonspecial family has min degree six. Every nine-vertex family is special with two degree-ten vertices. Every global vertex is shared by the two active families on some good order (the first/last incident edges have majority-disagreement probability >=7/15).

A nine-vertex local family is impossible in either degree profile: each of its two degree-ten vertices would need global degree ten or opposite local degree >=4. For global degrees 11 or 12 this fails, for 17 it would require opposite degree seven, and there is at most one global degree-16 vertex. Thus both families use <=8 vertices. Each has an exclusive vertex of global degree >=11, so neither family is special and both have min positive degree >=5. The high vertex (16 or17) is always shared, because any exclusive degree exceeds 13 and would be larger than the local maximum (14 would make a common vertex). Every shared degree-12 vertex splits 6+6: the other positive pairs with min five use forbidden seven. A shared degree-11 vertex splits 5+6.

For any good split, denote exclusive sets X,Y and shared set S. Since an exclusive vertex has degree >=11, its incident list intersects every positive-degree list in its family (sum >14), hence its global nonneighbors are exactly the opposite exclusive set. Thus X union Y is one complete bipartite connected component of the fixed complement support graph, and other good splits either select the same component or a disjoint one within S.

First consider profile (17,11,12^7). Choose a good order on which the degree-11 vertex is shared, guaranteed by endpoint disagreement. Put a=|X|,b=|Y|, ell=its degree in the first family (5 or6), h=the high vertex degree in that family. Summing the 56 incidences there gives
```
12a+6(7-a-b)+ell+h=56,
h=14-ell+6(b-a).
```
Since both high-vertex local degrees are >=5, 5<=h<=12; hence a=b. The shared degree-11 vertex has degree five in one family, so that nonspecial family cannot have size eight. Both family sizes equal 9-a and therefore a>=2. If a>=3, local size <=6 makes degree 12 impossible (at most C(5,3)=10). Thus a=b=2 and each family has seven active vertices. Two exclusive degree-12 vertices in the first family occur together in at least 24-14=10 supports; this is also the maximum C(5,2)=10, so every support containing both and any two of the other five vertices is present. In particular every pair of shared vertices is adjacent. There is no nontrivial complement component in S, so all good orders must select the same component X union Y. This contradicts the existence of a good order sharing any vertex in it. The degree-17 profile is impossible.

For (16,12^8) use the same sum with all low shared degrees six:
```
12a+6(8-a-b)+h=56, h=8+6(b-a), 5<=h<=11.
```
It forces a=b,h=8. Again a>=3 impossible by local size <=6, and a=2 gives the same complete-pair contradiction. Thus a=b=1. Each good split has one exclusive degree-12 vertex per family, six shared lows of degree six per family, and the degree-16 shared high of degree eight per family. Its selected component is an isolated edge of the complement graph between low vertices; at least two such components must be selected by different good orders, otherwise the endpoint-disagreement contradiction recurs. This proves Theorem 2.

## Evidence scope and next target

The new exact checker uses only Python's standard library. Run python3 sims/check_mixed_endpoint88.py in this problem directory. The arithmetic core has eleven successful strict Lean 4.36.0-rc2 declarations in [MixedEndpoint88.lean](../sims/MixedEndpoint88.lean), using only propext, Classical.choice and Quot.sound; the Walsh and switching arguments are mathematical prose, not claimed kernel-formalized. The mixed theorem is standalone; the global nine-vertex conclusion depends on the earlier author-level tight-cover classifications. Novelty remains a scoped open review obligation. No original count change. The remaining n=9 target is the (16,12^8) isolated-edge-switching case, now with forced endpoint regularity; n=7,8 and exact f(4) remain open.
