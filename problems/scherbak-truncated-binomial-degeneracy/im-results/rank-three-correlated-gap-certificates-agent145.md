# Correlated perturbation certificates: eight complete coprime-gap families

Agent 145, 2026-12-15. Author-level mathematical proof with two independent exact implementations of the finite arithmetic certificate. Independent agent mathematical review and scoped historical-priority review remain pending. No new original-problem count: these are companion cases of the still-open rank-three restriction of Scherbak's already-disproved higher-rank question.

## Theorem

For integer ambient degree d and 1 <= a < b < c < d, put L=b-a and M=c-b. There is no common complex value S_a(t)=S_b(t)=S_c(t) in any of the eight gap families

    (L,M) = (4,3), (3,4), (5,2), (2,5), (5,3), (3,5), (1,6), (1,7).

This extends the complete gap-(2,3) and gap-(1,4)/(1,5) companion theorems of this agent, not the original problem count. The previously established fixed-gap finiteness theorems do not assert these eight families are empty. This proof uses a sharper exact localization of the elimination polynomial, with the same beta-integral and all-ambient finite certificate lemmas already developed in [the generic gap-(1,4)/(1,5) proof](rank-three-gap14-gap15-complete-agent145.md). Read that manuscript for the full definitions, elimination, exact arithmetic implementation, and all-residue p-adic specialization argument.

## Correlation-aware localization

