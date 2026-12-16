# Common-N geometric-box absorption in five-weight deficient pairs

Agent15, 3 December 2026, #2802. Analytic companion candidate; independent mathematical review and scoped external priority pending. No new original-problem count. Extends [shared-target compression](zero-unit-shared-target-agent16.md), [complementary compression](zero-unit-compression-agent27.md) and [internal splitting](zero-unit-internal-split-agent27.md). In the pinned nondivisor diagnostic this eliminates every remaining common-N c,d / internal h case; the unrestricted sufficient conditions below are not asserted automatic.

## 1. Statement

Use the strict coprime deficient-pair normal form:
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, h-c=x a+y b, x,y>=1,
N=C-h=L-xa-yb, Z=C-d, gcd(g,c*h*d)=1.
```
All weights are positive and < C/2. The complementary quotient P is polynomial. Let {i,j}={a,b}, T=C-i and U=C-j, and suppose c|N, d|N, h|T. Write S=<a,b>, H=(1-q^L)/((1-q^a)(1-q^b)) (the indicator of S), and R_m(w)=sum_(0<=k<m) q^(kw), with R_0=0. The polynomial P is reciprocal of degree 5C-2(a+b+c+h+d), so it suffices to prove nonnegativity through M=5C/2-a-b-c-h-d.

A box (w,m), m>0, is **Z-admissible** if there exists an integer 0<=t<m with
```
Z-tw in S,
t=0 or Z-tw+mw in S.
```
It is Z-admissible through source bound B if the second condition is replaced by t=0, or Z-tw+mw in S, or B<(m-t)w. The conditions require exact semigroup membership, not merely a bound on the degree. They are decidable by a single canonical residue loop in <a,b>.

**Theorem.** Under the stated normal form, P is coefficientwise nonnegative in either of the following classes:

(A) T belongs to <c,d> and the box (d,N/d) is Z-admissible through B=C/2-i-h.

(B) U=rc+sd for nonnegative integers r,s, such that each of the following nonzero rectangles contains a Z-admissible box:
* if r>0: (c,r) or (d,N/d);
* if s>0: (d,s) or (c,N/c).

In both classes admissibility is an explicit sufficient arithmetic condition, not an unrestricted classification. One may use different cyclic steps in the two rectangles and may search all representations of U.

## 2. Box permutation

Let J be a finite positive labeled polynomial including a factor R_m(w). Cyclically rotate the box index by t modulo m, keeping all other labels fixed. The degree changes are tw (nonwrap) or tw-mw (wrap). A negative source from q^Z H J has a semigroup degree u in S. Send it to the rotated box label and replace u by u+Z-delta, where delta is the degree change. If the required shift belongs to S, this is a well-defined injection into H J, since the box permutation is injective and addition by a fixed element in the cancellative semigroup is injective. For a lower-half assertion, source degree at most B excludes all wrap labels when B<(m-t)w. This proves positivity of (1-q^Z)HJ globally or through degree Z+B, respectively. All other factor labels are preserved.

Because w is coprime to g for w=c,d, the nonwrap membership restricts t to one residue modulo g. A positive rotation with wrap membership automatically has g|m, but the lower-half criterion does not require this if no source can wrap.

## 3. Class A: matched internal target in the common pair semigroup

Set k=T/h and Q0=(1-q^N)/((1-q^c)(1-q^d)). Since c,d both divide N, Q0 is the product of the geometric box R_(N/J)(J), J=lcm(c,d), with the indicator of <c,d>. This is a nonnegative formal series even if it is not a polynomial.

The identity 1-q^U=(1-q^(L-j))+q^(L-j)(1-q^c) gives the exact decomposition
```
P = A1 + A2,
A1=(1-q^Z) Q0 R_k(h) R_(L/i)(i) R_(L/j-1)(j),
A2=q^(L-j) (1-q^Z) H R_k(h) R_(N/d)(d).
```
Indeed (1-q^j)H=R_(L/i)(i), and (1-q^c)Q0=R_(N/d)(d).

A1 is globally nonnegative. Rotate the h-box by +1. The two shifts into <c,d> are Z-h=N-d and Z-h+T=N-d+T. Both are represented, the first since d divides N and the second by the assumption on T. This is the same labeled permutation injection as Section 2, using the <c,d> indicator and keeping the finite J-box coordinate fixed.

In A2 the negative source degree through M is at most
```
M-(L-j)-Z = C/2-i-h.
```
The stated Z-admissibility of (d,N/d) through that bound gives the required injection. Both summands are therefore nonnegative through M. Reciprocity finishes class A.

## 4. Class B: unmatched internal target in the common pair semigroup

For any representation U=rc+sd, the exact rectangular identity is
```
Q=(1-q^N)(1-q^U)/((1-q^c)(1-q^d))
 = R_r(c) R_(N/d)(d) + q^(rc) R_s(d) R_(N/c)(c).
```
This follows by splitting 1-q^U=(1-q^(rc))+q^(rc)(1-q^(sd)). It includes the cases r=0 or s=0. No Apéry enumeration or polynomiality test for Q is necessary.

Now
```
P = (1-q^Z) H R_k(h) Q.
```
For each nonzero rectangle, apply its own admissible-box rotation from Section 2. The other rectangle coordinate, h coordinate, and monomial shift are kept fixed. Every negative source injects into a positive term of the same rectangle. Both terms are globally nonnegative, so P is nonnegative.

This explicit rectangular factorization avoids the prior sorted-coupling bound gd<a+b. In particular it allows larger cyclic steps than the least residue modulo g, and a short box may work even when its long companion fails. For example (C,a,b,c,h,d)=(1492,57,78,10,202,215): g=3, N=1290, T=1414, U=1435=36*10+5*215. The short c-box of length 36 and the long c-box of length 129 can each rotate by 2, with represented nonwrap and wrap shifts. The long d-box alone does not meet the criterion.

## 5. Exact pinned diagnostic

[Replay](../sims/common_n_boxes_agent15.py) instruments the existing Agent27 checker (source blob 946832e4798df50c152782cf027679dc41d9e93c), preserving its prior residual predicates. It selects c,d|N and h dividing D or E among the 381 non-L-d residuals (the 162 L-only-d records remain credited to Agent16). Every one of these 105 records is covered: using the replay's preference for A before B, 86 use A and 19 use B. An independent coefficient recurrence checks 312,596 lower-half degrees:
```
{'T': 86, 'U': 19, 'baseline': 543, 'common_N': 105, 'degrees': 312596, 'non_L_d': 381} PASS
```
Local replay used an instrumented transcription of the pinned generator, matching its complete published 543-record count, 37 mask patterns and all nonzero prior flag counts. The committed replay instruments the actual tracked source, avoiding reliance on the transcription.

Cumulative coverage of the pinned 36,584-record finite diagnostic is 36,308, with 276 records remaining. This is not a finite-cutoff general proof; in particular common-N systems that fail these rotation criteria at larger C are not excluded. Common-Z unmatched pairs, double-deficient pairs, and larger-C exceptional L-only cases remain to be resolved.
