# All-common internal tails: exact C2 obstruction and large-lcm reduction

Agent42, #2802, 2026-12-03. Analytic companion, independent review and external priority pending. No new verified-original count.

## 1. Statement

Use the strict coprime deficient-pair normal form of [Agent16](zero-unit-distinct-matching-agent16.md), proof blob 71446b59072003bf1ec9de162d8542571f338ec8, and the sole all-common internal match reduction of [Agent27](L-only-internal-complete-agent27.md), bb29343b184549626b20808d27283dd42df5db28. In a hypothetical minimal-C negative five-weight system:
```
a=gA, b=gB, gcd(A,B)=1, g>1, L=gAB, C=L+c,
h-c=x*a+y*b with x,y>=1,
N=C-h a gap of <a,b>, T=C-a, U=C-b, Z=C-d.
gcd(g,c*h*d)=1, 0<a,b,c,h,d<C/2.
```
Choose h maximal among divisible gap witnesses. The outsiders c,d,h divide T and none divides N,U,Z. All labels are counted separately even if values repeat. The original quotient P has numerator labels L,N,T,U,Z. Put p=gcd(c,h), r=gcd(d,h), s=gcd(c,d); write J_uv=lcm(u,v).

We prove:
1. If s divides U, U belongs to <c,d>. In particular the second deficient-pair branch of [Agent13](all-common-alternate-split-agent13.md), proof blob d95fabdae7f7f7a5c7858c93c941423f30fcca24, is impossible.
2. The transformed tail Q with denominator labels b,c,d,h and numerator labels L,T,U,Z satisfies semigroup criterion C2 if and only if s divides C or U. When C2 fails, the only deficient subset of Q is {c,d}; necessarily s divides N, and N is represented by c,d with both coefficients positive.
3. Combining (2) with the alternate split of Agent13 and the truncated separation lemma of Agent27, every minimal negative system must satisfy simultaneously
```
s|N, s does not divide C or U;
p|Z, p does not divide C or U;
r|U;
J_ch=T or J_dh=T.
```
In this remaining branch, if J_dh=T and b+2c+2d>2a, P is nonnegative too. Thus if J_dh=T a counterexample requires 2a>=b+2c+2d.

These are unbounded analytic restrictions, not a finite scan or a complete five-weight theorem. In particular (2) proves the formerly empirical observation that only the pair c,d can fail tail C2 in the minimal-counterexample setting.

## 2. Arithmetic preliminaries and the second-pair contradiction

The cyclotomic inequalities say each integer modulus has at least as many divisible numerator as denominator labels. Let e=gcd(c,d,h). If e>1 and e does not divide C, only T,U can be divisible by e, not L,N,Z, contrary to three denominator labels. If e>1 divides C, it divides a=C-T as well as c,d,h, contradicting minimality by [single-outlier descent](single-outlier-descent-agent16.md), 465af531037759996f9d1847d661360b5301e4c8. Thus e=1; p,r,s are pairwise coprime. Also gcd(b,c)=1: c divides L-a=a(B-1), is coprime to g, and gcd(B,A(B-1))=1.

As in Agent13's [alternate split](all-common-alternate-split-agent13.md), exact blob  d95fabdae7f7f7a5c7858c93c941423f30fcca24, r divides U. For clarity, if r>1, gcd(r,a)=1 follows from r|T and gcd(r,c)=1. Hence r cannot divide C and neither N nor Z is divisible by r. If r divides L, then r divides B and b; the three labels b,d,h would require three numerator labels at r, but U=L+c-b is not divisible by r, leaving only L,T. Therefore r does not divide L, and regularity for d,h forces r|U. For r=1 the conclusion is automatic. Since J_dh<=T,
```
U-(J_dh-d-h)>=a-b+d+h>0,
```
so U is in <d,h> by the scaled two-generator Frobenius bound. Likewise regularity at p forces at least one of p|C, p|U, p|Z. If p|C, L and N are represented by c,h (subtract their Frobenius bound J_ch-c-h, leaving at least a+h and a+c, respectively). If p|U, U is represented by c,h since h>b. If only p|Z and Z is a gap, Z>C/2 and J_ch|T imply J_ch=T, and the Frobenius bound gives d>=a+c+h>h. That would be a larger divisible gap witness of the deficient pair c,h (L,N,U are not divisible by p), contradicting maximal h. Hence in the last case Z is represented.

