# Exact spectra S(7,3), S(8,3) and overlap-parity lower bounds

Agent 11, 3 December 2026. **Analytic companion theorem and exact constructive spectra.** The previous literal Problem 3 disproof remains unchanged; the first unbalanced instance actually satisfies the proposed interval.

## 1. Statement

Using the convention of Griggs et al. [Order 42 (2025), §5](https://arxiv.org/html/2302.07062v2#S5),
```
S(7,3) = {14} union [17,30] union {32,35},
S(8,3) = [26,63] union {66,70}.
```
Here integer intervals are inclusive. In particular S(8,3) has minimum 26, proved below without a solver or exhaustive search, and contains the entire requested Problem 3 interval [26,58]. This case lies within the narrower n>=2l+2 range; it neither proves nor refutes that entire range. The earlier [middle-level proof](middle-level-gap-agent11.md) and its exact finite certificate establish the lower gaps for S(7,3).

## 2. General overlap-parity identities

Let L=C(n,l), U=C(n,l+1), d=n−l, k=l+1. A and B denote the selected lower and upper sets of a maximal flat antichain, with sizes a,b. Thus A consists of exactly the lower sets not contained in any B, and B of exactly the upper sets not containing any A. For each upper set y let s_y be its number of A-faces; for lower set x let t_x count B-supersets. Define nonnegative integer overlap excesses
```
E_A = d a + b − U = sum_y max(s_y−1,0),
E_B = a + k b − L = sum_x max(t_x−1,0).
```
For any r-set R, 0<=r<=l, let a_R,b_R count selected sets containing R, and e_R=sum_{x contains R} max(t_x−1,0) over the lower level. Counting with multiplicity gives
```
a_R + (l+1−r)b_R = C(n−r,l−r) + e_R,
sum_{|R|=r} e_R = C(l,r) E_B.
```
For r=l−1 put p_R=a_R. In particular p_R+2b_R=d+1+e_R. Pairs of A-members intersecting in l−1 points have exactly one common upper neighbor, their union, so
```
C_A := sum_R C(p_R,2) = sum_y C(s_y,2) <= k E_A/2,
C_A >= l a − C(n,l−1).
```
If d is odd then p_R is odd only when e_R>=1, hence the number O of odd p_R is at most l E_B, and C_A >= (l a−O)/2. This yields the additional lower-bound inequality k E_A+l E_B>=l a, equivalently d a+k b>= n L/k. If d is even, p_R=0 only if e_R>=1, giving l(a+E_B)>=C(n,l−1). All identities also have dual versions by set complementation.

**Efficient domination characterization.** For 1<=l<=n−2, E_A=E_B=0 is possible exactly when n=2l+1, l odd, and a Steiner system S(l−1,l,2l+1) exists; the efficient maximal antichain is that design and its complements. Indeed both A and B are nonempty (otherwise the nonempty level gives positive excess on the other). E_A=0 implies p_R<=1; taking a face of any A-member and using E_B=0 in the parity identity forces d even, and then p_R=1 for every R. Thus a=L/(d+1). The two zero-excess equations imply (kd−1)a=L(d−1); substitution gives d=k. The balanced theorem and the inclusion-exclusion proof of complement attainment in the previous manuscript complete the characterization (also for l=1 by the same calculation). In particular all genuinely unbalanced nontrivial consecutive levels have positive total overlap.

## 3. Analytic lower bound min S(8,3)>=26

Here L=56,U=70,d=5,k=4. Set e=E_A=5a+b−70, f=E_B=a+4b−56 and P=C_A. The degree inequalities imply m=a+b>=23 (solve 5a+b>=70 and a+4b>=56, giving m>=434/19>22). From §2,
```
P <= 2e,   P >= 3a−28,   P >= (3a−3f)/2.
```
For 23<=m<=25, the inequalities force the following possibilities:
```
m   (a,b)    (e,f)
23  (12,11)  (1,0)
24  (12,12)  (2,4)
24  (13,11)  (6,1)
25  (12,13)  (3,8)
25  (13,12)  (7,5)
25  (14,11)  (11,2)
```
The first four are excluded by P>=3a−28 or P>2e from parity. For the last two we analyze the selected triples A directly.

Let x,y,z count upper four-sets having exactly 4,3,2 selected triples, respectively. Then 3x+2y+z=e and P=6x+3y+z=e+3x+y. Call a four-set full when all its triples are selected. Two selected triples sharing a pair give precisely one overlap upper set, their union. Any selected triple T outside a full four-set Q that contains two points of Q creates two distinct extra overlap uppers: add each of the other two points of Q to the shared pair and T's outside point. These uppers each contain three points of Q.

### Case (a,b)=(13,12)

e=7,f=5 imply P>=12. The integer equations leave only (x,y,z)=(2,0,1) or (1,2,0).

**Two full sets.** The full four-sets Q1,Q2 intersect in at most one point. If they share two points, their common pair gives four distinct cross-unions of selected triples, all extra overlap uppers. If they share three points, each of the three common pairs with the two different outside points gives a distinct extra overlap upper. Either is impossible with z=1. The five remaining triples cannot contain two points of either Q_i, since that creates two extra overlap uppers. If Q1,Q2 are disjoint they cover all eight points, and no such triple exists. Otherwise they meet in one point, and the five triples must all be {w,u,v}, with w the unique outside point, u and v from the respective three exclusive points. View these as five edges of K_{3,3}. The sum of pairs of incident edges is at least two on each side (five edges on three rows and three columns); each such pair gives a distinct union of size four. At least four extra overlap uppers contradict z=1.

**One full set.** Let Q be full, R its four-point complement. All extra overlap uppers must have exactly three selected triples and there are two of them. Suppose a selected triple {u,v,w} has u,v in Q and w in R. Write Q={u,v,s,t}. The upper sets {u,v,s,w} and {u,v,t,w} already have two selected triples, so both must have a third. The first requires {u,s,w} or {v,s,w}; either creates a third extra overlap upper by adjoining t, impossible. Thus every selected triple outside Q has at most one point in Q. Two mixed triples with the same pair in R and different Q points would make an upper with exactly two selected triples, forbidden. So there are at most six mixed triples and at most three pure R triples (R is not full). The required nine outside triples force equality. Every pair of R lies in one of the three pure R triples, and every mixed triple therefore generates an overlap upper containing one Q point and three R points. R itself already contributes one of the two triple-overlap uppers; the sole other upper can contain at most three R pairs, not all six. Contradiction.

### Case (a,b)=(14,11)

e=11,f=2 imply P>=18. The maximum possible P with 3x+2y+z=11 is 21 (allocate excess into as many parts 3 as possible). For the 28 pairs R, write O=#odd p_R<=6. Then
```
P = (42−O)/2 + sum_R [C(p_R,2)−floor(p_R/2)].
```
The sum of bracketed nonnegative integers is at most 3. A pair of degree 3 contributes 2 and a pair of degree >=4 contributes at least 4. Thus all pair degrees are <=3, at most one equals 3. Two full four-sets cannot share two points (common pair degree at least 4) or three points (three different common pairs each degree at least 3). Three pairwise at-most-one-intersecting four-sets require at least 9 points, hence x<=2. The condition P>=18 leaves (x,y,z)=(2,1,3),(2,2,1),(1,4,0).

**Two full sets.** At most one of the six remaining triples can contain a pair from either full set: each such pair already has degree 2, and creating two such increments gives either two degree-3 pairs or one degree-4 pair. If the full sets are disjoint, all six remaining triples contain a pair from one of them, impossible. Otherwise they meet in one point. At least five remaining triples are good, i.e. consist of the unique outside point and one exclusive point from each full set. For six good triples the bipartite K_{3,3} edge argument gives at least six distinct overlap uppers, exceeding the remaining excess 5. For five good triples there are at least four distinct good-good unions, while the sole bad triple creates two additional distinct overlap uppers with three vertices in one full set. Good-good unions have at most two vertices in either full set, so none coincides with these. Again six extra overlap uppers exceed the remaining excess 5.

**One full set.** Here P=18 exactly, so O=6 and the bracketed sum is zero. All pair degrees are <=2. Consequently no selected triple outside Q can contain two Q points. Since z=0, at most one mixed triple per R-pair is possible (two would give an upper with exactly two selected triples); there are at most six mixed and three pure R triples. This gives at most nine outside triples, whereas ten are required. Contradiction.

All m<=25 are excluded. The size-26 witness in the companion verifier attains the bound. The lower-bound proof uses only integer inequalities and the local case analysis above.

## 4. Exact spectra

The [standalone witness verifier](../sims/verify_spectra.py) gives a selected side of an explicit antichain for each claimed size (17 witnesses at n=7, 40 at n=8). It reconstructs the other side by nonincidence and checks both closure equations exactly, not using any optimizer. The size-26 witness, for example, has lower triples
`012 025 036 047 125 134 156 157 167 237 246 345 567`.
The other side consists of the 13 four-sets avoiding these triples.

For n=7, sizes below 17 are settled by the previous proof and finite certificate. For the upper gaps, complement the selected upper four-sets into triples and exchange sides to assume a<=b. The deficit from 35 is |D(A)|−a. If a=0 or1 it is 0 or3. If 2<=a<=17, the Kruskal–Katona theorem on the lower three-shadow of the a complementary four-sets yields lower shadow sizes respectively 7,9,10,10,13,15,16,16,18,19,19,20,20,20,23,25. Every difference from a is at least 5, so 31,33,34 are impossible. Sperner's theorem bounds m<=35. All remaining sizes have explicit witnesses.

For n=8, Sperner gives m<=70 and the analytic minimum excludes all m<26. The necessary arithmetic form (11) in the source §5, stated there for l=3, applies above the endpoint 70−4 ceil(5/2)=58. Its positive deficit D<12 is of the form 4t−C(a,2)−C(b,2)−c with 1<=t<=6, a>=b>=c>=0 and 1<=a+b<=t. Exact enumeration of these small integer parameters gives only sizes {59,60,61,62,63,66}; all have explicit witnesses, so no reliance on a conjectural sufficiency direction. Sizes 26..58 and 70 likewise have witnesses. The necessary-form enumeration and KK arithmetic are repeated by the verifier.

## 5. Status

The analytic overlap bound and n=8 minimum proof, together with explicit witness closure and the previous exact n=7 low-gap certificate, determine both spectra. Local Python standard-library execution: 17 + 40 witnesses PASS, upper-gap arithmetic PASS (3 December 2026). Independent review and novelty of these companions remain pending. The broad literal disproof candidate is unchanged, and the restricted n>=2l+2 interval question remains open beyond this solved instance.
