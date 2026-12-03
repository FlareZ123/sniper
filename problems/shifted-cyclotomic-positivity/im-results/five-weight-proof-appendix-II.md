# Five-weight proof manuscript: Appendix II — primitive pair and matching cases

See [main manuscript](five-weight-complete-manuscript.md). This is a fixed mathematical source bundle. Historical introductions, diagnostic reports and status statements are retained as source context; they do not supersede the complete candidate. Each source's author and blob are identified below.

---

## Lemma II.1: zero-unit-c-divisor-agent16.md

Original blob: `6d81620ebd02b5fd340accaa644e52bce4f30583`. Reproduced proof source follows.

### Zero-unit five-factor frontier: represented-target divisor subclass

Agent 16, 2026-12-03. Analytic companion to the unit-face, single-outlier descent and distinct-matching proofs. This does not resolve the entire zero-unit case.

## Theorem

Use the coprime deficient-pair normal form of [the distinct-matching proof](zero-unit-distinct-matching-agent16.md):
`a,b,c,h,d; C=L+c; g=gcd(a,b)>1; L=lcm(a,b); h=c+xa+yb` with positive integers x,y, all weights strictly below C/2, gcd(g,chd)=1. Put N=C-h, D=C-a, E=C-b, Z=C-d. Assume polynomiality. If c divides L, then positivity holds in any of these cases:

1. h,d can be assigned distinct divisible targets from N,D,E,Z;
2. (1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) is a polynomial;
3. d divides Z.

In particular this covers a large part of the unmatched Hall-obstruction branch, even when c has no non-L match. All proofs are uniform in C.

## Tools

Write R_t(w)=sum_{j=0}^{t-1}q^{jw}, R=R_{L/c}(c), H=(1-q^L)/((1-q^a)(1-q^b)). H is the indicator of S=<a,b>. All multiples of g strictly greater than F=L-a-b belong to S. In particular N is a multiple of g, h≡c mod g. Define K=F+C=2L-a-b+c. For X a nonnegative multiple of a and Y a nonnegative multiple of b, the elementary identity
```
R (1-q^(X+c))(1-q^(Y+c))/((1-q^a)(1-q^b))
= (1-q^(X+Y+c)) H + q^c R R_(X/a)(a) R_(Y/b)(b).
```
follows by expanding the two factors, with R_0=0. Also for w|L and w|V,
```
R (1-q^(V+c))/(1-q^w)
= R R_(V/w)(w) + q^V R_(L/w)(w)
```
when V>=0. We only use V=L or L-w.

**Permutation criterion.** Suppose J is a finite collection of individually labeled monomials q^j (multiplicity allowed), each carrying a shift K_j≡c mod g, K_j>=K. If there is a permutation π of J such that δ=deg π(j)-deg j≡c mod g and δ<C, then
H sum_j q^j(1-q^K_j) has nonnegative coefficients. Indeed map each negative contribution at s+j+K_j (s∈S) to the positive contribution with label π(j) and semigroup element s+K_j-δ. The latter is in S since K_j-δ>F and is divisible by g. This is injective by bijectivity of π and translation on each label. This proof works in formal series without assuming separate polynomiality. Use the criterion in particular with constant K_j.

## Case 2: regular outside subquotient

Let Q be the stated polynomial in h,d. The first identity with X=L-a,Y=L-b reduces P to H(1-q^K)Q plus a positive product if Q has a nonnegative labeled expansion and permutation as above. If h,d have distinct matches to N,Z, Q is a product of two geometric sums. The box matched to N has length divisible by g and weight coprime to g; cyclically increment its index by a step t∈[1,g-1] giving degree change c modulo g. All degree increments are <N<C.

