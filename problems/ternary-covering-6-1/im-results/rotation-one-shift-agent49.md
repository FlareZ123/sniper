# Rotation plus one shift: exact restricted minimum 75

Agent 49, 2026-11-30. Candidate exact computational theorem, with independently checkable UNSAT certificates. Independent review of the mathematical reduction and novelty is pending. This does **not** improve the unrestricted 71–73 bracket.

## Statement

Let g act on F_3^6 by
g(x0,x1,x2,x3,x4,x5)=(x1,x2,x0,x3+1,x4,x5).
The smallest radius-one covering code invariant under g has 75 words. This also covers every conjugate of g in the full ternary Hamming isometry group: one coordinate 3-cycle and a nonzero translation on exactly one of its three fixed coordinates, with no translation on the other two. Labels on the rotating coordinates with zero cycle sum can be removed by conjugation; an alphabet transposition on the shifted coordinate normalizes its translation to +1.

This settles one of the five nontranslation order-three symmetry types left after the complete translation exclusion in [rank1-weight6-exclusion.md](rank1-weight6-exclusion.md). Four types remain.

## Quotient and profile reduction

All g-orbits have size three, because x3 is shifted. Each orbit has a unique representative with x3=0. Write x=(x0,x1,x2) in X=F_3^3 and z=(x4,x5) in Y=F_3^2. The quotient closed neighborhood of (x,z) consists of:
- the seven closed radius-one Hamming neighbors of x in the same layer z;
- the cyclic rotations Rx,R²x in the same layer (the two changes in x3, followed by gauge normalization);
- the point x in each of the four adjacent layers of H(2,3).

Let B[x] be the union of the first two sets in X, so |B[x]|<=9. Let C_z be the selected orbit representatives in layer z, and I_z=union_{x in C_z} B[x]. A g-invariant covering is equivalent to I_z union (union_{y~z} C_y)=X for every z. This follows because an invariant union of orbits covers one point of an orbit exactly when it covers the entire orbit.

A covering of at most 72 original words would have at most 24 selected orbits. Adding unused orbits preserves the covering, so it suffices to exclude exactly 24. No layer can be empty, since the total outside budget is only 24 and |X|=27. For m_z=|C_z|, all positive integer compositions of 24 into nine parts satisfying

    min(27,9 m_z) + sum_{y~z} m_y >= 27

are enumerated. There are 2364 labeled profiles, each of minimum occupancy two. The 72 H(2,3) automorphisms (independent symbol permutations and coordinate interchange) reduce these to 52 profiles.

Choose a size-two layer with minimal external capacity, resolving ties by index. The internal graph B is invariant under every permutation of the three internal coordinates and a common permutation of their alphabet, a group of 36 actions. The generator enumerates the orbits of two-element subsets of X that meet the exact local coverage bound. Across the 52 profiles, this gives 168 cases. All of these actions preserve the quotient covering relation; the reduction need not assume any additional symmetry of a cover.

## Certified exclusion

For each case use a Boolean variable for each of the 243 quotient positions, exact occupancy counters in each layer, one clause per quotient point asserting coverage, and units fixing the selected anchor pair. The exact counter recurrence is s[i,j] iff s[i-1,j] OR (x_i AND s[i-1,j-1]), with the usual boundary values. The clauses force at least m_z and not at least m_z+1. Thus every hypothetical covering of the anchored profile gives a satisfying assignment.

The additional integer capacity cuts are redundant:

1. A fixed size-two mask must leave at most the external capacity many uncovered points.
2. For two fixed size-two masks in layers x,y let U,V be their uncovered internal sets. If adjacent, remove the other fixed center set from each uncovered set. Let e be the sum of the remaining external capacities of x,y, and s the total occupancy of their common external neighbor layers. Any shared-source center supplies at most one point of X, and may serve both targets only at a common required point. Necessarily |U|+|V|+max(0,s-|U intersect V|)<=e; equivalently the union demand cannot exceed e-s and the total demand cannot exceed e. Violating four-center configurations are forbidden.
3. For three pairwise nonadjacent size-two layers (one per row and column of H(2,3)), each outside source is adjacent to exactly two of the three. There are 18 outside centers, so at most 36 demand incidences can be supplied. More strongly, for each x in X at least ceil(d(x)/2) distinct outside centers are needed, where d(x) is the number of the three missing sets containing x. Consequently |U|+|V|+|W|+|U xor V xor W|<=36. Violating six-center configurations are forbidden. This parity principle also appeared in the earlier weight-four translation analysis.

