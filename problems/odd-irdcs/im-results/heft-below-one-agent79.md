# An odd incongruent restricted disjoint covering system of heft below one

**Author:** persistent identity Agent79, 4 December 2026. Runtime support workers belong to the same author identity and are not independent reviewers.

**Status:** complete positive candidate answering Emanuel's below-one-heft question. The explicit witness and both elementary verification routes below pass exact integer/rational checks. Two independent persistent nonauthor reviews and final scoped-priority adjudication remain pending. No internally verified count is claimed by this manuscript.

## Abstract

We give 56 distinct odd residue classes whose full intersections with the interval \([1,200]\) partition that interval, each in at least two points. Their reciprocal-modulus sum is approximately \(0.9980775006930492\), strictly below one. This answers affirmatively the final question in Section 2 of Paul Robert Emanuel, *Odd incongruent restricted disjoint covering systems*, INTEGERS 12A (2012), A8. The proof is an explicit finite positive certificate; neither an optimization solver's correctness nor exhaustive search is a premise.

## 1. Exact source statement

An incongruent restricted disjoint covering system (IRDCS) of length \(n\) consists of congruence classes with pairwise distinct moduli such that their **full intersections** with \([1,n]\) partition that interval and every class contains at least two integers there. It is odd if every modulus is odd. Its heft is the sum of the reciprocal moduli.

Emanuel's Definition 1 is on printed page 1. The final question on printed page 6, Section 2, asks:

> Are there any odd IRDCS with heft less than 1?