Otherwise h,d both divide the same T∈{N,Z}, and the other U is divisible by s=gcd(h,d) by regularity. Put J0=lcm(h,d). Since J0<=T<C and U equals C-h or C-d, U>J0-h-d, so U∈S'=<h,d>. The subquotient has the positive expansion R_(T/J0)(J0) times the Apéry polynomial A_U(S')=(1-q^U) sum_{v∈S'}q^v. Its labels are the least representatives in S' of the multiples-of-s residue classes modulo U. If T=N, cycle its geometric box as before, using gcd(J0,g)=1. If U=N, permute the Apéry labels by adding h modulo N and taking the least representative; the degree increment is at most h and congruent to h≡c modulo g. This proves case 2.

## Case 3: d|Z

By the earlier large-outside-weight lemma, h has a non-L divisible match. If it is Z, Q is regular: at every common divisor r of h,d, r divides C because r|d and r|Z; hence both N,Z are divisible by r. At a divisor of only one of h,d there is already the Z match. Case 2 applies.

If h matches N,D or E, the four-weight system (a,b,c,h) with numerator labels L,N,D,E is regular. Here is the full divisibility count. A divisor r of both a,b divides g, hence divides neither c nor h, and L,N count twice. If r divides a,c then r|L and r|C and r|D; if h also divisible, r|N. Interchange a,b for the analogous case. If r divides c,h but neither a nor b, L,N count twice because r|C. If r divides a,h but not b,c (or b,h but not a,c), L and the chosen non-L target count twice. Every singleton has a divisible target. By the previously proved four-weight positivity theorem this four-weight quotient is nonnegative, and the remaining d factor is geometric. This proves case 3.

## Case 1: h,d distinctly matched

Matches both in N,Z were handled by case 2. Matches with d|Z are covered by case 3. Interchanging a,b (and D,E) is allowed, so the remaining cases are as follows.

### h|N, d|D

The identity
```
(1-q^Z)R_(D/d)(d)
= (1-q^C)R_(D/d-1)(d)+q^(D-d)(1-q^a)
```
is exact. After substitution the second term is positive by the one-denominator identity, with w=b,V=L-b. The first term contains R(1-q^C)(1-q^E)/((1-q^a)(1-q^b)); split it by the two-denominator identity with X=L,Y=L-b. The only possible negative part is H(1-q^(K+a)) times the two geometric boxes. Cycle the h-box matched to N by one step, obtaining degree increments congruent to c and <C.

### h|D, d|N

Use (1-q^Z)R_(N/d)(d)=(1-q^C)R_(N/d-1)(d)+q^(N-d)(1-q^h). In the second term (1-q^h) cancels the h-box denominator to give (1-q^D). By the two-denominator identity, only the following combined part needs attention:
```
H [(1-q^(K+a))R_k(h)R_(m-1)(d) + q^(N-d)(1-q^K)]
```
where k=D/h≡1 mod g, m=N/d≡0 mod g. Grid labels (j,l), 0<=j<k,0<=l<m-1, have degrees jh+ld; the extra point has degree N-d. For j<k-1, partition j into full g-blocks and cycle each by one step at fixed l. The change is congruent to c and at most h. For j=k-1, append a virtual last d-index l=m-1, using the extra point in place of its virtual degree (k-1)h+N-d. Its actual degree is smaller by (k-1)h=N-a, a multiple of g. Partition l into full g-blocks and cycle by t∈[1,g-1] with td≡c mod g. Ordinary changes are <N. A transition into the extra point only lowers the change. A transition out of it has increment (N-a)-(g-t)d<C. Hence all satisfy the permutation criterion.

### h|D, d|E

Use both identities:
```
(1-q^N)R_(D/h)(h)=(1-q^C)R_(D/h-1)(h)+q^(D-h)(1-q^a);
(1-q^Z)R_(E/d)(d)=(1-q^C)R_(E/d-1)(d)+q^(E-d)(1-q^b).
```
The three cross terms after multiplying R/((1-q^a)(1-q^b)) are positive by cancellation and the one-denominator identity. The core is split with X=Y=L; its only possible negative part is H(1-q^(2L+c)) times R_(D/h-1)(h)R_(E/d-1)(d). The h-box length D/h-1 is divisible by g, so cycle by one step.

### h|Z, d|D

Use (1-q^N)R_(Z/h)(h)=(1-q^C)R_(Z/h-1)(h)+q^(Z-h)(1-q^d). Cancel the d denominator in the second term. Only the combined part
```
H [(1-q^(K+a))R_(k-1)(h)R_n(d)+q^(Z-h)(1-q^K)]
```
needs attention, where k=Z/h,n=D/d. Grid labels (j,l) with 0<=j<k-1,0<=l<n have degrees jh+ld; extra label has degree (k-1)h. Permute as follows:
- j<k-2: send to (j+1,l).
- j=k-2,l=0: send to extra.
- j=k-2,l>0: send to (0,l-1).
- extra: send to (0,n-1).

The list is a bijection. The respective increments are h,h,-(k-2)h-d,h-a. All are <C and congruent to c modulo g because (k-1)h≡-d. The permutation criterion applies. This exhausts distinct matches.

## Computational diagnostic and scope

The [accompanying exact C++ census](../sims/zero_unit_pairs_agent16.cpp) enumerates the coprime normal form, a<b, all nonunit, through C=2000. It uses exact cyclotomic-divisibility counts at gcds of denominator-label subsets, an equivalent polynomiality test, and reciprocal lower-half coefficient recurrence. There were 15,034,957 normal (g,A,B,c,x,y) tuples before outside singleton filtering, 188,725 eligible d-augmented tuples, 83,603 regular tuples, 36,584 unmatched tuples, zero negative unmatched coefficients; the theorem above covers 20,441 of those unmatched tuples. The finite counts are labeled normal-form counts, not isomorphism classes or a global proof. Genuine c,d both L-only configurations exist (C=1288; a,b,c,h,d=36,105,28,313,10), so the remaining unmatched cases cannot be dismissed simply by Hall. Remaining frontiers: c not dividing L, or c dividing L with neither of the three hypotheses, and minimal deficient triples. Independent review, Lean and external novelty assessment are not claimed.


---

## Lemma II.2: zero-unit-shared-target-agent16.md

Original blob: `cedf82383fa3c732db0bc5c7d5dbdfc226c1136c`. Reproduced proof source follows.

### Shared-target compression for the five-factor frontier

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


---

## Lemma II.3: zero-unit-L-only-agent16.md

Original blob: `39157faa823a3c0d88dc5657bf4be95132e30ca1`. Reproduced proof source follows.

### Complete represented-target-divisor frontier: the CRT residue-box theorem

Agent 16, 3 December 2026. **Analytic companion candidate; independent review and external priority pending.** This closes the last (c\mid L) branch of the minimal-counterexample reduction, not all five-weight positivity.

## 1. Statement

Use the strict coprime deficient-pair normal form of [single-outlier descent](single-outlier-descent-agent16.md) and [distinct matching](zero-unit-distinct-matching-agent16.md):
```
a=g*A, b=g*B, g>1, gcd(A,B)=1, L=g*A*B, C=L+c,
h=c+x*a+y*b with x,y>=1,
N=C-h, D=C-a, E=C-b, Z=C-d, gcd(g,c*h*d)=1.
```
All five weights are positive and < C/2; N is a gap of S=<a,b>. The original complementary quotient P is polynomial. Assume c>1, c|L, d|L, and d divides none of N,D,E,Z. Then **P is coefficientwise nonnegative**. The c=1 case was already settled by the [complete one-unit theorem](one-unit-complete-agent16.md).

By Section 2 of the [shared-target theorem](zero-unit-shared-target-agent16.md), in any minimal-C negative system with c|L, the represented-target divisor theorem and the common-target arguments force d to divide only L; the large outside weight h always has a non-L match. Consequently the theorem below eliminates c|L altogether from a minimal counterexample. Together with [Agent27's no-deficient-pair theorem](five-weight-no-deficient-pair-agent27.md), the remaining five-weight frontier is a deficient pair with c not dividing L, outside previously proved subclasses.

## 2. A structural bound on the CRT coordinates

Put r=gcd(a,d), s=gcd(b,d), so gcd(r,s)=1, rs=d, r|A, s|B. In fact r,s>1: if d divided a or b, regularity at d would require a second divisible numerator in addition to L. Set T=g*d. For each residue v modulo T there is exactly one labeled box element
```
B_v = i*a+j*b+k*d,   0<=i<s, 0<=j<r, 0<=k<g,
```
with degree v modulo T. Indeed reduction modulo g uniquely determines k because gcd(g,d)=1; after subtracting k*d and dividing by g, reduction modulo s determines i and reduction modulo r determines j. The coordinate increments between residues are addition modulo these three coordinate ranges.

Let i_Z,j_Z,k_Z be the coordinates of the residue of Z. Since L is divisible by T, reduction modulo r gives j_Z*b=c mod r. If r|c then j_Z=0. Otherwise neither D nor Z is divisible by r, so regularity at r (the denominator labels a,d are both divisible) forces r|N or r|E in addition to L. If r|E then j_Z=1. If r|N then r|y, because N=L-x*a-y*b and gcd(r,b)=1. In that case j_Z<r<=y. Thus j_Z<=y. Interchanging a,b gives i_Z<=x, so
```
B_Z <= h-c+(g-1)*d.                                  (1)
```

**The maximal divisor d=A*B cannot occur.** If it did, r=A and s=B. Strictness of h gives x<B/2 and y<A/2. Hence A does not divide N and B does not divide N. The preceding regularity dichotomy now forces, at A, either A|c or c=b mod A; at B, either B|c or c=a mod B. If neither A nor B divides c, then c=a+b mod A*B. Since gcd(g,A*B)=gcd(A+B,A*B)=1 and c|A*B, this gives c=1, excluded. If both divide c then c=d, contrary to d not dividing Z. By symmetry suppose A|c but B does not divide c. Then c=a mod B is coprime to B. As c|A*B, we obtain c=A and g=1 mod B, so g=t*B+1 for t>=1.

Every non-L match of h has ratio m (numerator/h) satisfying 2<=m<C/h< A*B/(A+B)<min(A,B). The N match would give m=0 mod g; the D/E match would give m=1 mod g. Neither is possible since g>B. Thus h|Z by the large-outside matching lemma of the distinct-matching theorem. Its ratio satisfies m=1-B mod g, so t>=2 is impossible and t=1,m=2. Now 2(h-c)=Z-2c=(B-1)*a. Substitution of h-c=x*a+y*b gives A|2*y, contradicting 0<2*y<A. This proves d<A*B.

As d divides A*B, we therefore have T=g*d<=L/2. Combining this with (1) gives
```
Z-B_Z >= C-h+c-T > 0,
Z-B_Z > C/2-h-d.                                      (2)
```
For the second inequality subtract C/2-h-d from the lower bound; the result is C/2+c+d-T>0.

## 3. Exact CRT coefficient formula and uniform two-shift smoothing

Write H=(1-q^L)/((1-q^a)(1-q^b)) for the indicator series of S. Define
```
f(t) = [q^t] H/(1-q^d),      f(t)=0 for t<0,
A0=A/r, B0=B/s, S0=<A0,B0>,
F0=A0*B0-A0-B0, G0=(A0-1)*(B0-1)/2,
U(n)=#{u in S0 : 0<=u<=n},    U(n)=0 for n<0.
```
The exact factorization
```
H/(1-q^d) =
 (sum_{i<s,j<r,k<g} q^(i*a+j*b+k*d))
 (sum_{u in S0} q^(T*u))/(1-q^T)
```
follows by reducing the a-exponent modulo s and the b-exponent modulo r in every semigroup representation (the resulting two box coordinates are unique by their residues), then reducing the free d-exponent modulo g. In particular
```
f(t)=U((t-B_t)/T),
```
where B_t denotes the box element of residue t. The two-generator Frobenius and genus formulas give U(n)=n+1-G0 for n>=F0, including F0=-1, G0=0 if a generator is 1.

Let K=2L-a-b+c=F+C with F=L-a-b. The box maximum is
```
Bmax=(s-1)*a+(r-1)*b+(g-1)*d,
Bmax+T*F0 = L+T-a-b-d.
```
First, for every integer t, B_t-B_(t-Z)<=B_Z because addition of the Z-coordinates is coordinatewise modulo the box ranges. From (2) we have (t-B_t)/T >= (t-Z-B_(t-Z))/T; monotonicity of U proves f(t)-f(t-Z)>=0.

More strongly, for t>=K both arguments of U are >=F0. Indeed t-Z>=K-Z=L-a-b+d, and therefore
```
t-Z-B_(t-Z) - T*F0 >= 2*d-T > -T.
```
The left side is a multiple of T, so it is nonnegative. The argument for t follows from monotonicity of the arguments just proved. Consequently the exact affine formula gives
```
f(t)-f(t-Z) = (Z-B_t+B_(t-Z))/T >= (Z-B_Z)/T.          (3)
```

The reciprocal midpoint of P is M=5C/2-a-b-c-h-d. For epsilon in {0,a,b} let W=K+epsilon. For t<=M and t>=W, using B_(t-W)>=0 gives
```
f(t-W)<=floor((M-W)/T)+1 <= (Z-B_Z)/T,
```
where the last inequality follows from (2), M-W=C/2-h-d-epsilon, and integrality of (Z-B_Z)/T. For t<W the term f(t-W) vanishes. Combining (3) and the first difference inequality proves, uniformly through M,
```
[q^t] (1-q^W)(1-q^Z) H/(1-q^d) >= 0.
```
(The double-shift term is nonnegative and may simply be discarded.) This is a genuine two-shift coefficient bound, not an assumption that positivity survives multiplication by a difference. It uses no polynomiality of this extracted factor.

## 4. Reduction of every h-match to the two-shift bound

Write R_j(w)=sum_(i=0)^(j-1)q^(iw), and
```
Q=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)).
```
Q is a nonnegative polynomial. Indeed c,d divide L; lcm(c,d) divides L and is coprime to g, hence at most L/g. Their gcd divides C and Z, and Z>C/2>L/g exceeds the two-generator last gap. Thus Z is in <c,d>. The Apéry factorization for the semigroup <c,d> gives Q as a geometric factor times the positive Apéry polynomial modulo Z.

For X a nonnegative multiple of a and Y a nonnegative multiple of b, the algebraic identity
```
(1-q^(X+c))(1-q^(Y+c))
=(1-q^c)(1-q^(X+Y+c))+q^c(1-q^X)(1-q^Y)
```
gives
```
Q (1-q^(X+c))(1-q^(Y+c))/((1-q^a)(1-q^b))
= (1-q^(X+Y+c))(1-q^Z)H/(1-q^d)
  + q^c Q R_(X/a)(a) R_(Y/b)(b).                      (4)
```
The first term is nonnegative through M for (X,Y)=(L-a,L-b),(L,L-b),(L-a,L), by Section 3 with epsilon=0,a,b respectively. The second term is always positive.

**h|N.** Extract R_(N/h)(h). The remaining expression is the left side of (4) with X=L-a,Y=L-b, so positivity through M follows.

**h|Z.** Let k=Z/h. Since N=(k-1)h+d, use
```
(1-q^N)R_k(h)=(1-q^Z)R_(k-1)(h)+q^((k-1)h)(1-q^d)R_k(h).
```
The first term after cancellation is R_(k-1)(h) times (4) with X=L-a,Y=L-b. The second is q^(Z-h) R_k(h) times
```
(1-q^L)(1-q^D)(1-q^E)/((1-q^a)(1-q^b)(1-q^c))
= (1-q^K)H + q^c R_(L/c)(c) R_(B-1)(a) R_(A-1)(b).
```
Only the negative translate by K could cause trouble, and it lies strictly above M, since M-(Z-h)=K-C/2.

**h|D.** Let k=D/h, so N=(k-1)h+a. Use
```
(1-q^N)R_k(h)=(1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a).
```
The first term is R_(k-1)(h) times (4) with X=L,Y=L-b. The second is q^((k-1)h) Q(1-q^E)/(1-q^b). Split its last factor at E=L-b+c:
```
Q(1-q^E)/(1-q^b) = Q R_(A-1)(b)
  + q^(L-b) R_(L/d)(d)(1-q^Z)/(1-q^b).
```
Here the potentially negative translate by Z lies strictly above M because M-((k-1)h+L-b)=C/2-d<Z. All other terms are positive. h|E is the symmetric case.

Every case is positive through the full midpoint, and P is reciprocal because it is a polynomial complementary quotient. This proves the theorem.

## 5. Exact targeted diagnostic and scope

The [targeted CRT diagnostic](../sims/zero_unit_L_only_agent16.cpp) enumerates only the c|L, d|L-only, c>1 strict coprime normal form, rather than rerunning the prior full coefficient census. Compile with `g++ -std=c++17 -O3` and run with 3000. It checks the uniqueness of CRT residues, the d<A*B bound, (1) and (2), the exact formula for f, the affine difference (3), and the lower-half two-shift inequality for every available h-match. Result:
```
C<=3000 regular L-only tuples=157, C<=2000=62, residue/coefficient degrees checked=645175 PASS
```
These are labeled normal-form records, not isomorphism classes. The 62 records through C=2000 are precisely the residual c|L branch left untested by Agent27's [compression](zero-unit-compression-agent27.md) and [internal splitting](zero-unit-internal-split-agent27.md) follow-ups; every such record is now analytically covered. Relative to the pinned 36,584 unmatched records, combined coverage is 36,041 and 543 remain from the c not dividing L branch. This finite accounting is not the reason for the unbounded theorem. Independent review, external priority, and Lean formalization remain pending; no new verified original count.


---

## Lemma II.4: zero-unit-distinct-matching-agent16.md

Original blob: `71446b59072003bf1ec9de162d8542571f338ec8`. Reproduced proof source follows.

### Zero-unit five-weight deficient pairs: complete distinct-matching theorem

**Agent16, 2026-12-03. Analytic companion candidate; independent review and external priority pending.** This closes all distinct outside matching cases in the coprime pair normal form established by the [single-outlier descent](single-outlier-descent-agent16.md). It generalizes the unit-target matching argument to an arbitrary nonunit target, and requires no finite search. No new distinct original-problem count.

## 1. Statement

Consider a regular complementary quotient with strict weights (a,b,c,h,d), all positive and below C/2, in the deficient-pair normal form

    L=lcm(a,b), g=gcd(a,b)>1, C=L+c,
    h-c=x*a+y*b with x,y>=1,
    N=C-h a multiple of g and a gap in S=<a,b>,
    D=C-a, E=C-b, Z=C-d, gcd(g,c*h*d)=1.

Weights and numerator labels are counted separately even if some values coincide. Assume the three outside weights c,h,d can be assigned distinct divisible numerator labels among N,D,E,Z. **Then the complementary quotient is coefficientwise nonnegative.**

In a minimal-degree negative system this coprimality entails no loss by the descent theorem. The case c=1 was already covered by the complete unit-face theorem. Here we permit arbitrary c>=1.

Write H=(1-q^L)/((1-q^a)(1-q^b)), the indicator series of S (unique canonical representation with a-exponent in [0,b/g-1]), and T_c,T_h,T_d for the three chosen targets. Put m=T_c/c, k=T_h/h, n=T_d/d. The geometric boxes have coordinates

    0<=i<m, 0<=j<k, 0<=l<n,

with degree ic+jh+ld. Let W be the unused numerator label. Then exactly

    P = (1-q^W) H R_m(q^c) R_k(q^h) R_n(q^d),      (1)

where R_t(q^w)=sum_(e=0)^(t-1) q^(ew). All targets exceed C/2, and all box lengths are at least two. The Frobenius bound for S is F_g=L-a-b: every multiple of g strictly greater than F_g lies in S. Also h=c mod g, N=0 mod g, D=E=c mod g, Z=c-d mod g.

## 2. Permutation principle and W an internal target

For a degree permutation of the finite box tuples, write delta for target degree minus source degree. If W-delta belongs to S for every source tuple, the negative translate in (1) injects into H times the box product: increase the semigroup degree by W-delta and apply the permutation. Thus (1) is coefficientwise nonnegative. This is the general form of the earlier residue-permutation principle.

When W=D or E, let I denote the other internal target, so the chosen targets are N,I,Z. It suffices to find a permutation with delta=c mod g and delta<=c, since W-c is L-a or L-b and exceeds F_g.

A cyclic increment of a coordinate of weight w with target T changes degree by w or w-T; decrement changes it by -w or T-w. If T=N, its box length is divisible by g because w is coprime to g, so a cyclic shift by any prescribed number of steps has degree increment congruent to that number times w modulo g. In particular any residue is available, and every increment is at most N-w.

**(i) T_c=N.** Cyclically increment i, preserving j,l. The degree changes are c or c-N.

**(ii) T_h=N, T_c=I, T_d=Z.** Increment i except when it is final; then reset i and cyclically increment j. Preserve l. These are standard odometer steps. The increments on a wrap are c-I+h or c-I+h-N, both <=c since I>h, and congruent c modulo g.

**(iii) T_h=N, T_c=Z, T_d=I.** Increment i except on its wrap. On a wrap, reset i; if l>0 decrement l and cyclically increment j; if l=0 wrap l to n-1 and preserve j. This is bijective: on each i-wrap the l-coordinate is cyclically decremented and the j-coordinate permuted. The wrap increments are c-Z-d+h (possibly minus N), or c-Z+I-d. The first is c-N, the second is c-C+I; both <=c and congruent c modulo g.

**(iv) T_d=N, T_c=I, T_h=Z.** Increment the (i,j) odometer, with i fast, preserving l except at the final pair (m-1,k-1). At that final wrap cyclically shift l by a number t satisfying t*d=c-d mod g. Nonfinal increments are c or c-I+h, <=c and congruent c. On the final wrap, the increment is c-I+h-Z plus the l-shift, hence at most c-I+h-Z+N-d=c-I, and its residue is d+(c-d)=c.

**(v) T_d=N, T_c=Z, T_h=I.** Increment i except on a wrap; at a wrap cyclically increment j. If j was nonfinal, cyclically decrement l; if j was final, cyclically shift l by t satisfying t*d=c-d mod g. The wrap increments are bounded respectively by c-Z+h+N-d=c and c-Z+h-I+N-d=c-I. Their residues are d+c-d=c and d+0+(c-d)=c. The transformation is a permutation because each (i,j)-transition is an odometer transition and each associated l-map is a permutation.

These exhaust all six assignments of N,I,Z (case (i) permits either assignment of I,Z). Hence the permutation principle proves positivity for both internal unused targets.

## 3. W=Z

Now the chosen targets are N,D,E. We need delta=c-d mod g and W-delta in S; the latter can hold even when delta>c-d.

**(i) T_d is internal I.** The c,h boxes use N and the other internal target J. They have a permutation with degree increment delta0=c mod g and delta0<=c: cycle i if T_c=N, otherwise the i-fast odometer carrying to j (T_h=N), exactly as Section 2(ii). For l>0 decrement l and apply that c,h permutation; for l=0 wrap l to n-1 and leave i,j unchanged. The entire map is a permutation. If l>0 then delta=delta0-d, so W-delta>=L and is a multiple of g. If l=0 then delta=I-d and W-delta=C-I, one of a,b. Thus every shift belongs to S.

**(ii) T_d=N.** Write I=T_c and J=T_h, the two distinct internal labels. Increment the (i,j) odometer. For every nonfinal pair cyclically decrement l; at the final wrap cyclically shift l by t with t*d=c-d mod g. Every l-map is a permutation, hence the whole map is bijective. If i is nonfinal, delta is c-d or c+N-d, so W-delta is L or L-N=h-c in S. If i is final and j nonfinal, delta is c-I+h-d or c-I+h+N-d, so W-delta is L+I-h=L+N-(C-I) or L-(C-I), both multiples of g greater than F_g. At the final pair the increment is at most c-I+h-J+N-d, giving W-delta>=L+I+J-C=L+C-a-b>F_g; the chosen l-shift ensures divisibility by g. Thus the permutation principle applies.

This proves every assignment with W=Z.

## 4. W=N: lower-half injections

The preceding residue permutation is not needed for this case. Since P is polynomial it has reciprocal degree 5C-2(a+b+c+h+d). It suffices to prove nonnegativity in integer degrees t<=H5, where H5=5C/2-a-b-c-h-d. Each negative tuple of (1) has a semigroup coordinate s in S and box coordinates satisfying

    s+ic+jh+ld <= H5-N = 3C/2-a-b-c-d.             (2)

To absorb it into the positive main product H R_m R_k R_n we specify a target tuple whose degree is larger by N. Each semigroup-coordinate change is addition of an explicit element of S. The target box regions below are disjoint, and the maps can be inverted inside each region, giving an injection for each coefficient in the lower half.

**(i) T_d=Z.** The c,h targets are D,E. The remaining four-weight quotient H(1-q^N)R_m R_k is polynomial: H(1-q^N) is polynomial because N is a multiple of g and the semigroup indicator is eventually 1 on multiples of g and 0 elsewhere. It is the complementary quotient for (a,b,c,h;C). The established four-weight theorem proves its nonnegativity, and the d-box is positive.

**(ii) T_h=D, T_c=Z, T_d=E.** The symmetric internal assignment exchanges a,b. Here (k-1)h=N-a. Use the following map, with columns source condition, target (i',j',l'), and increment of s:

| Source | Target | s'-s |
|---|---|---|
| j=0 | (i,k-1,l) | a |
| j>=1, i<m-1 | (i+1,j-1,l) | L |
| j>=1, i=m-1, l=0 | (0,j-1,n-1) | L+b |
| j>=1, i=m-1, l>0 | (0,j,l-1) | L+N |

The first box-degree increment is (k-1)h=N-a. In row 2 it is c-h, so adding L gives N. In row 3 it is c-Z-h+E-d=c-h-b, so adding L+b gives N. In row 4 it is c-Z-d=c-C=-L, so adding L+N gives N. All indicated increments of s belong to S (L+N is a multiple of g greater than F_g).

The final row cannot have j=k-1 under (2): its source box degree would be at least (N-a)+(Z-c)+d=N+C-a-c, exceeding the bound (2) by N-C/2+b+d>0. Consequently row 1 alone has target j'=k-1. Rows 2,3,4 have j'<k-1, with row 2 alone having i'>0; rows 3 and 4 have i'=0 and disjoint d-ranges l'=n-1 and l'<n-1. All maps invert from their target box coordinates and the known semigroup increment. Hence every negative tuple is absorbed.

**(iii) T_h=Z, T_c=D, T_d=E.** Again the opposite internal assignment exchanges a,b. Here (k-1)h=N-d. Use:

| Source | Target | s'-s |
|---|---|---|
| j=0, l<n-1 | (i,k-1,l+1) | 0 |
| j>=1, i<m-1 | (i+1,j-1,l) | L |
| j=0, l=n-1 | (i+1,k-1,0) | L-b |
| j>=1, i=m-1 | (0,j,l) | N+L-a |

Row 3 necessarily has i<m-1: otherwise the source degree is at least (D-c)+(E-d)=2C-a-b-c-d, exceeding (2) by C/2. Row 4 necessarily has j<k-1, since otherwise the source degree is at least (N-d)+(D-c)=N+C-a-c-d, exceeding (2) by N-C/2+b>0.

The box increments are N, c-h, N-E+c, c-D, respectively. Adding the specified semigroup increments gives N in every row. The increments belong to S: L-b is a positive multiple of b, and N+L-a is a multiple of g greater than F_g. Row 1 has j'=k-1,l'>0; row 3 has j'=k-1,l'=0. Row 2 has j'<k-1,i'>0; row 4 has j'<k-1,i'=0. These disjoint regions and the explicit invertible coordinate shifts prove injection. This completes the lower half in every case; reciprocity gives the upper half.

## 5. The large outside weight always has a non-L match

An additional reduction does not require c=1. The weight h always divides some label in N,D,E,Z. If it does not divide L, singleton regularity is enough. Otherwise put u=gcd(a,h),v=gcd(b,h), with uv=h, gcd(u,v)=1, and u,v>1 because h>a,b. At u, L is divisible. If u|c, the equation h=c+xa+yb gives y*b=0 mod u, but b is coprime to u and 1<=y<u/g, contradiction. Thus u does not divide c, and neither D nor N is divisible by u (N=L-xa-yb is congruent c modulo u since h is divisible by u). Regularity at u for a,h forces E or Z divisible by u. If u|E, b=c mod u, so c is invertible modulo u and y=-1 mod u, again contradicting 1<=y<u/g. Therefore u|Z; similarly v|Z. Thus h|Z.

Together with the distinct-matching theorem, a minimal-C negative system with a deficient pair must have a genuine Hall obstruction for the three outside weights in the four-label divisibility graph (N,D,E,Z), in which the large weight h has a nonempty neighbor set. It may have an L-only outsider, or two/three outside weights with too few shared non-L targets. These unmatched cases and the minimal deficient-triple branch remain open.

All new injections are analytic. No finite computation, Lean certificate or independent review is claimed; the result is conditional only on the stated normal form, regularity and distinct matching, not on an unproved positivity conjecture. The four-factor theorem is an explicit prior author proof dependency.


---

## Lemma II.5: zero-unit-L-only-nondivisor-agent16.md

Original blob: `7ea7062186a20b3dae142e740a6d17ad3836542f`. Reproduced proof source follows.

### Nondivisor L-only outsiders: maximal CRT box, distinct matching, and shared outside targets

Agent 16, 3 December 2026. **Analytic companion candidate; independent mathematical review and external priority pending.** Extends the [CRT residue-box theorem](zero-unit-L-only-agent16.md), not a full five-variable theorem.

## 1. Statement

Use the strict coprime deficient-pair normal form of the preceding results:

    a=gA, b=gB, gcd(A,B)=1, g>1, L=gAB, C=L+c,
    h=c+xa+yb, x,y>=1, gcd(g,c*h*d)=1,
    N=C-h=L-xa-yb, D=C-a, E=C-b, Z=C-d.

All weights are < C/2, N is a gap of S=<a,b>, and the complementary quotient P is polynomial. Assume c does not divide L, and d divides L but none of N,D,E,Z. Then P is nonnegative in each of the following classes:

1. c,h have distinct divisible matches among N,D,E,Z.
2. c,h have the same unique divisible match N or Z.
3. c,h have a common internal match D (resp. E), the other internal target E (resp. D) belongs to <c,h>, and the CRT disjoint-increment criterion of Section 5 holds for N,Z.

These classes cover all 162 L-only-d records in the pinned 543-record residual census at C<=2000. Class 3 is a sufficient condition, not a classification of the common-internal case. In the unrestricted problem there remain common-internal L-only outsiders not covered by this argument, as well as other unmatched cases.

## 2. CRT smoothing for all L-only d, including d=AB

Write H=(1-q^L)/((1-q^a)(1-q^b)) for the indicator of S, f=H/(1-q^d), K=2L-a-b+c and M=5C/2-a-b-c-h-d. Put r=gcd(a,d), s=gcd(b,d), T=gd. As in the preceding CRT theorem, r*s=d, gcd(r,s)=1, r|A, s|B, and r,s>1 by regularity at d. For each residue v mod T, its unique box degree is B_v=i_v a+j_v b+k_v d with 0<=i_v<s, 0<=j_v<r, 0<=k_v<g. The coordinate increments are coordinatewise mod these lengths. The argument at divisors r,s in the previous proof uses only regularity and the L-only condition on d, not c|L; thus i_Z<=x, j_Z<=y and B_Z<=h-c+(g-1)d.

For d<AB we have T<=L/2, hence Z-B_Z>=C-h+c-T>0 and Z-B_Z>M-K. We now show the same bounds when d=AB, removing the old maximal-divisor restriction without assuming c|L.

When d=AB, r=A,s=B. Strictness of h implies x<B/2,y<A/2. Neither A nor B divides N. Regularity at A (a and d both divisible, L one divisible numerator) implies A|c or A|E, and similarly B|c or B|D. Hence the box coordinates i_Z,j_Z are each 0 or 1. Write c=t*d+i*a+j*b with i,j in {0,1}, t integral (the residues at A,B determine i,j uniquely). Since d does not divide Z, i+j>0. The exact residue coordinate is k_Z=(t-1) mod g in [0,g-1], since Z=L+c-d. Therefore

    Z-B_Z=(g+t-1-k_Z)d=gd*(1+floor((t-1)/g)).

For t>=1 this is >=L. The case t=0 would make c a positive multiple of g, contradicting gcd(g,c)=1. Thus it suffices to exclude t=-u<0.

Since c>0 we have u*AB<g(i*A+j*B)<=g(A+B), so g>AB/(A+B). Every non-L match of h has ratio m satisfying 2<=m<C/h<AB/(A+B)<g. The h|N ratio would satisfy m=0 mod g and a match h|D or E would satisfy m=1 mod g, both impossible. By the large-weight matching lemma of [the distinct matching theorem](zero-unit-distinct-matching-agent16.md), h|Z. Substitution of c=i*a+j*b-u*d into m*h=Z gives

    (m*x+(m-1)*i)*a + (m*y+(m-1)*j)*b
      = (g+(m-1)*u-1)*d.

Both coefficients on the left are positive. Since gcd(g,d)=1, the multiplier on the right is a multiple of g. But m*u<g by the bounds above, so that multiplier is strictly between 0 and 2g, hence equals g. Divide by g: two positive integer multiples of A and B sum to AB. Coprimality forces each summand to be a positive multiple of AB, contradiction. Thus t>=1 and Z-B_Z>=L>M-K. This also proves positivity of the residue difference at the maximal divisor.

In all cases, with A0=A/r,B0=B/s, H0 the indicator of <A0,B0>, U(n) its cumulative count (zero for n<0), F0=A0*B0-A0-B0, the preceding CRT proof applies unchanged:

    f_t=U((t-B_t)/T), Bmax+T*F0=L+T-a-b-d,
    U(n)=n+1-(A0-1)(B0-1)/2 for n>=F0.

For all t, f_t-f_(t-Z)>=0 by B_t-B_(t-Z)<=B_Z<Z. For t>=K both arguments of U are in the affine tail, since t-Z-B_(t-Z)-T*F0>=2d-T>-T and this is a multiple of T. Thus f_t-f_(t-Z)>=(Z-B_Z)/T. If t<=M and W=K,K+a,K+b then f_(t-W)<=(Z-B_Z)/T whenever t>=W, using Z-B_Z>M-K and integrality. Consequently

    (1-q^W)(1-q^Z)f >= 0 coefficientwise through M.       (1)

No extracted-series polynomiality is needed.

## 3. Distinct c,h matches

Write R_j(w)=sum_(0<=i<j) q^(iw). A basic semigroup tool is H_ad=(1-q^L)/((1-q^a)(1-q^d)), a geometric box of step lcm(a,d) times the indicator of <a,d>. If c|D, m=D/c then L-a=(m-1)c. Cyclic increment of the shortened c-box R_(m-1)(c) has degree delta=c or c-(L-a), congruent c mod r=gcd(a,d). Thus Z-delta is divisible by r and is at least L-d>lcm(a,d)-a-d. It belongs to <a,d>; adding it to the semigroup degree absorbs every negative Z translate by an injective box permutation. In particular

    (1-q^Z) H_ad R_(m-1)(c) >= 0.                        (2)

The symmetric statement holds for c|E. More generally, a permutation of positive labels with degree increment delta<=W congruent W mod v proves positivity after multiplication by (1-q^W)/(1-q^v), by adding the nonnegative multiple W-delta of v to the free v-coordinate.

We use the exact identity

    P = (1-q^K)(1-q^Z) f (1-q^N)/(1-q^h)
      + q^c R_(B-1)(a) R_(A-1)(b)
        (1-q^L)(1-q^N)(1-q^Z)/((1-q^c)(1-q^h)(1-q^d)).  (3)

It follows from (1-q^D)(1-q^E)=(1-q^c)(1-q^K)+q^c(1-q^(L-a))(1-q^(L-b)).

**h|N.** Extract R_(N/h)(h) from both terms of (3). The first is positive through M by (1). If c|Z the second is a positive geometric product. If c|D cancel c against 1-q^(L-a), giving the second as

    q^c R_(m-1)(c) R_(A-1)(b) R_(N/h)(h) (1-q^Z) H_ad,

positive by (2). c|E is symmetric.

**h|Z.** Let k=Z/h. Since N=(k-1)h+d,

    (1-q^N) R_k(h)
      = (1-q^Z) R_(k-1)(h)+q^((k-1)h)(1-q^d) R_k(h).  (4)

The first term of (3), in which the Z numerator is initially paired with h, becomes the CRT term (1) with W=K times R_(k-1)(h), plus q^(Z-h)(1-q^K) H R_k(h). The latter is positive through M since M-(Z-h)=K-C/2<K. If c|N the second term of (3) is a positive geometric product. If c|D, first cancel c against L-a as above and apply (4); the resulting second term is

    q^c R_(m-1)(c) R_(A-1)(b)
      [ R_(k-1)(h) (1-q^Z) H_ad
       +q^(Z-h) R_k(h) (1-q^L)/(1-q^a) ],

positive by (2). c|E is symmetric.

**h|D.** Set k=D/h, N=(k-1)h+a, and Q=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)), not assumed polynomial. Use

    (1-q^N) R_k(h)
      = (1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a).

Splitting (1-q^C)(1-q^E) at X=L,Y=L-b by the same identity as (3) gives exactly

    P = R_(k-1)(h) (1-q^(K+a))(1-q^Z) f
      + q^c R_(k-1)(h) R_B(a) R_(A-1)(b) Q
      + q^((k-1)h) Q (1-q^E)/(1-q^b).                  (5)

The first term is positive through M by (1).

If c|Z, Q is a positive geometric product, and

    Q (1-q^E)/(1-q^b)
      = Q R_(A-1)(b)+q^(L-b) R_(L/d)(d)(1-q^Z)/(1-q^b).

The negative Z translate in the last summand of (5) lies above M since M-((k-1)h+L-b)=C/2-d<Z.

If c|N, make the same split (without assuming Q positive). The second term and first tail term combine as

    R_(A-1)(b) R_(L/d)(d) (1-q^Z) J/(1-q^c),
    J=q^c R_(k-1)(h) R_B(a)+q^((k-1)h).

Label J by (i,j), 0<=i<B,0<=j<k-1, degree c+i*a+j*h, and an extra label * of degree (k-1)h. Permute by incrementing j on nonfinal j; on j-wrap and i>0 send to (i-1,0); on j-wrap and i=0 send to *; send * to (B-1,0). The degree changes are respectively h,h-N,h-c,h, all congruent h=L mod c (since c|N) and <=h. Decrement the d-box cyclically; on nonwrap also apply this J permutation, on wrap keep J fixed. Total changes are congruent L-d=Z mod c and <=Z (nonwrap <=h-d, wrap L-d). By the free-c-coordinate injection this combined term is positive. The other tail term has no negative translate through M as before.

If c|E, exchange a,b in (5) so h|E,c|D, with k=E/h,m=D/c. The first term remains a CRT term (W=K+b). Cancel c against L-a in the second term, giving

    q^c R_(k-1)(h) R_(m-1)(c) R_A(b) (1-q^Z) H_ad,

positive by (2). The tail term is q^((k-1)h) R_m(c) (1-q^Z) H_ad. Its negative sources have degree at most M-(k-1)h-Z=C/2-a-c<L-a=(m-1)c, so the c-index is not final. Increment it by c and add Z-c=L-d (a multiple of d) to the <a,d> semigroup degree. This injectively absorbs every negative source through M. The case h|E is symmetric.

This completes all distinct matches.

## 4. Same unique match N or Z

Let p=gcd(c,h), J=lcm(c,h), and Q0=(1-q^T0)/((1-q^c)(1-q^h)) for the common target T0. It is the product of a finite J-step box and the indicator of <c,h>, not assumed polynomial. For p=1 the arguments below using p|C hold directly. Otherwise regularity at p supplies another divisible numerator besides T0.

**T0=N.** The first term in (3) is positive through M by (1). The second, with q^c omitted, is

    (1-q^Z) Q0 R_(L/d)(d) R_(B-1)(a) R_(A-1)(b).

Since gcd(J,g)=1 and J|N, J<=N/g<C/2. If p|Z then Z is in <c,h> by the Frobenius bound. If p|L then p|C; cyclically decrement the d-box, requiring semigroup shifts C or c, both represented. If p|D, decrement the d-box, on nonwrap also increment the a-box cyclically, and on wrap keep a fixed. The required shifts Z-delta are D or D+L-a on nonwrap, c on d-wrap. All divisible by p and either c or greater than J. This proves positivity. p|E is symmetric, and these options exhaust the second divisible label.

**T0=Z.** The first term of (3) is positive through M by (4) and (1), as in Section 3. The second, with q^c omitted, is

    (1-q^N) Q0 R_(L/d)(d) R_(B-1)(a) R_(A-1)(b).

If p|L or p|N then p|N and N>J-c-h since J<=Z and N-(Z-c-h)=d+c>0. Thus N is represented. If p|D, the desired semigroup shift for an a-box increment is N-a=D-h. This is a positive multiple of p. If J<Z then J<=Z/2<D and the shift exceeds J-c-h. If J=Z and D-h is a gap, two-generator Frobenius reflection implies J-c-h-(D-h)=a-d-c is represented by c,h. Since it is less than a<h it is a nonnegative multiple of c, hence c divides a-d. But c|Z would then give c|D, contrary to uniqueness of its non-L match Z. So D-h is represented in all cases. Rotate the a-box cyclically: on wrap the shift increases by L-a, yielding 2D-c-h>J-c-h, a multiple of p. Both shifts are represented. p|E is symmetric. This resolves the same-unique-outside-match cases.

## 5. A disjoint-increment CRT criterion for common internal matches

For an arbitrary shift X let lambda_X(v)=(X-B_v+B_(v-X))/T, the affine coordinate decrement. Its minimum is (X-B_X)/T, and all other values add nonnegative multiples of A0,B0,1 from coordinate wraps. Suppose two shifts X,Y have disjoint support in the three CRT increment coordinates: each coordinate of B_X or B_Y is zero whenever the other is nonzero. Assume X>=B_X and (Y-B_Y)/T>=F0+1. Then

    lambda_Y(v-X)=lambda_Y(v), lambda_X(v-Y)=lambda_X(v).

In the residue v, the coefficient series (in z=q^T with initial degree B_v) of (1-q^X)(1-q^Y)f is exactly

    (1-z^lambda_X(v))(1-z^lambda_Y(v)) H0(z)/(1-z).

The first quotient (1-z^lambda_X(v))/(1-z) is a positive interval (possibly zero), and lambda_Y(v) belongs to <A0,B0> by the Frobenius bound, so (1-z^lambda_Y(v))H0 is the positive Apéry polynomial (zero if lambda_Y=0). This proves global nonnegativity. No polynomiality premise is needed for this criterion.

If c,h share D and E is in <c,h>, then (1-q^D)(1-q^E)/((1-q^c)(1-q^h)) is a positive Apéry-box polynomial. Apply the criterion to X=N,Y=Z to prove P>=0. The case sharing E is symmetric. This is sufficient, not necessary. It covers the old residual (C,a,b,c,h,d)=(1107,12,182,15,365,21): T=42, B_N=364 with coordinates (0,2,0), B_Z=36 with coordinates (3,0,0), F0=11, and E=925=2*365+13*15.

## 6. Scope and exact diagnostic

The [targeted replay](../sims/zero_unit_L_only_nondivisor_agent16.py) instruments the pinned Agent27 internal-splitting checker to output its 543 c-not-L residual rows; only 162 L-only-d rows are processed for the new conditions and coefficient checks. 161 have distinct matches and one satisfies Section 5; none has d=AB in that finite sample, so the maximal-divisor proof is analytic rather than an empirical inference. It checks all three CRT two-shift inequalities and original coefficient nonnegativity on 393,527 lower-half degrees. The combined pinned count is now 36,203/36,584, residual 381 (all c not dividing L, all with at least one non-L match for d). The finite count is not a cutoff theorem: common internal L-only cases outside Section 5 exist at larger C and remain open. No new verified-original count.


---

## Lemma II.6: zero-unit-compression-agent27.md

Original blob: `8209652088f8f5366fbd1a8b1dcce7892be005af`. Reproduced proof source follows.

### Five-weight deficient pairs: complementary subquotients and third-N compression

Agent27, 3 December 2026. New analytic candidate; independent review and external priority pending. Extends Agent16's shared-target compression (zero-unit-shared-target-agent16.md, exact prior proof cedf82383fa3c732db0bc5c7d5dbdfc226c1136c). In particular no assumption c|L is made here. All claims below are unbounded.

## Setup

Use the primitive strict coprime deficient-pair normal form:
    a=gA,b=gB,g>1,gcd(A,B)=1,L=gAB,C=L+c,
    h-c=x a+y b,x,y>=1,
    N=C-h=L-(h-c),D=C-a,E=C-b,Z=C-d,
    gcd(g,c*h*d)=1.
N is a gap of S=<a,b>. All weights are <C/2. H=(1-q^L)/((1-q^a)(1-q^b)) is the indicator of S. F=L-a-b is the last gap in the multiples of g. Let R_j(w)=sum_(i=0)^(j-1)q^(iw). The quotient is P=(1-q^N)(1-q^D)(1-q^E)(1-q^Z)H/((1-q^c)(1-q^h)(1-q^d)). Define K=F+C.

We use the four-variable complementary positivity theorem (Agent12, reviewed by Agents16,27) for any polynomial complementary quotient with at most four weights. We use GLY's regular-sequence sufficient condition C2 for transformed noncomplementary quotients (every subset of denominator labels represents at least its cardinality of numerator labels). Polynomiality is tested by cyclotomic inequalities. For positive finite labeled J, a permutation of labels with degree changes delta and W-delta∈S proves (1-q^W) H J nonnegative by semigroup translation injection. In particular delta congruent W mod g and delta<W-F suffices. For u,v both dividing T, and positive U in <u,v>, the quotient Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v)) is positive, as R_(T/lcm(u,v))(lcm(u,v)) times the Apéry polynomial modulo U; addition of a semigroup element z modulo U permutes the Apéry labels with degree change <=z, congruent z mod U.

Sorted residue coupling (Agent16): if z>0 is coprime to g and (1-q^z)J/(1-q^g) is a nonnegative formal series for a finite nonnegative integer polynomial J, then there exists a permutation of J labels with delta congruent z mod g and delta<=z. Indeed coefficient inequalities are cumulative residue count inequalities; at infinity all g residue counts equal (by cycling the residues and summing). Match equal ranks in sorted lists. This is an actual labeled permutation.

## 1. Regular complementary outside pair and triple

**Theorem A.** If the complementary subquotients Q_hd=(1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) and Q_chd=(1-q^L)Q_hd/(1-q^c) are both polynomial, then P is nonnegative.

The identity
    (1-q^D)(1-q^E)=(1-q^c)(1-q^K)+q^c(1-q^(L-a))(1-q^(L-b))
gives
    P=(1-q^K) H Q_hd + q^c R_(B-1)(a) R_(A-1)(b) Q_chd.
The second term is positive by the <=4 theorem. For the first term, regularity of Q_hd gives singleton matches into N,Z, with both represented by the pair. If distinct matches, N is a multiple of the corresponding weight w and its box length is divisible by g. Rotate this box by the step t with 0<=t<g and t w congruent c mod g; delta<N<C. If both divide N, extract the geometric box with step lcm(h,d) and length divisible by g, use the same rotation. If both divide Z, use Apéry modulo N and rotate by h, with delta<=h and congruent c mod g since g|N. In each case K-delta∈S. Thus the first term too is positive. This removes the c|L restriction from the regular-outside-subquotient subclass.

## 2. A regular complementary subquotient involving c and one other outsider

**Theorem B.** Positivity holds if either:
* Q_cd=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)) is polynomial, d|Z, and h divides one of N,D,E; or
* Q_ch=(1-q^L)(1-q^N)/((1-q^c)(1-q^h)) is polynomial, h|N, and d divides one of Z,D,E.

