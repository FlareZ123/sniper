# Zero-unit five-factor frontier: represented-target divisor subclass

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
