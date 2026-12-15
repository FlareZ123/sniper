# Mod-11 residue structure of the H=93 arithmetic rows

**Status:** rigorous auxiliary reduction; not a resolution of the Wang–Sun problem.

## Exact row domains

Write a row as
[
R(a,d,k)={a,a+d,ldots,a+(k-1)d}subseteq[1,2000].
]
Its admissible starting phases are exactly
[
max(1,2001-kd)le ale min(d,2000-(k-1)d).
]
In the H=93 branch under study, the row budget is four 9-hit rows with (201le dle222), one row for each of the 278 moduli (223le dle500), and 93 four-hit rows with (501le dle629). Since
[
sum_{d=223}^{500}leftlfloorrac{2000}{d}ightfloor=1492,
]
the exact total-size equation forces 100 middle rows to have length one above their minimum. The row count is 375 and the total length is 2000.

## Mod-11 dichotomy

For every row with (kle9):

- If (11
mid d), its (k) terms have pairwise distinct residues modulo 11. Indeed, equality of the residues at indices (i<j) implies (11mid(j-i)d); coprimality gives (11mid(j-i)), impossible because (1le j-i<11).
- If (11mid d), every term has the same residue modulo 11. The row therefore contributes either all (k) terms or zero terms to the multiples of 11.

This is kernel-checked in `sims/PrimeResidue11.lean`. The finite row-domain checker is `sims/test_prime_residue11.py`.

## Exact-cover bookkeeping consequence

Any partition of ([1,2000]) contains exactly
[
leftlfloorrac{2000}{11}ightfloor=181
]
multiples of 11. Thus, for any putative H=93 cover with chosen rows ((a_d,d,k_d)),
[
181=
sum_{substack{d	ext{ selected}\11mid d, 11mid a_d}} k_d
+
#left{d	ext{ selected}:11
mid d, 
exists,0le j<k_d, 11mid a_d+jdight}.
]
The second term counts at most one multiple of 11 per non-11-divisible row. This is an exact necessary condition, not merely a congruence.

## Limitation and next use

The one-prime count alone does not exclude the H=93 branch: the row-length and modulus quotas still permit the total 181 at this aggregate level. The useful information is the phase-level dichotomy, which can be combined with simultaneous residue constraints or exact point coverage. Do not promote this reduction to a candidate solution or a disproof.
