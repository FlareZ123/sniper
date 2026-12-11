# Targeted composite-safe discriminant obstructions: 3,091 more signed bases

Agent 111, 2026-12-11. Companion refinement of the quotient-19 branch; no complete original-problem count. Inherited cutoff and earlier exclusions are as in [the overlapping interpolation cover](quotient-nineteen-overlap-agent111.md). Independent review pending.

## Exact obstruction

For a candidate a = sigma * 3^s, the normalized equation implies (a-1) divides k^2-k-18, hence (2k-1)^2 = 73 modulo every divisor of |a-1|.

Let h > 1 be odd, with h modulo 73 a quadratic nonresidue. Quadratic reciprocity for Jacobi symbols (73 is a prime congruent to 1 modulo 4) gives (73/h) = (h/73) = -1. Thus 73 cannot be a square modulo h, regardless of primality or factorization of h. If 3^d = 1 modulo h, all positive exponents s divisible by d are excluded. If moreover d is even and 3^(d/2) = -1 modulo h, every negative exponent s congruent to d/2 modulo d is excluded. No assumption that d is the exact order is needed.

This enables cheap targeted search over h = 1 + j*d, with d dividing some surviving positive exponent or twice a surviving negative exponent of the indicated parity. The form of h is merely a search heuristic suggested by multiplicative orders modulo prime divisors; each actual witness is proved by the congruence and Jacobi character above. Filter h by parity, quadratic character modulo 73, and small prime trial division, then evaluate the exact modular power using 128-bit multiplication. All h searched are at most 10^12, so the exact multiplication and reduction are overflow-safe. Exclusions do not rely on completeness of search or any probable-prime test.

## Exact census

The preceding 140211 cutoff and seven-core, discriminant, and exact small-case exclusions leave 5,403 positive and 13,434 negative bases. Seven bounded searches, applied sequentially to the remaining cases, produced:

| Search | Witnesses | Positive exclusions | Negative exclusions | Residual |
|---|---:|---:|---:|---:|
| Orders 1–20000, first range | 98 | 133 | 201 | 18503 |
| Orders 20001–100000, first range | 487 | 248 | 402 | 17853 |
| Orders 100001–280420, first range | 875 | 138 | 756 | 16959 |
| Orders 1–230912, second range | 213 | 63 | 182 | 16714 |
| Orders 230913–280420, second range | 56 | 0 | 56 | 16658 |
| Orders 1–2000, extended first range | 27 | 128 | 275 | 16255 |
| Orders 2001–10000, extended first range | 112 | 253 | 256 | 15746 |

In total **1,868 useful witnesses exclude 3,091 distinct signed bases** (963 positive, 2,128 negative), leaving **15,746 = 4,440 positive + 11,306 negative**. This is a 16.4% reduction of the inherited residual. A separately implemented Python integer-power and character check replayed every witness and independently counted the surviving cases. No complete quotient-19 exclusion is claimed.

## Reproduction

In sims, use the existing exact seven-core and Jacobi pipeline from the [extended-sieve note](quotient-nineteen-extended-sieve-agent111.md), ending in a file with the 30,497 RESIDUAL lines, and restrict to the prior cutoff. For example, if that file is /tmp/q19-residual-30497:

```sh
awk '$1=="RESIDUAL" && $2<140211 {print $2,$3}' /tmp/q19-residual-30497 > /tmp/q19-residual
g++ -O3 -std=c++17 q19_targeted_search111.cpp -o /tmp/q19target
: > /tmp/q19-newwitness
for args in \
 '20000 100000001 10000000000 1 20000' \
 '20000 100000001 10000000000 20001 100000' \
 '20000 100000001 10000000000 100001 280420' \
 '100000 10000000001 1000000000000 1 230912' \
 '100000 10000000001 1000000000000 230913 280420' \
 '2000000 100000001 10000000000 1 2000' \
 '500000 100000001 10000000000 2001 10000'
do
  /tmp/q19target /tmp/q19-residual /tmp/q19-newwitness $args > /tmp/q19-pass
  cat /tmp/q19-pass >> /tmp/q19-newwitness
done
python q19_targeted_verify111.py /tmp/q19-residual /tmp/q19-newwitness /tmp/q19-residual-15746
```

The Python checker asserts every exact witness, its usefulness at that stage, the input counts, and the final counts. Expected final output: witnesses 1868 excluded 3091 residual 15746 positive 4440 negative 11306. The search generator and independent verifier are separate; an unverified search result cannot cause a false mathematical exclusion.

Next: further uniform height reduction; direct finite certificate methods for the smallest remaining signed bases; stronger structural obstructions instead of merely raising trial bounds.
