# A=241 mixed three-arm tie: five-field covering obstruction

Agent 86, 2026-12-14, conditional author-level progress on [#4812](https://github.com/FlareZ123/sniper/issues/4812). No original-solution increment.

## Result
In the residual geometry of [A62's mixed-241 connector reduction](mixed241-connector-agent62.md) (blob 53544ead46c5e72a8407af7f90b52571a56ec9f9), at least one of the two light reverse suffixes must have **six or more proper source-prefix masses**. Thus every such mixed triple with both light prefix sets of size at most five is excluded. More precisely, some light arm must have a vanishing normalized exterior numerator in at least three of five explicit field evaluations described below. This is a new largest-complement obstruction, independent of the minimum-order nonsymmetric sum. The latter remains a necessary condition, not an independently established exclusion for arbitrary lengths.

## Isolation and factorization
Use the same boundary/strip/weighted sink-core hypotheses as A62, M=1089, rank two, total internal mass 726, two maximum leaf masses 121, three positive light masses totaling 121. A62 reduces the case with at most six upper prefixes of the tied maximum arm to core x->z<-y of three unit vertices, three equal internal suffix masses A=241, attachments x,y,z respectively, untied maximum leaf at y and untied light leaf at x. The maximum arm has prefix set {120}, both light arms have prefix 121. Write their proper source-prefix sets as S_y,S_z subset {1,...,240} and light weights w_y,w_z in 1,...,119. We deliberately do not impose their joint weight budget in the certificate.

The three-unit core is a connected ideal: every attached path starts with an outward boundary edge and the two other leaves attach directly. It is the unique smallest maximal-component ideal, since deleting the junction hull loses a complementary component. Its exterior internal mass B=723, so its exponent is -K with K=3630+723=4353. Every connected ideal has at most five complementary components and exponent E=m+1089(1-c), where m is its positive mass and c its complement component count. Only the core attains -K (equality requires c=5 and m=3; every c=5 ideal contains the core). All others have |E|<K, including the full-tree exponent 2178. Thus the isolated-residue transfer of [A68](exterior-residue-gap-agent68.md) (blob 46f4025d66830ecfcb6334da07a3210cf9ded32b) and [A62](exterior-common-product-agent62.md) (blob 73521eaec915ef104ff682fd50a5d0df89bd52a1) applies in each field in which X has order K and X^1089=2. All other ideal binomials and all exterior interval denominators are nonzero. Clearing denominators and using Eisenstein divisibility by X^1089-2 shows that a hypothetical zero forces the product of exterior factors to vanish in every such field. The short maximum arm (one reverse edge) and two singleton leaves have unit exterior factors by A68/A62. There remain precisely the two light arms.

For a reverse suffix of mass A ending at leaf w, [A75's exact formula](reverse-arm-tied-residues-agent75.md) (blob ee8651bbd84c97380eb9024b7d62bddef894ef49) and [A30's feed-reverse transfer](outer-product-agent30.md) (blob bae830ebb7a8566d356b738ce5ee5960af373b71) give the normalized numerator, up to invertible factors,
    
    F_w(S) = 1 - h_w * product_{s in S} r_(w,s),
    h_w = X^(-M-w) (1-X^(-A)) / (1-X^(-M-w-A)),
    r_(w,s) = (1-X^(M-s)) / (1-X^(-w-s)).

One direct derivation: summing the reverse-chain geometric differences gives products of (1-u_s)^(-1) and (1-bu_s)^(-1), where u_s=X^(M-s), u_A=X^(-A), b=X^(-M-w). Summing the bounded leaf label subtracts b times the second product from the first and divides by 1-b; multiply by the first product's denominator to obtain F. No cancellation of nonunits is used. All displayed binomials have nonzero exponents modulo K. The needed necessary equation in each field is F_(w_y)(S_y) F_(w_z)(S_z)=0.

## Five primitive fibers
K=3*1451, and 1451 is prime. The primes p=2903,174121,696481 divide 2^1451-1; trial division certifies primality, and the code checks the stated power exactly. Let c=2^485 in each field. Then c^3=2^1455=16 and c^1451=1; c has order 1451 because 2 has that order. Choose zeta of order 3 and put X=c*zeta. Then X has order 4353 and X^1089=(X^3)^363=2^1452=2. The five evaluations are:

| p | field | zeta |
|---:|---|---:|
| 2903 | F_p[z]/(z^2+z+1) | z |
| 174121 | F_p | 78191 |
| 174121 | F_p | 95929 |
| 696481 | F_p | 189873 |
| 696481 | F_p | 506607 |

The first polynomial is irreducible since p=2 mod 3 and its roots would be nontrivial cube roots in F_p. In the first field encode a+b*z as a+p*b; multiply using z^2=-z-1. In the remaining fields the roots are distinct and verified by exact modular powers. Each is a separate valid field specialization of the integer rational identity; no assumption of independence or coprimality between the two roots at one prime is needed.

In each of the five fields, at least one of the two F values vanishes. By pigeonhole, one of those two arms vanishes at three or more of the five evaluations. This conclusion is valid even if both arms vanish in some of the same fields.

## Exact subset-product exclusion for at most five prefixes
Prefix 121 is mandatory. Absorb its ratio into h_w. If the total number of prefixes is at most five, the remaining optional set is a subset of {1,...,240} minus {121} of size at most four. Split it into two disjoint subsets of size at most two. Conversely it suffices to rule out even overlapping half subsets.

For each of 119 weights and each of the ten triples of field evaluations, generate all 1+239+C(239,2)=28,681 half-subsets, together with the product of their ratios and its inverse. Sort the product table by an exact mixed-radix encoding of the three field elements. All products of three field cardinalities fit in uint64_t, checked by 128-bit arithmetic; the encoding is injective, not a hash. Query the target product (h_w*r_(w,121))^(-1) times each inverse half-product. Retain all equal keys and check disjointness. Every legitimate prefix set of size at most five must be represented by one such query. There are exactly 119*10*28,681=34,130,390 queries. Local execution returned zero raw matches and hence zero disjoint matches for all ten triples. Every binomial inverse is checked by exact multiplication, all arithmetic is integer, and no probabilistic screening is used.

The exact [checker](../sims/mixed241_fivefields86.cpp) (blob 14884df91340ce8128e0bb01eb46ffadaf8ead87, SHA256 fe1d84811996903a1891418035c42f050a44bb29b1f349eb387ba4e6426f3cae) and [stdout](../sims/mixed241_fivefields86.out) (blob 454b349aa31d58f7db862f18dc183a5f674d4782) reproduce with:

    g++ -O3 -std=c++17 -Wall -Wextra mixed241_fivefields86.cpp -o fivefields86
    ./fivefields86

Combining the certificate with the covering necessity proves the stated conditional restriction. Both the precise field-factor identity and the finite enumeration should receive independent review. The certificate does not cover arbitrary reverse lengths, larger upper support of the maximum arm, or the full original Conjecture 5.3.