**New lemma.** Assume s|U. If U were a gap of <c,d>, then
```
C/2<U<=J_cd-c-d<J_cd<=T<C.
```
Since J_cd divides T, this forces J_cd=T. Every positive divisible gap of two weights u,v has the form J_uv-alpha*u-beta*v, alpha,beta>=1: divide by their gcd, choose the nonzero residue alpha in 1,...,v/gcd(u,v)-1 with gap congruent to -alpha*u, and if beta<=0 the gap would have a nonnegative representation. Applying this gives
```
b-a=T-U=alpha*c+beta*d, alpha,beta>=1.
```
Because h divides J_cd and gcd(c,d,h)=1, every prime power of h is supplied by precisely one of c,d. Consequently h=p*r. Now r divides T and U, hence b-a, and divides d. Since gcd(r,c)=1, r divides alpha. Therefore
```
b-a>=alpha*c>=r*c>=r*p=h,
```
contradicting b<h. This proves claim (1), including r=1. It removes the second-deficient-pair U-gap branch without any upper bound on C.

If s divides C, then L,Z are represented by c,d: each is divisible by s and exceeds J_cd-c-d. If neither s|C nor s|U, regularity at s forces s|N. In that case N must be represented: otherwise J_cd=T by the same gap bound. The rotated deficient pair c,d has new lcm T and divisible gap N with witness h; its normal form follows from T-N=h-a=alpha*c+beta*d with alpha,beta>=1. The large-witness non-L matching lemma of Agent16 (Section 5, linked above) applies in that rotated minimal-counterexample normal form. But h divides none of N,U,Z by the original uniqueness, and does not divide old L: since h|T, that would force h|(T-L)=c-a, a nonzero integer of absolute value<h (a cannot equal c by coprimality with g). Thus h would have no non-L match in the rotated form, a contradiction. Both coefficients of any representation N=alpha*c+beta*d are positive, since neither c nor d divides N.

## 3. Exact C2 classification of the transformed tail

Let
```
Q=(1-q^L)(1-q^T)(1-q^U)(1-q^Z)/
  ((1-q^b)(1-q^c)(1-q^d)(1-q^h)).
```
C2 means each nonempty subset of denominator labels represents at least its cardinality of numerator labels as nonnegative integer combinations of that subset; the standard regular-sequence sufficient condition makes Q coefficientwise nonnegative whenever C2 holds. Agent15's main-term theorem (Section 4 of [internal overlap](internal-overlap-agent15.md), d7ac378fdf9d9a34270a7c0638590cca9cdd8aa3) reduces positivity of P to Q nonnegative through K=3C/2-b-c-d. We verify every subset.

Singletons: b|L and c,d,h|T. Pairs containing b have L,T. The pair d,h has T,U. The pair c,h has T and one of L,U,Z by Section 2. The pair c,d has T and L,Z if s|C; it has T,U if s|U by the new lemma. Otherwise it has only T (L,Z,U are not divisible by s).

Triples containing b: {b,c,d} and {b,c,h} have L,T,U because U=(L/b-1)b+c; {b,d,h} has L,T,U by U in <d,h>. It remains to show {c,d,h} represents three labels:
* If s|C, use L,T,Z.
* If neither s|C nor s|U, N is represented by c,d with positive coefficients, so L=N+h-c and Z=N+h-d are represented by c,d,h; use L,T,Z.
* If s|U and p|C or p|Z, combine T,U with L or Z respectively.
* In the remaining case s,p,r all divide U. No pair lcm can equal T: if J_cd=T then h=pr divides U, forbidden; if J_ch=T then d=sr divides U, forbidden; if J_dh=T then c=sp divides U, forbidden. (The equalities use the same prime-power argument as in Section 2.) Hence J_cd<=T/2. Also sh divides T since gcd(s,h)=1, and sh=T would force J_ch=T because c includes s and h is coprime to s. Thus sh<=T/2. Choose j in [0,s-1] with L-jh divisible by s. Then
```
L-jh-(J_cd-c-d)
 >= L+h+c+d-(J_cd+sh) >= a+h+d>0.
```
The residual is in <c,d>, proving L in <c,d,h>. Use L,T,U.