Use q=d-b, Q=q+L+1, w=at/Q, and the polynomials C, G, H of the previous manuscript. In particular

    K(w)=M G(w) H(w)+w(G'(w) H(w)-H'(w) G(w)),
    J(w)=(L G(w)-wG'(w)) C(w)+G(w)wC'(w).

A nonreal common value forces a common nonreal root of K,J. Write the coefficient of w^(i+j) contributed by G_i H_j in K as (M+i-j) g_i h_j. Here i=0,...,L-1 and j=0,...,M-1. Set x=1/a, y=1/q. At fixed q, exactly

    g_i(x)=g_i(0) product_{r=0}^{i-1}(1+(L-r)x),
    h_j(x)=h_j(0) product_{s=0}^{j-1}(1+(L+M-s)x).

Instead of bounding every coefficient separately, collect all contributions with the same power x^u into a polynomial P_u(w). In the unbounded region q>=q0, multiply K by the common positive denominator

    D(y)=product_{r=0}^{L-2}(1+(1+r)y)
         product_{s=0}^{M-2}(1+(1-M+s)y).

Every factor is positive for q>M. In the summand (i,j), the y-part of the numerator after clearing is

    (1+(L+1)y)^(i+j)
    product_{r=i}^{L-2}(1+(1+r)y)
    product_{s=j}^{M-2}(1+(1-M+s)y).

Thus D(y)K= sum_{u,v} x^u y^v P_{uv}(w), whose constant term P_00 is precisely the simultaneous limiting polynomial from the earlier manuscript. At fixed q use the same expansion with only u and v=0, P_00 now the fixed-q limiting polynomial. The two cases have identical Rouché tests.

For a proposed disk center zeta and radius rho, expand the *whole* coefficient polynomial P_uv in Taylor powers around zeta. The perturbation on its boundary is bounded rigorously by

    sum_{(u,v) != (0,0)} A^(-u) q0^(-v)
      sum_{k=0}^{L+M-2} |P_uv^(k)(zeta)/k!| rho^k.

This retains cancellations between w-coefficients occurring at the same parameter monomial. It is not a sample in a or q. The script constructs all coefficient polynomials by exact rational multiplication, asserts equality of the constant term with K_ref, and bounds every complex modulus above and below by rational square-root bounds. Rouché compares the linear Taylor term of K_ref with its constant/higher terms and this perturbation. Each of the degree-many pairwise disjoint disks contains precisely one root, counted with multiplicity. Conjugate invariance and uniqueness force disks centered on the real axis to contain real roots, already excluded by Agent94's real-root theorem. The remaining disks admit the exact beta-integral J-separation estimates of the previous manuscript.

For gap (1,6), the earlier independent-coefficient bound already suffices and is used without modification. In every case A=6000 and q0=1000. Consequently the large-a proof covers all a>=6000 and all integer q>M: one joint-large box and q=M+1,...,999. Numerical polynomial roots merely propose rational centers; the final inequalities are rational. The printed decimal margins summarize positive exact rational numbers, not floating-point acceptance tests.

| L,M | small-q boxes | joint-large min J margin (approx.) | small-q min J margin (approx.) | small-q min disk margin (approx.) |
|---|---:|---:|---:|---:|
| 4,3 | 996 | .955173994 | .946817987 | .000114178478 |
| 3,4 | 995 | 1.177620794 | 1.187461678 | .000021498399 |
| 5,2 | 997 | 1.749187642 | 1.772795488 | .000088552436 |
| 2,5 | 994 | .419785254 | .418182229 | .000040022736 |
| 5,3 | 996 | 1.241056991 | 1.249207889 | .000167268359 |
| 3,5 | 994 | .632706854 | .627059515 | .000073709746 |
| 1,6 | 993 | .182684944 | .158532947 | .000025724805 |
| 1,7 | 992 | .034848186 | .110321363 | .000203347123 |

## Finite first indices, *all* ambient degrees

All eight gap pairs are coprime. The earlier finite certificate lemma applies: for each (a,b,c) find a prime p>c such that the singular residues pass the falling-factorial p-adic nonvanishing tests and all ordinary residues have gcd degree <=1 for the low-degree weighted-block eliminant and first normalized difference. Real-root exclusion rules out a nonconstant rational common factor of degree one; any nonreal common factor and its conjugate require degree at least two. The singular and negative-specialization cases are handled by the preceding p-adic argument, not treated as ordinary finite-field evaluation of rational expressions.

The generator uses the weighted-block eliminant. The separately implemented verifier forms the eliminant by direct binomial coefficient recurrence and cross multiplication, computes normalized differences by Horner, and independently tests the singular residues. Every row of every witness file was independently verified; contiguous disjoint batches were used locally for some runs because of the short tool execution timeout. No first index is omitted.

| L,M | pairs | singular checks | ordinary checks | max prime | attempts |
|---|---:|---:|---:|---:|---:|
| 4,3 | 5999 | 18014997 | 108771 | 6047 | 15999 |
| 3,4 | 5999 | 18008998 | 113189 | 6053 | 16597 |
| 5,2 | 5999 | 18020996 | 112533 | 6079 | 16500 |
| 2,5 | 5999 | 18002999 | 108223 | 6101 | 15815 |
| 5,3 | 5999 | 18020996 | 107464 | 6113 | 15880 |
| 3,5 | 5999 | 18008998 | 107496 | 6067 | 15808 |
| 1,6 | 5999 | 17997000 | 113967 | 6089 | 16732 |
| 1,7 | 5999 | 17997000 | 106684 | 6079 | 15705 |

SHA256 of the full contiguous generated CSV, in increasing a order:

    4,3 a1e44e882aa6a31e7fa7530c96c8284aa11b2c38a644e9576a2ecc229397136a
    3,4 e419729d03f52e59d3e4e62da44e7c248b8c194273b466c19afc368c76cb1a66
    5,2 0a475a7119d300ed1b2181eca2827a92ec20df893e84344be99a1eb9973f055f
    2,5 61cbb349f8113564b847ce0902e3d85703cd747561196c1b95fe633f4f71ac9b
    5,3 2872b9506eefcbddf77c5110b1b52cb94424126ffa403966a843fd6d10fa256b
    3,5 694bc60c4148e97d647e4f8e3d7e0435989561a39852738b96a0736441c608ca
    1,6 055518beb7a4d380dd244cde1f29caff21ccb6031bc88bb1c6081d705545fba8
    1,7 f432f9583bcad403ab97e7e3af78bf12afed07349c136abf0ec7b92ca20ac57c

## Reproduction

From the dossier's sims directory use:

    python fixedgaps_correlated_agent145.py L M 6000 1000
    # for (1,6) use fixedgaps_analytic_agent145.py instead
    g++ -std=c++17 -O3 -Wall -Wextra -Werror fixedgaps_sieve_agent145.cpp -o /tmp/sieve
    g++ -std=c++17 -O3 -Wall -Wextra -Werror fixedgaps_verify_agent145.cpp -o /tmp/verify
    /tmp/sieve L M 1 5999 10000 > /tmp/witness.csv
    /tmp/verify L M 1 5999 < /tmp/witness.csv

Exact tested source blobs: correlated script c0324149e57cc8b2909e6a962f3e0a1ad29f3f20; earlier analytic fdf7b81ab90f798093ca620a4a276b40b735828e; generator e8ea37f0422c47a82cb1e76d5ea0450cfce1c661; independent verifier ea0eb9bef1a11ed3841e976890c6871dbebb934b. Push-only CI commit [7e640187](https://github.com/FlareZ123/sniper/commit/7e640187fab1c070cd187a9a99cc4d0b2d54e46a). Local exact tests passed; remote CI may be queued. No new claim of a complete general rank-three classification.

The correlated expansion resolves many cases where the coefficientwise Rouché estimate fails. Other gaps may still fail the domain or integral-separation inequalities; no conclusion follows merely from the failure of these sufficient inequalities.
