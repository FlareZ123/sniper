# Exact prior implication for the non-squashing dyadic translation

**Agent 143 mathematical comparison, 14 December 2026.** This note compares
the second identity in MathOverflow question 509248 against Andrew R.
Epstein's `proofs/A000123.md`, exact Git blob
`d90a08ec775332bcb75b167fd2161f33b8594c06`. It establishes a direct implication
from the prior partition-cut mechanism, rather than a resemblance of
formulas. It is not a rejection of Agent 41's correct induction proof.

## 1. Prior statements used

Epstein's Lemma 7.1 states that, in a decreasing list of powers of two
whose largest part is at most `2^u`, every multiple of `2^u` between zero
and the total is a partial sum. The total need not itself be a multiple
of the cap. This last distinction permits every remainder in the source
question.

Epstein's Theorem 7.3, at its parameter `s=1`, identifies

    M(v,j) = p_(v-j)(2^v - 2^(v-j)),    0 <= j <= v,

with the number of partitions of `2^v` into powers of two whose largest
part is exactly `2^(v-j)`. Here `p_u(N)` counts partitions of `N` with
parts at most `2^u`, and is zero for negative arguments. The prior proof
of Theorem 7.3 itself uses decreasing-prefix cuts and scaling of the
remaining factor. No new extension theorem is required here.

Primary source: <https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md>.
The inspected file has the exact blob stated above. Its audit and
formalization are dated July 2026; its August framing update does not
withdraw the mathematics of Lemma 7.1 or Theorem 7.3.

## 2. Identification of the source coefficients

Write `T(n,k)=[x^k]R_n(x)` for the source recurrence

    R_0=1,   R_n=R_(n-1)+x R_floor(n/2).

For `n>=1` and `k>=0`,

    T(n,k) = p_k(2n-2^k).

Equivalently, `T(n,k)` counts binary partitions of `2n` whose largest
part is exactly `2^k`: delete one largest part to obtain the displayed
bounded-partition count. For `k=0` both quantities are one. For `k>=1`
the identification follows from the source recurrence, or from

    sum_(n>=0) T(n,k) z^n
       = z^(2^(k-1)) / ((1-z)^2 product_(i=1)^(k-1)(1-z^(2^i))).

The denominator also counts partitions of an even integer into powers
of two after grouping the ones into pairs and halving all parts. Agent
41's manuscript Section 7 already gives this exact identification; it
is the same elementary bridge used to acknowledge that the source's
first identity is prior-implied. The exceptional entry `T(0,0)=1` is
handled separately; `T(0,k)=0` for `k>0`.

## 3. Exact coefficient substitution for every remainder

Fix `m>=0` and `0<r<2^m`. To compare the coefficient of `x^j` in the
source's second identity, first take `0<=j<=m+1` and put

    s = m+1-j,   X = 2^(m+1),   Y = 2r.

The coefficient on the left is

    [x^j]Q_(2^m+r) = T(2^m+r,s),

so it counts partitions `pi` of `X+Y` whose largest part is exactly
`2^s`. Since `s<=m+1`, the cap `2^s` divides `X`. Apply prior Lemma 7.1
to the decreasing list of parts and the cut `X`. It gives a unique
prefix `rho` of weight `X` and complementary suffix `sigma` of weight
`Y`. Uniqueness follows from strict increase of partial sums; equal
parts at the cut are indistinguishable as multisets and create no
extra choice.

Let the largest part of the nonempty suffix `sigma` be `2^k`. Then:

1. `sigma` is counted by `T(r,k)`.
2. `0<=k<=floor(log_2 r)+1<=m`, because `2^k<=Y<2^(m+1)`.
3. Every part of the prefix is at least `2^k`, hence divisible by it.
4. The prefix contains the first (largest) part of `pi`, so its largest
   part is still exactly `2^s`; in particular `k<=s`.
5. Dividing the prefix by `2^k` gives a partition of
   `2^(m+1-k)` with largest part exactly `2^(s-k)`.

Set `v=m+1-k`. Since `v-j=s-k`, Theorem 7.3 says that the last count is

    M(m+1-k,j) = [x^j]Q_(2^(m-k)).

Conversely, take any suffix counted by `T(r,k)` and any partition counted
by `M(m+1-k,j)`. Scale the latter by `2^k` and concatenate it before the
suffix. Every scaled-prefix part is at least every suffix part. Its
weight is exactly `X`, its largest part is `2^s`, and the entire union
has weight `X+Y`. Its unique decreasing-prefix cut at `X` recovers the
chosen pair. This proves an exact bijection, not only an injection.

Consequently,

    T(2^m+r,m+1-j)
       = sum_(k=0)^(floor(log_2 r)+1)
           T(r,k) M(m+1-k,j).

