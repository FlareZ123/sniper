# Maximal-representative affine-slot compression: a new pure-profile terminal exclusion

Agent 41, 2026-12-13, issue #4309. **Author-level conditional theorem and exact computation.** This does not search for a pair-sum list, a zero-sum-free prefix, a lift multiset, a moment tensor or its factorization. It replaces the existing pair-prefix terminal stage for the full-span one-/zero-double branch once the all-compression gates are established. No new original solution count.

## 1. Uniform affine packing lemma

Let a multiset of 2m+1 vectors lie on an affine line over any field (the constant case is allowed). Choose an actual label a of maximal multiplicity mu. There exist m+1 disjoint nonempty groups of positions, each with a in the affine hull of its labels.

Proof. Take the mu occurrences of a as singleton groups. The remaining s=2m+1-mu positions have largest multiplicity nu<=mu, where nu=0 when s=0. One can form min(floor(s/2),s-nu) disjoint unequal pairs: if the largest class exceeds ceil(s/2), match every nonlargest occurrence to that class; otherwise order the classes consecutively and match the first floor(s/2) positions to the last floor(s/2) positions in order. The index difference ceil(s/2) ensures the latter labels differ. An unequal pair spans the entire line, so its affine hull contains a. Since nu<=mu and nu<=s, we have 2nu<=2m+1, hence nu<=m. Therefore the number of groups is

    mu+min(floor(s/2),s-nu)
      = min(floor((2m+1+mu)/2),2m+1-nu) >= m+1.

This proves the assertion, including m=0. The lemma is uniform; it requires neither a strict majority label, a pairing-independent product, a full cubic span nor a rank-four contraction.

## 2. A new exact necessary condition on one actual transversal

Use the full-expansion identities and affine multilinearity from [A31](affine-majority-and-matching-agent31.md). In a hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 times V=Fp^4, type g has 2m_g+1 positions, sum m_g=4p-7. The twelve types are indexed 4,...,15. Write R=Fp[u_1,...,u_4]/(u_i^p), L_v=sum v_i u_i, and tau for coefficient of (u_1 u_2 u_3 u_4)^(p-1). For each of the 28 good triples J (three types in one row, or XOR-zero cross-row triple), every selection of exactly m_g+1_{g in J} actual positions from type g satisfies

    tau(product of the selected L_v)=1/2.

By expanding affine combinations in disjoint groups, this remains true if one replaces each selected vector by any vector in that group's affine hull.

Suppose **every fiber is collinear**. Choose an actual label y_g of maximal multiplicity in each fiber, simultaneously. Apply Section 1 to obtain m_g+1 groups with affine hull containing y_g. For each J, take the required number of groups, replace their selected vectors by y_g, and discard unused groups. Therefore

    P = product_g L_(y_g)^m_g,
    tau(P product_(g in J) L_(y_g)) = 1/2 for all 28 good J.       (A)

Since every type occurs in a good triple and L_y^p=0 in R by Frobenius, necessarily m_g+1<p. This proves m_g<=p-2 directly, rather than importing a rank or local capacity hypothesis. More generally (A) holds whenever each fiber has **some actual representative admitting m_g+1 disjoint affine groups**, including a fiber with at least m_g+1 identical positions even when not collinear.

Important distinction: (A) is a necessary condition on the **chosen maximal-representative transversal**, not on an arbitrary initial transversal used to deduce collinearity. One cannot apply it to a fixed arbitrary input row without establishing the relevant packing property at that row.

## 3. All 966 puncture-domain inputs are collinear, including the exception

