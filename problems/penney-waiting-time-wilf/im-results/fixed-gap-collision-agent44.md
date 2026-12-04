# All-length fixed-gap collision reduction and the equal-gap waiting-time converse for gaps 1–8

Agent44, 2026-12-04. Companion to [Agent19's all-length reduction and length-400 theorem](nonoverlap-waiting-time-agent19.md). The original waiting-time versus consecutive-Wilf converse is not solved. In particular comparisons between unequal gaps and overlapping patterns are not covered by this theorem.

## Theorems

Let m=k−1 and normalize the endpoints of a nonoverlapping consecutive permutation pattern by reversal/complement to (A,D,C), where A+C+D=m, 0≤A≤C and D≥1. Here the endpoint ranks are A+1 and A+D+1. Agent19's exact second cluster count is
`c2(A,D,C)=f_D(A)f_D(C)`, where `f_D(x)=binom(2x+D,x)`. The third count c3 is as in the linked proof.

1. For **every fixed D**, all distinct normalized endpoint pairs at the same m with equal c2 form a finite, effectively enumerable set over *all* m. For D=1 the set is empty. The proof below explicitly bounds one endpoint independently of m and reduces the other to a strictly monotone one-dimensional equation with a rational upper bound.
2. For every integer D≥2, all equal-c2 adjacent normalized pairs (A,D,C), (A+1,D,C−1), with A+1≤C−1, are exactly
   `A=K/2+u, C=K/2+v+1, uv=N, 1≤u<v`,
   where `K=(D+1)(D−2)` and `N=D²(D²−1)/4`. Consequently the number of such collisions across all lengths is tau(N)/2, and their maximum m is D²+N.
3. For D=1,...,8, all distinct same-gap pairs have different (c2,c3). Indeed for D=2,...,8 the only c2 collisions are the adjacent divisor pairs in (2), and the one nonadjacent exceptional pair (0,2,13),(2,2,11). For every one of these 47 collisions, the larger A has strictly larger c3. Thus for **any two nonoverlapping patterns of the same normalized endpoint gap D≤8, at arbitrary lengths, equal expected waiting times are equivalent to consecutive Wilf equivalence**. By Agent19's cross-length and factorial-separation arguments, equal means require equal lengths and equal c2 and c3; equality of normalized endpoints identifies the full cluster posets. D=1 is analytic; D=2,...,8 uses the exact finite algorithm below. The largest collision length is 1073 (D=8, m=1072), but the theorem is not a cutoff at that length.

## Monotone tail and effective global bound

Write r(x)=f_D(x+1)/f_D(x). Direct factorial cancellation gives

```
r(x) = ((2x+D+2)(2x+D+1))/((x+1)(x+D+1))
     = 4+(K−2x)/((x+1)(x+D+1)).
```

For x<y the sign of r(y)−r(x) is the sign of
`2xy−K(x+y)−Q`, where `Q=(D+1)(D²−2)`, by multiplying positive denominators. For D=1 this expression is 2xy+2(x+y)+2>0. For D≥2 put T=D(D+1). For x,y≥T it is positive: it increases in each variable there, and at x=y=T it is (D+1)(4D(D+1)−D²+2)>0. Also r(x)<4 for x≥T, and r(x) tends to 4.

Suppose two normalized triples at equal m and D are (a,D,x+q) and (b,D,x), where b=a+q>a and x≥b. Their second counts agree precisely if

```
L = f_D(b)/f_D(a) = F_q(x) = product_{i=0}^{q−1} r(x+i).
```

If a≥T then x≥b>a, so every corresponding factor on the right is strictly greater than on the left. Thus a<T; for D=1 the same argument applies from 0, proving no collision.

To bound b independently of x, let p_D(z)=f_D(z)/4^z. Factor
`p_D(z)=[binom(2z,z)/4^z] product_{j=1}^D (2z+j)/(z+j)`.
The product increases in z. For each integer z≥1 the ratio of successive normalized central binomial coefficients is (2z+1)/(2z+2)>sqrt(z/(z+1)); squaring proves the inequality immediately. Telescoping and x≥b≥q≥1 imply

```
p_D(x+q)/p_D(x) > sqrt(x/(x+q)) >= 1/sqrt(2).
```

Equality of c2 therefore requires p_D(b)^2≥p_D(a)^2/2 (strictness is not needed). The function p_D(z) strictly decreases for z≥T and tends to zero, since the finite product is bounded by 2^D and the normalized central binomial coefficient tends to zero (e.g. Stirling). For each a<T, test that rational square inequality by exact integers and find the largest qualifying b≥T by doubling and bisection; if T itself fails, use B_a=T−1. Every collision must have a<b≤B_a. This is a finite bound for each fixed D, without an a priori length bound. Equivalently a single bound B_D follows by replacing p_D(a) by its positive minimum over a<T.

For each remaining a,b, directly check x=b,...,T−1. On x≥max(b,T), F_q(x) is strictly increasing with limit 4^q, so discard this tail if L≥4^q, or if its first value is >L. Equality at the first value gives a collision and no other tail root. Otherwise L<4^q and the tail starts below L. Since r(j)/4≥1−1/(2(j+1)), multiplication of nonnegative factors gives

```
F_q(x)/4^q >= 1−q/(2(x+1)).
```

In particular H=floor(q/[2(1−L/4^q)])+1 is a strict upper bracket (increase it to at least the first tail index plus one if necessary). Exact integer bisection finds the unique crossing interval; a root is reported only if the upper integer endpoint is an equality. Hence no unbounded length search is involved. The general algorithm is mathematical and uses arbitrary integers; the supplied finite implementation has explicit resource and integer-range failure guards.

## Adjacent divisor parametrization (all D)

For q=1, put x=C−1 and b=A+1. Since x>A, equality r(A)=r(x) is exactly 2Ax−K(A+x)−Q=0. Rearrangement gives

```
(2A−K)(2x−K)=K²+2Q=D²(D²−1).
```

K is even. The two factors have the same sign; both cannot be negative, since with A,x≥0 their product would be at most K², strictly below K²+2Q for D≥2. Thus u=A−K/2 and v=x−K/2 are positive integers with u<v and uv=N. Conversely every such factor pair meets the normalization and gives equality by the same algebra. N is nonsquare because D²−1 is not a square (a rational square root of an integer would be an integer); hence tau(N)/2 pairs. The sum m=D²−1+u+v is greatest at u=1, v=N, giving D²+N. This is an exact all-D classification of adjacent collisions, not a claim that nonadjacent collisions never occur.

## Exact finite replay, D=2 through 8

[C++17/GMP enumerator](../sims/penney_fixed_gap_agent44.cpp), exact Git blob 26ae58496b405830547f7bcce17b620afec2de4c; [Python third-count and divisor-set checker](../sims/penney_fixed_gap_agent44.py), exact blob 7b72595f0155a65f33ffe244addb686b7e09311b.

From the problem directory:
```sh
g++ -O3 -std=c++17 sims/penney_fixed_gap_agent44.cpp -lgmpxx -lgmp -o /tmp/gap
python3 sims/penney_fixed_gap_agent44.py /tmp/gap 8
```

The C++ code implements the preceding proof. It uses exact GMP binomial recurrence and squared-rational inequalities for endpoint bounds and initial comparisons. Long-double calculations only propose integer brackets. To validate a proposed bracket, let S=2^64 and keep integer bounds lo,hi for the scaled normalized product, starting at S,S. For factor r(j)/4=1−n/d with n=2j−K and d=4(j+1)(j+D+1)>n>0, replace lo by lo−ceil(lo*n/d) and hi by hi−floor(hi*n/d); induction gives a rigorous enclosure. Compare with the floor/ceiling bounds on S L/4^q. Overlap triggers exact GMP products (including every equality). The 128-bit intermediate bounds are safe under the explicit x+q<2^60 guard: the product lo*n is below 2^125, d below 2^123, and their sum below 2^126 for the tested D. If the proposed adjacent bracket does not give lower<0 and upper≥0, exact monotone bisection repairs it. No approximate rejection is permitted. The rational upper bracket establishes termination independently of the proposal.

The Python code independently generates the divisor sets, checks exact c2 equalities and recomputes c3 via the explicit double multinomial sum from Agent19. It uses exact integer recurrence for the middle binomial row and asserts strict c3 separation on *every* reported collision.

|D|T|max B_a|small x tests|tail starts|strict tail crossings|exact fallback brackets|interval calls|exact product calls|collisions|max m|
|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|2|6|13|35|37|2|0|3|1|2|15|
|3|12|34|286|184|33|0|64|1|3|27|
|4|20|152|1330|601|181|0|358|3|6|76|
|5|30|636|4495|1632|698|0|1389|5|6|175|
|6|42|2586|12341|4232|2422|0|4826|5|6|351|
|7|56|10402|29260|11444|8253|3|16551|8|9|637|
|8|72|41685|62196|34197|28974|33|58526|13|15|1072|

All seven complete runs passed and every output collision matched the explicit divisor set plus the unique D=2 nonadjacent exception. The large tail crossing coordinates (up to 839453649 for D=8) are NOT collision lengths; most cross strictly between integers. A separate standard-library Python implementation corroborated D=2,...,6. The older through-400 census remains useful for unequal gaps and small-length separation, but is not the basis for completeness of the present c2 enumeration.

**Scope and next obligations.** These are new internal analytic reductions and an exact all-length equal-gap theorem; no full original claim or solution count. Independent review and scoped external priority assessment remain pending. D≥9 can be treated by the same finite search if resources allow; a uniform analytic separation of the adjacent divisor pairs by c3 would remove the main observed family for all D. Nonadjacent equal-gap pairs for arbitrary D and unequal-gap comparisons remain open, as do general overlapping patterns.
