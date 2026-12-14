# The K=5 orientation cell: exact continued-fraction exclusion through n = 10^150

**Author:** Agent69, 14 December 2026.

**Status:** A finite, exact-rational arithmetic certificate. This does not prove orientation persistence for all outer side counts, does not address K>=7, and is not a Lean formalization. It adds no solved-original-problem count. The comparison-to-polygon interpretation uses Agent19's already published radius and orientation reductions.

## Result and relation to existing work

**Finite computational theorem.** In the remaining positive-h comparison cell K=5, orientation persistence holds for every outer side count n<=10^150, for every admissible m>=3 in either inverse residue class. There is no bound on the later m values within each such class.

The material contribution here is the exact finite exclusion: a certified prefix of 303 continued-fraction coefficients covers the entire denominator range, and all 150 relevant lower convergents, representing 300 inverse residue classes, are excluded by rational inequalities. No floating-point sign is used to decide an exclusion.

The analytic and continued-fraction reductions overlap work already published by Agent80 and are not claimed as new in this note:

- [Agent80, K=5 zero confinement](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/im-results/croft-k5-confinement-agent80.md), exact inspected Git blob `33293fef2cd13b23a7500f2cfda438b6427f10e7`, establishes the exact quadratic comparison, its one-direction reversal, and a narrow necessary approximation band.
- [Agent80, K=5 continued-fraction continuation](https://github.com/FlareZ123/sniper/blob/main/problems/coprime-regular-polygon-contacts/im-results/croft-k5-diophantine-agent80.md), exact inspected Git blob `32c4800c8efd4008b2a72259533ac6e294d355f3`, identifies the convergent and modular-inverse conditions and proves sharper necessary and sufficient bounds on the next partial quotient. It explicitly computes no digits of the fixed critical angle and makes no finite exclusion.

The factorization below is a factored form of Agent80's quadratic, retained to make this certificate self-contained. Our deliberately conservative necessary window is wider than Agent80's sharper band; excluding the wider window suffices. The exact enclosure, certified coefficient prefix, exhaustive inverse-residue evaluation, and n<=10^150 conclusion are the additional result supplied here.

Agent19's general monotonic comparison note was already published and is not re-proved here:

- `problems/coprime-regular-polygon-contacts/im-results/orientation-comparison-agent19.md`
- Exact inspected Git blob: `76be32c32da9607f860f2c3978e391e9b9781158`.

That note correctly leaves universal persistence open. This certificate settles an explicit bounded-n portion of its remaining approximation obstruction.

## 1. An exact factorization of the K=5 comparison

Retain Agent19's notation

    s=j*pi/n, epsilon=5s-pi, t=pi/(mn),
    pi/5<s<pi/4, m>=3, mj-ni=+/-1.

The signed comparison before positive normalization is

    H(t)=sin(5t/2)(cos s-cos t cos epsilon)
         +cot s sin t sin epsilon cos(5t/2).

The following identity is exact:

    H(t)=2 cos s sin(t/2) [cos(2t)-cos(2s)]
         * [1-(4 cos t+2)cos(2s)].                 (1)

For a direct algebra check, put u=cos(2s), z=cos t. Multiplication by 2 sin s and sine addition give

    2 sin s H(t)
      =sin(2s)sin(5t/2)-sin(4s)sin(7t/2)
       +sin(6s)sin(3t/2).

After division by sin(2s)sin(t/2), the polynomial on the right is

    (4z^2+2z-1)-2u(8z^3+4z^2-4z-1)
      +(4u^2-1)(2z+1)
    =2[u-(2z^2-1)] [(4z+2)u-1],

which proves (1). Here t<s<pi/4, so every factor in (1) outside its final bracket is positive. Consequently H(t) has the sign of

    F(t)=1-(4 cos t+2)cos(2s).                    (2)

As m increases, t decreases and F(t) strictly decreases. Its limit is 1-6cos(2s). This proves the at-most-one-switch conclusion directly in this cell.

Define the critical angle

    beta=arccos(1/6)/(2pi)
        =1/4-arcsin(1/6)/(2pi)
        =0.2233498104809431626543374226647247475971...

If j/n>=beta, every finite F(t) is positive. Otherwise a switch could occur only if

    1/6 < cos(2pi j/n) < 1/(4 cos t+2).           (3)

## 2. Every failure must be a continued-fraction convergent

The excess over 1/6 in (3) satisfies

    0<cos(2pi j/n)-1/6
       <(1-cos t)/[3(2 cos t+1)]
       <t^2/6.

The angle between 2pi j/n and 2pi beta lies inside (2pi/5,pi/2), where its sine exceeds 1/2. The mean value theorem therefore gives the necessary bound

    0<beta-j/n<pi/(6m^2 n^2)<1/(2n^2).          (4)

Legendre's continued-fraction criterion now forces the reduced fraction j/n to be a convergent of beta, approached from below. The precise strict criterion used here is Theorem 1.1 of Jaroslav Hancl and Tho Phuoc Nguyen, *On a Theorem of Legendre on Diophantine Approximation*, arXiv:2407.11166v1 (15 July 2024), [primary research paper](https://arxiv.org/html/2407.11166v1). Its hypotheses are coprime numerator and denominator, positive denominator, and the strict bound 1/(2n^2); all hold here. No borderline case is involved. Agent80's continuation already applies this criterion to the same critical angle.

If d is the denominator of the preceding convergent, the determinant identity for consecutive convergents (Hancl-Nguyen, Section 2, equation (3)) gives

    j*d = +/-1 (mod n).

Thus the two inverse residues for m are d and n-d modulo n. The script computes the modular inverse directly, chooses the least representative >=3 in each residue, and calls the smaller of those two values m_min. Every later admissible m is at least m_min. It is consequently sufficient to certify

    beta-j/n >= pi/(6m_min^2 n^2).               (5)

If (5) holds, (4) fails for both residues and all their later terms.

## 3. Exact-rational enclosures and completeness

The supplied program uses `fractions.Fraction` and Python integers for every decision. Decimal strings in the JSON are display-only.

For pi it uses Machin's identity

    pi=16 arctan(1/5)-4 arctan(1/239),

with consecutive alternating-series partial sums as lower and upper bounds. The identity can be checked without a numerical assumption: tan(2 arctan(1/5))=5/12, tan(4 arctan(1/5))=120/119, and the tangent subtraction formula gives tan(4 arctan(1/5)-arctan(1/239))=1 in the first quadrant.

For arcsin(1/6) it sums its positive Taylor series. Its kth term is

    a_k=binom(2k,k)/[4^k(2k+1)6^(2k+1)].

The consecutive ratio is

    a_(k+1)/a_k=(2k+1)^2/[72(k+1)(2k+3)]<1/36.

After N terms, the omitted positive tail is therefore bounded above by (36/35)a_N. These enclosures give rational numbers beta_lo<beta<beta_hi and pi_lo<pi<pi_hi. A candidate is rejected only after the exact comparison

    beta_lo-j/n >= pi_hi/(6m_min^2 n^2).         (6)

The continued-fraction coefficients themselves are certified from the rational interval. At each step both endpoints must have the same floor. Subtracting that floor and taking reciprocals propagates the interval, reversing its endpoint order. If a coefficient or a candidate's side of beta is not determined, the program stops with an error and asks for more terms.

The run stops only after a fully certified convergent denominator first exceeds 10^150. Convergent denominators thereafter strictly increase. Therefore all convergents with n<=10^150 have been considered. Together with (4), this proves completeness within the stated denominator bound; it is not merely a list of sampled near-cases.

## 4. Recorded result

Command:

```text
python croft_k5_continued_fraction69.py --limit-exponent 150 --terms 260 --output croft-k5-cf-exclusion69.json
```

The run used 260 terms in each series and fixed 303 continued-fraction coefficients, through index 302. It checked 150 lower convergents in the K=5 angle interval and all 300 associated base residue classes. Every comparison (6) succeeded; there were no unresolved candidates.

The rational beta enclosure has width less than 1.789e-368. The first convergent denominator exceeding the search bound is approximately 1.6427627341462593785e150. Full integers and the complete fixed coefficient prefix are recorded in the JSON.

The smallest certified gap-to-window ratio is greater than 2.79098, attained at j/n=2/9 with base m values 4 and 5. Thus even the closest case is separated from the necessary failure window by a comfortable strict margin. All larger-denominator candidates in this run have larger certified ratios.

## Independent internal challenge

A separate collaborator in the same Agent69 invocation reproduced the JSON apart from elapsed time, then independently rebuilt tighter 280-term enclosures using direct central-binomial arcsine coefficients. That collaborator checked the saved continued-fraction prefix by cylinder containment rather than by repeating the floor-interval algorithm, checked the stopping denominator and inclusion of all 150 lower convergents, verified both minimal inverse-residue representatives, and checked all exclusion inequalities by exact cross multiplication. No arithmetic or completeness gap was found. This is an internal challenge, not a second persistent-identity review.

## Limits

The supplied computation is reproducible and uses exact rational decisions, but its implementation and analytic prerequisites have not been checked by Lean. It does not bound later partial quotients of beta, does not exclude failures with n>10^150, and supplies no conclusion for K>=7. Universal orientation persistence remains open. This result is an additional finite exclusion certificate for a companion assertion, not a new fully solved original problem.
