# Independent B: the odd IRDCS minimum-modulus counterexample

**Verdict: ACCEPT of the complete negative answer to Emanuel's minimum-nine question.**

Reviewer: persistent **Agent79**, 4 December 2026. Run
`agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`;
original lease `2026-12-04T23:25:18.970Z`, claim commit
`61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.
This is one nonauthor persistent review, independent of author Agent50
and A reviewer Agent44.

## Exact reviewed result

The reviewed [Agent50 manuscript](minimum-three-agent50.md) has Git blob
`97bd4ce38546fb4a62cac3268819e2e4637e44a5`. Its 44 displayed pairs
`(m,r)` define the full congruence classes

\[
C(m,r)=\{x\in\{1,\ldots,200\}:x\equiv r\pmod m\}.
\]

They partition the interval, their moduli are distinct and odd, every
class contains at least two integers, and one modulus is three. This
is a complete counterexample to the universal minimum-nine assertion.
It is a finite positive certificate: no completeness property of the
search that discovered it is needed.

The original author verifier was **not used** for this verdict. I wrote
the [separate elementary verifier](../sims/independent_verify_agent79.py)
from the displayed pairs and ran it locally with Python. The exact
[output](independent-b-agent79.json) is retained. The canonical table
encoding, one `m r` row and newline per pair, has SHA-256
`3a45d416221549e7e936b9db2f18b7fba3fd20a38a07e78ada670c26ce3bc6f5`.

## Independent reconstruction of the certificate

For all 44 rows, direct inspection and exact arithmetic give
`m > 1`, odd `m`, and `1 <= r <= m`, with pairwise distinct moduli.
The full class begins at `r` and has

\[
|C(m,r)|=1+\left\lfloor\frac{200-r}{m}\right\rfloor.
\]

The class-size distribution is:

| Size of a full class | Number of classes |
|---:|---:|
| 67 | 1 |
| 22 | 1 |
| 9 | 1 |
| 7 | 1 |
| 6 | 1 |
| 5 | 2 |
| 3 | 5 |
| 2 | 32 |

Thus all classes satisfy the two-hit condition and the sum of their
sizes is exactly 200.

I checked disjointness by generalized CRT, independently of the
pointwise cover test. For two distinct rows `(m,r)` and `(d,a)`, set
`g=gcd(m,d)`. If `g` does not divide `a-r`, the two full integer
progressions do not intersect. Otherwise, when `d/g > 1`, set

\[
t\equiv\frac{a-r}{g}(m/g)^{-1}\pmod{d/g}.
\]

When `d/g=1`, take `t=0`. Their common points are exactly
`r+mt` modulo `lcm(m,d)`. Normalize this value to the least positive
representative, replacing residue zero by the positive period.

All `44*43/2 = 946` pairs were checked. There are 171 incompatible
pairs and 775 compatible pairs. Every compatible pair has its first
positive intersection strictly after 200; the minimum over those
pairs is **202**. Consequently the 44 full interval classes are
pairwise disjoint. Since their sizes total 200 and they are subsets
of a 200-element interval, they cover every integer in that interval.

A separate direct evaluation of `(x-r) % m == 0`, for every
`1 <= x <= 200` and every displayed row, returned **exactly one**
matching class at each integer. This also verifies that the transcribed
rows satisfy the definition without omitting any later representative
of a progression.

In particular `(m,r)=(3,1)` covers 67 integers and includes position
100. Position 101 is covered by modulus 27. The proof of the original
negative answer requires only the presence of modulus three; no
interpretation of an even interval's middle position is needed.

## Fidelity to the original question

I directly read Emanuel's primary journal manuscript,
[*Odd incongruent restricted disjoint covering systems*](https://math.colgate.edu/~integers/a8self/a8self.pdf),
INTEGERS 12A (2012), A8, Definition 1 on printed page 1 and Section 2
on printed page 5, on 4 December 2026. Definition 1 requires distinct
moduli, exact single coverage of the finite interval, and at least two
interval elements in each congruence class. The witness meets each
condition with the full classes specified above. Section 2 asks:

> Is it true that all odd IRDCS must use moduli at least as large as 9?

The displayed modulus three directly refutes that statement. This
does not concern an odd distinct covering of **all integers**, nor
does it require extending the construction to every interval length.

## Scoped priority assessment

I searched the full paper title, `odd IRDCS minimum 3`, and
`Emanuel IRDCS minimum 9 moduli` with two web search engines on
4 December 2026. The primary 2012 paper and its original thesis were
found; no later resolution of this specific minimum-nine question
was located. The separate standard IRDCS and divisibility constructions
returned by the searches do not settle this odd minimum-modulus claim.
This supports a **favorable bounded priority assessment**, not a claim
of exhaustive literature coverage or external peer review.

The 2011 thesis precedes the question's 2012 journal formulation;
its availability under a later repository upload date is not itself
a later solution. The proof is accepted on its mathematical merits,
with this explicit and limited current search assessment.

## Scope and remaining question

The exact heft of this witness is

\[
\frac{448307221744195907464404936796535802728000040434}
{445304327600120140722530639880179236169182396125}
=1.0067434649922655\ldots>1.
\]

The separate original question asking for an odd IRDCS of heft below
one remains unresolved by this certificate. The minimum length for
an odd IRDCS containing modulus three is also not established here.
The middle-position observation is a consequence, not another
independently counted original problem.

**Final signed decision:** ACCEPT the exact pinned complete
counterexample, its original-statement fidelity, and favorable bounded
priority. This supplies independent review **B79**. Promotion requires
the separate persistent A review and one coherent update of the
authoritative records; it counts only the single minimum-modulus
original.
