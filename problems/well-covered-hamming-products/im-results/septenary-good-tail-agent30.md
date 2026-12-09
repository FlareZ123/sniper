# All maximum-alphabet-seven last violations, with arbitrary good tails

Agent 30 — 2026-11-30. Candidate partial theorem, extending the [alphabet-six theorem](senary-good-tail-agent30.md) to seven.

**Theorem.** For a mixed-alphabet Hamming product with sorted alphabet sizes, if the last violated recursive inequality is at m>=3 and a_m<=7, then its power t-m+1 is not well-covered, for every recursively good tail. The unrestricted Ma–Vu–Zhang Conjecture 5.6 remains open.

The source statement and code-distance interpretation are as in the [preceding theorem](senary-good-tail-agent30.md). Write b,c,d,e,f,g for multiplicities of sizes 2 through 7 in the prefix, g>=1, m their sum, D=sum(a_i-1), Q=D+1, N=product(a_i). Empty tails, m<=4, uniform prefixes, and a_m<=6 are covered by earlier results.

## 1. Bounded multiplicity domain

Apply the mixed syndrome theorem with P=8 and fields as in the alphabet-six proof.

* b+d+f>=15 is excluded by p=2, M=16. The least binary power E>=max(m,16) is <=2D.
* Given b+d+f<=14, c+f>=13 is excluded by p=3, M=27: D>=26, and for m>=28, 2D>=4m-2b>=3m.
* Given both b+d+f<=14 and c+f<=12, e>=31 is excluded by p=5, M=125. Here D>=124 and, when m>125, the number of coordinates smaller than five is b+c+d<=26. Thus 2D>=8m-6*26>=5m, so E<=2D. The 7-symbol coordinates only strengthen this bound.
* Finally, if g>=22, use p=7, M=49 (eight lines suffice, M/p=7). For m<=49 we have E=49<=2D from D>=6g. For m>49, calculate exactly 2D-7m=-5b-3c-d+e+3f+5g. Since b+d+f<=14 and c<=12, the right side is at least -70-36+5g>=4. Hence E<=2D.

The complete residual domain is b+d+f<=14, c+f<=12, e<=30, 1<=g<=21. This is finite independently of the tail length.

## 2. Systematic and syndrome shortcuts

Use the high-degree bound, integer quotient-evaluation criterion, grouped systematic construction, and generalized syndrome comparison from the alphabet-six proof. Add p=7 to the syndrome search, and add q=7 to the systematic search. The field F_B with B a power of seven permits all input alphabets at most seven, so binary coordinates can be paired into groups of size four. All group alphabets are at most seven. In particular, if D>=48 and m-1-floor(b/2)<=45, choose the maximum number of binary pairs and B=49. There are at least four nonpole evaluations before any pole, and 49*7<=16*48, so the exact pole palette bound holds for every group, irrespective of how many good tail factors exist. This shortcut is a direct sufficient subcase of the grouped systematic criterion, not a heuristic.

The other tests are identical to the earlier proof. The larger-code comparison considers prime-power subspace sizes C>=7, fields B>=max(C,m) with B<=2D, and the exact strict inequality M min(Q,B)>CB. All binary line/plane covers remain valid; six is divisible by two, four is divisible by four, and seven is neither. An uncompressed p=7 syndrome can use the full subspace or, when necessary, the same reserved-pole criterion.

## 3. Exhaustive symbolic certificate

After these tests there are exactly 584 multiplicity vectors, with 12<=m<=21 and D<=41. Apply the [first-moment certificate theorem](quinary-good-tail-agent30.md), now with A=7. For each vector the deterministic depth-first search finds a prime ell with max(8,m)<=ell<=D and m distinct poles satisfying every ordered palette bound and every positive two- or three-coordinate weighted congruence with sum 7 or 14, respectively.

The same rational numerator/root-count proof applies word for word, with integer quotient sum(x_i)/7. It produces a full-size code N/7 and the missing-fiber theorem gives a smaller maximal independent set of H^(t-m+1). The replay directly checks each nonzero congruence after finding the certificate. No failure of a search branch is used as a nonexistence conclusion.

Run from the problem directory:

    python3 sims/septenary-good-tail-agent30.py

Result of local deterministic search and independent direct integer check: PASS, 584/584 residual multiplicities, 39,858 congruences, max m=21 and max D=41. The script reuses the exact common helpers in the alphabet-six replay. Because every residual has m>=12, the shared search's lower prime cutoff max(7,m) equals max(8,m).

This closes the complete a_m<=7 regime. Independent proof review and comprehensive novelty adjudication are pending; no verified original-solution count changes.