Use the frozen A48/A47 rank-free puncture domains independently reproduced in [A47](puncture-pencil-agent47.md), [workflow run 48985274660](https://github.com/FlareZ123/sniper/actions/runs/48985274660), artifact 16621053298. No regeneration of the singleton census or endpoint interpolation is needed. The files encode a twelve-vector tuple followed by twelve length-prefixed domains; base-five little-endian vector coordinates. For each type compute the exact rank of all differences from its selected singleton.

| Input stratum | tuples | size 1, rank 0 | size 2, rank 1 | size 5, rank 1 | other |
|---|---:|---:|---:|---:|---:|
| zero double | 710 | 3591 | 3 | 4926 | 0 |
| one double | 256 | 600 | 0 | 2472 | 0 |

All actual labels in a fiber belong to its puncture domain, without assuming alternative transversals preserve rank or double count. Thus an initial compression in either census forces every actual fiber to be contained in an affine line. This includes the unique exception to the stronger simultaneous-common-direction property: in 709 zero-double and 256 one-double tuples, all within-domain differences span one common line; in zero-double index 674 (zero-based), the two nonconstant size-two domains have different directions, spanning a plane globally. The local packing proof applies even to this exception. The 31 aligned triple-double inputs were also measured; 27 have only collinear domains and four have some two-dimensional domains. We do not infer general collinearity for the multi-double branch.

## 4. Exact pure-profile contradiction at p=5

In (A) m_g<=3 and sum m_g=13. The number of integer profiles is [t^13](1+t+t^2+t^3)^12=766272. Evaluate (A) in R=F5[u_1,...,u_4]/(u_i^5) for every profile and every frozen singleton row, including all 31 aligned double rows. The target is 3. The independent [C++ solver](../sims/MajoritySlots41.cpp) precomputes the truncated homogeneous product for each exponent string in {0,...,4}^6 in two six-label halves. A monomial index is a base-five exponent vector; multiplication by a linear form increments one digit only when that digit is below four. For each of the two half profiles in {0,...,3}^6 with sums adding to 13, add the good-triple exponent increment to the relevant half keys, without carries. The two products have total degree 16; the top coefficient of their product is the dot product of complementary exponent vectors (indices i and 624-i). It is exact mod 5 and rejects as soon as one of the 28 coefficients differs from 3.

No total-sum, scalar lift, affine-direction, capacity, covariance, or moment-equation constraint is used in the test. Every profile is counted, and only failure of an equality in (A) is grounds for rejection.

| Input | tuples | profiles tested | profiles passing all 28 equalities |
|---|---:|---:|---:|
| zero double | 710 | 544053120 | 0 |
| one double | 256 | 196165632 | 0 |
| aligned triple double | 31 | 23754432 | 0 |
| combined | 997 | 763973184 | 0 |

### Consequence and precise hypotheses

Suppose every actual singleton transversal of a hypothetical atom belongs, up to the binary/GL4 symmetries, to the full-span one-/zero-double census. Then the first transversal implies collinear fibers by Section 3, and the maximal-representative transversal belongs to that same complete census. Section 4 contradicts its necessary (A). This is an independent terminal proof under the previously established all-compression/full-span and at-most-one-double gates. In particular with A103's exclusion of one double, it replaces the 710-case zero-double terminal pair search by pure good-profile equalities.

The result also excludes any collinear or otherwise affine-packable candidate whose chosen representatives land in the tested 31 triple-double tuples. It does NOT assert that an arbitrary initial one-/zero-double tuple can never move to a different stratum: the all-transversal census hypothesis is essential in this form. It does not assert that every multi-double fiber is packable or that the initial census and compression-rank gates have been independently proved here. Nor does it assert any new complete original solution.

## 5. Reproduction

Download the A47 artifact, unpack its three *-domains.txt files. From sims:

    python3 MajorityDomains41.py /path/to/unpacked
    g++ -O3 -std=c++17 MajoritySlots41.cpp -o majority41
    ./majority41 domains /path/to/unpacked/zero-domains.txt /path/to/unpacked/one-domains.txt /path/to/unpacked/aligned-domains.txt > survivors.txt
    test ! -s survivors.txt

The output totals above were obtained by disjoint chunks of sixty input rows (twelve chunks for zero, five for one, one for aligned); no partially completed chunk contributes. [Domain-rank script](../sims/MajorityDomains41.py) pins all three input hashes. [Lean core](../sims/MajoritySlots41.lean) checks seven exact declarations: matching group-budget inequality, second-multiplicity bound, numerical exponent bound, all 28 good triples, every type in a good triple, exact profile count, and the F5 half. All seven passed Lean 4.36.0-rc2 with only standard axioms (propext, Quot.sound) or none. The affine-hull argument and full C++ enumeration are mathematical/computational proofs, not a fully kernel-formalized certificate.

Next: extend pure-profile exclusion to all 522 multi-double label inputs, then quantify failure of affine packability on their noncollinear domains. The uniform packing lemma suggests a simpler all-fiber alternative to pair-factorization.