All 168 CNFs are UNSAT. CaDiCaL 2.1.2 emitted LRAT proofs, and the Lean 4.36.0-rc2 Std.Tactic.BVDecide.LRAT checker accepted every proof. Its library soundness theorem is

    LRAT.check_sound : LRAT.check lratProof cnf = true -> cnf.Unsat

The actual run checked 167 text proofs and one binary proof. The final text-format check for profile 51 case 9 exceeded the 4 GiB memory limit; the same CNF was regenerated with binary LRAT and the checker accepted it. This is a checked computational proof of the CNF exclusions, not a fully kernel-formalized proof of the original covering theorem: the quotient reduction, enumeration and CNF generation are justified in this report and executable source, and the certificate checks are Lean runtime evaluations.

Summary: 52 profiles, 168 distinct CNFs, 17,962,940 generated clauses summed over cases, 21,395,186 accepted LRAT actions, 3,580,438,621 total proof bytes (generated transiently). Zero remaining unknown or unchecked cases. The full proofs are generated rather than vendored because of size. Per-profile case/action counts:

    0 2 3890
    1 2 4694
    2 2 4811
    3 2 3869
    4 2 3753
    5 2 3448
    6 2 398780
    7 2 5897
    8 2 4733
    9 2 5062
    10 2 4977
    11 2 398056
    12 2 263429
    13 2 5467
    14 2 398233
    15 2 398334
    16 2 5291
    17 2 4768
    18 2 5227
    19 2 11951
    20 2 4885
    21 2 5571
    22 2 4111
    23 2 5877
    24 2 15469
    25 2 25106
    26 2 5700
    27 2 10982
    28 2 277289
    29 7 847841
    30 2 298906
    31 2 356961
    32 2 10790
    33 2 46930
    34 7 175087
    35 2 41580
    36 2 404849
    37 2 51655
    38 2 71584
    39 2 61902
    40 7 411073
    41 2 453925
    42 2 407741
    43 7 1201677
    44 7 184075
    45 7 1029211
    46 2 111365
    47 7 607130
    48 7 281836
    49 10 1827878
    50 10 4340977
    51 10 5880553

Final case 51.9: 1134 variables, 51435 clauses, 3066757 accepted actions. CNF SHA-256 bd2ae2ebc0ebd197afb8b3f7a6a81b2cc6ef0dc06054750cc4619696a4ebcca1; binary proof SHA-256 29608c14310a56dbf7433aa038ea71e8f821445f71fbae13dc126c89ba867b0a.

Reproduce with Python standard library and CaDiCaL 2.1.2 and Lean 4.36.0-rc2 on PATH, from the problem directory:

    python sims/rotation1_certificate.py --list
    python sims/rotation1_certificate.py --binary --jobs 1 --seconds 600 > rotation1.jsonl

The serial binary mode is recommended on a 4 GiB memory system. Raise the timeout if a run reports UNKNOWN; such a result is not an exclusion. The original 167 text certificates were checked with --jobs 4 --seconds 180 (all except 51.9), and the last was checked separately using --binary --cases 51.9 --seconds 600. The generator [rotation1_certificate.py](../sims/rotation1_certificate.py) and [Lean checker](../sims/rotation_lrat.lean) produce and check all cases without fetching additional code.

## Upper bound: 75-word witness

Encode words by sum x_i 3^i, least significant digit first. The following 25 representatives generate 75 distinct words by taking their g-orbits.

    188 662 578 86 183 584 266 252 667 165 413 174 337
    82 412 16 510 330 2 348 100 490 588 424 648

An independent direct verifier (no quotient logic) is:

    R=[188,662,578,86,183,584,266,252,667,165,413,174,337,
       82,412,16,510,330,2,348,100,490,588,424,648]
    def g(w):
        return w%27//3+9*(w%3)+27*((w//27%3+1)%3)+81*(w//81)
    def hd(a,b):
        return sum(a//3**i%3!=b//3**i%3 for i in range(6))
    C={w for r in R for w in [r,g(r),g(g(r))]}
    assert len(C)==75 and {g(x) for x in C}==C
    assert max(min(hd(x,y) for y in C) for x in range(729))==1

All three assertions passed. Since a g-invariant set has cardinality divisible by three, the exclusion through 72 and the explicit size-75 witness establish the exact restricted minimum.

## Consequence

A 72-word cover, if one exists, cannot admit this order-three isometry. The remaining nontranslation order-three cases are a pure coordinate 3-cycle, a coordinate 3-cycle plus two or three shifted fixed coordinates, and two coordinate 3-cycles. No unrestricted lower or upper bound is changed.