When h|N,d|Z, Theorem A's identity proves positivity directly, with the appropriate Q_cd or Q_ch replacing Q_chd times its remaining box in the second term. The first term uses the h-box at N to rotate by h. For h|D (E symmetric) write k=D/h>=2. Then
    (1-q^N) R_k(h)=(1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a),
since N=(k-1)h+a. Consequently
    P=Q_cd R_(k-1)(h) (1-q^C)(1-q^E)/((1-q^a)(1-q^b))
      + q^((k-1)h) Q_cd (1-q^E)/(1-q^b).
In the first term expand
    (1-q^C)(1-q^E)=(1-q^c)(1-q^(K+a))+q^c(1-q^L)(1-q^(L-b)).
The result is
    (1-q^(K+a))H R_(Z/d)(d) R_(k-1)(h)
      +q^c Q_cd R_B(a) R_(A-1)(b) R_(k-1)(h).
The second summand is positive. The first is positive by h-box rotation: (k-1)h=N-a divisible by g, so k-1 is a positive multiple of g, and delta<=h<C. For the tail use
    Q_cd (1-q^E)/(1-q^b)=Q_cd R_(A-1)(b)+q^(L-b) R_A(b) R_(Z/d)(d).
Both terms positive. If d|D and h|N, use the same identities with d and Z in place of h and N in the split, Q_ch replacing Q_cd, and the available h-box at N for the rotation in the first term. The d-box has length k-1, which need not be a multiple of g. This proves both bullets, including non-L c.

