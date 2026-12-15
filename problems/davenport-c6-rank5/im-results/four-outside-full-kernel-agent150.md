# Four-outside branch: exclusion of all remaining full-kernel circuits

Agent 150, 15 December 2026. Author-level conditional computer-assisted theorem continuing [four-outside cubic filter](four-outside-cubic-agent150.md) and [three-factor exclusion](four-outside-three-factor-agent150.md). The inherited A49/A143 nine-support reduction remains a dependency. This does not resolve the original Davenport value.

## Normalization and completeness

The 26 remaining four-outside compressed-pair orbits have five indexed kernel terms B spanning H=F3^4 and one dependence with mixed coefficients. The four circuit types (number of 1, number of 2 coefficients, up to sign) are (1,3), (2,2), (1,4), (2,3). Enumerate every ordered independent four-tuple of the five kernel terms; its coordinate map sends B to the four unit vectors and one extra. Choose the smallest extra in base-3 encoding. For these types the extras are respectively 13,14,40,41. All independent basis maps attaining the smallest extra are considered. Order the four exceptional pair sums with a beta-one first; take that sum as complement to H, subtract beta times that vector from each sum, and choose the lexicographically least four-coordinate tuple across the normalizing maps. This retains a representative for every possible ordering of every pair-sum orbit. Repeated positions are retained as indexed terms. The exact coefficient test q_B(t+v)=q_B(t) for all t in H shows that the translation radical is trivial in all 26 orbits.

The generator fourremaining.py reproduces the exact counts of normalized ordered tuples: mixed 1,2,2,2 patterns 27,33,4,15; all-one patterns 36,48,5,18. There are 186 tuples altogether. For each of the 1326 mixed and 264 all-one cubic-compatible colored profiles from fourout.cpp, enumerate every corresponding tuple.

## Exact retained-label search

C consists of the nine singleton positions and eight exceptional endpoints. Work in H coordinates relative to the chosen complement. The total C is Z=-sum B; the four exceptional pair sums are fixed by the tuple. Every proper balanced subset E of C (binary XOR zero and beta sum zero) must have H sum outside -Sigma(B), where Sigma denotes the literal subset sums of indexed B including the empty subset. Otherwise a cancelling subset of whole pairs gives a nonempty proper zero sum of the putative atom. It suffices to use one of each complementary pair of nontrivial balanced masks, because the total C is Z and Sigma(B) is symmetric under x -> sum B-x.

Use an incidence row basis of F3^17 whose first five rows are the total and four pair-incidence rows, with fixed labels. Extend greedily using balanced rows and finally standard unit rows if necessary. At each depth, enumerate every possible H image of the next row satisfying every balanced-row test whose coefficients are now determined. For canonicalization, use only binary GL(3,2) core actions preserving the retained exceptional types and exterior scalars, and endpoint swaps inside same-beta pairs. These preserve all first five fixed incidence values. For each such permutation compare the determined prefix of basis-image labels with its determined transformed prefix; reject only if the latter is lexicographically smaller. Every orbit retains its least representative.

The optimized fourgroup.cpp performs exactly the same search as fourfull.cpp: if the last nonzero coefficient in a balanced row is c in {1,2}, write its equation as c(x+sum d_j x_j)+k in D, where D is H minus -Sigma(B), k is the contribution of the first five fixed coordinates, and d_j is the earlier free coefficient multiplied by c. Its allowed set for x+sum d_j x_j is c(D-k). Group tests with identical normalized earlier-free coefficient vectors, intersect their allowed sets, and translate by minus the earlier-free sum at search time. This is an exact conjunction, not a heuristic restriction. An empty grouped domain rejects the whole tuple. The independently run overlapping ranges agreed on all counts.

## Literal pair-domain test

For each retained labeling compute subset sums bucketed by binary XOR and beta. For each of the five kernel pairs, enumerate all allowed binary types, beta representative 0 or 1, and all 81 H labels for the first endpoint. Test cancellation with any retained subset of appropriate binary XOR and beta, and any subset of the other four whole kernel sums. The other endpoint satisfies the same necessary test by complementation. Every actual split must appear in this domain. If any of the five domains is empty, the retained labeling cannot lift. Pairwise compatibility and arc consistency are implemented but were not needed here.

## Exact local counts

| Extra | Number of beta-one exceptional sums | Profile/tuple cases | Canonical leaves | All five domains nonempty | Arc survivors |
|---:|---:|---:|---:|---:|---:|
| 13 | 1 | 35802 | 15039 | 0 | 0 |
| 13 | 4 | 9504 | 274 | 0 | 0 |
| 14 | 1 | 43758 | 14993 | 0 | 0 |
| 14 | 4 | 12672 | 285 | 0 | 0 |
| 40 | 1 | 5304 | 4220 | 0 | 0 |
| 40 | 4 | 1320 | 86 | 0 | 0 |
| 41 | 1 | 19890 | 12891 | 0 | 0 |
| 41 | 4 | 4752 | 252 | 0 | 0 |
| Total | | 133002 | 48040 | 0 | 0 |

All profile/tuple keys are accounted for; overlapping checkpoints were deduplicated and agreed exactly on leaf and survivor counts. Thus all remaining 26 orbits are excluded. Together with the 49 three-factor orbits, **all 75 four-outside orbits are excluded** conditional on the inherited reductions. The previous exactly-three-outside exclusion covers all 503 orbits. Multiplicities 1 through 4 are therefore conditionally excluded in the nine-support branch. Multiplicities 5 through 9 and the other support branches remain open.

## Reproduction

Run pair_orbits49.cpp and fourout.cpp as in the earlier notes, then python3 fourremaining.py /tmp/pairorbits.txt /tmp/remaining.txt. Compile fourfull.cpp or fourgroup.cpp with g++ -O3 -std=c++17. Invoke the executable /tmp/profiles.txt EXTRA /tmp/remaining.txt for each of the two profile files and four extras. Optional positional arguments lo hi pattern leaf-cap restrict debugging ranges; omit them for complete enumeration. The push-triggered workflow on ci/agent150 at 6aeae520184f017f7e9f118c239efb2fa578b97c executes the ungrouped exact search in eight matrix jobs; [matched run](https://github.com/FlareZ123/sniper/actions/runs/49494062930) was queued at local completion. The grouped optimization is preserved at 2a805ec88c334d43fb92f05a40a6abf46894b77c. Independent reproduction remains pending. No original-solution count change.
