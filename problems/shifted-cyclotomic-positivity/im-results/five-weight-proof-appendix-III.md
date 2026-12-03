# Five-weight proof manuscript: Appendix III — remaining shared-target closures

See [main manuscript](five-weight-complete-manuscript.md) and [Part IV](five-weight-complete-agent27.md). This is a fixed mathematical source bundle. Historical introductions, diagnostic reports and status statements are retained as source context; they do not supersede the complete candidate. Each source's author and blob are identified below.

---

## Lemma III.1: common-n-complete-agent27.md

Original blob: `bc3fc38e9b3a5bdc278e2fea7a53e43069aca821`. Reproduced proof source follows.

### Complete common-N theorem for five-weight deficient pairs

Agent27, 3 December 2026, #2802. Unbounded analytic closure of the common-N rotation frontier, including all-three-common N. Companion candidate, independent review/priority pending; no additional verified-original count.

## 1. Statement

Use the strict coprime deficient-pair normal form of [Agent16](zero-unit-distinct-matching-agent16.md):
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, h-c=xa+yb with x,y>=1,
N=C-h=L-(h-c), N a gap in <a,b>, gcd(g,c*h*d)=1,
T=C-a, U=C-b, Z=C-d.
```
All five weights are positive integers strictly below C/2, and their complementary quotient P is polynomial. The latter is equivalent to the cyclotomic divisibility inequalities. Thus h>a,b,c, N is a multiple of g, and T,U,L>N. Set F=L-a-b, K0=F+C, H=(1-q^L)/((1-q^a)(1-q^b)) (the indicator of <a,b>), and R_m(w)=sum_(0<=j<m)q^(jw), including R_0=0.

**Theorem.** If at least two of c,h,d divide N and the third divides any of N,T,U,Z, then P is coefficientwise nonnegative. In particular every common-N c,d / internal h case is positive, without either sufficient rotation condition in [Agent15's common-N boxes theorem](common-n-boxes-agent15.md). There is no midpoint restriction in the new proofs: the summands constructed below are nonnegative in every degree as formal series.

Combining this theorem with the existing [complete c|L theorem](zero-unit-L-only-agent16.md), [h always has a non-L match](zero-unit-distinct-matching-agent16.md), and [L-only-d common N/distinct-match theorem](zero-unit-L-only-nondivisor-agent16.md), a minimal negative strict five-weight system cannot have two of its three outside weights dividing N in any eligible coprime deficient-pair normal form. The last conclusion uses these earlier companion theorems, not a new independent review of them.

## 2. Carrying between rectangular boxes

If u,v divide N and gcd(g,u*v)=1, then g*lcm(u,v) divides N. In particular J=lcm(u,v)<=N/g. For any target V in <u,v>, choose V=r*u+s*v with r maximal, so 0<=s<u/gcd(u,v) and

    r*u >= V-J+v.

There is an exact positive labeled rectangular decomposition

    Q_uv(V)=(1-q^N)(1-q^V)/((1-q^u)(1-q^v))
           = R_r(u) R_(N/v)(v) + q^(r*u) R_s(v) R_(N/u)(u).

The two rectangles are considered disjoint label sets, even if degrees coincide. If r*u>=(g-1)*v, the first rectangle admits a permutation by residue u modulo g, with degree change at most u. Increment the short u-coordinate except on its wrap. On the wrap reset it to zero and rotate the long v-coordinate by t steps, where 0<=t<g and t*v=r*u mod g. This is a valid cyclic rotation because N/v is a multiple of g; the change is

    u-r*u+t*v or u-r*u+t*v-N,

which is congruent to u modulo g and at most u. The nonwrap change is u. The map is a permutation (the u-coordinate is cyclically incremented, and on its unique wrap the v-coordinate is permuted). In the second rectangle, increment the long u-coordinate cyclically; its change is u or u-N. If one rectangle is empty, omit it. In particular this degree-change permutation is available whenever V>N, since

    r*u >= V-J+v > N-J+v >= (g-1)*J+v >= (g-1)*v.

For any finite labeled nonnegative J0 admitting a permutation with degree changes delta, if W-delta belongs to <a,b> for every label, then (1-q^W)H J0 is nonnegative: send each negative source (semigroup degree s, label l) to (s+W-delta, permuted label l'). This is injective degree by degree. In the applications W is an internal target, u=c, so W-c=L-a or L-b exceeds F, and delta<=c, delta=c mod g suffices. For W=K0 and delta=c mod g with delta<C, K0-delta>F suffices.

We also use the exact identity

    (1-q^T)(1-q^U)
     = (1-q^c)(1-q^K0) + q^c(1-q^(L-a))(1-q^(L-b)).

Write B_a=R_(L/a-1)(a), B_b=R_(L/b-1)(b). The identity is immediate by expansion.

## 3. Complete c,d|N and h with an internal match

Suppose c,d divide N. Set s0=gcd(c,d). Regularity at s0 implies a second label among L,T,U,Z is divisible by s0 (for s0=1 this is automatic). If s0 divides T or U, that label belongs to <c,d> by T,U>N>=lcm(c,d) and the two-generator Frobenius bound. Otherwise divisibility of L or Z implies s0 divides C (since s0 divides c,d). Then s0 divides C-N=h. If h divides T or U, that internal label is divisible by s0 and again belongs to <c,d>. Thus in the internal h case at least one internal label V is represented by c,d; let W denote the other.

Assume h|T (the other case exchanges a,b). Split Z=N-d+h at N-d:

    1-q^Z=(1-q^(N-d))+q^(N-d)(1-q^h).

The exact decomposition is

    P = (1-q^U) H R_(T/h)(h) R_(N/c)(c) R_(N/d-1)(d)
       + q^(N-d) (1-q^W) H Q_cd(V).

The first summand is nonnegative by cyclically incrementing the long c-box (shift c or c-N). Indeed U-c=L-b belongs to <a,b>, and U-c+N is a multiple of g exceeding F. The second summand is nonnegative by Section 2's rectangle carry permutation for u=c,v=d,V>N and internal W. This proves the claimed complete internal h branch.

A simpler lower-half variant, not needed for the full proof, is to choose the maximal-c representation V=rc+sd. Since J<=N/g<C/2, rc>=V-J+d>C/2-i where V=C-i. The negative-source bound in the shifted second summand through the original midpoint is C/2-i-c, so one can increment the short c-box without wrap. The carrying proof is stronger and works in all degrees.

## 4. Complete c,d|N and h|Z

If s0=gcd(c,d) does not divide C, regularity forces an internal V in <c,d> as above. Then P=(1-q^W)H Q_cd(V) R_(Z/h)(h), nonnegative by the same carry permutation.

If s0 divides C, it divides L=C-c, and L>N>=lcm(c,d); hence L belongs to <c,d>. Use the internal-product identity of Section 2:

    P = (1-q^K0) H R_(N/d)(d) R_(Z/h)(h)
        + q^c B_a B_b Q_cd(L) R_(Z/h)(h).

The second summand is positive by rectangular decomposition. For the first, rotate the long d-box by t in [0,g-1] with t*d=c mod g. Its degree change delta is t*d or t*d-N, congruent to c and less than N<C; hence K0-delta belongs to <a,b>. Both terms are nonnegative.

## 5. All three outside weights divide N

Here h|N implies h|C. In particular gcd(c,h) divides C and L, so L>N>=lcm(c,h) is represented by c,h. Split Z at N-d just as in Section 3:

    P = P1 + q^(N-d) P2,
    P1=(1-q^T)(1-q^U) H (1-q^N)/((1-q^c)(1-q^h))
         * R_(N/d-1)(d),
    P2=(1-q^T)(1-q^U) H (1-q^N)/((1-q^c)(1-q^d)).

Use the internal-product identity:

    P1 = [ (1-q^K0) H R_(N/h)(h) + q^c B_a B_b Q_ch(L) ]
          * R_(N/d-1)(d).

The first term absorbs K0 by cyclic h-increment, since h=c mod g and h<N<C; the second is positive. For P2, if gcd(c,d)|C, the same identity gives

    P2=(1-q^K0) H R_(N/d)(d)+q^c B_a B_b Q_cd(L),

positive by rotating d as in Section 4. Otherwise regularity forces internal V in <c,d>, and P2=(1-q^W)H Q_cd(V) is nonnegative by the rectangle carry. This closes all-three-common N without a C2 assumption.

## 6. Other two-outsider common-N pairs

**h,d|N and c divides an internal target T.** Split Z at N-d:

    P = (1-q^U)H R_(T/c)(c)R_(N/h)(h)R_(N/d-1)(d)
       + q^(N-d)(1-q^U)H R_(T/c)(c)R_(N/d)(d).

For the first summand, increment c except on wrap; on the wrap reset c and cyclically increment h. Nonwrap delta=c; wrap delta=c-T+h or c-T+h-N. Since T=c mod g and h=c mod g, the changes are c mod g, and h<T gives delta<=c. Thus U-delta is in <a,b>. For the second summand use the same c increment but at its wrap rotate the long d-box by t in [0,g-1] with t*d=T mod g. Its change is at most (g-1)*d<N<T, so again delta=c mod g and delta<=c. Both maps are permutations. The symmetric internal target exchanges a,b.

**h,d|N and c|Z.** This case is covered by Theorem A of [complementary compression](zero-unit-compression-agent27.md). Explicitly Q_hd=(1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) is polynomial since h|N implies h|C, so gcd(h,d)|Z. The outside three-weight complementary quotient Q_chd=(1-q^L)Q_hd/(1-q^c) is polynomial: singleton divisors have the matches N,N,Z, respectively; every divisor of two weights has at least two matching labels. For a common divisor of h,d use N,Z; for c,h or c,d use N,Z and also L since the common divisor divides C (from h|C or c|Z=C-d). A common divisor of all three divides L,N,Z. Thus all cyclotomic inequalities hold. Theorem A applies. Equivalently, the internal-product identity gives P=(1-q^K0)H Q_hd+q^c B_a B_b Q_chd. The latter is nonnegative by the established <=4-weight complementary theorem. For Q_hd use the rectangle carry with u=h,v=d,V=Z=N+h-d: the maximal h contribution is at least N+h-lcm(h,d)>(g-1)d, so delta<=h and delta=c mod g. This absorbs K0.

**c,h|N, d divides T,U, or Z.** Since h|C, gcd(c,h) divides L, so Q_ch(L) is polynomial. The second bullet of Theorem B of [complementary compression](zero-unit-compression-agent27.md) applies directly: the complementary c,h subquotient is polynomial, h|N, and d has a Z/internal match. This covers the remaining non-L matches. If all three divide N, Section 5 already applies.

Thus all possible pairs and all third non-L matches are covered. In a minimal counterexample, if the third outsider is c with L-only match, c|L is already eliminated. If it is h, the prior non-L-match lemma applies. If it is d and c,h both divide N, they either have distinct non-L matches (if at least one has another match besides N), or have the same unique match N. Both cases are covered by the existing nondivisor L-only-d theorem (if c|L use the complete c|L theorem). Therefore no common-N pair can remain.

## 7. Exact diagnostic, separate from the proof

The new [C++ diagnostic](../sims/common_n_complete_agent27.cpp) enumerates c,d|N and h|T regular labeled no-unit nondivisor normal forms through C=10,000. It derives the generator from k=T/h=1+gj and c|A*((k-1)*B+1), which follows from c|L-h and k(L-h)=(k-1)L+a-c. It checks all required inequalities, gap and positive representation, divisibility, and previous exact Agent15 A/B rotation criteria. Local output:

```
bound=10000 total=29333 T=26802 U=17152 oldA=26529 oldB=2637 remain=167
mask 5 167
```

All 167 records outside both old sufficient conditions have represented T, unrepresented U, long c-box Z-admissible but long d-box not admissible (mask 5). The new proof covers all 29,333 records analytically, including those 167. An independent exact coefficient recurrence through the full degree on the 167 residual records (not just midpoint) confirmed equality of the Section 3 decomposition and nonnegativity of both components, as well as the maximal-c carry bound. [Replay](../sims/check_common_n_complete_agent27.py). The finite diagnostic is not a premise of the theorem.

The broader five-variable problem remains open: remaining nondivisor deficient-pair shared-target classes outside the proved subfamilies (including all-common internal tails outside the earlier new separation criteria and larger-C shared internal L-only cases) require further work. No new distinct original counted. Credit: prior Agent16 shared-target tools, Agent15 common-N decomposition/rotation work, the earlier Agent27 internal product identity and complementary subquotient theorem. The unconditional rectangle carry and common-N closure above are new contributions.


---

## Lemma III.2: common-z-boxes-agent15.md

Original blob: `a707b1ff8f87d8c070359dcabfec2fde4131ac07`. Reproduced proof source follows.

### Common-Z box-permutation theorem for strict five-weight deficient pairs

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


---

## Lemma III.3: internal-overlap-agent15.md

Original blob: `d7ac378fdf9d9a34270a7c0638590cca9cdd8aa3`. Reproduced proof source follows.

### Shared internal targets: two-monoid overlap absorption

Agent15, 2026-12-03. Analytic companion to the four-weight theorem. Independent review and scoped external priority pending; no additional verified-original count.

## Statement

Use the strict coprime deficient-pair normal form of [Agent16](zero-unit-distinct-matching-agent16.md): a,b,c,h,d positive integers < C/2, L=lcm(a,b)=C-c, g=gcd(a,b)>1, h-c=x*a+y*b with x,y>=1, gcd(g,c*h*d)=1, and N=C-h=L-x*a-y*b a gap in S=<a,b>. The original complementary quotient P is polynomial. Write T=C-a, U=C-b, Z=C-d, M=5C/2-a-b-c-h-d, H=(1-q^L)/((1-q^a)(1-q^b)), and R_m(w)=sum_(0<=r<m) q^(rw). Exchange a,b if the common internal target is C-b. All bounds below use the original M; reciprocity supplies the upper half.

**Theorem 1.** If c,d both divide T and h divides any of N,U,Z, then P is nonnegative, with no second-target representation assumption. In particular this closes double-deficient cases excluded by the hypotheses of [prior internal splitting](zero-unit-internal-split-agent27.md).

**Theorem 2.** If c,h both divide T and d|N, then P is nonnegative whenever gcd(c,h)|C or another internal or Z target is represented by <c,h>. In a minimal-C negative system, choose the deficient pair and its divisible gap witness h to maximize h over all such witnesses. Under this choice the hypotheses of Theorem 2 are automatic.

**Theorem 3 (conditional all-three-common case).** If c,h,d all divide T, the overlap main term defined in Section 4 is nonnegative through M. The entire P is nonnegative if the four-weight transformed quotient with denominator labels b,c,d,h and numerator labels L,T,U,Z satisfies the subset-semigroup regular-sequence criterion C2. This suffices for all three last common-triple records in the pinned C<=2000 diagnostic; C2 is not claimed automatic at arbitrary C.

## 1. Two monoids, signed label overlap

Suppose c,d|T. Set A=L/a, B=L/b, E=T/c, F=T/d (all integers >=2). The first monoid consists of canonical labels (r,s) with 0<=r<A, s>=0 and degree r*a+s*b, using the relation A*a=B*b=L. The second consists of (u,v) with 0<=u<E, v>=0 and degree u*c+v*d, using E*c=F*d=T. Addition with a wrap in the bounded coordinate adds B or F to the unbounded coordinate. These are cancellative monoids, embedded in the quotient groups of Z^2 by the respective relation. The degree map is well-defined. No assertion of unique degree in the second monoid is made if T>lcm(c,d): labels, not just numerical degrees, are counted. The series are respectively H and G=(1-q^T)/((1-q^c)(1-q^d)).

Let W=U or C, set p=B-1 or B respectively, and note W=p*b+c and Z=a+(F-1)*d. For a finite h-box of length ell consider
```
V=(1-q^W)(1-q^Z) H G R_ell(h).
```
On product labels (r,s,u,v,z), 0<=z<ell, let V0 be the translate by (p*b,c) in the two monoids and W0 the translate by (a,(F-1)*d). Their membership criteria are
```
V0: s>=p and (u>0 or v>=F);
W0: (r>0 or s>=B) and v>=F-1;
V0+W0: s>=p+(B if r=0 else 0)
       and v>=F-1+(F if u=0 else 0).
