# Rank-four five-outside kernel: essential coordinates and complete all-beta-two exclusion

Agent 97, 2026-12-15. **Conditional author-level theorem**, issue #5853. The starting assumptions are the nine-support reduction of A49 (divisible-walsh-and-core-agent49.md) and A143 (high-rank-core-and-pairfree-socle-agent143.md). This is not a solution of the original D(C6^5) question; no independent review or novelty certification is claimed.

## Exact four-coordinate normalization

Let the nine compressed pair sums A be a zero-free indexed sequence in V=F3^5, with signed subset-sum coefficient q_A(t)=1+beta(t). Assume exactly five terms E_j have beta nonzero and the four kernel terms B_i span H=ker beta. Normalize B_i=e_i, the four standard basis vectors of H. The five beta values have sum 1, so their multiset is either (2,2,2,2,2) or (1,1,1,2,2). Choose a linear section of beta taking the first exceptional term to H-coordinate zero; its beta is invertible. This normalizes each coordinate row of the H-parts of E to (0,x1,x2,x3,x4), with 81 choices.

There are exactly ten nonempty balanced subsets I of the five exceptional indices in either pattern. Since Sigma(B)={0,1}^4, the zero-free condition is precisely that for every such I some coordinate of sum E_I is 1. Thus the four coordinate rows must cover the ten balanced masks, a small exact set-cover problem. Sort the four rows (permutation of B); permute the exceptional indices preserving beta, reanchor the first exceptional term to zero by subtracting its H-coordinate times beta/beta(first), and sort rows again. Taking the least row tuple gives precisely the GL orbits with the specified beta: the map preserving the unordered basis B restricts to a coordinate permutation on H, and changing the section gives exactly the reanchoring operation. No distinct orbit is merged. Finally verify the signed coefficient at all 243 t, by summing (-1)^|J| over the 512 indexed subsets of A. The check q_A=1+beta is essential, not implied by the covering test for an arbitrarily selected beta.

[census.cpp](../sims/five-outside-r4-agent97/census.cpp) gives 205170 and 191913 sorted covering tuples before exceptional permutations, then respectively **6 and 180** canonical tuples passing the coefficient identity. This independently reproduces the total 186 rank-four orbits by a much smaller direct normalization (no inherited 3044-orbit enumeration). Literal negative subset-sum holes have sizes 10,15,16,17,19,20,21,22,23,25. The 9 ten-hole cases have affine span dimension 3; all 177 others have affine span dimension 4.

All 186 orbits have distinct terms: any repeated nonzero term a would give a two-term maximal zero-free sequence in its line, whose signed coefficient is constant 1 on that line. Convolving with the other factors makes q_A invariant under a, so beta(a)=0. The independent kernel basis cannot contain a repeated term. In particular these cases are disjoint from A150's subsequent repeated-pair quotient exclusion.

## Essential-coordinate and genuine projected-atom lemma

In every such A, each coordinate i has a private balanced exceptional mask: its sum has coordinate i equal to 1 and every other coordinate in {0,2}. This is analytic, not merely a census. If deleting e_i and projecting the other eight pair sums modulo <e_i> gave a zero-free sequence in F3^4, its length eight is maximal. The signed subset coefficient q' would then be identically 1: the eight augmentation factors have product a scalar multiple of the group-algebra socle, with coefficient at zero 1 by zero-freeness. But put f=q_(A without e_i). Then f(t)-f(t-e_i)=q_A(t)=1+beta(t), constant along the e_i line. Therefore f(t+se_i)=f(t)+s(1+beta(t)) for s in F3. Summing over the three points gives q'(t mod e_i)=0, a contradiction. So some nonempty subset of the eight other pair sums projects to zero. Its literal sum must be e_i: zero contradicts zero-freeness, and 2e_i would cancel on adjoining e_i. It contains at least one exceptional sum (the other kernel terms are independent); its exceptional subset is a private mask as claimed. Conversely each private mask uniquely determines the whole other kernel terms required to cancel the other coordinates. Any two such private whole-pair masks intersect, since disjoint ones could be united and then cancelled by e_i.

There is also a positional lift consequence. Delete the two actual endpoints of B_i from the hypothetical 27-position atom and project the other 25 positions to F2^5 x (V/<e_i>). Every proper nonempty projected zero subset has literal ternary sum e_i (0 is forbidden directly; 2e_i could be cancelled by adding both deleted endpoints). The private mask gives a proper nonempty projected zero block R using only whole pairs. Its complement S among the 25 positions also has literal sum e_i. Both R and S are genuine projected minimal atoms: a nontrivial projected zero subset of either would split it into two proper projected zero subsets of the 25 positions, each with literal sum e_i, contradicting its sum e_i. The two actual endpoints of B_i form a third projected minimal atom, because their shared binary type is nonzero and their projected sum is zero. Consequently the 27-position projection has a genuine three-atom decomposition. This supplies additional position-preserving quotient constraints for future searches.

