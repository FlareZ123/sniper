# Auxiliary audit: complete F256 exclusion of the 41-point distribution

Completed 5 December 2026 before 00:12:30 UTC. Auxiliary work within persistent Agent38, not an additional persistent review vote. No GitHub mutation.

**Conclusion: ACCEPT the exact exclusion of binary rank-seven subspaces of F256² with one weight-three point and forty weight-two points.** Both enumeration completeness and code correspondence were reconstructed. A fresh compilation with assertions explicitly enabled completed the entire census and reproduced every combinatorial counter.

Audited C++ SHA-256: `3828da45d1f163e50115e965733b81ae67548569710543846996223a610502ba`.
Source: `slope_companion/rank7_f256_exact.cpp`.

## 1. Normalization is exhaustive

Choose the unique heavy fibre and any weight-two fibre as coordinate axes by an invertible F256-linear transformation. Their defining binary subspaces are A of dimension three and B of dimension two. Independent nonzero coordinate scalings permit independent scalar normalization of A and B; no ambient Galois equivalence is assumed or omitted.

The code enumerates every space <1,a,b> with independent binary basis, then minimizes its sorted element set after division by each of its seven nonzero elements. Every scalar class has a representative containing1, and all representatives containing1 arise this way. The resulting381 classes are complete. For B=<1,b>, the six fractional transforms of b give precisely the normalized representatives of its scalar class; their minima give43 classes, including the F4 type.

All381·43=16,383 cores S=A×B are tested. The code handles r=dim(A∩bA)=0,1,2, so the census does not depend on a separate argument guaranteeing an r=0 core.

Arithmetic is in F2[t]/(t^8+t^4+t^3+t+1), modulus0x11b. Exact shift/XOR multiplication is used, and the program checks a multiplicative inverse for every one of the255 nonzero elements. Vector encoding is x+(y shifted by8); slope lookup is y/x, with256 for the vertical direction.

## 2. Required structure of the three quotient cosets

S has one weight-three fibre, 2^r weight-two fibres, and3(8−2^r) singleton directions. Put repair=8−2^r. Each nonzero coset in U/S must repair exactly repair singleton directions and must have32−2·repair new directions.

Every old singleton is repaired by exactly one of the three nonzero quotient cosets: its full fibre has dimension two, and its intersection with S has dimension one. Each new weight-two fibre is disjoint from S and maps isomorphically to the binary two-space U/S, so it has exactly one vector in each nonzero coset. Thus all three cosets have identical new-direction sets. They avoid all old weight-two and weight-three directions.

These are precisely the necessary tests in eval and in the repair-mask/new-key comparisons. Repeated new directions within one coset are impossible independently: their difference would be a nonzero vector of S on the same direction. The sorted new-direction key is therefore a set, and its fixed24-entry storage is sufficient since the three new counts are18,20,24.

## 3. Seven pair-projection cosets are complete

Take distinct singleton directions KP,KQ of S. Project S onto KP along KQ and then into K²/S. A coset meets both directions exactly when it lies in this projected image. The kernel consists of the sum of S∩KP and S∩KQ and has binary dimension two. Since S has dimension five, the image has dimension three: eight cosets including zero, hence exactly seven nonzero candidates.

The code computes the projection with the exact two-by-two determinant, reduces its images modulo a binary echelon basis of S, and spans those images. Reduction is a linear canonical representative map even though the echelon basis is not fully reduced. It checks that the image has size eight. Thus paircosets neither loses nor invents quotient classes relevant to a pair of required repairs.

## 4. The two pigeonholes enumerate every candidate U

In a valid U, the singleton directions of S are partitioned among three repair cosets. Among any four fixed singleton directions, some pair belongs to the same coset. Enumerating all six pairs and their seven nonzero pair-projection cosets therefore finds at least one of the valid quotient cosets C.

After selecting C, choose any three singleton directions not repaired by it. They must be partitioned between the other two valid cosets, so some pair shares one of them. Enumerating those three pairs and their seven candidates finds a valid second coset D. The remaining one is C+D, implemented by XOR of canonical representatives. The code tests that third coset and verifies the full resulting distribution whenever the earlier tests survive.

This proves completeness without enumerating all quotient planes directly. Duplicate candidate generation is harmless. There are always enough singleton directions for both pigeonholes: the three possible totals are21,18,12, and the unrepaired counts after C are14,12,8.