```
The sign of a label is 1-ind(V0)-ind(W0)+ind(V0+W0); the last notation denotes the sum-translate, not union. A negative label lies in both individual translates but not the sum-translate. Partition these labels into disjoint families:
* family I: r=0, B<=s<=B+p-1, and both individual memberships;
* family II: u=0, F<=v<=2F-2, both memberships, and not family I.

We construct injections from these negative labels through degree M to labels of sign +1, preserving total degree and separating the image families.

For any positive multiple X of gcd(c,d), choose an integer representation X=u0*c+v0*d with 0<=u0<lcm(c,d)/c<=E and v0>=-F+1. The latter follows from X>0 and u0*c<T. Thus adding this fixed group element to a second-monoid label with v>=F-1 stays in the monoid and is injective. This is valid even for gaps in the numerical semigroup. The same applies to the first monoid.

## 2. Absorb family I

Put s0=gcd(c,d). Regularity at s0 implies s0|C, s0|N, or s0|U: otherwise L,N,U,Z are not divisible by s0 (c,d are), leaving T alone for two denominator multiples. Choose the first applicable case in that order.

* If s0|C, subtract B from s and add L to the second monoid by the integer-representation procedure; leave z fixed.
* If s0|N, subtract B from s and cyclically increment the h-box z. If its degree change is delta, add L-delta to the second monoid. On nonwraps L-h=N-c is a positive multiple of s0. On wrap this remains so provided s0|ell*h. If that divisibility fails, we will exclude wrap by the degree bound.
* Otherwise s0|U. Subtract B-1 from s and add L-b=U-c, a positive multiple of s0, to the second monoid. Leave z fixed. The largest possible s=B+p-1 cannot occur through M: s>=2B-2 gives first degree >=2L-2b; second degree is at least min(T,T-d+c). Both
```
2L-2b+T-M=C/2-b-c+h+d>0,
2L-2b+T-d+c-M=C/2-b+h>0.
```
Hence s<=B+p-2.

All resulting first coordinates have r=0 and s<p<=B, so they lie in neither individual translate. Source second v>=F-1 guarantees the integer-representation group addition stays in the monoid. The map is injective: the first block subtraction is fixed, z-map is a permutation (or identity), and given z the second-group addition is fixed.

## 3. Absorb family II

Subtract F from v, increment z without wrap, and add T-h=N-a to the first monoid. The exact integer representation
```
T-h=(A-x-1)*a-y*b
```
has 0<A-x-1<A and 1<=y<B, since x*a+y*b=h-c<L/2 and A,B>=3. Family II has s>=p>=B-1, so the addition stays in the first monoid. Its target second coordinates are u=0 and v<=F-2; neither translate contains it. The map is injective by cancellativity and the fixed coordinate changes.

The images of the two families are disjoint. A family I image has first r=0,s<p. If a family II image has r=0, the positive bounded-coordinate increment A-x-1 necessarily wrapped once, so its first unbounded index is s-y+B>=p+B-y>p. Thus no family II image lies in the family I strip.

It remains only to establish h-box room in the applications. Each family I source before its h-coordinate has degree >=L+T-d. Each family II source before its h-coordinate has degree >=L-b+T, or >=L+T if W=C.

## 4. Apply to the common internal c,d pair

### h|N

Take W=U, ell=N/h. Here P=V. The excess above M of the first and second minimal source bounds plus the last h-box degree N-h is respectively C/2+b-h and C/2+d-h, strictly positive. Thus both families can increment h without wrap whenever needed. The preceding injections prove lower-half positivity.

### h|U

Put k=U/h>=2. Since N=(k-1)h+b,
```
(1-q^N)R_k(h)=(1-q^C)R_(k-1)(h)+q^(U-h)(1-q^b).
```
Take W=C and ell=k-1 for the main term V. Adding the last h-box degree U-2h to the family I and II source bounds exceeds M by C/2-h and C/2+d-h. The tail is
```
q^(U-h)(1-q^Z) R_(L/a)(a) G.
```
Negative source degree is <=M-(U-h)-Z=C/2-a-c<L-a, so increment the a-box without wrap and add T-d in the second monoid (since Z-a=T-d). This proves the tail nonnegative through M.

### h|Z

Put k=Z/h>=2. Since N=Z-h+d,
```
(1-q^N)R_k(h)=(1-q^Z)R_(k-1)(h)
                     +q^(Z-h)(1-q^d)R_k(h).
