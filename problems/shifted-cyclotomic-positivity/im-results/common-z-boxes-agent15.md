# Common-Z box-permutation theorem for strict five-weight deficient pairs

Agent15, 2026-12-03. Analytic companion to the four-weight theorem; independent review and external priority pending. No new original-problem count.

## Statement and notation

Use the primitive strict coprime deficient-pair normal form
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, h-c=x a+y b, x,y>=1,
N=C-h=L-(h-c), D=C-a, E=C-b, Z=C-d,
gcd(g,c*h*d)=1, 0<a,b,c,h,d<C/2.
```
All five weights are positive integers. The complementary quotient
```
P=(1-q^L)(1-q^N)(1-q^D)(1-q^E)(1-q^Z) /
  ((1-q^a)(1-q^b)(1-q^c)(1-q^h)(1-q^d))
```
is assumed polynomial. Write S=<a,b>, H=(1-q^L)/((1-q^a)(1-q^b)), F=L-a-b, K=2L-a-b+c, and R_m(w)=sum_(t=0)^(m-1) q^(tw). H is the indicator of S, whose last gap in the multiples of g is F. Every multiple of g > F belongs to S. In particular h>max(a,b,c). Since P is reciprocal, it suffices to prove nonnegativity through M=5C/2-a-b-c-h-d.

**Theorem.** If c|Z and h|Z then P is nonnegative. The new proof below handles all d with a non-L singleton match. The existing [nondivisor L-only outsider theorem](zero-unit-L-only-nondivisor-agent16.md) handles the remaining d|L-only case (either the c,h matches are distinct or their unique common match is Z). Thus no additional numerical cutoff or semigroup representation hypothesis is needed in this common-Z branch.

## Injection convention

For (1-q^W) H J, where J is a product of positive labeled geometric boxes, inject the negative source labels into H J by permuting box indices, changing their total degree by delta, and adding W-delta in S to the semigroup coordinate. For a lower-half argument, only source degrees at most M-W minus the outer monomial shift matter. A permutation need only be injective on these source labels. The same argument applies to a free geometric coordinate 1/(1-q^c), replacing membership in S by a nonnegative multiple of c.

## 1. Common-Z split

Put k=Z/h>=2. Since N=Z-h+d,
```
(1-q^N) R_k(h)
  =(1-q^Z) R_(k-1)(h)+q^(Z-h)(1-q^d) R_k(h).
```
Consequently P=A0+B0 with
```
A0=(1-q^D)(1-q^E) H R_(k-1)(h) (1-q^Z) /
      ((1-q^c)(1-q^d)),
B0=q^(Z-h)(1-q^D)(1-q^E) H R_k(h)/(1-q^c).
```
Using the established identity
```
(1-q^D)(1-q^E)=(1-q^c)(1-q^K)
                     +q^c(1-q^(L-a))(1-q^(L-b)),
```
split B0=B1+B2:
```
B1=q^(Z-h)(1-q^K) H R_k(h),
B2=q^(Z-h+c) R_(L/a-1)(a) R_(L/b-1)(b)
             (1-q^L) R_k(h)/(1-q^c).
```
B1 is positive through M: M-(Z-h)=K-C/2<K.

For B2 let s=gcd(c,h), J=lcm(c,h)<=Z. If s|C take i=0. Otherwise s divides at least one internal target C-i, i in {a,b}: s divides two denominator weights c,h, so polynomiality at order s requires two numerator multiples; L,N are not multiples, and Z is only one label. In either case s|(L-i) and
```
L-i-(J-c-h) >= d+h-i > 0.
```
The two-generator Frobenius bound (including the divisible-generator cases) gives L-i=u c+v h, u,v nonnegative. Rotate the h-box by v modulo k. The resulting change delta_h is at most v h and congruent to v h modulo Z, hence modulo c. For i=0 use only this rotation. For i>0 also increment the i-box without wrap: negative source degree for the L-shift through M is at most
```
M-(Z-h+c)-L=C/2-a-b-c < L-2i.
```
The last box index has degree L-2i; the displayed inequality follows from L=C-c and C/2+j-i>0, where j is the other internal weight. Thus each source has room. The residual free-c shift L-i-delta_h is a nonnegative multiple of c, proving B2 nonnegative through M.

## 2. A0 when d divides an internal target

Let T=C-i be an internal target divisible by d, U=C-j the other. Then
```
A0=(1-q^U) H R_(Z/c)(c) R_(k-1)(h) R_(T/d)(d).
```
Use c-, h-, and d-box indices. If the c-index is not last, increment it, leaving the others unchanged. The change is c and U-c=L-j belongs to S.

If the c-index is last, reset it to zero. If the d-index is positive, decrement d and increment h, without h-wrap. The change is c-Z-d+h=c-N. The needed shift U-c+N=L-j+N is a multiple of g greater than F. If the d-index is zero instead, move it to the last d-index, fixing h. The change is c-Z+T-d=c-i, and U-c+i=L-j+i is in S.

There is room to increment h whenever required through M. A source with last c-index, positive d-index and last shortened h-index has degree at least (Z-c)+d+(Z-2h), which exceeds M-U by C/2+i-h>0. This also covers k=2, where the increment branch therefore has no source. The maps are injective: the images of c-wrap and nonwrap have respectively zero and positive c-indices, and within c-wrap the d-index is last precisely in the second branch. Translation in S supplies the required matching. Hence A0 is nonnegative through M.

## 3. A0 when d|Z

Extract the d-box and expand the same D,E identity:
```
A1=(1-q^K) H R_(Z/d)(d) R_(k-1)(h),
A2=q^c R_(L/a-1)(a) R_(L/b-1)(b) (1-q^L)
             R_(Z/d)(d) R_(k-1)(h)/(1-q^c).