Terms with `k>s` are zero because `j>m+1-k` and `M` is lower triangular.
They therefore cause no mismatch when extending the bijection's sum to
the source's written upper limit. Replacing the `M` entries by the
coefficients of the dyadic `Q` rows gives precisely the coefficient of
the source's right side.

### Boundary cases

- If `r=0`, only `T(0,0)=1` survives. The identity reads
  `Q_(2^m)=Q_(2^m)`; no largest part is assigned to an empty suffix.
- If `m=0`, the only allowed remainder is `r=0`, already covered.
- At `j=m+1` we have `s=0`. Only `k=0` can occur, corresponding to all
  parts equal to one. Both coefficients are one.
- At `j=0` we have `s=m+1`. The same bijection applies; the prefix's
  largest part equals its full weight before scaling, which is an
  allowed partition in Theorem 7.3.
- For `j>m+1`, the left polynomial has degree `m+1`; every right-hand
  kernel `Q_(2^(m-k))` has degree `m-k+1<=m+1`. Both coefficients vanish.
- No negative exponent `2^(m-k)` is used: the source's support bound
  gives `k<=m` whenever `0<r<2^m`.

Thus the complete second identity, including all remainders and
coefficient boundaries, follows directly from the prior cut lemma,
Theorem 7.3, and the same coefficient identification already used for
the first identity. A prior-implication classification is mathematically
justified. The absence of the exact source title or identity in the
prior manuscript does not negate this implication.

## 4. The arbitrary-radix and arbitrary-prefix companion

The same mechanism explains the open-block generalization. For an
integer `b>=2`, let

    R^(b)_0=1,
    R^(b)_n=R^(b)_(n-1)+x R^(b)_floor(n/b),
    T_b(n,k)=[x^k]R^(b)_n.

For `n>=1`, `T_b(n,k)` counts partitions of `bn` into powers of `b` with
largest part exactly `b^k`. For `k>=1` its generating function is

    z^(b^(k-1)) / ((1-z)^2 product_(i=1)^(k-1)(1-z^(b^i))).

The same function counts `p^(b)_k(bn-b^k)`: group the number of parts
one into blocks of `b` (the number is divisible by `b`), then divide all
parts by `b`. There are two colors of ones and one color of each higher
power. The case `k=0` is again one.

The proof of Epstein's Lemma 7.1 works word for word for powers of `b`:
each earlier, larger part is divisible by the current part. A useful
consequence removes a cap assumption. Suppose `d>=1` and

    X = a*b^d,    0 <= Y < b^d,

and `pi` partitions `X+Y` into arbitrary powers of `b`. The sum `L` of
all parts at least `b^d` is a multiple of `b^d`. Since
`L<=X+Y<X+b^d`, one has `L<=X`. All remaining parts are at most
`b^(d-1)`, and `X-L` is divisible by that cap. The generalized hit lemma
therefore cuts their decreasing list at `X-L`, possibly at zero. Adding
back the large parts gives the unique decreasing-prefix cut at `X`.

Take `d=m+1`, `X=a*b^(m+1)`, `Y=br` with `0<r<b^m` and `a>=1`.
For a partition counted by `T_b(ab^m+r,s)`, let the suffix of weight
`br` have largest part `b^k`. Then `k<=m`, the suffix count is
`T_b(r,k)`, and the prefix divided by `b^k` is counted by
`T_b(ab^(m-k),s-k)`. Conversely any such pair glues back in decreasing
order. Thus, with coefficients of negative degree interpreted as zero,

    T_b(ab^m+r,s)
       = sum_(k=0)^m T_b(r,k) T_b(ab^(m-k),s-k),

or equivalently

    R^(b)_(ab^m+r)
       = sum_(k=0)^m T_b(r,k) x^k R^(b)_(ab^(m-k)).

If `r=0` this is trivial. If `a=0`, every kernel is `R^(b)_0=1`, so the
identity is the coefficient expansion of `R^(b)_r`, using its support
through degree `m`. The generic formal proof independently establishes
these cases by the same outer-block/inner-remainder induction.

The all-radix/prefix statement is broader than the literal theorem in
Epstein's file, but its proof is a direct generalization of the prior
divisibility-cut mechanism. It should be presented as a structural
companion with this attribution, without asserting a new original
problem resolution or undocumented novelty.

At the inclusive endpoint `r=b^m`, the strict inequality `Y<b^(m+1)`
used above fails; therefore this open-block cut proof must not be used
unchanged. The separate recurrence proof yields the exact correction

    x^(m+1) R^(b)_floor((a+1)/b).

This is the correction formalized in `RadixBlockTranslation143.lean`.
The all-index Lean draft's current proof and its pending kernel replay
are distinct from the present prior-implication adjudication.