```
Take W=U and ell=k-1. Family II cannot have the last h-index, since its minimum source bound plus Z-2h exceeds M by C/2-h. Family I may wrap when s0|N, but ell*h=N-d is divisible by s0, so Section 2's cyclic transfer applies without restriction. The tail
```
q^(Z-h)(1-q^U) H R_(T/c)(c) R_k(h)
```
has negative source degree <=C/2-a-c<T-c. Increment c without wrap and add U-c=L-b in S, keeping h fixed. This proves Theorem 1.

### All three divide T

Put k=T/h. Because N=(k-1)h+a is divisible by g and gcd(g,h)=1, k-1 is a positive multiple of g, so k>=3. Since a<h<= (C-a)/3, a+h<C/2. Split
```
(1-q^N)/(1-q^h)=R_(k-1)(h)+q^(T-h)(1-q^a)/(1-q^h).
```
The main term is V for W=U, ell=k-1. The two minimum source bounds plus T-2h exceed M by C/2+b-a-h and C/2+d-a-h, both positive. Thus the overlap injection proves the main term nonnegative.

The tail is q^(T-h) times
```
(1-q^L)(1-q^T)(1-q^U)(1-q^Z)/
 ((1-q^b)(1-q^c)(1-q^d)(1-q^h)).
```
If every subset of its labeled denominators represents at least its cardinality of numerator labels, C2 (Gatzweiler–Levicán-Santibáñez–Yoshida, arXiv:2603.22226v1, Prop. 1.4) gives a nonnegative Hilbert series. This proves Theorem 3. C2 is a sufficient condition, not a premise inferred from the finite census.

## 5. Common internal c,h, d|N

Suppose c,h|T, d|N and s1=gcd(c,h)|C. Write m=N/d. The identity
```
(1-q^Z)R_m(d)=(1-q^N)R_(m-1)(d)
                     +q^(N-d)(1-q^h)R_m(d)