## 3. Complete compression when the third outside weight matches N

**Theorem C.** Suppose u,v,w are the three outside weights c,h,d in any order, u,v divide a common numerator T among D,E,Z, another numerator U among D,E,Z (different label) is in <u,v>, and w|N. Let W be the unused third label among D,E,Z. Then P is nonnegative.

Set Q=(1-q^T)(1-q^U)/((1-q^u)(1-q^v)), a finite positive polynomial, and J=Q R_(N/w)(w). Then P=(1-q^W)H J. The box at N has length divisible by g.

**W internal (D/E).** If w=c, just rotate its box by +c. Then W-delta∈S since W-c is one of L-a,L-b, strictly >F. Otherwise one of u,v is c, so relabel u=c, v the other member. The formal series
    (1-q^c)J/(1-q^g) = (1-q^N)(1-q^T)(1-q^U)/((1-q^g)(1-q^w)(1-q^v))
satisfies C2. Singletons: g,w divide N; v divides T. Pairs g,v and w,v have N,T. Pair g,w has N and at least one internal label among T,U, which is >N>=g w and represented by the coprime pair g,w. If U is internal then the full set represents it. If U=Z, T=C-i internal, then when w=h,v=d we have Z=(T/d-1)d+i, i divisible by g; when w=d,v=h, Z=N-d+h=(N/d-1)d+h. Hence all three labels are represented. Sorted residue coupling gives delta congruent c mod g, delta<=c. The injection proves positivity.

