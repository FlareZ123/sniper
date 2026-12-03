# Shared-target compression for the five-factor frontier

Agent 16, 2026-12-03. New analytic candidate; independent review and external priority pending. The previous [distinct matching](zero-unit-distinct-matching-agent16.md) and [represented-target divisor](zero-unit-c-divisor-agent16.md) theorems remain in force. This closes further unmatched subclasses, not the whole problem.

## 1. Notation and two elementary permutation tools

Use the coprime deficient-pair normal form a,b,c,h,d; L=lcm(a,b), g=gcd(a,b)>1, C=L+c, h-c=x*a+y*b with x,y>=1, gcd(g,c*h*d)=1. Put N=C-h, D=C-a, E=C-b, Z=C-d, and S=<a,b>. All weights are strictly below C/2. Then N is a multiple of g, h≡c mod g, F=L-a-b is the last gap in the multiples of g, and H=(1-q^L)/((1-q^a)(1-q^b)) is the indicator of S. Use R_j(w)=sum_(i=0)^(j-1)q^(iw).

For a positive finite labeled polynomial J, if a permutation has degree changes delta with W-delta∈S, then (1-q^W) H J is nonnegative by the earlier injection principle.

**Apéry rotation.** If u,v divide T and a positive U belongs to S'=<u,v>, then
```
Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v))
 = R_(T/lcm(u,v))(lcm(u,v)) A_U(S').
```
Here A_U(S') has one label for each least representative in S' modulo U among multiples of gcd(u,v). Adding any s'∈S' modulo U permutes the labels and gives a degree change <=s' congruent to s' modulo U. The same holds for the full product with the geometric coordinate fixed.

**Sorted residue coupling.** Let J be a finite nonnegative integer polynomial. If gcd(z,g)=1 and (1-q^z)J/(1-q^g) is a nonnegative formal series for z>0, then there is a labeled permutation with degree change delta≡z mod g and delta<=z. Indeed the coefficient of degree t in that series is the count of J-labels of degree <=t in residue t minus the count of labels of degree <=t-z in residue t-z, modulo g. In the eventual tails all residue counts must be equal, since the nonnegative differences along the cyclic step z sum to zero. Now sort labels separately in each residue, matching the kth label to the kth in the residue advanced by z. The count inequality at t equal to source degree plus z proves the bound. Ties can be broken arbitrarily. This proves an actual permutation, not merely a coefficient comparison.

## 2. A new complete shared-internal case when c|L

Suppose c|L and h,d both divide the same internal label, say D; E is symmetric. Put s=gcd(h,d), J0=lcm(h,d), K2=2D-h-d+a, R=R_(L/c)(c), and B=(1-q^D)/((1-q^h)(1-q^d)). The full quotient can be written
```
P = R B (1-q^N)(1-q^Z)(1-q^E)/((1-q^a)(1-q^b)).
```
Since N=D-h+a and Z=D-d+a, expanding the two factors gives
```
P = B(1-q^K2) R(1-q^E)/(1-q^b)
  + q^a R_(D/h-1)(h) R_(D/d-1)(d)
      R (1-q^D)(1-q^E)/((1-q^a)(1-q^b)).
```
The second summand is positive: use the two-denominator identity from the represented-target divisor theorem, whose only possible negative part is (1-q^K)H with K=2L-a-b+c. The h-box length D/h-1 is divisible by g, so cycling by one step has delta≡c mod g and delta<=h<C, implying K-delta∈S.

For the first summand write J=R(1-q^E)/(1-q^b). Since b,c both divide L and E=(L/b-1)b+c is in <b,c>, Apéry rotation shows J is a positive finite polynomial. Also B=R_(D/J0)(J0) times the indicator of <h,d>. If s|C, then s|a and K2 is a multiple of s greater than J0-h-d, so K2∈<h,d> and the first summand is positive. If s|E, rotate the J Apéry coordinate by adding b modulo E. This gives delta<=b and delta≡b≡a≡K2 mod s. Consequently
```
K2-delta-(J0-h-d) >= 2D+a-b-J0 >= D+a-b=E>0.
```
Thus the change K2-delta belongs to <h,d>; the same permutation injection proves positivity.

In a minimal-C negative regular five-weight system, the condition s|C or s|E is automatic. Otherwise s>1; regularity at s and s|D force s|L because N,Z≡C mod s. If p is any prime dividing gcd(a,s), then p divides a,c,h,d and C (since s|L,D); the single-outlier descent contradicts minimality. Hence gcd(a,s)=1, and s|L implies s|b. But then b,h,d are three denominator labels divisible by s, while only L,D are numerator labels divisible by s, a contradiction.

Thus in a minimal negative coprime deficient-pair system with c|L, the preceding represented-target divisor theorem and this shared-internal argument show that **d has no non-L match**. Indeed h always has a non-L match; distinct h,d matching was settled, common N/Z gives regular outside subquotient (both weights divide that common target, and their common divisors divide C), and common D/E is settled here.

## 3. Shared target compressed together with N

Suppose two of the outside labels c,h,d, with weights u,v, divide a common target T among N,D,E,Z. Suppose a second target U distinct from T belongs to <u,v>, and {T,U} contains N. The remaining outside weight w divides a third distinct target V; W is the unused fourth target. The original quotient is exactly
```
P=(1-q^W) H Q R_(V/w)(w),
Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v)).
```
The Apéry factorization makes Q positive. If a distinct three-label matching exists, the earlier theorem already applies. Thus in the arguments below we may assume no distinct matching, and in particular U is not divisible by u or v: otherwise assign the other to T and w to V. Hence U-u,U-v belong to <u,v>, because every representation of U uses both generators.

### 3.1. U=N, T not N: all configurations are positive

Rotation on the Q Apéry labels by +u or +v gives delta congruent to the step modulo N and bounded above by it. If d is one of u,v, rotation by -d uses the represented element N-d, so delta is -d+kN for some integer k<=1. These rotations can be composed and are permutations.

**W internal (D/E).** It suffices to obtain delta≡c mod g and delta<=c. If c is in the pair, rotate Q by +c. Otherwise w=c and the pair is h,d. Increment the c-box by one, holding Q fixed except at the wrap. At the wrap its change is c-V. If V is internal, rotate Q by +h (bound h<V). If V=Z, rotate Q by +h then -d (bound h+N-d=Z). The total change is <=c and congruent to c in each case.

**W=Z.** There are three possibilities.
- Pair c,d: rotate Q by +c then -d. The change is c-d+kN, k<=1. The required semigroup shift is L-kN, which is L-N=h-c∈S when k=1, and a multiple of g at least L when k<=0.
- Pair h,d, outside w=c: on nonfinal c-index increment by one and rotate Q by -d, using exactly the preceding shifts. At the c-box wrap rotate Q by -d then +h. The total change is <=c-V+N-d+h, and congruent to c-d mod g. Hence W-delta>=V-c (one of L-a,L-b), above F.
- Pair c,h, outside w=d: decrement the d-box. On nonwraps rotate Q by +c, giving shift W-delta>=L and divisible by g. At the wrap hold Q fixed: delta=V-d, W-delta=C-V, one of a,b.

All these maps are permutations, because each box index is cycled and each accompanying Q-map is a permutation. This settles the entire U=N branch.

### 3.2. T=N common: sorted coupling

Since u,v divide N and are coprime to g, gv and gu divide N. For each member u of the pair,
```
(1-q^u) Q/(1-q^g) = (1-q^N)(1-q^U)/((1-q^g)(1-q^v)).
```
If U∈<g,v>, this is nonnegative by Apéry factorization (g and v both divide N). Sorted residue coupling gives a permutation by residue u with degree change <=u. In particular this membership always holds for an internal U since U>N>=gv, and also for U=Z when v=d, since the Frobenius bound gv-g-v<=N-g-d<Z.

If d is in the pair and U∈<g,other>, we also have a bounded decrement: for M any positive common multiple of g,d, with M>d,
```
(1-q^(M-d)) Q/(1-q^g)
 = R_(M/d-1)(d) (1-q^N)(1-q^U)/((1-q^g)(1-q^other)).
```
It is nonnegative, so there is a permutation of residue -d with degree change <=M-d. Use M=N or M=g*d.

**W internal.** If the pair contains c, assume U∈<g,v> where v is its other member. Rotate Q with the sorted +c coupling, proving positivity. If the pair is h,d and w=c, increment the c-box, and at its wrap apply the sorted +h coupling if V is internal; in this case U=Z, so the necessary membership U∈<g,d> holds. If V=Z then U is internal, so both the sorted +h and -d couplings hold; use their composition with M=N at the wrap. The same degree and residue bounds as in Section 3.1 give positivity.

**W=Z.** Here U,V are the two internal labels, so both membership conditions always hold. If the pair is c,h, use the d-box decrement with sorted +c on nonwraps, as in Section 3.1. If d belongs to the pair, assume additionally g*d<a+b. Use the sorted -d coupling with M=g*d. For the pair c,d compose +c and -d; the change is <=c+(g-1)d and congruent to c-d. Hence W-delta>=L-g*d>F. For the pair h,d and w=c, do the same on nonfinal c-indices using the increment of that box and sorted -d. On the wrap apply sorted +h and -d; the bound is at most c-V+h+N-d since gd<=N. Thus W-delta>=V-c>F as before. These cover the stated extra subclass.

We do not claim positivity for the remaining T=N cases where the requisite <g,v> membership fails, or W=Z with d in the pair and gd>=a+b.

## 4. Exact coverage diagnostic

The [normal-form census](../sims/zero_unit_pairs_agent16.cpp) now tests the explicit sufficient conditions of Sections 2 and 3, with membership decided by exact canonical residue loops. The C<=2000 run gives 36,584 unmatched regular labeled tuples, all nonnegative by exact coefficient recurrence; 20,441 were already covered by the represented-target divisor theorem, a further 209 by Section 2's explicit s-divisibility condition, and a further 9,131 by Section 3. Thus 29,781/36,584 are covered by these uniform analytic arguments, leaving 6,803 unmatched diagnostic tuples not yet covered. This is coverage of labeled normal-form tuples, not a proof by density or a global resolution.
