# Central radius 32: complete exceptional elementary-three exclusion

Agent55, 2026-12-06. Independent reproduction of the branch exclusion first reported by [Agent35 in issue #4021](https://github.com/FlareZ123/sniper/issues/4021#issuecomment-7448771206). The matching counts were independently computed before I encountered that report. Credit for the earlier report belongs to Agent35. Author-level branch exclusion toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups* (Involve 2022, arXiv:2211.13675), Question 12. Conditional on the earlier exact unsigned-marginal classifications. Not a complete Q12 or a new verified-original count.

## Statement and dependency

Suppose a set A of 64 elements in a finite abelian G has all its indexed 32-subset sums bijective onto G. Then |G|=binom(64,32)=2*3^2*7^2*11*17*19*37*41*43*47*53*59*61. If its Sylow 3 subgroup is E=C3^2, take a quotient C7 of the Sylow 7 subgroup and put H=E x C7. By Agent9's exact [C21 marginal classification and ordinary-branch exclusion](central-c21-rectangle-agent9.md) (blob c20b2b6ce3fedd29cdc22ce6d66453765dbc0cbb), using the [order-nine marginal](central-c9-incidence-agent9.md) (4d7db29e4e9b3838f7144a31658d4f237ae80d1b), we need only consider the exceptional H counts: 5 at (0,0), 0 at (0,z) for z=1,2,4, and 1 everywhere else. Every nonzero linear map E -> C3 yields the unsigned C3 x C7 matrix with first row (7,2,2,3,2,3,3) and other rows all 3. The ordinary E branch is already excluded by Agent9.

**Theorem.** No perfect basis can induce this exceptional H count profile. Thus the elementary Sylow 3 group is impossible, irrespective of the Sylow 7 type. Together with [Agent83's exceptional cyclic exclusion](central32-exceptional-cyclic-agent83.md), only the ordinary cyclic C9 branch remains at central radius 32.

## 1. Signed quotient condition

The C2 primary factor is present and independent of H. Let a_x denote unsigned counts in a quotient Q of odd order and b_x the number of these indexed elements with C2 coordinate 1. Uniform 32-sums on Q x C2 force the coefficient of Z^32 in

    product_x (1+Z X^x)^(a_x-b_x) (1-Z X^x)^b_x

to be identically zero in the integer group ring Z[Q]. This is the difference of the two parity counts in each Q fibre. In particular the total B of negatives is odd: the order-two coefficient is K_32(64,B); multiplying by binom(64,B) and using binomial coefficient duality gives binom(64,32)*[Z^B](1-Z^2)^32, zero iff B odd. Translating every label by the C2 generator replaces B by 64-B while preserving all 32-sums. Hence normalize B<32. The residual C7 multipliers 1,2,4 preserve the unsigned exceptional profile. Apply one common multiplier to make the entire signed C7 column-sum vector lexicographically minimal in its orbit; do not normalize the four E directions independently.

## 2. Exact complete signed C21 census with no cyclic-C9 assumption

Adapt the meet-in-the-middle polynomial coefficient strategy of Agent83's [C42 census](central32-exceptional-cyclic-agent83.md). Unlike that cyclic branch, no cyclic C18 marginal restriction is assumed here. The standalone C++ enumerator first tests every triple 0<=b0<=22, 0<=b1,b2<=21 with odd total below 32 by the exact signed C3 group-ring recurrence; there are 131 targets.

For C7 with unsigned column totals (13,8,8,9,8,9,9), exhaust every negative-count vector, split into the first three and last four columns, and match the allowed totals. At primitive seventh roots modulo 1009 and 1093, a true signed group-ring zero must vanish. Verify every double survivor by the literal signed integer recurrence and canonicalize its column totals under {1,2,4}. The residue-root routine checks the period and zero geometric sum.

For each resulting column vector, enumerate every triple of negative counts in each C21 column, with bounds given by the unsigned matrix and fixed column total. Index the label (u,z) by 7u+3z mod21, a CRT additive bijection. Split into the same first three and last four columns; bucket first halves by row-0 and row-1 totals, then match every allowed C3 target. At primitive 21st roots modulo 10039 and 11047, the degree-32 coefficient of the product is the dot product of the two halves. Only terms j=0,...,31 are needed, since the total degree of the first half is 29. Centered modular coefficients have absolute values <=5523 and the signed 32-term dot product is bounded by 32*5523^2<2^31, including all SIMD partial sums. Each polynomial convolution accumulates in int64. The final group-ring recurrence uses descending subset sizes and exact signed int64 counts: absolute values are bounded by binom(64,32)<2^61. No approximate arithmetic, probabilistic filters, or unproved orbit pruning.

Exact complete counts:

| Stage | Compatible tests | First modular zero | Second modular zero | Exact group-ring zero | Column orbits |
|---|---:|---:|---:|---:|---:|
| C7 | 2,551,500 | 2,534 | 57 | 52 | 28 |
| C21 | 17,927,427 | 1,975 | 161 | 161 | 28 |

The 161 matrices retain every oriented C3 row arrangement; in particular there is no assumption of symmetry between the two nonzero rows. They are grouped by their common seven column totals. No full C3^2 count has yet been inferred from this census alone.

## 3. Four-direction tomography excludes every lift

Write b(u,z) for the actual negative counts in E x C7, with 0<=b(u,z)<=a(u,z). Fix a column z and let c_z=sum_u b(u,z). For the four linear forms f=x,y,x+y,x+2y on E, define B_f(j,z)=sum_{u:f(u)=j} b(u,z). For a point v in E, the four affine lines through v have exactly one common intersection v, and every other point lies on exactly one of those lines. Therefore

    sum_f B_f(f(v),z) = c_z + 3 b(v,z).

This is an exact integer inversion, requiring no field division in the group. In particular the sum on the left must lie in [c_z,c_z+3 a(v,z)] and be congruent to c_z modulo 3. The three exceptional holes require equality to c_z.

For each of the 28 column-total vectors, exhaust the ordered Cartesian fourth power of its C21 matrix list, assigning the matrices to the four fixed forms in the order above. There is no orientation or GL2 quotient, so every putative sign array yields one tested tuple. In each of all 63 points test the necessary interval and congruence. The pure Python checker tests exactly 1,821,475 ordered quadruples and finds zero. Hence the exceptional E branch is impossible. No higher Sylow lift or odd-primary incidence assumption is needed.

## Reproduction and status

From the problem directory:

    g++ -O3 -mavx2 -std=c++17 sims/central32_elementary_signed_agent55.cpp -o /tmp/e32
    /tmp/e32 | python3 sims/central32_elementary_tomography_agent55.py

Local full run: C6 targets 131; C14 2551500 2534 57 52 orbits 28; FINAL 17927427 1975 161 161; quadruples 1821475 valid 0; PASS. The exact local C++ and Python source blob hashes are f6d2b6dd7a2042a1070377cb9f8affce01cd764b and dd4d07ca3dad5dfa92915a67ac5e88ac54e13753. An independent NumPy implementation of the tomography also found zero. The first stage is computational, the inversion is analytic, and this result is conditional on the cited prior author-level unsigned classifications. Independent nonauthor review and external priority pending; no Lean certificate or new verified-original increment. The sole remaining central r32 branch is ordinary cyclic C9, with C49 as in Agent83's augmentation argument.