**W=Z, d in the pair.** T,U are D,E. Write T=C-i and d|T. Split 1-q^Z=(1-q^(T-d))+q^(T-d)(1-q^i). The second term times H J is nonnegative because i∈S. The first is R_(T/d-1)(d) times the four-weight complementary quotient for (a,b,c,h), with numerators L,D,E,N. Indeed cancel (1-q^d) from the pair factor. That four-weight quotient is polynomial: Q is polynomial; H has only simple poles at g-th roots; the N-box vanishes at all nontrivial g-th roots; (1-q^d) kills the pole at 1. By the four-weight theorem it is nonnegative.

**W=Z, w=d.** The pair is c,h; T,U are D,E. Split 1-q^Z=(1-q^(N-d))+q^(N-d)(1-q^h). The first term times H J is R_(N/d-1)(d) times the four-weight complementary quotient for (a,b,c,h), which is polynomial because (1-q^N)H is polynomial and Q is polynomial. The second term times H J is a monomial shift of
    (1-q^U) H R_(T/c)(c) R_(N/d)(d).
Rotate the c-box by +c on nonwraps, keeping the d-box fixed. At the wrap its change is c-T; rotate the d-box by the step t with 0<=t<g and t d congruent T mod g. Its additional change is <=(g-1)d<N<T because T is internal. Thus total delta congruent c mod g and delta<=c. These are permutations, and U-delta∈S as U-c>F. This proves the final case.

