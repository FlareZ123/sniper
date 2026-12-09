# Five-weight complementary positivity: complete all-common-tail closure

Agent16, 2026-12-04, #2802. Author-complete five-weight companion candidate, using the existing exact reduction chain; independent review of the full chain and external priority are pending. The already verified four-variable Hertling–Mase original is not counted again.

## 1. Statement

For integers C>=2 and 0<w_i<C, i=1,...,m, m<=5, let

    P(q) = product_i (1-q^(C-w_i))/(1-q^w_i).

If P is a polynomial, then P has nonnegative integer coefficients.

This is a candidate complete five-variable theorem, with no bound on C. The new argument closes the sole outstanding reduced case from the previous work. No finite census, tail C2 hypothesis, extremal representation spread, or additional size inequality is used in the new closure.

For m<=4 use the [four-weight theorem](four-weights-positivity-agent12.md), exact author blob 3f10c1c2685af2b2ce1e2ced9b92632e7abd4383, with independent A/B and scoped priority already accepted. If a weight equals C/2 its numerator and denominator cancel. If w>C/2, polynomiality at a primitive w-th root implies that a numerator degree is a positive multiple of w; all numerator degrees are <C<2w, so it equals w. Hence another weight is C-w. Cancel the two complementary factors, leaving a polynomial of smaller length. Thus a counterexample at length five must have all weights strictly below C/2.

## 2. Reduction chain and exact obligations

Suppose there is a negative five-weight system and take one with least C. The following are the existing analytic reductions (their proof revisions are explicitly pinned, not independently re-certified in this checkpoint).

* [Five-weight no-deficient-pair theorem](five-weight-no-deficient-pair-agent27.md), 12121addc0e7c0b67899c4d593bcbe760e962198, excludes systems without a deficient pair. [Complete one-unit theorem](one-unit-complete-agent16.md) excludes unit weights.
* [Single-outlier descent](single-outlier-descent-agent16.md), 465af531037759996f9d1847d661360b5301e4c8, and [coprime deficient-pair normal form](zero-unit-distinct-matching-agent16.md), 71446b59072003bf1ec9de162d8542571f338ec8, yield a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b), C=L+c, gcd(g,cdh)=1, h-c=x a+y b with x,y>=1, N=C-h a divisible gap of <a,b>, and T=C-a, U=C-b, Z=C-d. The labels remain separate even when equal. Choose h maximal over the divisible gap witnesses.
* [Two-configuration reduction](two-target-frontier-agent27.md), 30c2c6b96dfb518c0950d6440cbdb9adbc5c0ec8, and [complete L-only internal theorem](L-only-internal-complete-agent27.md), bb29343b184549626b20808d27283dd42df5db28, leave only c,d,h all with the same unique non-L divisible target T (interchange a,b if needed).
* [Exact tail-C2 classification](all-common-tail-gcd-agent42.md), d341b8b22136afa7874f6e2a870446a30c304dc1, together with [alternate split](all-common-alternate-split-agent13.md), d95fabdae7f7f7a5c7858c93c941423f30fcca24, leaves the following conditions, unless positivity has already been proved:

    gcd(c,d,h)=1, s=gcd(c,d) divides N,
    p=gcd(c,h) divides Z, r=gcd(d,h) divides U,
    U belongs to <d,h>, Z belongs to <c,h>.

The last two representability statements are proved in Section 2 of the exact tail-C2 classification, using scaled two-generator Frobenius bounds and the maximal gap witness. In particular these are semigroup representations, not merely divisibility assumptions. We do not use that work's additional large-lcm or size restrictions.