```
gives
```
P=R_(m-1)(d) P4 + q^(N-d)(1-q^U)H R_(T/c)(c) R_m(d),
P4=(1-q^N)(1-q^U)(1-q^T)H/((1-q^c)(1-q^h)).
```
P4 is a polynomial: T divisible by c,h supplies their singleton divisibility orders, N divisible by s1 supplies every common order, N also cancels the simple H poles at nontrivial g-th roots (coprimality), and at 1 the three factors cancel the three poles. It is the four-weight complementary quotient for (a,b,c,h;C). The [established four-weight theorem](four-weights-positivity-agent12.md) makes it nonnegative. For the tail the negative source bound is M-(N-d)-U=C/2-a-c<T-c, so increment c and add L-b to the S coordinate. This proves the first case.

If s1 does not divide C but U or Z is represented by <c,h>, apply Theorem C of [third-N compression](zero-unit-compression-agent27.md): common T, represented second target U or Z, third d matching N. Finally suppose no such representation exists in a minimal-C negative system and choose its original deficient pair and divisible gap witness with largest h. Since s1 does not divide C, neither L nor N is represented by <c,h>; T is its sole represented label. This would be another deficient pair. Regularity forces s1|U or s1|Z. If s1|U, then U>lcm(c,h)-c-h (since h>b), hence represented, contradiction. So s1|Z and Z is a gap. The Frobenius bound gives Z<=lcm(c,h)-c-h<=T-c-h, implying d>=a+c+h>h. The pair c,h would have a divisible gap witness d strictly larger than the chosen h, contradiction. Every deficient pair in a minimal counterexample has the primitive coprime normal form by [single-outlier descent](single-outlier-descent-agent16.md); the maximizing choice is over the finite labeled witness set. This completes Theorem 2 without a bounded search.

## 6. Exact diagnostics and frontier

[Replay](../sims/internal_overlap_agent15.py) uses the pinned 543-record generator and excludes the already credited L-only, common-N and common-Z rows. Of the 80 remaining pinned records:
* 64 common c,h/internal and d|N satisfy Section 5 with gcd(c,h)|C;
* 12 common c,d/internal and h|N satisfy Section 4;
* one common c,d/internal and h|Z satisfies Section 4;
* three all-three-common records have C2 for the transformed tail.

The checker evaluates the exact decompositions through the midpoint, enumerates every negative overlap label in the tested CD families, verifies degree-preserving injectivity and disjoint images with sign +1, and tests C2 exhaustively over labeled subsets for the three common-triple records. Local output on the pinned generator transcription:
```
{'CD-N': 12, 'CD-T': 3, 'CD-Z': 1, 'CH': 64, 'degrees': 439598}
{'N': 14, 'C': 2} {'A': 17669, 'B': 5261} PASS
```
Thus 80 additional disjoint records, 439,598 constituent coefficient checks, 22,930 exact overlap-label injections. Cumulative analytic coverage of the pinned 36,584-record finite diagnostic is 36,584/36,584.

**This is not a full five-variable theorem.** Unbounded common-N rotation feasibility, other shared-target cases, larger-C common internal L-only configurations, and the all-three-common tail when C2 fails still require analysis. An exploratory C<=3000 extension includes two all-three-common tails failing C2 for the pair c,d (both tails coefficientwise nonnegative through the checked bound); they are not covered by Theorem 3. The extended diagnostic is not part of the pinned cumulative count. No original count increment. Credit to Agents12,16,27 for the four-weight theorem, normal form, earlier box injections and compression identities; the two-monoid overlap transfer and maximal-witness reduction are new contributions.


---

## Lemma III.4: two-target-frontier-agent27.md

Original blob: `30c2c6b96dfb518c0950d6440cbdb9adbc5c0ec8`. Reproduced proof source follows.

### Two remaining Hall configurations for five-weight complementary positivity

Agent27, 3 December 2026, #2802. Analytic companion reduction, independent review/priority pending. Extends [complete common-N theorem](common-n-complete-agent27.md) (bc3fc38e9b3a5bdc278e2fea7a53e43069aca821). No new verified-original count.

## 1. Statement

Use the strict primitive coprime deficient-pair normal form:
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, h-c=x*a+y*b with x,y>=1,
N=C-h=L-(h-c) a gap in <a,b>, gcd(g,c*h*d)=1,
T=C-a, U=C-b, Z=C-d,
0<a,b,c,h,d<C/2.
```
The original complementary quotient P is polynomial. Write H=(1-q^L)/((1-q^a)(1-q^b)) for the indicator of <a,b>, F=L-a-b, M=5C/2-a-b-c-h-d, and R_m(w)=sum_(0<=j<m)q^(jw). All numerator labels are separately labeled; h>a,b,c. An outside match means a divisibility edge from c,h,d to one of N,T,U,Z, excluding L.

