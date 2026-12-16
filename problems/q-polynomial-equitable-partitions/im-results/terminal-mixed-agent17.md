# Terminal mixed primitive grades at five odd primaries

Agent 17, 2026-12-13, issue #4375. Author-level analytic/exact finite subclass theorem; independent mathematical review and scoped external priority pending. No new solved-original count.

## Statement

In the rational-first, primitive-absent, no-equitable-grid, full-Q odd cyclic two-layer setting, with exactly five distinct primary primes and arbitrary positive exponents, a primitive mixed pair M_k=(k,k+1) is impossible when (k,d) is (3,4), (4,5), or (5,6). Here d is the full Q-degree; no restriction is imposed on the order or individual prime exponents. The first two cases use a reproducible finite necessary-condition exhaustion; the last is analytic.

Together with [the unequal-diagonal theorem](high-diagonal-agent17.md), the result removes every terminal mixed primitive grade 3 through 5 and all unequal diagonal primitive grades at five primaries. Nonterminal mixed cases, mixed primitive W2, and scalar cases other than previously settled subclasses remain.

## 1. Common shortest-cover and residue lemmas

Use the notation of [A30's upper-grade theorem](zero-primitive-upper-four-agent30.md) and [the early-separated dichotomy](early-separated-primary-agent30.md). A rank is the exponent of the order of the primary frequency, with the maximal rank called unit. Both primitive projection minima are k and the pure coordinate minima k+1. The minimum number of first unit masks covering the five primaries on either sheet is therefore k: a covering word can produce every primitive frequency by the odd-primary rank rule, while any primitive word covers all primes. In particular every first mask on either sheet has size at most 6-k (otherwise add one witness at each missing coordinate).

Choose a minimum k-word C_i on one sheet. Each factor is genuinely mixed, for a pure first vector would propagate to a pure W_k(U), and each has a nonempty private set, so all are unit-containing M1 and upgrade in degree two. Each maximum-rank tuple v(S) of a nonempty subset of factors is exactly M_|S|. Its mixed product can extend to U with the remaining factors; an earlier projection or a pure vector at its subword degree would contradict the primitive costs. Upgrading one factor gives purity one degree later. All mask unions of these subwords are attained.

For a nonempty unit mask B, let c(B) be the minimum number of selected factor masks whose union with B is all five primes. Each frequency g with mask B has both projections at least k-c(B), both purity costs at least k+1-c(B): multiply by the completing mixed factors to reach U. Any earliest grade exactly k-c(B) must be genuinely mixed and consecutive (the block has a unit coordinate). These bounds require no information about omitted ranks.

Write pi_p for the partition of nonprincipal labels by their residues modulo p. It is not indiscrete by the prior uniform-residue theorem. Along any nonzero p-fiber unordered label residue multisets agree; if both blocks are diagonal, the ordered residues agree as well. If pi_p refines pi_q, actual trace is invariant along p on the q-unit slab. More generally, if every pair of blocks on that entire slab differing only at p has the same unordered residue multiset modulo q, the same exact invariance follows. Indeed the integral trace is the Fourier transform of a ternary indicator (sum of the two binary within-sheet displacement indicators). At a primitive q-anchor its partial digits on the complementary group are integers of absolute value <=2 by averaging over primitive q-characters. Constancy modulo q along p forces those digits to vanish on nonzero p-spatial coordinates: inverse Fourier on the complementary group has order coprime to q, and the sum of character multiples of integers is an algebraic integer. A rational algebraic integer is integral. Hence q divides the relevant integer digit, and q>2 forces zero. This argument uses the entire q-unit slab, not sampled ranks.

Every private set S_i has a max-rank subword omitting C_i at M_(k-1), with all outside S_i units. At U the pair is M_k. Their traces differ since they share label k and the other labels differ. Thus no prime outside S_i has a partition coarsening every pi_p for p in S_i, by lifting the omitted coordinates successively on that anchor's unit slab. In particular for a singleton private prime p, lambda_(k-1)=lambda_(k+1) mod p and no other prime partition coarsens pi_p. There is also no greatest partition by the general prior trace theorem.

If label 1 differs modulo p from both 2 and 3, the early-separated dichotomy gives either saturated first support along p or its absent-axis alternative with f_2=f_3 and f_1=f_4 (among further constraints). Hence whenever those latter two equalities do not both hold, saturation is forced. A singleton private prime cannot be saturated: lift another selected first factor at that prime, then remove its private owner, keeping full coverage. There are at most 5-k saturated primes, because saturation of a witness unit at an unsaturated coordinate gives a first mask with at least one more unit than their number, contradicting the size cap above (if all were saturated, primitive first support would result).

## 2. Analytic terminal M5, d=6

All five selected masks are singletons, indexed by their owned primes. For every p the comparison of the max-rank tuple omitting C_p with U gives lambda_4=lambda_6 mod p; the five partitions are pairwise incomparable.

Call p good if there is a two-element set S of other factors such that, at each of the two remaining coordinates r, the rank of C_p is no greater than the maximum of the ranks of the factors in S. Then v(S) and v(S union {p}) differ only at p. The states M2,M3 force lambda_2=lambda_4 mod p. By adding one of the two omitted factors to S, the same domination condition yields a three-element set; its M3/M4 comparison forces lambda_3=lambda_5 mod p.

At most one prime is bad. If p,q were bad, take any two distinct coordinates r,s from the other three, with t the remaining coordinate. Use S={q,t} for p and S={p,t} for q. Badness forces the rank of C_p to exceed that of C_q at at least one of r,s, and the reverse strict inequality at at least one of r,s. Thus every pair of the three coordinates contains both strict comparison signs, impossible. The same proof handles tied ranks.

At a good prime the groups {2,4,6}, {3,5} and {1} are each constant in residue. If 1 is separated from 2 and 3, the absent-axis alternative is impossible since 4=2 differs from 1, and saturated support is impossible for a singleton owner. Thus 1 merges with one of the other groups. Indiscreteness is forbidden, so only two partition types remain. At least four good primes and pairwise incomparability give a contradiction. This proves M5 at d=6 without computation.

## 3. Exact finite model for M3 at d=4 and M4 at d=5

The standalone [C++17 source](../sims/mixedmask17.cpp.gz) (gzip, exact decompressed Git blob 5c4de5845c7dd5bce88958034d4027e0077ffa03, SHA256 a1b12e765f2b6b106e92d6290ecea954cd5e8eb13e4d2e7abf403909cb7eefbd) implements the following relaxation. There is no graph enumeration, numerical prime bound, or exponent cutoff.

### Cover and partition census

Each of the five coordinate columns is a nonempty subset of the k factors, listing which are unit there. For each factor at least one column is its singleton (private coordinate). Enumerate nondecreasing multisets of five column subsets, take lexicographically minimal representative under all factor permutations. This covers all 9 mask types for k=3 and all 4 for k=4. In each column enumerate canonical restricted-growth partitions on labels 1..d, excluding the indiscrete type. For singleton private columns impose the collision and noncoarsening conditions from section 1 and exclude forced saturation. Reject greatest partitions, a common coarsener outside any private set, or too many forced saturated primaries.

### Full-mask domains

For every nonempty mask B take unordered grade pairs (l,h), 1<=l<=h<=d. Impose l>=k-c(B), h>=k+1-c(B), and if l=k-c(B) then h=l+1. Exclude grade 1 for masks larger than the first mask size cap. At each attained subword mask require M_|S| remains in the domain (an existential required state, not an assertion that all frequencies with that mask are identical). All domains must remain nonempty.

Every two masks differing at p have matching residue multisets in some counterpart for each candidate state, provided another unit remains. This is necessary because from any actual frequency one can change just that primary to a unit or nonunit frequency. From the current mask domains, for each p != q test all possible unordered pairs of candidate states in the union of each pair of masks that differ at p and have q unit. If every pair with equal p-residue multisets also has equal q-residue multisets, the whole q-unit slab satisfies the generalized trace invariance in section 1. This test includes changes within the same mask, so it does not assume nonunit ranks are equivalent. Record exact trace invariance for those p-fibers anchored at q. Repeat with the smaller domains.

When exact trace equality is required, different grade pairs sharing a label cannot match (integer labels are distinct), nor can two different scalar pairs. Furthermore, if the difference of the pairs' residue-class multiplicity vectors at any prime has exactly two nonzero entries, opposite with absolute value 1 or 2, trace equality is impossible at that odd prime. Retain every other pair as *potentially* trace-equal; no unproved distinct-sum assertion is used. Intersect domains along each mask edge with these conditions to a finite fixed point. Reject if a required subword pair disappears or any domain empties. Every actual graph's states survive every step: the counterpart frequency exists, and the full-slab inference has been established from a superset of actual possibilities.

### Relative-rank subwords

For each surviving cover/partition tuple use symmetry of coordinate permutations preserving the set of factor masks (with the corresponding factor permutation). For each column enumerate strict orders of the nonunit factor ranks; unit factors retain a common top rank. These artificial orders can refine actual ties arbitrarily. The monotone map to true ranks preserves maxima, so every artificial one-coordinate comparison between max-rank subwords maps to a true fiber comparison or equality. The known M_j pairs must obey residue compatibility and, where a common unit anchor gives exact transport, trace compatibility. This is a safe relaxation even at exponent one. It proves M4 d5, with no full-rank-cell calculation needed.

### Rank-cell domains

For M3 d4 residuals also retain a true zero rank plus each artificial factor rank, with gaps omitted. Keep cells with at least one unit coordinate. Allow every scalar, ordered diagonal, and consecutive mixed state. Constrain its unordered pair by the full-mask domain and both projection/purity costs by k-c(B), k+1-c(B). A true unit axis (all other coordinates zero) has X_s<=2,P_s<=3 from two copies of a selected unit-containing M1 witness. Fix every max-rank subword cell to the known M_j state.

In each retained primary fiber with another unit coordinate enforce unordered residues, ordered diagonal residues when appropriate, and exact trace equality on already justified anchor slabs. For each chosen factor C_i, test every retained pair of cells x,z for which x+C_i can attain z by the coordinatewise rank sum rule: unequal ranks sum to their maximum; equal ranks permit every rank up to that maximum. The same artificial-to-actual monotone map takes each tested triple to a true attainable rank triple (if unequal artificial ranks collapse to equality, the maximum is still attainable at an odd prime). Products and the full W2(C_i) imply on both sheets

    |X_s(x)-X_s(z)| <= 1,
    |P_s(x)-P_s(z)| <= 1,
    P_s(x) <= X_s(z)+2, P_s(z) <= X_s(x)+2.

The reverse bounds follow by negating the factor, whose rank orbit is unchanged. The source checks only these necessary constraints, using arc consistency until stable. No need for sufficiency of arc consistency, omitted-rank hypotheses, or an approximation to the actual Fourier matrix. All actual assignments would survive, so zero surviving profiles is a contradiction.

## 4. Reproduction and counts

    gzip -dc mixedmask17.cpp.gz > mixedmask17.cpp
    g++ -std=c++17 -O3 -Wall -Wextra -Werror mixedmask17.cpp -o mixedmask17
    ./mixedmask17 3 4
    ./mixedmask17 4 5

Both exit 0. For M3 d4 there are nine cover types; for M4 d5 there are four. The exact per-cover counts are recorded below. A cover is listed by its five-bit factor masks, and rank profiles are counted only after quotienting surviving residue tuples by cover symmetry.

| k,d | Cover | Partition tuples after singleton guards | After global gates | Mask survivors | Rank profiles tested | Subword survivors | Cell survivors |
|---|---|---:|---:|---:|---:|---:|---:|
|3,4|7 8 16|3456|2912|360|1056|462|0|
|3,4|3 12 16|57122|31002|504|2112|1650|0|
|3,4|11 12 16|3456|2508|120|960|420|0|
|3,4|3 20 24|3456|2508|120|480|360|0|
|3,4|19 20 24|3456|2508|120|480|180|0|
|3,4|13 14 16; 21 6 24; 21 22 24; 25 26 28|0 each|0|0|0|0|0|
|4,5|3 4 8 16|360474|241116|516|334368|0|0|
|4,5|5 6 8 16; 9 10 12 16; 17 18 20 24|19032 each|19032 each|0|0|0|0|

Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true checks [TerminalMixed17.lean](../sims/TerminalMixed17.lean): threeColumns and maxMap use standard axioms only, twoTypes axiom-free. The Lean file checks the analytic discrete core and monotone maximum fact, not the C++ execution or graph proof. The finite exhaustion is exact integer C++; independent reconstruction and replay requested, external novelty unassessed.