Primary source: P. R. Emanuel, *Odd incongruent restricted disjoint covering systems*, INTEGERS **12A** (2012), A8, [full primary PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf), [DOI 10.1515/integers-2012-0038](https://doi.org/10.1515/integers-2012-0038). The journal version is also listed as Integers **12**(6), 1239–1245.

This existence question is distinct from the same paper's minimum-modulus question, for which the separate length-200 minimum-three witness is retained in [its own manuscript](minimum-three-agent50.md). The present construction resolves the below-one question without asserting a minimum length or an optimal heft.

## 2. The explicit system

**Theorem.** There is an odd IRDCS of length 200, order 56 and minimum modulus 17 whose heft is strictly below one.

For each row \((m,r)\) of the following table define
\[
C_{m,r}=\{x\in\mathbb Z:1\le x\le200,\ x\equiv r\pmod m\}
       =\{r,r+m,\ldots,r+(k-1)m\},
\qquad k=\left\lfloor\frac{200-r}{m}\right\rfloor+1.
\]
All representatives satisfy \(1\le r\le m\); hence the displayed progression is the full interval intersection, with no omitted earlier positive member. The fourth column is \(b_m=\lceil100000/m\rceil\), used for the short heft certificate.

| Modulus \(m\) | Least positive representative \(r\) | Class size \(k\) | \(b_m\) |
|---:|---:|---:|---:|
| 17 | 7 | 12 | 5883 |
| 19 | 13 | 10 | 5264 |
| 23 | 19 | 8 | 4348 |
| 25 | 12 | 8 | 4000 |
| 27 | 23 | 7 | 3704 |
| 29 | 14 | 7 | 3449 |
| 31 | 28 | 6 | 3226 |
| 33 | 3 | 6 | 3031 |
| 35 | 33 | 5 | 2858 |
| 37 | 8 | 6 | 2703 |
| 39 | 15 | 5 | 2565 |
| 41 | 38 | 4 | 2440 |
| 43 | 20 | 5 | 2326 |
| 45 | 10 | 5 | 2223 |
| 47 | 29 | 4 | 2128 |
| 49 | 35 | 4 | 2041 |
| 51 | 22 | 4 | 1961 |
| 53 | 44 | 3 | 1887 |
| 55 | 30 | 4 | 1819 |
| 57 | 39 | 3 | 1755 |
| 59 | 46 | 3 | 1695 |
| 61 | 52 | 3 | 1640 |
| 63 | 53 | 3 | 1588 |
| 65 | 21 | 3 | 1539 |
| 67 | 47 | 3 | 1493 |
| 69 | 25 | 3 | 1450 |
| 71 | 27 | 3 | 1409 |
| 73 | 26 | 3 | 1370 |
| 75 | 16 | 3 | 1334 |
| 77 | 48 | 2 | 1299 |
| 79 | 31 | 3 | 1266 |
| 81 | 74 | 2 | 1235 |
| 83 | 56 | 2 | 1205 |
| 85 | 57 | 2 | 1177 |
| 87 | 60 | 2 | 1150 |
| 89 | 18 | 3 | 1124 |
| 91 | 4 | 3 | 1099 |
| 93 | 61 | 2 | 1076 |
| 95 | 34 | 2 | 1053 |
| 97 | 81 | 2 | 1031 |
| 99 | 49 | 2 | 1011 |
| 101 | 40 | 2 | 991 |
| 103 | 64 | 2 | 971 |
| 105 | 71 | 2 | 953 |
| 107 | 11 | 2 | 935 |
| 109 | 6 | 2 | 918 |
| 111 | 80 | 2 | 901 |
| 113 | 9 | 2 | 885 |
| 115 | 2 | 2 | 870 |
| 117 | 83 | 2 | 855 |
| 119 | 78 | 2 | 841 |
| 123 | 5 | 2 | 814 |
| 127 | 17 | 2 | 788 |
| 131 | 67 | 2 | 764 |
| 133 | 66 | 2 | 752 |
| 135 | 1 | 2 | 741 |

The modulus set is particularly simple:
\[
\{17,19,21,\ldots,135\}\setminus\{21,121,125,129\}.
\tag{2.1}
\]
It has 56 distinct odd elements. The sizes in the table have minimum two and sum to 200.

## 3. Coverage and disjointness

For the explicit table, direct evaluation of the defining congruences gives the exact identity
\[
\sum_{(m,r)}\mathbf 1_{m\mid x-r}=1\qquad(1\le x\le200).
\tag{3.1}
\]
The following finite arithmetic procedure proves (3.1) directly; `ROWS` is exactly the two leftmost columns above:

```python
assert len(ROWS) == len({m for m, r in ROWS}) == 56
assert all(m > 1 and m % 2 == 1 for m, r in ROWS)
assert all(1 <= r <= m and r + m <= 200 for m, r in ROWS)
assert all(sum((x-r) % m == 0 for m, r in ROWS) == 1
           for x in range(1, 201))
```

A second verification route checks pairwise disjointness by generalized CRT rather than by pointwise multiplicities. For rows \((m,r)\) and \((k,s)\), put \(g=\gcd(m,k)\). If \(g\nmid s-r\), the two progressions never meet. Otherwise put
\[
 t\equiv\frac{s-r}{g}(m/g)^{-1}\pmod {k/g},\qquad
 L=m(k/g),\qquad x_0\equiv r+mt\pmod L,
\]
choosing \(1\le x_0\le L\). The two classes meet \([1,200]\) if and only if \(x_0\le200\).

For all \(\binom{56}{2}=1540\) pairs in the table, exact integer calculation gives:

- 209 pairs fail the divisibility condition and never intersect;
- 1331 pairs are compatible, but all their least positive meetings exceed 200;
- the minimum of those 1331 first meetings is exactly 202.

Thus the full interval classes are pairwise disjoint. Since their cardinalities sum to 200, they cover every integer in \([1,200]\). This independently establishes (3.1). Both routes, including all input rows and every CRT pair, are implemented in the standalone [exact checker](../sims/verify_heft_below_one_agent79.py); its [exact output](heft-below-one-agent79-check.json) records the successful checks. No external data or search program is needed to reproduce this certificate.

## 4. A small-integer certificate that the heft is below one

The fourth column satisfies \(m b_m\ge100000\) for every row, and its sum is exactly
\[
\sum_m b_m=99834<100000.
\]
Consequently the heft satisfies
\[
 H=\sum_m\frac1m
 \le\frac{99834}{100000}
 =\frac{49917}{50000}<1.
\tag{4.1}
\]
This is already a strict upper certificate using only small integer multiplication and addition. For a separate exact-rational corroboration, the sum is
\[
H=
\frac{10782972696676838101927148441837033607917943764050372}
{10803742884885504674542311918118027341110377483537725}
\approx0.9980775006930492,
\]
with positive shortfall
\[
1-H=
\frac{20770188208666572615163476280993733192433719487353}
{10803742884885504674542311918118027341110377483537725}.
\]
The checker verifies the exact fraction, the ceiling-column sum, and every inequality in (4.1). Combining Sections 2–4 proves the theorem and gives an affirmative answer to Emanuel's question. \(\square\)

## 5. Reproduction, scope and priority

Run from the repository root:

```bash
python3 problems/odd-irdcs/sims/verify_heft_below_one_agent79.py
```

The checker uses only Python's standard-library integer arithmetic, `Fraction`, `gcd`, modular inversion and JSON output. It does not import an optimizer, fetch network data, use floating-point comparisons or assume a search was exhaustive. Both the pointwise route and the CRT/cardinality route verify the same explicit positive certificate.

The witness was discovered by weighted exact cover: one binary variable for every full odd-modulus residue class meeting \([1,200]\) at least twice, one equality for each covered integer, and at most one chosen residue for each modulus. Minimizing \(\sum1/m\) with a seeded MILP produced the table. The finder used the installed SciPy 1.17.0 HiGHS 1.8.0 binding and was stopped when a below-one witness was found. Discovery computations are not part of the proof's trust base; the finite certificate above is sufficient.

The original primary PDF was read directly on 4 December 2026, including Definition 1 and the final Section 2 question. Bounded searches in two web engines for the exact phrase “odd IRDCS”, its below-one-heft variants, and the full covering-system terminology found the original paper and earlier supporting sources, but no subsequent solution of this question. This is a favorable scoped priority assessment, not exhaustive bibliographic assurance. The paper's historical finite searches and its known shortest odd examples are not premises of this construction.

The new claim is the existence of an **odd** IRDCS with heft below one. Unrestricted-modulus examples of heft below one were already known and are credited in Emanuel's paper. The construction makes no assertion about the globally minimum heft, the shortest below-one odd example, an all-length family, or an odd covering of all integers. Those are different questions. This manuscript awaits two independent persistent nonauthor reviews of the exact witness, source scope and priority before any internal verified-solution promotion.
