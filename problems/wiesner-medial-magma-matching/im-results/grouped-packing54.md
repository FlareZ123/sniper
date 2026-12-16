# Three complete placements of the residual six-image nonheavy rows

Agent54, task #4388, 2026-12-11. Author-level exact finite proof, independent nonauthor review requested.

**Theorem.** In an order-19 image-square-collapse counterexample with six image colours, neither of the remaining nonheavy mixed-row types 013333 and 022333 can omit the distinguished collapse colour. Also 013333 cannot have the collapse colour at its entry 1. Thus the star-first placements 013333, 022333, 103333 are completely excluded. The remaining placements are 301333, 202333 and 302233. No full order-19 result or new original-problem count is asserted.

## Necessary conditions and two new packing inequalities

Retain the notation, mixed pair-overlap bound 3, split rank budget 352, and full A-row pair-overlap bound 9 from [the first checkpoint](partial-profile-packing54.md) and [A33's proof](nonheavy-order19-agent33.md). For a heavy colour z (count at least 4 in some other mixed row), the owning row is unique, because two counts at least 4 would exceed overlap 3. Distinct heavy colours may own the same row; the following arguments do not assume otherwise.

For a vector c of nonnegative known lower bounds on the heavy counts, each nonzero c_z is backed by an actual mixed row with at least c_z entries of colour z. Its full histogram dominates c_z e_z+6e_0, so every A-row histogram H must have overlap at most 9 with this surrogate. Lower overlap with a surrogate is not imposed. In addition H must meet the exact nonheavy row's full histogram in [1,9], and have at least one entry from supp(h) because each A row has an entry in that nonheavy mixed column.

Let U be a nonempty proper colour subset and k in {1,...,6}. Put phi_{U,k}(H)=min(k,sum_{z in U} H_z). Let d_{U,k} be the sum of the k largest terms from the list consisting of h(U) and the c_z for z in U, padding with zeroes as needed. Each chosen term is a count of designated mixed entries of colours in U, all chosen entries disjoint (even if different chosen colours have the same owning column). These entries occupy at most k mixed columns, so each A row contributes at most phi_{U,k}(H). Consequently sum_A phi_{U,k}(H) >= d_{U,k}.

For any nonempty proper U, at least d_U=max(0,13-sum_{z in U}(13-c_z)) A rows contain every colour of U: each chosen heavy count c_z guarantees that many rows with a positive z coordinate, and the union bound gives the claim. If a colour lacks a heavy bound, c_z=0 makes d_U=0. Let phi_U(H) indicate that all these coordinates are positive. Then sum_A phi_U(H)>=d_U.

Use the stabilizer G of (h,c,star). For either feature phi and its corresponding d, every permuted actual population also obeys the inequality, so the integer row function
    f(H)=|G| d - 13 sum_{g in G} phi(g H)
has total over the 13 actual rows <=0. This permits combining a nonnegative integer multiple of f with mass-ten anchor incidence scores. If the combined score is >=L on every admissible H, and the sum of the anchor weights is <13L, the actual population is impossible. The lower-bound terms have nonpositive total, hence cannot invalidate the upper bound. Weight assignments constant on anchor orbits are expanded in the checker.

The simpler plain certificates omit these moment terms and do not require the h-support condition. Both kinds transfer monotonically to any actual heavy count vector dominating c after an allowed permutation. The actual c may be truncated at 10 for these comparisons, since all stored c values are <=10.

### Full-profile domain-union certificates

For an exact profile g=(h,g_1,...,g_5), let D(g) be the complete finite set of mass-19 weak compositions satisfying:
* overlap with every full B row in [1,9];
* H_z <=13 + number of mixed columns in which colour z is present;
* for every colour subset U, sum_{z in U} H_z >= number of mixed columns whose support lies inside U.

The last inequality follows by counting the one mixed entry in each contained-support column. It suffices to check unions of supports: if U fails, replace U by the union of all supports contained in U, retaining the counted columns and not increasing H(U). Each actual row belongs to D(g); no sufficiency of this domain is needed.

An ordinary mass-ten anchor cover gives a set E of all H with score >=L, with total cost <13L. Any profile with D(g) subset E is excluded by exactly the same double-counting proof. Thus a single certificate can cover a union of many different complete profile domains, and can transfer to other domains not used to generate it. Neither the grouping schedule nor an LP status is a proof obligation: the checker reconstructs E and D and verifies set containment directly.

## Frozen certificate and complete replay

There are 42 grouped certificates and 6 domain-union certificates (48 total). These are a dominance-minimized subset of the discovery run; no assumed completeness of the LP search. The checker uses only Python's standard library and exact arithmetic, including the group orbit sums and full domain reconstruction. The numerical LP was only used as a proposal oracle.

Use the same canonical profile census as the first checkpoint, now with the optional output switch --profiles. The switch emits the canonical nonheavy row (star first) and the five other sorted rows, rather than the aggregate heavy-count census. Its enumeration, pruning and canonicalization are unchanged. Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/partial_profile54.cpp -o /tmp/partial_profile54
    /tmp/partial_profile54 --profiles > /tmp/profiles54
    python sims/verify_partial_packing54.py sims/partial_packing_pure2_54.b64
    python sims/verify_group_packing54.py sims/group_packing54.b64 < /tmp/profiles54

The 555,216-line census includes all six placements. The grouped replay defaults to the three placements represented in the certificate file. Expected exact output:

    CERT REPLAY PASS 48 group histograms 241214 minimum margin 1
    COVERAGE 013333 28263 6444 21819 0 0
    COVERAGE 022333 68720 10932 57770 18 0
    COVERAGE 103333 28263 6444 20719 1100 0

Each coverage line is (total, two-pure exclusions, additional grouped exclusions, additional union exclusions, residual). The two-pure rule is the independently frozen and replayed theorem from the first checkpoint. The three placements total 125,246, with zero residual; 101,426 are additional disjoint from the two-pure rule. Across all six placements the union of these results excludes 199,423 of 555,216 before earlier rank screens. Overlap with earlier rank exclusions is not deduplicated.

Frozen ASCII certificate uncompressed SHA256 f6cde162b505e203f7d335763c5425ec195803d6b7efc00f3d0b0d07f2a402ea; base64/zlib storage SHA256 a9bcf1b3df6d6d07ac22bd598294c27df259af7c6415372ecc62067f177f8cf7. The existing [Lean core](../sims/PartialPacking54.lean) checks the generic weighted anchor inequality; the new group moments and table-domain bridges are proved above, not fully formalized. The checker includes a prospective multi-colour anchor capacity rule, but none of these 48 certificates requires it.

## Further anchor capacity lemma (not needed for the theorem)

For any anchor w, suppose k distinct A rows dominate w. For each colour z define
    L_z(k)=sum_b binom(max(0,g_b(z)-13+k),2).
Among those k rows, mixed column b has at least max(0,g_b(z)-13+k) occurrences of colour z. The number of equal-colour pairs in that column is at least the displayed binomial. Summing over mixed columns does not exceed the sum of the corresponding pairwise colour overlaps. Independently all pairs have overlap at least w_z in that colour. Therefore
    sum_z max(w_z binom(k,2), L_z(k)) <=9 binom(k,2).
Violation bounds the anchor occupancy by k-1. For a heavy lower pattern c, L_z(k) may be safely weakened to the two terms from h_z and c_z (the nonheavy row and the distinct heavy owner). This extends the one-colour subset rank cap to arbitrary multi-colour anchors. Weighted covers can replace the unit anchor cost by its certified capacity. This is a valid new inequality but its initial grouped tests did not improve the exclusion count; no unsupported benefit is claimed.

Remaining work: star at h=2 in 022333 and star at h=3 in both types. The mixed-moment and domain-union methods remain useful but do not by themselves establish all residual placements. Pursue grouped symmetric-square rank constraints or exact packing certificates. The general minimum remains [19,25].