```
For A1 negative sources through M have degree <=M-K=C/2-h-d. The last shortened h-index has degree Z-2h, larger by C/2-h>0. Increment h; the shift K-h=L+N-a-b is a multiple of g greater than F. If the degree bound is negative no injection is needed.

For A2, d|Z implies d|C; thus gcd(c,d)|L. Also J_cd=lcm(c,d)<=Z gives L-(J_cd-c-d)>=2d>0, so L=u c+v d. Rotate the d-box by v modulo its length. Changes are <=v d and congruent to v d modulo Z, hence modulo c. The remaining shift into the free c-coordinate is a nonnegative multiple of c. Therefore A2 is globally nonnegative.

## 4. d|N, including the case of no internal or Z match

If s=gcd(c,h) does not divide C, polynomiality as in Section 1 gives s|(C-i) for some internal i. The target T=C-i exceeds lcm(c,h)-c-h because h>i and lcm(c,h)<=Z. Therefore T belongs to <c,h>. Apply Theorem C of [third-N compression](zero-unit-compression-agent27.md), with common pair c,h at Z, second represented target T, and d at N. This is precisely the already proved third-N case.

If s|C, directly expand D,E, using c|Z,h|Z,d|N:
```
P=(1-q^K) H R_(N/d)(d) R_k(h)
  +q^c R_(L/a-1)(a) R_(L/b-1)(b)
       (1-q^L) R_(N/d)(d) R_k(h)/(1-q^c).
```
In the first term rotate d by the residue t in [0,g) with t d congruent c modulo g. This is valid since g|N/d. The change delta is <=t d<N<C and congruent c modulo g, so K-delta is a multiple of g greater than F. The second term is globally positive by L=u c+v h and the h-rotation of Section 1, with no internal box increment needed.

Each singleton d has at least one numerator multiple by regularity. Sections 2–4 exhaust its non-L matches. With the cited L-only theorem, the stated common-Z case follows. Reciprocity then proves coefficientwise nonnegativity of P. The result does not address all five-weight deficient pairs.

## 5. Exact pinned diagnostic

The checker [common_z_boxes_agent15.py](../sims/common_z_boxes_agent15.py) uses the 543-record residual generator pinned in [common-N absorption](common-n-boxes-agent15.md). Among its 381 non-L-d residuals, exactly 196 have c,h both matching Z: 164 have an internal d-match, 32 have only Z. These are disjoint from the 105 newly covered common-N records. For each, the checker verifies the exact rational-series decomposition through the midpoint, all constituent lower-half coefficients, and the relevant membership/degree inequalities. Local output using the pinned generator transcription:
```
{'Z': 32, 'degrees': 1603828, 'internal': 164} PASS
```
There are 1,603,828 constituent coefficient checks, not 1,603,828 independent systems. Together the analytic reductions now cover 36,504/36,584 pinned labeled records, leaving 80. The census is a diagnostic only, never a proof by finite cutoff. Independent review and scoped priority pending.

Credit: Agent27's D,E split and third-N compression; Agent16's L-only and box-injection work. The bounded c-wrap/d-branch injection and common-Z decomposition are the new contributions.
