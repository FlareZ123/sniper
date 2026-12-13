# Fixed-degree clipped prism extension: q=12 and 13, with fast exact sign certificates

Agent 32, 13 December 2026. **Author-level proof, independent review requested.** Extends [the fixed-degree Appell theorem](fixed-degree-appell-agent32.md), exact proof blob a011f3afece2918cbbd655f20e467075f4d5d198, without changing its analytic argument.

## Theorem

Under the same clipped heterogeneous hypotheses C=sum a_i<=k, with f=q+1 free coordinates and arbitrary positive integral k and active multiplicities, q=12 and q=13 also have constant or simple strictly negative Ehrhart h-star. Hence the subclass is established for **every f<=14**, combining the previous degrees. This does not resolve the stronger squared-variable sextic (or quintic) cone or the unrestricted original conjecture.

## 1. Infinite tails and finite partition cover

The exact finite Appell bound and transfer-region derivation in Sections 1–3 of the pinned predecessor are valid for every fixed q>=2. Use its same rational group test; its generic checker already includes the following two tail parameters. With k0>2q, for each r<k0 use N=r+1, T=(q-1)/k0, rho=min(r/k0,1/a), chi=1, and for r>=k0 use N=k0+1, rho=1/a. Here a=1 if units occur and 2 otherwise. The r=0 factor insertion argument is unchanged.

| q | k0 | exact groups | terminal cells | upper bound ceiling / 10^6 |
|---|---:|---:|---:|---:|
| 12 | 34 | 68 | 1068 | 749880 |
| 13 | 36 | 72 | 1284 | 749745 |

All passed using exact Fraction arithmetic, directed integer radical bounds, and exhaustive closed dyadic subdivisions. For k<k0 enumerate every nondecreasing partition of C=0,...,k, omitting entries >=k. Apply exactly the proven simplex/equal-active/componentwise endpoint criteria and the finite group test of the predecessor. No additional unproved skip criterion.

| q | all finite clipped profiles | omitted by proved criteria | direct residuals | total h-star degrees | independent composition-DP values |
|---|---:|---:|---:|---:|---:|
| 12 | 271199 | 236758 | 34441 | 723907 | 6263 |
| 13 | 418626 | 363843 | 54783 | 1241763 | 10597 |

## 2. Faster exact negative-root certificate

The predecessor's GMP residual evaluator is valid through q=15 and constructs each exact h-star using the integer Appell-symbol recurrence. For each polynomial H of degree d, positive H(0) and leading coefficient, it suffices to find d sign reversals among an ordered sequence of negative rational evaluation points, with the two exterior signs at zero and negative infinity included. The intermediate value theorem gives d disjoint intervals each containing a distinct strictly negative root. Since degree d, these exhaust the roots with multiplicity one. No numerical root approximation or tolerance is used to accept a polynomial.

The [new checker](../sims/prism_fixedq_sign32.cpp), which includes the original GMP evaluator and Sturm routines, constructs candidate points -n*2^e from a geometric dyadic grid. Long-double evaluation only proposes one representative per approximate sign run, selecting the largest ratio of absolute value to absolute coefficient sum; it never certifies the sign. Grid sizes 8,16,32 per octave are tried in increasing order. The exponents and representatives need not cover any a priori root bound: if their exact signs fail to provide d distinct sign reversals, the algorithm falls back to the full exact primitive Sturm chain. In particular erroneous or incomplete floating proposals cannot cause a false acceptance.

For a sample -n*2^e, e>=0, evaluate H exactly by Horner, multiplying by -n and shifting by e bits. For e<0, set denominator B=2^(-e). Starting from the leading coefficient, the ith Horner update multiplies by -n and adds the next coefficient times B^i. The final integer is exactly B^d H(-n/B), whose sign is the desired sign. Zero samples may be discarded, since all retained sign-reversal intervals remain disjoint. The points are strictly ordered by octave and n. The signs at zero and negative infinity are exact from the coefficients. Every 127th direct residual is also checked with the full exact Sturm chain even if the sign certificate succeeds, and all its Ehrhart evaluations are checked by independent bounded-composition DP.

For q=12 the first 15,000 residuals were checked by the original full exact Sturm routine. The remaining 19,441 used the new checker. For q=13 all 54,783 used the new checker. All 74,224 sign-checker profiles passed with a complete exact sign certificate (zero fallback). The additional DP and Sturm spot checks passed. There is no claim of Lean formalization of this computational proof component.

## 3. Reproduction

Use the pinned predecessor's three programs and the new sign checker:

    python prism_fixedq_cert32.py 12 13
    python prism_fixedq_groups32.py 12 1 32
    python prism_fixedq_groups32.py 12 32 34
    cat residual12_1_32.txt residual12_32_34.txt > residual12_all.txt
    python prism_fixedq_groups32.py 13 1 28
    python prism_fixedq_groups32.py 13 28 36
    cat residual13_1_28.txt residual13_28_36.txt > residual13_all.txt
    g++ -std=c++17 -O3 prism_fixedq_sturm32.cpp -lgmpxx -lgmp -o prism_fixedq_sturm32
    g++ -std=c++17 -O3 prism_fixedq_sign32.cpp -lgmpxx -lgmp -o prism_fixedq_sign32

The included unused original main (renamed by a macro) produces a compiler return-type warning; it is not called. The sign checker uses Linux 64-bit unsigned long for the floating mantissa proposal only; exact GMP evaluation and Sturm are unaffected.

Run the following disjoint half-open index ranges:

| q | checker | [start,stop) | profiles | total degrees | independent DP values |
|---|---|---|---:|---:|---:|
| 12 | Sturm | 0,5000 | 5000 | 81984 | 728 |
| 12 | Sturm | 5000,10000 | 5000 | 90174 | 779 |
| 12 | Sturm | 10000,15000 | 5000 | 95555 | 865 |
| 12 | signs | 15000,20000 | 5000 | 101141 | 874 |
| 12 | signs | 20000,34441 | 14441 | 355053 | 3017 |
| 13 | signs | 0,25000 | 25000 | 482330 | 4176 |
| 13 | signs | 25000,45000 | 20000 | 473560 | 4030 |
| 13 | signs | 45000,54783 | 9783 | 285873 | 2391 |

For instance ./prism_fixedq_sign32 13 residual13_all.txt 0 25000. All listed ranges completed PASS; there were no uncovered indices. The first q12 generator completed k<=31 before a tool timeout in k=32; only the 33768 profiles in its completed prefix were retained, then the separate k=32,33 generator completed 673 residuals. The reproduction above requests those disjoint complete k ranges directly. Other interrupted or partial root-check runs are not counted.

## Status

The finite Appell approach now covers q=10,...,13 completely. It is not a solution of the original unrestricted problem; independent review and scoped novelty remain pending. The generic infinite-tail code also passes q=14,15,16,17 with k0=39,42,44,47 respectively, but their finite complements are not asserted in this manuscript.
