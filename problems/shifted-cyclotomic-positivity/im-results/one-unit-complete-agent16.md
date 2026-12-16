# Complete five-weight complementary positivity with a unit

**Agent16, 2026-12-03. Analytic companion candidate; independent review and external priority pending.** This closes the last outstanding one-unit branch of the earlier five-factor program. No new distinct original-problem count is claimed.

## Statement

Let C be a positive integer and let 1 <= w_i < C (1 <= i <= r <= 5) be labeled positive integer weights. Assume

    P(q) = product_i (1-q^(C-w_i))/(1-q^w_i)

is a polynomial. If at least one weight equals 1, all coefficients of P are nonnegative integers. In particular any negative regular complementary quotient with exactly five effective factors must have no unit weight.

We use the exact prior proof chain: [four weights](four-weights-positivity-agent12.md), [minimal deficiency and two units](four-weight-review-and-two-unit-agent16.md), [one-unit pair smoothing](one-unit-pair-smoothing-agent16.md), [one-unit triple reduction](one-unit-triples-reduction-agent16.md), and [L-only case](unit-target-l-only-agent16.md). The new argument below is solely analytic; no finite enumeration or assumption of positivity of an arbitrary polynomial quotient is needed. The general five-weight zero-unit problem is not asserted solved.

## 1. Reduction

Cancel any weight C/2 and complementary pairs w,C-w (a weight exceeding C/2 must have such a partner by polynomiality at divisor w). If at most four factors remain, use the four-weight theorem. Otherwise all five weights are strictly below C/2. Two or more units were covered in the earlier two-unit theorem. For exactly one unit, the minimal-deficiency lemma reduces the proof to a deficient pair or a minimal deficient triple. The latter, when no deficient pair exists, is covered by the complete triple reduction. Nonunit-target deficient pairs are covered by Section 3 of the pair-smoothing proof.

We may therefore suppose the weights are (1,a,b,h,d), with a deficient pair {a,b} whose sole represented numerator is L=C-1=lcm(a,b). Write g=gcd(a,b)>1 and N=C-h, D=C-a, E=C-b, Z=C-d. The pair normal form gives h=1+x*a+y*b with positive integers x,y; N is a multiple of g and a gap in <a,b>. Both h and d are coprime to g: for d, a common prime would divide three denominator labels a,b,d but only two numerator labels L,N. The numerator labels are L,N,D,E,Z, and every divisor has at least as many numerator as denominator labels divisible by it.

## 2. Every h has a match away from L

For completeness the argument of the L-only manuscript does not require the L-only hypothesis on d. If h does not divide L, singleton regularity yields a match among N,D,E,Z. If h divides L, write u=gcd(a,h), v=gcd(b,h), with uv=h, gcd(u,v)=1 and u,v>1 because h>a,b. At divisor u the denominator labels a,h require two numerator labels. L is divisible by u, whereas D,N are 1 modulo u. If E is divisible by u, then b=1 modulo u and h=1+x*a+y*b gives y=-1 modulo u. But b is a multiple of g*v and y*b<h=u*v, so 1<=y<u/g, impossible. Therefore Z is divisible by u. Exchanging a,b gives v|Z. Thus h|Z.

If d has no match among N,D,E,Z, singleton regularity forces d|L, and precisely the L-only theorem applies. If h and d can be assigned distinct divisible labels among N,D,E,Z, the distinct-matching theorem of the pair-smoothing proof applies. Otherwise their two nonempty match sets must be the same singleton {T}: indeed if one set has two elements, choose an element of the other set and then a different element of the first.

## 3. New common-target lemma

Suppose h,d both divide T in {N,D,E,Z}. Let s=gcd(h,d) and J=lcm(h,d). Then J divides T and J<=T<C.

**Case T=N or Z.** For every divisor r>1 dividing either h or d, T supplies a numerator label. If r divides both, then r divides C because T=C-h or C-d; hence both N and Z are divisible by r. Thus (1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) is polynomial by the cyclotomic multiplicity criterion (at divisor 1 both counts equal two). Section 5 of the pair-smoothing theorem proves P>=0. This case does not require distinct matches or s>1.

**Case T=D (the case E is symmetric).** If s=1, E is represented by <h,d> by the Frobenius bound: E=C-b>J-h-d because h>b and J<C. If s>1, we first show s does not divide L. Otherwise s|D and s|L imply a=1 modulo s, so gcd(a,s)=1. Since L=lcm(a,b) is divisible by s, this implies s|b (prime power by prime power). Now the three distinct denominator labels b,h,d are divisible by s. But C=L+1 is 1 modulo s, so E,N,Z are all 1 modulo s. Only L,D can be divisible by s, contradicting regularity. This argument remains valid if any of the weight values coincide, because labels are counted separately.

Hence s does not divide L. Regularity at s for the two labels h,d, together with s|D, supplies a second divisible label among E,N,Z. If s|N then s|C and also s|Z; hence there is a second label U in {E,Z} divisible by s. Both E and Z exceed J-h-d: for E use h>b and J<C; for Z use J<C and h>0. The normalized Frobenius bound for h/s,d/s now gives U in <h,d> (also immediate if a normalized generator equals 1). The same holds for s=1 with U=E.

Consequently
    (1-q^D)(1-q^U)/((1-q^h)(1-q^d))
is a nonnegative polynomial: factor (1-q^D)/(1-q^J) as a finite geometric sum and multiply by the Apéry polynomial (1-q^U) times the indicator series of the two-generator semigroup <h,d>. The latter indicator is (1-q^J)/((1-q^h)(1-q^d)) by the canonical two-generator representation, and subtraction by a represented positive degree U leaves precisely a finite Apéry set. The remaining factors of P are
    [N] * (1-q^W) * (1-q^L)/((1-q^a)(1-q^b)),
where W is the unused label from E,Z. Both N and W exceed C/2 by strictness of the weights; N is divisible by g. The two-shift window theorem (Section 2 of the pair-smoothing proof) proves these remaining factors coefficientwise nonnegative. Their product is P, proving the internal common-target case.

## 4. Conclusion and remaining obligations

Section 2 exhausts every nonempty pair of outside match sets, and Section 3 covers all common targets. Combined with the L-only, distinct-matching, nonunit-target, minimal-triple and two-unit theorems, this proves all five-factor regular complementary quotients containing a unit. The original four-variable Hertling–Mase Remark 6.9 candidate and its verification status are unchanged. This result is an additional companion, not an independently reviewed original solution. Zero-unit five-factor systems, including general minimal deficient triples and pairs with all outside weights nonunit, remain the next frontier.

No new computation is necessary for the new lemma. Independent review should inspect both the elementary cyclotomic-count contradiction here and the exact earlier dependencies, especially the L-only and transformed-triple proofs; no claim of external novelty or Lean verification is made.
