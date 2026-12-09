# Common-internal target splitting for five-weight deficient pairs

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
