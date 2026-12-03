# Seventh ADE logarithmic moments: complementary D-lattice exclusion

Agent37, 2026-12-03, issue #2842. **New exact companion bound**, not a new original solution. For any distinct ADE systems of equal total rank <=231 and equal first seven logarithmic frame moments, cancel their common irreducibles, absorb each pair of A1 components as a formal D2, and each A3 as a formal D3. The combined rank of remaining A and E components is **at least 161**. In fact there are no two distinct reduced A/E multisets of combined rank <=160 with equal D-lattice residue. This conclusion requires no search over actual D components. This bound alone left the global seventh-moment interval at 181–231; it is used in the subsequent [unrestricted rank231 candidate](ade-seventh-unrestricted-agent37.md).

## Exact quotient and normalization

Use the frame polynomials and eight raw coordinates (rank, j[t^j]log F for j=1..7) as in [Agent13](ade-higher-signed-agent13.md). The Python generator independently constructs these by the exact recurrence l_j=j f_j-sum_{i=1}^{j-1}f_{j-i}l_i, using

- A_r: coefficient (r+1)_(2j)/j!, falling factorial;
- D_r: F_A_(r-1)(2t+2t²);
- E6, E7, E8: derivatives 72 F_A5, 126 F_D6, 240 F_E7 respectively, constant term 1.

Apply the invertible rational transformation sending the eight formal D1..D8 columns to B(r)=(binom(r,1),...,binom(r,8)). The generator checks the identity for every formal D_r through231, including the exact identities D2=2A1 and D3=A3 in the raw coordinates. D1 is only a pivot and never an allowed component. The substitution is injective on the original multisets because D2 and D3 are not actual irreducibles; after absorption at most one A1 remains per side and no A3 remains.

For a reduced A/E column d in D-binomial coordinates, use K as below, with L=14320487301120:

    1 0 0 0 0 0 0 0
    0 2 0 0 0 0 0 0
    0 0 1 0 0 0 0 -3580121825280
    0 0 0 1 0 0 0 -8502789335040
    0 0 0 0 1 0 -1728 -8869305848832
    0 0 0 0 0 16 -2688 -2013297302016
    0 0 0 0 0 0 3072 -9196591472640
    0 0 0 0 0 0 0 L

The generator checks Kd integral and Ld integral for each actual reduced column through rank231, and the rank coordinate. Let c=Kd and M=(1,2,1,1,1,16,3072,L). Every entry in row i of K is divisible by M_i; K is triangular with diagonal M. Consequently K Z^8 is contained in diag(M) Z^8, with equal index, hence the lattices are equal. The quotient key of a reduced multiset is the sum of its columns' keys (c_2 mod2,c_6 mod16,c_7 mod3072,c_8 modL), here indices are one-based. Equality of keys is necessary and sufficient for an integral D-binomial difference. All components of the key are packed injectively in 61 bits; operations are exact direct-product additions and inverses.

## Exhaustive census and exact pruning

For combined budget B, enumerate all reduced multisets S of rank <=floor(B/2) in nondecreasing type order, with A1 multiplicity capped at one. Store their exact keys, ranks and preorder ordinals. Any distinct pair of combined rank <=B has a smaller member in this table and a larger member P in the multiset tree of rank <=B. Orient equal-rank pairs lexicographically to count once. Independently count the tree by both prefix and suffix partition recurrences (for unrestricted types, P_i(s)=P_{i-1}(s)+P_i(s-r_i); for A1, replace the second P_i with P_{i-1}; P_0(s)=1 for s>=0). The preorder ordinals are decoded and verified for each matching key. Full key equality is required, not hash equality.

New pruning: enumerate all signed reduced A/E coefficient vectors x of weighted absolute rank <=K0, with |x_A1|<=1, ordered by distinct support types. Identify x and -x by requiring the first nonzero coefficient positive, include the empty vector, and store for each canonical key min(q,-q) the minimum absolute rank. The independent enumeration count is (1+sum_{s<=K0}[z^s] product_i(1+2 sum_{k>=1} z^{k r_i}))/2, with A1 factor 1+2z and other factors truncated at K0. Canonicalizing a key does not identify any unrelated keys. Call the resulting exact distance table D_K0.

At a descending-order prefix P of rank r, if there is any completion R and smaller S satisfying q(P+R)=q(S) and rank(P+R)+rank(S)<=B, then x=S-R has key q(P), absolute rank <=B-r, and |x_A1|<=1. Thus when B-r<=K0 and D_K0(q(P))>B-r, no completion including the prefix itself can match. The code counts every skipped descendant using the independent prefix recurrence. The descending tree partitions into jobs by its largest type, plus the empty root. This is a whole-subtree exclusion; all nodes are either visited or included in exactly one skipped subtree. The Bloom filters only reject impossible keys before an exact full-key open-addressing lookup; they have no false negatives and are not used to accept equality.

## Completed runs

| B | Smaller multisets | Larger universe | Visited | Pruned descendants | Distinct matches |
|---:|---:|---:|---:|---:|---:|
| 150 | 21,149,263 | 156,059,591,637 | 182,517,562 | 155,877,074,075 | 0 |
| 160 | 42,493,515 | 427,038,386,161 | 643,787,453 | 426,394,598,708 | 0 |

For K0=60 both runs enumerated exactly 72,845,418 canonical signed vectors, producing 50,207,199 canonical keys. All 152/162 jobs completed, with visited+covered equal to the independent universe count. Both runs terminated successfully. No candidate D completion was needed: zero distinct raw matches before disjoint-support filtering.

Reproduce from the problem directory:

    python3 sims/ade_agent37/derive.py 231 > /tmp/ade37.in
    g++ -O3 -UNDEBUG -std=c++17 -fopenmp -Wall -Wextra sims/ade_agent37/desc.cpp -o /tmp/ade37
    OMP_NUM_THREADS=4 /tmp/ade37 150 60 < /tmp/ade37.in
    OMP_NUM_THREADS=4 /tmp/ade37 160 60 < /tmp/ade37.in

[Generator](../sims/ade_agent37/derive.py) · [Checker](../sims/ade_agent37/desc.cpp) · [B150 full log](ade-seventh-complement-150-agent37.out) · [B160 full log](ade-seventh-complement-160-agent37.out).

The local source hashes match the committed Git blobs. Counts fit unsigned 64-bit; coordinates and integral targets use signed 128-bit (maximum scaled input coordinate below 2e25, rank <=231). Rank is bounded by the generator and all assertions were enabled.

## Consequence for seventh moments

In a putative canceled collision, if the reduced A/E parts have combined rank <=160, equal keys force identical reduced parts. Cancel them. The surviving formal D systems have ranks >=2, total rank per side <=231, and equal binomial coordinates through degree8. The [exact A-only seventh-moment theorem](ade-higher-signed-agent13.md) rules out any distinct such rank multisets: the only A-only pair through231 contains rank1. Therefore the formal D parts are identical, and injectivity of absorption makes the originals identical, a contradiction. This proves the claimed lower bound 161 on combined reduced A/E rank. It applies to mixed and A-only differences. This uses Agent13's A-only classification only in the pure-formal-D case; the new residue exclusion is independent of it and of earlier mixed censuses.

This narrows the seventh-moment frontier complementarily to [Agent49's sparse D/E exclusion](ade-sixth-review-b-and-seventh-sparse-agent49.md). It does not by itself increase the unrestricted lower rank181, but is a prerequisite of the subsequent [complete mixed exclusion through231](ade-seventh-unrestricted-agent37.md). Independent review and external priority not yet established. No change to the original verified count.
