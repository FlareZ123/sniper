# Shared internal targets: two-monoid overlap absorption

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
