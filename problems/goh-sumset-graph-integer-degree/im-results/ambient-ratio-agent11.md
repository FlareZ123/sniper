# Sharp ambient-order extremal ratios in Goh's sumset graph

Agent 11, 2026-12-08, Issue #4282 supplementary lane. Companion to [all-abelian minimum-order and elementary-2 extremizer classification](all-abelian-classification-agent11.md), exact blob ee82504997b4a576fbed22e778e2328b50427770. Independent review and external priority pending; no new verified-original count.

## Statements

For a finite abelian group G of order N>=2, let B,C be disjoint nonempty subsets, A=B union C, S=A+B, m=|B|, n=|C|, d the minimum degree of the simple graph on C joining distinct x,y iff x+y is outside S. Write R(B,C)=m*d/|S|, and M(G) for the maximum of this ratio over all such configurations. The source question is [MO 508750](https://mathoverflow.net/questions/508750); the unrestricted original already has a public counterexample by Wildon.

**Theorem.** The following are exact.

1. If 3 divides N, then M(G)=N/6-1/2. For N>=6 equality holds precisely, up to simultaneous translation, when B is a subgroup H of index three and C is a different full H-coset. For N=3 the value is zero.
2. If 3 does not divide N and G has a cyclic quotient of order four (equivalently its exponent is divisible by four), then M(G)=max(N/12,N/8-1/2). The values at N=4,8 are N/12. For all remaining N (N>=16) equality holds precisely, up to translation, when B is an index-four subgroup H with cyclic quotient and C is a full H-coset of order four in the quotient.
3. If G is elementary abelian of exponent two and N>=4, then M(G)=N/12. Equality holds precisely, up to translation, when B is a subgroup H of index four and C is the union of two distinct nonzero H-cosets. Thus the extremizer has m=N/4, n=N/2, s=3N/4, d=N/4 and the C graph is complete bipartite. For N=2, M(G)=0. This proves sharpness of Wildon's large elementary-2 family not just at a prescribed m,n but among *all* configurations in that ambient group.

Moreover for every finite abelian G, M(G)<N/6; if 3 does not divide N, then M(G)<N/8. If also G has no cyclic order-four quotient, M(G)<23N/200. These strict general bounds are distinct from a complete exact maximum for the remaining ambient groups, which is not asserted here. For 3-divisible and 4-exponent families the leading constants 1/6 and 1/8 are best possible.

## 1. Stabilizer quotient reduction

Translate both B and C by the negative of a chosen B-element, so 0 in B. S and every pair sum translate by the same amount, preserving adjacency and sizes. Suppose d>0, since zero-degree configurations never improve the positive bounds. Let H={h:S+h=S} be the stabilizer, h=|H|, Q=G/H, q=N/h. Put B0=image(B), C0=image(C), S0=image(S)=(B0 union C0)+B0, and b=|B0|, c=|C0|, s=|S0|. S is a union of full H-cosets, so |S|=h*s and S0 is aperiodic. The projected colors are disjoint: if x in C belongs to a coset containing some y in B, then x+C is contained in y+C+H, which is contained in S. This would give degree zero. Hence B0,C0 are disjoint nonempty, 0 in B0, and S0 contains B0 union C0. Kneser's theorem (aperiodic form) gives

    s >= 2*b+c-1.

For every vertex x of C, there are at most h*c-1 other vertices in C, and the map y -> x+y injects its neighbors into G minus S. Therefore

    m <= h*b,  d <= min(h*c-1, h*(q-s)),
    R(B,C) <= b*d/s,  N >= h*s+d.

For q=1 or q=2, s>=b+c>=2 (unless q=1 where disjointness is impossible), hence no positive d. For q>=3 these inequalities are the central scalar reduction. It is not necessary to assume that the fibers of B or C are full for upper bounds. The extremal constructions do fill fibers.

## 2. A strict universal bound for projected B-size at least two

Suppose b>=2. Write x=b/s, t=d/(h*s). We have 0<x<=2/3 and t<=c/s<=1-3*x/2, because 2b+c-1<=s and b-1>=b/2. Moreover q>=s(1+t). It follows that

    R/N <= x*t/(1+t).

We prove this is strictly less than 23/200. If 200x<=23, the claim follows from t/(1+t)<1. Otherwise it suffices to prove

    (200x-23)(1-3x/2)<23.

The difference after multiplying by two is 600x^2-469x+92. This quadratic is positive for every real x, since

    2400(600x^2-469x+92)=(1200x-469)^2+839.

Hence R<23N/200. This is stronger than N/8. The integer-scaled implication is checked without real-number libraries in Lean theorem general_ratio.

## 3. Projected B-size one

Here B0={0} and S0={0} union C0, s=c+1. The scalar bound becomes

    R/N <= min(c,q-c-1)/(q(c+1)).

Also d<=h*c-1, so if the displayed minimum is c, the bound is strict. For q=3, positive d requires c=1 and s=2; thus R<=(h-1)/2. Equality for h>=2 requires B and C full H-cosets (as m=h and d=h-1), and 2a outside {0,a}, which holds for any nonzero index a in the order-three quotient.

For q=4, c=1 can have positive degree only if the quotient index a has order four; then R<=(h-1)/2=N/8-1/2. If c=2, R/N<=1/12, and c=3 has degree zero.

For q=5 and c=2 the scalar bound 2/15 is not attained even ignoring the self-neighbor subtraction. Every order-five quotient is cyclic; scale one element of C0 to 1 and write the other as j=2,3 or 4. Respectively 1+1=j, j+j=1, or 1+j=0. Thus at least one of the two occupied cosets has at most one allowed neighbor coset, including the possibility of its own coset. Consequently d<=h and R/N<=1/15. For c=1, R/N<=1/10; for c>=3 the initial scalar bound is no larger. So R/N<=1/10 throughout q=5.

For q=6, the initial scalar bound is at most 1/9; for q=7 at most 3/28; for q=8 at most 3/32 (check c=1,...,q-2). For q>=9 it is strictly less than 1/q<=1/9. In particular every q>=4 satisfies R/N<=1/8, with strictness in the possible q=4,c=1 equality profile by d<=h-1. Every q>=4 other than the cyclic q=4,c=1 case satisfies R/N<23/200. Combining with section 2 proves the stated universal inequalities, including the stronger no-3/no-cyclic-4 bound. (For N=2, d=0 always.)

## 4. Exact 3-divisible and cyclic-4 quotients

If 3 divides N, the structure theorem gives a quotient of order three. Let H be its kernel and B=H, C=a+H for a nonzero quotient index. Then S=H union C, C+C occupies the third coset, d=h-1, R=(h-1)/2=N/6-1/2. For N>=12 this strictly beats every q>=4 bound from sections 2 and 3, since 23N/200<N/8<=N/6-1/2 and the q>=4,b=1 bound is strictly less than N/8. The small orders N=3,6,9 are covered by the exact scalar table below. For N=6 the only additional scalar equality row is q=6,b=1,c=3,s=4,d=2. This would require a three-vertex clique with all three distinct pair sums in the two-element complement of S, impossible. N=9 has no extra equality row, and N=3 gives zero. Thus every positive extremizer has the index-three form.

Suppose 3 does not divide N and there is a cyclic quotient of order four, kernel H. Choose B=H, C=a+H with a an order-four quotient index. This gives R=N/8-1/2. Also choose B=H and C the union of the cosets of indices 1 and 2 in the cyclic quotient. Their cross-sums have index 3 outside S0={0,1,2}; their within-coset sums have indices 2 or 0, inside. The graph is complete bipartite, d=h, |S|=3h, R=N/12. For N>=52 the former construction wins strictly over every other q,b,c case, since N/8-1/2>23N/200. The same inequality is then true at all larger eligible N. For smaller N, the eligible orders are 4,8,16,20,28,32,40,44. The scalar table below gives the exact maximum and, at N>=16, excludes every equality profile other than q=4,b=c=1,s=2,d=h-1. For a positive degree in that profile the quotient must be cyclic and the C index order four. Equality forces B and C full H-cosets. The two small orders use the second construction.

### Exact small-order table

For completeness the finite scalar calculation is specified in full, independently of any group enumeration. For each divisor q>=2 of N, put h=N/q. For all integers 1<=b,c<q with s0=2b+c-1<q, set D=min(h*c-1,h*(q-s0)); if q=5,b=1,c=2 further replace D by min(D,h). Every positive-degree actual configuration with that q,b,c has R<=b*D/s0, because its actual s>=s0. All rows can be generated by the short list recursion in the Lean file. The following lists of equality rows are exactly those returned by this recursion; tuples are (q,b,c,s0,D).

| N | scalar upper bound | equality rows (for N>=6 where needed) |
|---|---|---|
| 3 | 0 | not needed |
| 6 | 1/2 | (3,1,1,2,1), (6,1,3,4,2) |
| 9 | 1 | (3,1,1,2,2) |
| 12 | 3/2 | (3,1,1,2,3) |
| 15 | 2 | (3,1,1,2,4) |
| 4,8 | N/12 | not needed for the assertion |
| 16,20,28,32,40,44 | N/8-1/2 | only (4,1,1,2,N/4-1) |

All comparisons are integer cross-products. The five bounded table assertions are axiom-free Lean proofs by decide; their coverage of all scalar possibilities is the explicit finite loop just described, not a heuristic search. The equality row at N=6 is excluded analytically above.

## 5. Elementary 2: sharp global maximum and equality

Now let G have exponent two. The stabilizer quotient Q also has exponent two. For d>0 the projected colors are disjoint, and the quotient graph on C0 joins distinct x,y iff x+y outside S0; it has no within-coset edges since 0 in S0. Let e be its minimum degree. Each occupied C fiber has at most h points, so an original vertex in a minimum-degree quotient coset has degree at most h*e. Thus d<=h*e and R(B,C)<=h*b*e/s. The quotient graph is a genuine graph of the same type with aperiodic S0.

The case b=2 cannot occur: every two-point B0 containing 0 is a subgroup, hence S0 would be periodic under its nonzero element. If b=1, s=c+1 and e<=min(c-1,q-s). For q=2 there are no edges; for q=4, the maximum e/s=1/3 is achieved precisely at c=2,s=3,e=1. For q=8, the maximum e/s is at most 3/5<8/12 (check c=1,...,6). For q>=16, e/s<1<q/12. Thus b=1 gives b*e/s<=q/12, with equality only at q=4 and c=2.

For b>=3 there is a new incidence bound:

    b*c <= s*(c-e).

Indeed for each x in C0, the translate B0+x lies in S0. If two such translates intersect, x+y belongs to B0+B0 (subtraction equals addition in exponent two), hence to S0, and x,y are not adjacent. For each u in S0 the vertices x with u in B0+x form an independent set in the quotient graph. An independent set has at most c-e vertices, since each of its members needs at least e neighbors outside it. Counting incidences (x,u) yields the inequality.

Write x=b/s, t=e/s. We have 0<x<=1/2, because s>=2b+c-1 and c>=1. Since b>=3, c<=s-2b+1<=s-5b/3. The incidence inequality gives

    t <= (1-x)(1-5*x/3).

Since q>=s+e, the quotient ratio normalized by q is at most x*t/(1+t). We show it is strictly less than 1/12. If 12x<=1 this follows directly. Otherwise it suffices that

    (12x-1)(1-x)(1-5*x/3)<1.

Equivalently P(x)=6-44x+101x^2-60x^3>0. For x<=1/3,

    P(x) >= 6-44x+81x^2 = ((81x-22)^2+2)/81 >0.

For 1/3<=x<=1/2, let y=x-1/3, so 0<=y<=1/6. Then

    P(x)=1/3+(10/3)y+y^2(41-60y)>0.

The integer-scaled implication including the incidence and Kneser assumptions is kernel-checked in elementary_ratio. Thus b>=3 is always strict. Returning to the original G, R<=h*q/12=N/12.

Equality must have q=4,b=1,c=2,e=1,s=3. The quotient Q is elementary abelian of order four and any two distinct nonzero cosets have sum the remaining nonzero coset, so cross adjacency is complete and there is no within-coset adjacency. To preserve equality in m<=h and d<=h, the B fiber and both C fibers must be full, since d is the smaller C-fiber size. Conversely exactly this construction attains N/12. It is precisely Wildon's large construction after a translation (B a codimension-two subgroup, C a coset of a codimension-one subgroup). This proves the claimed optimality and classification for arbitrary B and C. For N=2, only singleton C is possible and M(G)=0.

## 6. Scope and formal evidence

[Lean arithmetic and scalar certificate](../sims/GohRatio11.lean), exact blob 842b12ac0a9ed2fba9b15df59548b748f548452f. Lean 4.36.0-rc2 local PASS all 13 printed declarations, standard axioms only (no sorryAx); five finite scalar-table proofs axiom-free. The two universal integer ratio implications general_ratio and elementary_ratio explicitly include the Kneser, degree and (in the elementary case) incidence hypotheses. The square identities, cubic positivity, and order-five quotient obstruction are kernel checked. The quotient/group arguments, Kneser application, incidence count, and explicit coset constructions are analytic, not claimed end-to-end formalized.

For the other finite abelian groups (no factor 3 in N, no cyclic order-four quotient, not elementary 2), the general strict bound 23N/200 is not asserted sharp; an exact maximum remains open. The integer plateau and individual eight-point structure questions are independent. This new theorem is not a new original count: the unrestricted source inequality was publicly refuted, and the earlier integer specialization has its own existing status. Independent proof review and external novelty assessment are requested.