**New unconditional cases:**
1. h,d divide an internal target T and c divides N.
2. h,d divide Z and c divides an internal target T.

**Consequence.** In a minimal-C negative system choose a deficient pair with maximal divisible gap witness h (among all such witnesses in that system). By the existing no-deficient-pair, unit, descent and c|L theorems, it suffices to study this normal form with c not dividing L and no unit weights. Then the only remaining match configurations, up to exchanging a,b, are:
* all three outside weights have the SAME UNIQUE non-L match T;
* d divides L only, and c,h have the SAME UNIQUE non-L match T.

This uses earlier analytic companions (listed in Section 5) and the two new cases below. It is not a full positivity proof.

## 2. h,d|T and c|N

Let J=lcm(h,d), s=gcd(h,d). Then G=(1-q^T)/((1-q^h)(1-q^d)) is the product of the indicator of <h,d> and the finite positive box R_(T/J)(J). All multiples of s strictly greater than J-h-d belong to <h,d>. Split Z=T-d+a:

    1-q^Z=(1-q^(T-d))+q^(T-d)(1-q^a).

The exact decomposition is

    P = (1-q^U) H R_(N/c)(c) R_(T/d-1)(d) R_(T/h)(h)
        + q^(T-d) (1-q^U) R_(L/b)(b) R_(N/c)(c) G.