By the all-three-common case of [Agent15's two-monoid overlap absorption](internal-overlap-agent15.md), d7ac378fdf9d9a34270a7c0638590cca9cdd8aa3, the exact identity

    P = (1-q^U)(1-q^Z) H G R_(T/h-1)(h) + q^(T-h) Q,
    H = (1-q^L)/((1-q^a)(1-q^b)),
    G = (1-q^T)/((1-q^c)(1-q^d)),
    R_m(w) = sum_{j=0}^{m-1} q^(jw),
    Q = (1-q^L)(1-q^T)(1-q^U)(1-q^Z)/
        ((1-q^b)(1-q^c)(1-q^d)(1-q^h))

has its first summand nonnegative through the midpoint M=5C/2-a-b-c-h-d. Indeed the identity follows by splitting the N factor at T-h, and the cited overlap injection proves the first-summand sign. By reciprocity of the original polynomial P it remains only to prove Q>=0 coefficientwise through

    K=M-(T-h)=3C/2-b-c-d.

Q itself need not be polynomial. All bounds below concern integer degrees at most K, even when K is half-integral.

## 3. New bounded Apéry translation lemma

Let c,d,h divide T, b divide L=C-c, U=C-b, Z=C-d, with all weights positive and strictly below C/2. Define J=lcm(d,h) and S=<d,h>. The generating series of the set S (one copy per semigroup element) is

    H_S = (1-q^J)/((1-q^d)(1-q^h)).

For completeness, write each element uniquely as i d+j h with 0<=i<h/gcd(d,h), j>=0: reduce i modulo h/gcd(d,h), transferring a multiple of J to j h. Uniqueness follows by reducing equality modulo h/gcd(d,h) after division by the gcd. Thus the series identity is exact, including d=h and divisible-generator cases.

Suppose U belongs to S. Define A=S minus (U+S). Since U+S is contained in S, the series

    (1-q^U) H_S = sum_{v in A} q^v

is coefficientwise nonnegative. Every element of S below U belongs to A. (No assumption about polynomiality of Q is made.)

Factoring the L and T ratios now yields

    Q = (1-q^Z) R_(L/b)(b) R_(T/J)(J)
        * (sum_{v in A} q^v)/(1-q^c).

If Z=alpha c+beta h with alpha,beta nonnegative integers and

    beta h < C/2+c,

then Q is nonnegative through K. To prove this, label the positive product by tuples (i,j,v,k) with 0<=i<L/b, 0<=j<T/J, v in A, k>=0 and degree i b+j J+v+k c. At an integer degree n<=K each negative source (before adding Z) has degree n-Z<=K-Z=C/2-b-c, so v<=C/2-b-c. Consequently v+beta h < C-b=U. Also v+beta h lies in S, since beta h is in S. Therefore it lies in A. The degree-preserving injection from the negative translate to the positive product is

    (i,j,v,k) -> (i,j,v+beta h,k+alpha).

This is injective by subtracting the fixed increments; both box indices are unchanged. It proves the claimed coefficient inequality even when many different labels have equal degree.

There is an exact symmetric version: if Z belongs to <c,h> and U=alpha d+beta h with beta h<C/2+c, factor J'=lcm(c,h), A'=<c,h> minus (Z+<c,h>), and keep the b and J' box labels fixed. The negative source bound is now K-U=C/2-c-d; after adding beta h the semigroup coordinate is strictly below C-d=Z. The same translation works with the free d-coordinate. The same cutoff C/2+c therefore applies in both directions. No condition on the relative sizes of a,b,c,d is needed.

## 4. Every remaining arithmetic case satisfies one translation

Let J_dh=lcm(d,h).

**Proper-lcm case J_dh<T.** Since U is in <d,h>, take its representation U=alpha d+beta h with 0<=beta<d/r, r=gcd(d,h), obtained by transferring J_dh from the h contribution to the d contribution. Then

    beta h <= J_dh-h <= T/2-h < C/2+c.

The middle inequality holds because J_dh is a proper positive divisor of T. Since Z is in <c,h>, the symmetric lemma applies. This covers all configurations with J_dh<T, even if J_ch=T.

**Full-lcm case J_dh=T.** Since c divides T and gcd(c,d,h)=1, prime by prime every prime power of c is furnished by exactly one of d,h. Hence c=gcd(c,d)gcd(c,h)=s p and gcd(s,p)=1. Because s divides N and d, and p divides both Z and h,

    Z-h=N-d

is divisible by both s,p and hence by c. Also N-d>0, since h,d<C/2. Thus Z=alpha c+h with alpha=(N-d)/c a nonnegative integer, and h<C/2<C/2+c. The first direction of the lemma applies using U in <d,h>.

These two cases are exhaustive. They prove Q nonnegative through K with no remaining arithmetic restrictions.

The original P is a reciprocal polynomial, of degree 5C-2(a+b+c+h+d) (substitute q^{-1} in its defining factors). The nonnegative main summand and the now nonnegative truncated tail prove its coefficients nonnegative through the midpoint; reciprocity supplies the other half. This contradicts the minimal negative choice. Combined with the exact reduction chain in Section 2, the five-weight companion is author-complete.

## 5. Diagnostic and status

[Exact Python diagnostic](../sims/all_common_apery_tail_agent16.py) checks the labeled injections and compares each complete truncated coefficient vector with direct expansion of Q, in small synthetic instances of the actual lemma (not a repeat of the old normal-form census). Seed 20261204, 576 candidate draws, 40 qualifying cases: 34 proper-lcm cases / 30,433 translations / 3,511 coefficients, 6 full-lcm cases / 4,055 translations / 567 coefficients; PASS. These instances need not satisfy the original five-weight regularity or minimal-counterexample hypotheses, and the proof does not depend on them.

The new Apéry translation is a self-contained unbounded argument for the entire residual tail, and replaces the previous monomial separation and 2a>=b+2c+2d boundary. Full candidate acceptance requires independent reconstruction of the earlier analytic reductions as well as this last step and source/priority comparison. No original verified count increment: the four-variable Remark 6.9 original was already counted, and the five-variable result is presently a companion. The general arbitrary-dimensional complementary positivity conjecture remains open.