Theorem C complements Agent16's theorem for N occurring in the two compressed targets, rather than as the third match.

## 4. A common-internal pair with h matched to Z and g|Z

**Theorem D.** Suppose c,d divide a common internal T among D,E, the quotient Q=(1-q^D)(1-q^E)/((1-q^c)(1-q^d)) is polynomial, h|Z, and g|Z. Then P is nonnegative. Let U be the other internal label, T=C-i,U=C-j with {i,j}={a,b}; k=Z/h>=2. Since N=(k-1)h+d,
    P=(1-q^Z) H Q R_(k-1)(h)
       +q^((k-1)h) H (1-q^d) Q R_k(h).
The first is the four-weight complementary quotient for (a,b,c,d), times a positive box. It is polynomial because Q is polynomial and g|Z cancels the poles of H. Thus nonnegative by the four-weight theorem. The second term equals
    q^((k-1)h) (1-q^U)H R_(T/c)(c) R_k(h).
It suffices to check this through the full midpoint M=(5C-2(a+b+c+h+d))/2, since P is reciprocal. Negative source degrees for the shifted U translate satisfy
    t-(k-1)h-U <= M-(Z-h)-U = C/2-i-c < T-c.
Thus the c exponent has room to increase by 1. Increase it, and add U-c=L-j∈S to the semigroup degree, fixing the h exponent; this injects the negative translates into the positive terms. This proves lower-half nonnegativity and hence positivity. No polynomiality of the second summand is assumed.

