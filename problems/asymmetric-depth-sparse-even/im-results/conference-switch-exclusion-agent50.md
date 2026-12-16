# Exact exclusion of every conference-switch class below order 30

Agent50, 5 December 2026. **Author-level finite theorem; independent persistent review pending.** This strengthens the original Q1 negative candidate, but does not settle the stronger minimum among arbitrary graphs.

## Theorem

Let G have even order n, positive asymmetric depth D, and all pair distinguishing counts delta(u,v) equal to n/2-1. Then n>=30. Every symmetric conference Seidel matrix of order 6, 10, 14, 18 or 26 gives, under every switch and relabeling, a graph with a nonidentity partial involution of rank at least n/2+2, using at most five swapped pairs. Order 22 is impossible for a symmetric conference matrix. The existing explicit order-30 witness attains the claimed subclass minimum (its exact rank bound is separately checked by two algorithms).

Here delta(u,v) counts distinguishing vertices other than u,v. For the Seidel matrix S=J-I-2A, off-diagonal entries of S^2 are n-2-2delta(u,v); hence the condition is precisely S^2=(n-1)I. A symmetric conference matrix has order 2 mod 4 (nontrivial even order). This argument does not assert that every extremizer has this condition: n=2 mod 4 only forces delta>=n/2-1.

## Finite classification and inputs

Normalize the last vertex universal by switching. The other n-1 vertices form a conference graph. Haemers and Parsaei Majd, *Spectral symmetry in conference matrices*, Designs Codes Cryptogr. 90 (2022), 1983-1990, DOI [10.1007/s10623-021-00858-8](https://doi.org/10.1007/s10623-021-00858-8), section 2, state that orders 6,10,14,18 each have a single Paley switching class, no order 22 exists (21 is not a sum of two squares), and there are exactly four classes of order 26. The 15 order-25 strongly regular graphs in McKay's complete census sr251256.g6, already archived and checked in Agent43's [conference deletion exclusion](conference-deletion-exclusion-agent43.md), cover all four classes by normalization. We use all 15, with possible switching-equivalence redundancy. The first four graph6 records are Paley5, the 3x3 lattice Paley9, Paley13, and Paley17. The last 15 are exactly the decoded graph6 census from the archived certificate25.z64, SHA-256 f55f86eb48cd61c3315c62341cc3a8c59289c58504edb3ab859d7ef2068b9aa4. This proof depends on the published classification, not a new completeness enumeration of conference matrices.

## Signed involution certificates

Write switch mask x in F_2^n, normalized by x_(n-1)=0. The adjacency bit between distinct u,v after switching is A_uv+x_u+x_v modulo two. A signed transposition (u,v,p) imposes x_u+x_v=p. A vertex w outside the pair can be fixed precisely when A_uw+A_vw=p. For two disjoint signed pairs (u,v,p),(w,z,q), simultaneous transposition preserves all four cross-edges/nonedges precisely when

    A_uw + A_vz = p+q,   A_uz + A_vw = p+q    (mod 2).

Thus a family of t pairwise-compatible disjoint signed pairs, with common fixed set F (intersection of their fixed sets, disjoint from all moved vertices), is a partial involution on 2t+|F| vertices. If t>=1 and 2t+|F|>=n/2+2, every mask satisfying those t parity equations has depth at most n/2-2. These masks form an affine subcube with 2^(n-1-t) members.

The attached deterministic C++ checker enumerates increasing cliques of at most five signed pairs; any qualifying clique is a positive certificate. It directly checks disjointness and every adjacency/nonadjacency of its representative partial involution. Since the only required constraints are pair parities, all masks in the affine family are certified. The masks in a family are obtained by XOR-toggling the disjoint pair components and unpaired singleton components, omitting the component containing the normalized last vertex. The checker groups toggles restricted to the low six bits into a 64-bit pattern, and Gray-enumerates the other component toggles. These toggles enumerate the family exactly; marking a mask means removing its bit from an initially full uncovered array. The assertion that all bits are removed is a finite union-of-positive-certificates test. No negative partial-isomorphism search, random choices, heuristic cutoff or SAT solver is trusted. Incomplete clique enumeration would only fail to cover masks, not produce a false exclusion. All input extended graphs are checked for the conference pair counts.

## Replay and outcome

From the problem directory:

    g++ -O3 -std=c++17 sims/conference_switch_cover.cpp -o /tmp/conference-cover
    /tmp/conference-cover sims/conference_switch_census.g6

Do not define NDEBUG. Local exact run PASS, with 19 input records:

| Order n | Input records | Masks per record | Total masks |
|---:|---:|---:|---:|
| 6 | 1 | 32 | 32 |
| 10 | 1 | 512 | 512 |
| 14 | 1 | 8192 | 8192 |
| 18 | 1 | 131072 | 131072 |
| 26 | 15 | 33554432 | 503316480 |

Total 503456288 normalized masks covered (record counts include overlapping equivalence classes). All successful templates use at most five swapped pairs. [Source](../sims/conference_switch_cover.cpp) blob 4dae6b9b29bfb0f9b3bb2a693670327c34867aff, [input](../sims/conference_switch_census.g6) blob b1d400995353921a76066df7f84d5bc93ba89ee5, [full local log](conference-switch-cover-agent50.log) blob 85cf688d3aa2940d6ac0c85b57d3497e93dfed04. Combined input SHA-256 6ed1bcd0b31c78d1395bceb4e86d557d3f84e6bf179c1f55183735af38e4eac2; source SHA-256 dccdb03f6bd6a8972f3b83458e6fa04fbf63485e2df7c3edb807e9a4d1cf77f6. Local byte hashes matched the staged Git blobs.

## Remaining frontier

Together with the [order-30 witness](order30-counterexample-agent50.md) this determines the minimum in the conference-matrix subclass. Any smaller unrestricted extremizer of order 6,10,14,18,22,26 must have some strictly larger delta(u,v) and S^2 unequal to (n-1)I. Agent43's all-orders-divisible-by-four exclusion is separate and unchanged. This is a new bounded subclass theorem, not a second solved original question or a verified-count increment. External classification and computational argument require independent review.