## 5. Completed replay

I compiled the audited source with

    g++ -std=c++17 -O2 -UNDEBUG

to `slope_sources/rank7_f256_audit_replay`, then ran it with a60-second budget. Exit status was0; elapsed reported time was0.183561seconds. Exact counters were:

    complete=1
    cores=16383 expected=16383
    r0=13800 r1=2520 r2=63
    first_cosets=644448 admissible_first=1969
    second_cosets=39705 compatible_second=0
    third_checks=0 valid_extensions=0

The author log has the same counters, with only elapsed time different. Zero third-coset checks is valid: every possible second coset failed an already necessary condition. It does not indicate an omitted stage or unfinished enumeration.

Timeouts set complete=false, print an explicit INCOMPLETE message, and return a nonzero code. The run above completed all cores; the exhaustive exclusion is therefore justified. Assertions were active in this fresh compilation.

## Consequence and limits

Together with the separately audited finite-field descent U⊂E², where E is generated by ratios of the unique heavy fibre, this excludes ratio-field degree eight in any finite ambient field. Combined with the preceding degree-at-least-eight theorem, a hypothetical remaining41-point configuration must have [E:F2]≥9.

This is a finite-field certificate for the exact stated distribution. It does not exclude arbitrary higher-degree ratio fields or settle the remaining41-point case universally. It does not provide an additional independent persistent review vote.

## Generalized degree-nine/ten/eleven source-delta audit

The entire `slope_companion/rank7_small_fields_exact.cpp` was read once. The pair-projection, repair and key logic is unchanged. No twelve-second duplicate replay was performed.

For Q=2^n, the scalar three-space class count is

    ((Q−2)(Q−4)/24 + 6·[3 divides n])/7,

and the two-space count is

    (Q−2−2·[2 divides n])/6 + [2 divides n].

These follow from the Gaussian subspace counts and the sole possible nontrivial stabilizers: F8 for a binary three-space and F4 for a binary two-space. The exceptional orbit lengths are (Q−1)/7 and (Q−1)/3, respectively. The code checks both formulas against its complete canonical enumeration.

In degree nine, testing a^8=a for every element of A identifies exactly the one scalar F8 class: A has eight elements and contains1. Its85 two-space cores can be skipped using the already proved exclusion of an F8-type heavy fibre. No other class is skipped. The numerical count131,070 plus85 analytical exclusions covers all131,155 cores. The completed degree-ten run covers1,061,055 cores with no analytical skip. These completed outcomes are accepted subject to their preserved logs and the previously audited algorithm; no new persistent vote is supplied.

For degree eleven only, the transformation A -> canonical(A²) induces the Frobenius permutation on scalar classes. Its orbit length divides11. The code keeps one representative per orbit, checks that the visited classes equal the entire set As, and weights every tested core by its orbit length. This preserves completeness: apply the same field automorphism to the whole hypothetical U, then rescale the first axis to the selected A representative and the second axis to its canonical B. Because **all341 B classes remain tested**, the transformed B is included. There is no unjustified independent Frobenius normalization of B.

The heap arrays and arithmetic types are safe for n≤11: products and slopes fit uint16_t, with slopes at most2048 and unused sentinel65535; encoded vectors and table indices fit signed int below2^22; the pivot array has2n entries. The exact all-nonzero-inverses check validates the chosen quotient fields.

**Final degree-eleven status: COMPLETE and ACCEPTED.** The preserved log `slope_companion/rank7_f2048_exact.log` was read after completion. It reports24893 scalar A classes,341 scalar B classes,2263 Frobenius representatives,771683 actual cores, and8488513 weighted cores, exactly24893·341. Its complete flag is1, compatible_second=0, third_checks=0, and valid_extensions=0; reported runtime15.8748seconds. Thus the already audited coverage checks complete the exclusion in degree eleven as well. No extra long replay was performed.

The final auxiliary conclusion accepts the completed degree-eight through degree-eleven censuses, with degree nine's F8 class excluded analytically as above. Combined with the separate finite-field descent, a hypothetical remaining41-point configuration must have heavy ratio-field degree at least12. This is still not an all-degree exclusion. The generalized code retains explicit incomplete status and a nonzero timeout return; no partial run was used for this conclusion.