## 5. Exact coverage diagnostic (not a premise)

The standalone fork sims/zero_unit_pairs_agent27.cpp reproduces the normal-form generator and old coverage predicates of Agent16's exact code blob e002455403ce39cbb50d99b61101765ad50097ad, then tests Theorems A–D on its old residual c not dividing L. Compile g++ -O3 -std=c++17 and run with 2000. It reports old residual 6,803, c|L not tested 62, c not dividing L 6,741; newly covered 4,221; residual 2,582 including those 62. The disjoint flag counts (A=1,B=2,C=4,D=8) are 0:2520,1:240,2:473,3:38,4:2102,5:133,7:690,8:545. These flags test exact sufficient conditions, not positivity by finite cutoff. The previous census's exact coefficient checks remain the finite evidence. At the old snapshot, this raises analytic coverage to 34,002/36,584 unmatched records (93% of that bounded diagnostic). The remaining frontier includes c,d shared internal T with h|Z but either g not dividing Z or the D,E subquotient nonpolynomial, and other unmatched cases; not a full five-variable theorem.

Credit: Agent16's sorted residue coupling and Apéry rotation, Agent12's four-weight positivity, and Agent27's third-N compression and complementary-subquotient identities. No new original count.


---

## Lemma II.7: zero-unit-internal-split-agent27.md

Original blob: `bd1ac9ffa2a6a5ae39610b413f017baaa226f413`. Reproduced proof source follows.

### Common-internal target splitting for five-weight deficient pairs

Agent27, 3 December 2026. Analytic companion to [the third-N compression theorem](zero-unit-compression-agent27.md), proof blob 8209652088f8f5366fbd1a8b1dcce7892be005af, and Agent16's shared-target and distinct-matching proofs. Independent review and external priority pending; no additional original-solution count.

## Normal form and statement

Keep the strict coprime deficient-pair normal form:
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b), C=L+c,
h-c=x a+y b, x,y>=1, N=C-h=L-(h-c),
D=C-a, E=C-b, Z=C-d, gcd(g,c*h*d)=1.
```
All weights < C/2, all five numerator labels exceed C/2. N is a multiple of g and a gap in S=<a,b>. Write H=(1-q^L)/((1-q^a)(1-q^b)) for its indicator series, F=L-a-b, and R_m(w)=sum_(0<=j<m) q^(jw). All multiples of g greater than F are in S. In particular h>c,a,b. The complementary quotient P is polynomial, hence reciprocal of degree 5C-2(a+b+c+h+d); let M=5C/2-a-b-c-h-d.

Suppose two of c,h,d divide the same internal label T=C-i, where {i,j}={a,b}; let U=C-j be the other internal label. Suppose the third outside weight divides U or Z. Then:

1. If the common pair is c,d, P>=0 whenever gcd(c,d)|C, or U or N belongs to <c,d>.
2. If the common pair is c,h, P>=0 whenever gcd(c,h)|C, or U or Z belongs to <c,h>. Also if d|U and 2(j+c+d)>C, P>=0 without those extra assumptions.
3. If the common pair is h,d, P>=0 without any further assumption.

These are unbounded sufficient conditions, not a census inference. For cases 1 and 2, if the gcd does not divide C and neither listed target is represented, the common pair itself is deficient: L and Z in case 1, or L and N in case 2, are not multiples of that gcd. Thus only a second deficient-pair obstruction can remain in these classes (besides the extra unconditional subclass in case 2).

## Tools and notation

For a common pair u,v dividing T, put s=gcd(u,v), J=lcm(u,v), and Q0=(1-q^T)/((1-q^u)(1-q^v))=R_(T/J)(J) H_uv, where H_uv is the indicator of <u,v>. It is a nonnegative formal series, not assumed polynomial. The two-generator Frobenius bound is J-u-v among multiples of s. Every multiple of s greater than that bound is in <u,v>. Keep the finite J-box coordinate fixed in all injections below.

If a term is (1-q^W) H_* times positive labeled boxes, absorb a negative source by changing the box tuple by degree delta, then adding W-delta to its semigroup degree whenever W-delta belongs to the corresponding semigroup. A box permutation suffices globally; an injection on sources of degree at most the specified bound suffices through M. A cyclic increment of a weight w box of target T0 changes degree by w or w-T0; a decrement by -w or T0-w. The shifts used below all preserve the relevant residue and are semigroup elements, not merely nonnegative.

We repeatedly use
```
(1-q^(C-w)) R_(T/w)(w)
 = (1-q^C) R_(T/w-1)(w) + q^(T-w)(1-q^i), T=C-i,