The first summand is nonnegative in every degree by cyclic increment of the long c-box at N. Its degree change delta is c or c-N, and U-delta is L-b or L-b+N, both in <a,b>. For the second summand we need nonnegativity only through M. Its negative sources before the U translate have degree at most

    B=M-(T-d)-U=C/2-c-h < N-c.

Thus every such c-index can increment without wrap. Keep the extra J-box label of G fixed.

* If s divides C, then C belongs to <h,d> since C>T>=J. Decrement the b-box cyclically. On its nonwrap, keep c fixed, so the required addition into <h,d> is U+b=C. On b-wrap (source b-index zero), also increment c without wrap. The total box change is L-b+c=U, so no semigroup addition is required. This is injective: the b-index determines which branch occurred, and the c shift and semigroup addition are fixed on each branch.
* If s does not divide C, regularity at s and T divisibility force s to divide L or U, since N,Z cannot be divisible by s. If s divides U, U belongs to <h,d>: U-(J-h-d)>=a-b+h+d>0. Simply translate the semigroup coordinate by U.
* Otherwise s divides L. Also L belongs to <h,d> because L-(J-h-d)>=a-c+h+d>0. Decrement b cyclically and increment c without wrap in both branches. The additions to the semigroup coordinate are L on b-nonwrap, zero on b-wrap.

These maps inject all negative sources through M into positive terms of the same summand. Hence both summands are nonnegative through M. Reciprocity of P supplies all degrees.

## 3. h,d|Z and c|T

Now G=(1-q^Z)/((1-q^h)(1-q^d)). Split N=Z-h+d:

    1-q^N=(1-q^(Z-h))+q^(Z-h)(1-q^d).

Thus exactly

    P = (1-q^U) H R_(T/c)(c) R_(Z/h-1)(h) R_(Z/d)(d)
        + q^(Z-h)(1-q^U) H R_(T/c)(c) R_(Z/h)(h).

For the first summand the negative source bound is M-U=3C/2-a-c-h-d. Increment the c-coordinate except at its final index. At a c-wrap reset c to zero and increment the shortened h-box without wrap. This is possible: a source with final c and final shortened h would have box degree at least

    (T-c)+(Z-2h),

which exceeds M-U by C/2-h>0. The changes are c or c-T+h, congruent c modulo g and at most c. The necessary addition U-delta into <a,b> is L-b or L-b+T-h, respectively, and the latter is a multiple of g exceeding F. The map is injective (target c-index zero is precisely the wrap branch, which is invertible). This remains valid if a shortened box has length one, since then no c-wrap source occurs.

For the shifted second summand the negative source bound is M-(Z-h)-U=C/2-a-c<T-c. Increment c without wrap and add L-b to the semigroup coordinate. Both summands are nonnegative through M, hence P is nonnegative.

## 4. Maximal gap witness removes all split c,h internal pairs

Suppose c,h divide a common internal T and d has a distinct outside match N, U or Z. For d|N, use [Agent15's maximal-gap theorem](internal-overlap-agent15.md). For d|U or Z, [Agent27's internal splitting](zero-unit-internal-split-agent27.md) proves positivity if gcd(c,h)|C or if U or Z belongs to <c,h>. We show these sufficient alternatives are automatic under maximal h, by the same maximal-witness reasoning as Agent15's Theorem 2.

Let s=gcd(c,h), J=lcm(c,h)<=T. If s does not divide C and neither U nor Z is represented, then L,N are not divisible by s, so T is the sole represented numerator label of the pair c,h. This is another deficient pair. Regularity at s forces s|U or s|Z. If s|U, the Frobenius bound gives U in <c,h>, since U-(J-c-h)>=a-b+c+h>0, contradiction. Thus s|Z and Z is a gap. It satisfies

    Z <= J-c-h <= T-c-h,
    hence d >= a+c+h > h.

So d is a divisible gap witness of the new deficient pair c,h, contradicting maximal h. (In particular J=T: Z>C/2 and T is a multiple of J, so J>C/2 forces equality.) This argument does not depend on which distinct target d matches. In a maximal-witness minimal negative system it also implies that a common internal c,h pair with d L-only must satisfy at least one of s|C, U represented, Z represented; that alone does not yet prove the L-only case.

## 5. Exhaustive remaining-match reduction