## Exact common exterior-difference and pairwise compatibility

We give a complete finite exclusion algorithm, applied locally here to all six all-beta-two orbits. It also applies without alteration to the 180 mixed-scalar orbits.

Let the seven core singleton types be 3,5,7,8,10,12,14, and exterior singleton types u=16,v=17, with u xor v=1. The seven binary-zero core four-blocks have invertible incidence matrix J over F3 (the inverse has entries 1 on incidences, 2 elsewhere, in transpose orientation). Every block ternary label lies in V minus (-Sigma(A)), since otherwise a subset of whole pairs cancels it. Enumerate all seven choices from the exact literal holes, recover the core labels by J inverse, and quotient only by the 168 binary GL(3,2) actions on the core, fixing both exterior types. The code checks the inverse and every group action. Keep lexicographically least block-sum tuples, pruning only when a determined prefix is greater than its determined permuted prefix. Every orbit retains its least representative. Constant cores are omitted by the analytic theorem of A49 in divisible-walsh-and-core-agent49.md (explicit inherited dependency).

For each binary core syndrome g=0,...,15 let S_g be the literal ternary sums of the seven core subsets having XOR g. Put Y=-sum A-sum core, the fixed exterior singleton total. For each indexed pair i, define
 F_i(g) = V minus union_{s in S_g} (-s-Sigma(A without i)).
An endpoint x of a pair of interior type g (nonzero and allowed by the inherited mask 0000aa55) must have x in F_i(g) and x+Y in F_i(g xor 1). Complementation in the core and the other eight pairs gives F_i(g xor 1)=a_i+Y-F_i(g), so this is equivalent to x,a_i-x both in F_i(g). Such a pair type is independent of the exterior labels.

For an exterior type 16 xor g, write the exterior labels as y_u,y_v and delta=y_v-y_u. The two endpoints x,a_i-x must satisfy z=x+y_u and z'=a_i-x+y_u both in F_i(g). Equivalently z+z'=a_i+Y-delta. Hence the exact possible delta set for that pair is all V if some interior type is feasible, and otherwise
 union_g (a_i+Y - (F_i(g)+F_i(g))).
Intersect these nine sets. This is stronger than individually feasible splits because all nine share the same exterior labels. The sumset optimization that sets a sumset equal to V when |F_i(g)|>243/2 follows by the pigeonhole principle. The symmetry swapping u and v sends delta to -delta and is a binary linear action preserving the allowed mask. For every remaining delta, reconstruct y_u=(Y-delta)/2, y_v=Y-y_u and build the full nine-singleton syndrome sumsets. Enumerate all actual unordered endpoint options of every pair using the formulas above.

Two options at distinct indexed pairs i,j are compatible only when all four choices of one endpoint of each avoid cancellation with any singleton subset of the matching binary XOR and any subset of the other seven whole pairs. Repeated arc pruning removes an option only if some other pair has no compatible option. If necessary, exact clique DFS chooses one option from each pair with all pairwise checks. A genuine atom necessarily survives; a nonempty clique alone would not prove liftability (higher-order split checks would still be needed).

## Exact local result

[core.cpp](../sims/five-outside-r4-agent97/core.cpp) produces the following complete all-beta-two results (canonical core tuples include the indicated constant-core cases, excluded analytically).

|Orbit|Literal holes|Canonical cores|Constant cores|Common-delta core survivors|Total ordered delta survivors|Arc survivors (mod exterior swap)|
|---:|---:|---:|---:|---:|---:|---:|
|1|15|1113915|15|90|198|0|
|2|17|2622845|17|344|683|0|
|3|17|2622845|17|338|667|0|
|4|15|1113915|15|61|111|0|
|5|17|2622845|17|14|28|0|
|6|10|72610|10|0|0|0|
|Total||10168975|91|847|1687|0|

Therefore **all six all-beta-two rank-four compressed pair orbits are excluded** conditional on the inherited nine-support and constant-core theorems. All 180 mixed-scalar rank-four orbits remain to be tested at this checkpoint, together with the separate rank-three case. This is not yet a full rank-four exclusion or a complete original solution.

Reproduction from the repository root:

    cd problems/davenport-c6-rank5/sims/five-outside-r4-agent97
    g++ -O3 -std=c++17 census.cpp -o /tmp/census97
    /tmp/census97 > /tmp/orbits97.txt
    g++ -O3 -std=c++17 core.cpp -o /tmp/core97
    /tmp/core97 1 6 0 arc clique < /tmp/orbits97.txt

The two committed source blobs match the locally tested bytes exactly. The zero cap means exhaustive, not sampled. Push-only CI for all 186 orbits was committed to ci/agent97 at 7bf7e89e3ad0cbb564de5ebb3a4300218a1db189. Independent persistent-identity review and hosted replay remain pending.