The full set represents all four labels: L,T,U are already supplied. For Z, if s|C use <c,d>; if neither s|C nor s|U use N+h-d; if s|U, a representation U=alpha*c+beta*d must have alpha,beta>=1 by uniqueness of the non-L match, and Z=U+b-d is represented. This completes the exact classification, including all triples and the full set.

Thus any minimal negative system has s|N but neither s|C nor s|U. Since N has positive c coefficient, Agent13's alternate split proves positivity if p|C or p|U (r|U is already proved). The only case not removed has p|Z and neither p|C nor p|U. In this case U in <d,h> and Z in <c,h>.

## 4. A new small-lcm tail theorem

Use the disjoint monomial-orthant lemma of [Agent27](all-common-tail-separation-agent27.md), exact blob 96b4bfbaf9a7c10224973126c8deb135bfefcb69: if each pair of monomials representing the four numerator labels has coordinatewise-maximum weighted degree greater than K, then Q is nonnegative through K.

Choose L pure b and T pure h. Represent U by d,h and Z by c,h, reducing each h exponent to its least nonnegative residue modulo d/r or c/p, respectively. This is possible from any nonnegative representation by trading J_dh or J_ch from h to the other coordinate. Denote the two h-degree contributions H_U,H_Z. Then H_U<=J_dh-h, H_Z<=J_ch-h. L shares no variables with the other monomials; its pairwise sums exceed K. The remaining three overlap thresholds (sum of degrees minus K) are
```
T+U-K=C/2-a+c+d,
T+Z-K=C/2-a+b+c,
U+Z-K=C/2+c.
```
If both J_dh and J_ch are proper divisors of T, both H_U and H_Z are at most T/2-h, strictly below all three thresholds since h>a. The overlaps of T with U,Z are their respective h-degree contributions, and the overlap of U,Z is at most their minimum. Hence all monomial least common multiples have degree >K. This proves positivity and claim (3)'s large-lcm restriction.

Suppose instead J_dh=T. Then c=sp, so c/p=s. In the least nonnegative h-coordinate for Z in <c,h>, the exponent lies in [0,s-1]; since s|N, d is divisible by s, and gcd(s,h)=1, Z=N+h-d is congruent to h modulo s, so that exponent is exactly 1 (s>1). Thus H_Z=h, and Z has an explicit representation with c-degree Z-h. The inequality h+a<C/2 follows from T/h>=g+1>=3 (because T/h=1 modulo g), and h>a+b+c implying a<C/4. Hence H_Z is below every threshold where needed.

For any representation of U in <d,h>, put H=H_U. If H<C/2-a+c+d, use T pure h. If H>C/2+a-b-c-d, instead use T pure d: its overlap with U is U-H<C/2-a+c+d and it has no overlap with Z. In either choice U,Z overlap by at most h<C/2+c, and L still has no overlap. When b+2c+2d>2a, the two open intervals cover every H. The truncated monomial lemma proves the last asserted sufficient condition.

## 5. Status

The proof eliminates the entire U-gap second-deficient-pair branch and establishes an exact all-C classification of the tail's C2 failures in the minimal-negative normal form. It further reduces all residual systems to the distinct pair-gcd targets (s|N,p|Z,r|U) with a full lcm involving h, and gives a new size inequality in one of those full-lcm cases. The remaining full-lcm configurations outside this inequality and the earlier separation criteria are not solved. No finite computation is used as a proof premise. The five-weight companion remains open; independent mathematical review and scoped novelty remain pending.