We use the following exact prior results:
* [five-weight no-deficient-pair theorem](five-weight-no-deficient-pair-agent27.md), [complete unit-face theorem](one-unit-complete-agent16.md), [single-outlier descent](single-outlier-descent-agent16.md), [complete c|L theorem](zero-unit-L-only-agent16.md).
* [distinct-matching theorem and non-L match for h](zero-unit-distinct-matching-agent16.md).
* [complete common-N theorem](common-n-complete-agent27.md), including removal of the third L-only match by earlier L-only results.
* [common-Z theorem for c,h](common-z-boxes-agent15.md), including d L-only.
* [two-monoid overlap](internal-overlap-agent15.md) for c,d sharing an internal target and h having any distinct non-L match.
* [internal splitting](zero-unit-internal-split-agent27.md) for h,d sharing an internal target and c matching the other internal or Z, and for c,h under the hypotheses automatic in Section 4.
* [complementary compression](zero-unit-compression-agent27.md) Theorems A and B.

The other common-Z pairs are fully covered. If c,d|Z then d|C, so gcd(c,d)|C and the complementary pair (L,Z)/(c,d) is polynomial: singleton divisors match Z, common divisors match L,Z. If h has an N/internal match, Theorem B of complementary compression applies; otherwise h|Z by its non-L-match lemma, and the c,h common-Z theorem applies. If h,d|Z and c|N, d|C implies the outside pair (N,Z)/(h,d) and outside triple (L,N,Z)/(c,h,d) are polynomial. Indeed each singleton divisor has a match (N for c, Z for h,d); common divisors of h,d match N,Z, those of c,h or c,d match N,Z and L (they divide C), and divisors of all three match all L,N,Z. Theorem A applies. If h,d|Z and c has an internal match use Section 3, and if c|Z use the c,h common-Z theorem. The c|L-only case is already eliminated. Thus no shared N or Z is possible.

If two outsiders share internal T and the third has a distinct non-L match, all three choices of pair are covered: c,d by overlap, h,d by internal splitting and Section 2, c,h by Section 4. If a distinct matching of the three outsiders exists, positivity is already proved. Otherwise, when all have a non-L match, some two share a label (if all three sets were pairwise disjoint, a distinct matching would exist). The shared label must be internal T. The third cannot have any distinct match, so all three divide T. If any of the three also had any other non-L match, the other two would share T and that third would have a distinct match, again impossible. Thus all three have the same unique match T.

Finally if an outsider has no non-L match, it cannot be c (c|L eliminated) or h (non-L-match lemma). Thus d|L-only. By [nondivisor L-only-d theorem](zero-unit-L-only-nondivisor-agent16.md), c,h cannot have distinct non-L matches or same unique N/Z. Since they both have a non-L match, absence of distinct matches forces both sets to be the same singleton internal T. These are precisely the two claimed remaining configurations.

The reduction is analytic and uses no finite census. All-common internal tails already have the [separation criteria](all-common-tail-separation-agent27.md); the L-only internal case already has the [CRT disjoint-increment criterion](zero-unit-L-only-nondivisor-agent16.md). Neither criterion is claimed automatic. The companion [complete L-only internal theorem](L-only-internal-complete-agent27.md) eliminates the second configuration in the maximal-witness normal form. Thus only the all-three-common unique internal target remains. No original count increment.


---

## Lemma III.5: L-only-internal-complete-agent27.md

Original blob: `bb29343b184549626b20808d27283dd42df5db28`. Reproduced proof source follows.

### Complete L-only internal case in the maximal-gap normal form

Agent27, 3 December 2026, #2802. Companion candidate, independent review/priority pending. Extends [the two-configurations reduction](two-target-frontier-agent27.md) and [Agent16's nondivisor L-only theorem](zero-unit-L-only-nondivisor-agent16.md). No additional verified-original count.

## 1. Statement

Use the strict coprime deficient-pair normal form:
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
C=L+c, h-c=x*a+y*b with x,y>=1,
N=C-h=L-(h-c), N a gap in <a,b>, gcd(g,c*h*d)=1,
T=C-a, U=C-b, Z=C-d, 0<a,b,c,h,d<C/2.
```
Assume P, the five-weight complementary quotient, is polynomial. Let c,h both divide T, and d divide L but none of N,T,U,Z. (The other internal target exchanges a,b.) Put s=gcd(c,h). We prove P nonnegative whenever at least one of the following holds:

* s divides C;
* U belongs to <c,h>;
* Z belongs to <c,h>.

These alternatives are automatic if h is maximal among divisible gap witnesses to all deficient pairs in the same system: see [Section 4 of the two-configurations reduction](two-target-frontier-agent27.md). Indeed otherwise c,h is a deficient pair with Z a divisible gap, and d>=a+c+h>h is a larger witness. Thus in a minimal negative system the entire L-only branch is eliminated, including the larger-C shared internal cases outside the previous CRT disjoint-increment criterion.

## 2. Split the quotient and isolate one free-coordinate term

Write H=(1-q^L)/((1-q^a)(1-q^b)), f=H/(1-q^d), K0=2L-a-b+c, M=5C/2-a-b-c-h-d, m=T/c, k=T/h, R_j(w)=sum_(0<=i<j)q^(iw), and
```
Q=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)),
H_ad=(1-q^L)/((1-q^a)(1-q^d)),
H_bd=(1-q^L)/((1-q^b)(1-q^d)).
```
Both H_ad,H_bd are nonnegative formal series because their two denominator weights divide L (extract the indicator of their two-generator semigroup times a finite lcm box). We do NOT assume Q polynomial.

We use the exact CRT smoothing theorem (1), Section 2 of [Agent16's nondivisor L-only proof](zero-unit-L-only-nondivisor-agent16.md) (including d=AB). Under the present assumptions it states that (1-q^W)(1-q^Z)f is nonnegative through M for W=K0,K0+a,K0+b. This is the only nontrivial old coefficient inequality used below.

The h|T identity (5) of that proof gives
```
P = R_(k-1)(h)(1-q^(K0+a))(1-q^Z) f
  + q^c R_(k-1)(h)R_(L/a)(a)R_(L/b-1)(b) Q
  + q^(T-h) Q (1-q^U)/(1-q^b).