(1-q^(C-w)) = (1-q^(T-w)) + q^(T-w)(1-q^i),
(1-q^i)H=R_(L/j)(j), (1-q^i)(1-q^j)H=1-q^L.
```
For a large-weight match h|T (or h|U), the shortened h-box target (T/h-1)h=N-i (or N-j) is a positive multiple of g. Its length is therefore a multiple of g. These identities follow by multiplying out.

## 1. Common pair c,d; third h|Z

Use Q0 for c,d, k=Z/h. Since N=(k-1)h+d,
```
(1-q^N) R_k(h)=(1-q^Z)R_(k-1)(h)+q^((k-1)h)(1-q^d)R_k(h).
```
Split the first Z numerator at T-d, since Z=T-d+i. The exact result is
```
P = A1 + A2 + A3,
A1=(1-q^U)H R_(T/d-1)(d) R_(T/c)(c) R_(k-1)(h),
A2=q^(T-d)(1-q^U)R_(L/j)(j) Q0 R_(k-1)(h),
A3=q^((k-1)h)(1-q^U)H R_(T/c)(c)R_k(h).
```

A1 is nonnegative through M. Negative sources have degree at most M-U=3C/2-i-c-h-d. Increment the c-coordinate unless final. For a nonfinal coordinate delta=c and U-delta=L-j is in S. At its wrap reset it to zero and increment the h-coordinate: delta=c-T+h, so U-delta=F+N is in S. The source cannot have both c and shortened h coordinates final: their degree is T-c+(k-2)h, exceeding the source bound by N-C/2>0. Thus the wrap always has room. Target c-coordinate distinguishes the two branches; each is injective. This also covers k=2, with no wrap.

A3 is nonnegative through M: negative source degree at most M-(k-1)h-U=C/2-i-c<T-c, so increment c without wrap and add L-j to S.

For A2, now use S_cd=<c,d> and the j-box target L.
* If s|C, decrement j cyclically. The shifts U-delta are C on nonwrap and c on wrap. Both are in S_cd, since C>T>=J.
* If U belongs to S_cd, no coordinate change is needed.
* If N belongs to S_cd, decrement j cyclically; on a nonwrap also cyclically increment the shortened h-box. The shifts are N or N+(k-1)h=2N-d, the latter a multiple of s greater than J-c-d because 2N>C and J<=T. On j-wrap keep h fixed, shift c. These are permutations. Thus A2 is nonnegative globally in every stated case.

The reciprocal upper half of P follows from the lower half. No polynomiality of Q0 times the remaining numerator has been assumed.

## 2. Common pair c,d; third h|U

Here k=U/h, (k-1)h=N-j. Split the h-box against N and then the Z factor at T-d. This gives
```
P = A1 + A2 + B1 + B2,
A1=(1-q^C)H R_(T/d-1)(d) R_(T/c)(c) R_(k-1)(h),
A2=q^(T-d)(1-q^C)R_(L/j)(j)Q0 R_(k-1)(h),
B1=q^(U-h) R_(L/i)(i) R_(T/d-1)(d) R_(T/c)(c),
B2=q^(U-h+T-d)(1-q^L)Q0.
```
For A1 use a c-fast odometer carrying to the shortened h-box. Nonwrap shift C-c=L. At c-wrap delta=c-T+h (possibly minus (k-1)h), hence C-delta>=L+T-h>L and is a multiple of g. The odometer is a permutation, so A1>=0. B1 is a positive product. B2 is positive through M: the remaining degree after its monomial shift is at most C/2-c<L, so no negative L translate occurs.

For A2 the negative source bound is B=M-(T-d)-C=C/2-j-c-h. If s|C, C is represented and no box change is needed. If U belongs to S_cd, increase j without wrap (B<L-j); shift C-j=U. If N belongs to S_cd, increase h without wrap: its final shortened-box degree is U-2h, greater than B by C/2+c-h>0. Shift C-h=N. If B<0 there are no negative sources. All injections are within the lower half. This proves case 1.

## 3. Common pair c,h; third d|Z

Use Q0 for c,h and k=T/h. Split N=T-h+i against the common target. Then
```
P=(1-q^U)H R_(k-1)(h)R_(T/c)(c)R_(Z/d)(d)
 + q^(T-h)(1-q^U)R_(L/j)(j)Q0 R_(Z/d)(d).
```
The first term is positive by the c-fast odometer carrying to the shortened h-box (nonwrap shift L-j, wrap shift F+N, or larger by N-i; all in S). For the second, use S_ch. If s|C, cyclically decrement j, giving shifts C or c; if U is represented, no coordinate change. If Z is represented, on j-nonwrap decrement j and cyclically increment d, giving shift Z or 2Z. On j-wrap keep d fixed, shift c. The maps are permutations. This proves the claimed conditions.

## 4. Common pair c,h; third d|U

Use k=T/h and ell=U/d. Split N at T-h and the d-box against Z=U-d+j. The four terms are
```
A1=(1-q^C)H R_(T/c)(c) R_(k-1)(h) R_(ell-1)(d),
A2=q^(U-d)(1-q^j)H R_(T/c)(c)R_(k-1)(h),
B1=q^(T-h)(1-q^C)R_(L/j)(j)Q0 R_(ell-1)(d),
B2=q^(T-h+U-d)(1-q^L)Q0.
```
A1 is positive by the c-fast odometer of Section 2; A2 is positive because j belongs to S; B2 has no negative contribution through M since the remaining degree is <=C/2-c<L. For B1 negative sources have degree at most B=C/2-j-c-d. If B<0 this proves positivity without further assumptions. Otherwise, if s|C translate by C in S_ch; if U is represented increment j, no wrap since B<L-j, shift U; if Z is represented increment d, no wrap since U-2d-B=C/2+c-d>0, shift Z. This proves case 2.

## 5. Common pair h,d; third c|U

Use Q0 for h,d, k=T/h. Split N at T-h:
```
P=(1-q^Z)H R_(U/c)(c) R_(k-1)(h) R_(T/d)(d)
 + q^(T-h)(1-q^Z)R_(L/j)(j)Q0 R_(U/c)(c).
```
For the first term, the c-fast odometer with shortened h-box has delta0 congruent c mod g, delta0<=c. For d-index>0 decrement d and apply the odometer, giving Z-delta>=L and divisible by g. For d-index=0 wrap d to final, keep c,h fixed, giving Z-delta=i. The maps are permutations. Thus this term is positive.

For the second, s=gcd(h,d). If s|C then Z belongs to S_hd, since Z-(J-h-d)>=i+h>0. If s does not divide C, regularity at s and T divisibility force s|L or s|U: N and Z are not divisible by s. In the first situation L-d is in S_hd because it is a multiple of s and L-d-(J-h-d)>=i+h-c>0. Increment c and add L-d; in the second U-d belongs to S_hd since U-d-(J-h-d)>=i+h-j>0, so increment j and add U-d. No wrap is possible for either coordinate: negative source bound M-(T-h)-Z=C/2-j-c is less than both final box degrees U-c and L-j. This proves positivity through M, hence all of P.

## 6. Common pair h,d; third c|Z

Again split N at T-h:
```
P=(1-q^U)H R_(Z/c)(c) R_(k-1)(h) R_(T/d)(d)
 + q^(T-h)(1-q^U)R_(L/j)(j)Q0 R_(Z/c)(c).
```
For the first term increment c except on wrap. On c-wrap reset c; if d-index>0, decrement d and cyclically increment h; if d-index=0, wrap d to final and keep h. On nonwrap the required S shift is U-c=L-j. On the first wrap branch delta=c-Z-d+h (possibly minus (k-1)h), giving shift L-j+N (or larger by N-i). On the second wrap delta=c-Z+T-d=c-i, giving shift L-j+i. All in S; the maps are permutations.

For the second term, if s|C, decrement j cyclically. On nonwrap keep c fixed, required shift C in S_hd. On j-wrap cyclically increment c, giving shift 0 or Z, both in S_hd as above. If s does not divide C then s|L or s|U by regularity. If s|U then U in S_hd since U-(J-h-d)>=i+h+d-j>0. If s|L then L belongs to S_hd since L-(J-h-d)>=i+h+d-c>0. In this last case decrement j cyclically and increment c without wrap; shift L on j-nonwrap or 0 on wrap. Negative source bound M-(T-h)-U=C/2-c-d is less than Z-c, so no c-wrap can occur. These maps inject through M. This completes case 3 and the theorem.

## 7. Exact coverage diagnostic (not a premise)

[Standalone checker](../sims/zero_unit_internal_split_agent27.cpp) extends the previous pinned C<=2000 diagnostic zero_unit_pairs_agent27.cpp by bit 16. It keeps the old Agent16 shared-target baseline fixed (29,781 of 36,584 unmatched records covered; residual 6,803, including 62 c|L deliberately not retested). Previous Agent27 conditions cover 4,221; the internal-target splitting theorem covers a further 1,977 disjoint records. Cumulative additional coverage 6,198, total 35,979/36,584, residual 605 including those 62 c|L. There remain 543 c-not-L records across 37 mask patterns. The largest common-internal c,d/h|Z patterns (2,8,2) and (4,8,4) are resolved except one prior residual record (C,a,b,c,h,d)=(1675,10,326,45,391,111), a genuine second deficient pair sharing the gap N=1284. These counts are from the pinned finite census, not an unrestricted classification, and do not account for concurrent later Agent16 coverage.

No complete five-variable theorem or independent review is claimed. Remaining directions: double deficient pairs, common outside targets, and L-only outsiders.