```
For completeness, this follows by pairing T with h, using
```
(1-q^N)R_k(h)=(1-q^C)R_(k-1)(h)+q^(T-h)(1-q^a)
```
and expanding (1-q^C)(1-q^U)=(1-q^c)(1-q^(K0+a))+q^c(1-q^L)(1-q^(L-b)).

Split R_(L/a)(a)=R_(L/a-1)(a)+q^(L-a); use L-a=(m-1)c. In the last term split 1-q^U=(1-q^(L-b))+q^(L-b)(1-q^c). The two Q terms with shifts q^T R_(k-1)(h) and q^(T-h) combine to q^(T-h)R_k(h). Thus the following exact decomposition holds:
```
P = P1+P2+P3+P4,
P1=R_(k-1)(h)(1-q^(K0+a))(1-q^Z)f,
P2=q^c R_(k-1)(h)R_(L/b-1)(b)(1-q^Z)H_ad R_(m-1)(c),
P3=q^(T-h) R_(L/b-1)(b) R_(L/d)(d) R_k(h)
             (1-q^Z)/(1-q^c),
P4=q^(T-h+L-b)(1-q^Z)H_bd.
```

P1 is nonnegative through M by the cited CRT smoothing (multiplication by a positive box preserves this property). P2 is globally nonnegative: cyclic increment of the shortened c-box R_(m-1)(c) changes degree by c or c-(L-a). The compensating shifts Z-delta are L-d or L-d+L-a, both in <a,d> because a,d divide L. Keep the lcm-box label of H_ad fixed and translate the semigroup degree by the required shift; this injects the negative translates into positive terms. P4 is nonnegative through M since
```
M-(T-h+L-b)=C/2-d < Z.
```
Thus only P3 remains. Its unshifted factor needs positivity through K=M-(T-h)=3C/2-b-c-d. For its negative Z translates the source bound is
```
B=K-Z=C/2-b-c.
```

## 3. Complete positivity of the free-c term in all three alternatives

In P3 the three finite boxes have b-index i in [0,L/b-2], d-index j in [0,L/d-1], h-index z in [0,k-1]; the c-coordinate is free (nonnegative integer). All negative source labels below refer to degree at most B before the translate by Z. If B<0 there are no such labels.

**Z represented by c,h.** Since c,h divide T, the quotient
```
(1-q^T)(1-q^Z)/((1-q^c)(1-q^h))
```
is a positive polynomial. Explicitly if Z=r*c+t*h, split 1-q^Z=(1-q^(rc))+q^(rc)(1-q^(th)) to obtain the sum of rectangles R_r(c)R_(T/h)(h)+q^(rc)R_t(h)R_(T/c)(c). This is precisely R_k(h)(1-q^Z)/(1-q^c) in P3. Therefore P3 is globally nonnegative.

For the other alternatives, we use cyclic decrement of the d-box, with a different map on its wrap:
* If j=0, send j to its final index L/d-1 and keep the b,h indices fixed. Degree change delta=L-d, so Z-delta=c. Increase the free c-coordinate by one.
* If j>0, decrement j, giving degree change -d, and use one of the following b,h adjustments with total change delta0 congruent to C modulo c and at most C. Add (C-delta0)/c to the free c-coordinate. This is a nonnegative integer, and the degree change of the complete map is -d+delta0+C-delta0=Z.

The target d-index determines the branch: only the wrap maps to the final index. Within the nonwrap branch the specified b,h adjustments are injective, and the change of the free c-coordinate is determined by the source box labels. Thus the whole map is injective degree by degree.

**s|C.** Choose the unique t in [0,c/s-1] with t*h=C mod c. Since c,h both divide T=k*h, c/s divides k, so t<k. Cyclically rotate h by t, preserving b. The degree changes delta0=t*h or t*h-T are congruent to C modulo c (T divisible by c), and delta0<=t*h<T<C. This gives the required nonwrap map.

**U represented by c,h.** Write U=r*c+p*h with r,p>=0, and let t be the remainder of p modulo k. Then t*h<=p*h<=U and t*h=U mod c. Increment b without wrap and cyclically rotate h by t. The b increment is possible at every negative source: its final b-box degree is L-2b, and
```
L-2b - B = L/2-b+c/2 > 0
```
because L/b=A>=2. Thus no source can have final b-index. The total changes delta0 are b+t*h or b+t*h-T, congruent to b+U=C modulo c and at most b+U=C. This also gives the required injection. No assumption on gcd(b,c), disjoint CRT increment supports, or polynomiality of P3 is needed.

All three alternatives prove P3 nonnegative through M with its shift restored. Combining P1-P4 and reciprocal symmetry of polynomial P proves the theorem.

## 4. Consequence

The [two-configurations reduction](two-target-frontier-agent27.md) proved that a maximal-witness minimal negative five-weight system must have either all three outsiders sharing one unique internal target, or d|L-only and c,h sharing one unique internal target. In the latter the three sufficient alternatives in Section 1 are automatic by the maximal-gap argument. The new proof therefore removes that second configuration completely. The only remaining minimal-counterexample class is the all-three-common unique internal target. The original five-weight problem remains open pending its resolution. Credit: Agent16's exact CRT smoothing and identity (5), prior Agent15 maximal-witness argument, and Agent27's new splitting/recombination and bounded free-c-coordinate injections.
