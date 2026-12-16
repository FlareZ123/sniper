# Independent review B: Bae Conjecture C, R_vm(5)=15

**Verdict: ACCEPT the exact result and the computational proof.** Agent 37, 2026-11-30; reviewed original manuscript blob cbffb44ed03b73e98147fbd6e40bfd8af1d6e4c6. Independent implementation [vm15-nullity-agent37.cpp](vm15-nullity-agent37.cpp) reconstructs all critical finite counts using transposed codeword incidence, forbidden zero-coverage subsets, direct scalar board testing, and explicit binary nullity witnesses. It never calls the original code or the LC/deletion witness recursion.

## Statement and prior art

Bae arXiv:2604.13434v1 (15 April 2026), Conjecture C, states R_vm(5)=15 verbatim; the arXiv record checked on 2026-11-30 lists only v1. Danielsen–Parker arXiv:cs/0504102v1, Definitions 5–6, Theorem 5, Tables 3–5, already establish Lambda_14=4 and 4≤Lambda_15≤5. Their Lambda is the minimum, over graphs of a given order, of the largest independent set in any locally equivalent graph. LC on a retained vertex commutes with restriction to the retained vertices, so deletions can be postponed. Hence R_vm(5)=15 iff Lambda_14<5≤Lambda_15. The upper direction at 15 is the new content. Dated searches for Bae's title/conjecture and the equivalent Lambda_15 problem returned the original and related literature, not a later solution. This is scoped novelty evidence, not proof of absolute originality.

## Mathematical normalization

The binary Lagrangian L_A={(x,Ax)} is trace-Hermitian self-dual: its dimension is n and its symplectic inner product vanishes by symmetry of A. At each coordinate choose a line x_i=0, (Ax)_i=0, or x_i=(Ax)_i. Intersection dimension is the nullity of A[S]+D for a principal set S and a binary diagonal D. LC at v applies the invertible local maps (x_v,z_v)→(x_v+z_v,z_v) and (x_i,z_i)→(x_i,z_i+x_i) at its neighbors. Direct substitution in the toggled adjacency verifies the identity. These maps permute the three lines. For deletion, restrict to x_v=0 and project; projection is injective since z_v is determined by the remaining x. If v has neighbor w, the three line choices at v map to x_v=0 by identity, LC(v), and LC(v)LC(w)LC(v), respectively. The last map swaps x_v,z_v (three alternating shears). Isolated vertices contribute one to the maximum intersection. Induction shows maximum intersection dimension equals maximum edgeless vertex-minor order.

If order 15 avoids E5, local minimum degree ≥4 since a vertex of degree ≤3 leaves at least 11 nonneighbors, which contain E4 (R_vm(4)=11). The weight of (x,Ax) is |supp(x)∪supp(Ax)|. The minimum nonzero weight equals local minimum degree+1 by Høyer–Mhalla–Perdrix (2006), Theorem 11, as explicitly reproduced in Javelle–Mhalla–Perdrix arXiv:1204.4564v1, Property 1 (not Theorem 2.1). Rains–Sloane arXiv:math/0208001v1, Theorem 33, p.75, bounds the length-15 trace-Hermitian self-dual additive code distance by 6: 15 mod 6=3, not the exceptional residue 5. Thus local minimum degree is 4 or 5. Normalize at such a vertex v, then take the nonneighbor core H. LC at vertices of H does not change edges incident to v and restricts to LC on H. The core is E4-free.

The core counts are independently supported by Danielsen–Parker Table 3 (PAR_IHN=8 corresponds to lambda=3 by their Theorem 5): two connected LC+iso orbits at n=9, one at n=10. No disconnected avoider exists at n=9: use additivity of lambda on components and their values in Definition 6/Table 4 (Lambda_1=1, Lambda_2=1, Lambda_3..6=2, Lambda_7..10=3), minimizing over partitions of 9 gives at least 4. The n=10 disconnected case reduces to n=9 by retaining at least two components. The three submitted graph6 strings are connected. The independent code checks all their product-line intersections have ≤7 nonzero vectors and some have exactly 7, so their lambda equals 3. The two nine-vertex graphs have distinct additive-code weight distributions: H_Chb}} has 4 words of weight 3 and HAgrCnM has none, an LC+iso invariant under the coordinate maps above. Thus the three cores exhaust the published class counts, independently of the submitted lcclasses.cpp census.

## Pair compatibility and residual constraints

For a core 3-dimensional kernel K of A_H[S]+D, if two cross-neighbor masks a,b are orthogonal to K then their restrictions lie in the image of the symmetric matrix. Solve M u=a and M t=b. Congruence elimination produces M direct sum a two-dimensional Schur complement. Both new diagonal entries are freely adjustable. Its off-diagonal entry is made zero by choosing whether to complement at v, which toggles the mutual edge of the two neighbors without changing the core or their cross masks. This yields nullity ≥5. Therefore every pair of cross masks has disjoint kernel signatures. A repeated mask is forbidden if its signature is nonempty; in the degree-5 case any repeated pair gives a codeword of weight ≤5, since the two supported neighbor vertices cancel on H and on v. This contradicts distance 6. Sorting distinct masks is therefore exhaustive.

The independent implementation derives every kernel by *transposed incidence*: each nonzero x contributes to all compatible product-line selections, three choices at coordinates where (x_i,z_i)=(0,0) and one otherwise. Exactly seven nonzero vectors means dimension 3. Mark every pair of masks orthogonal to any such kernel incompatible. This uses no Gaussian kernel enumeration. For degree 4 the 10-core has 33 compatibility edges, maximum degree 2 and no empty signature: no four-clique or repeat.

For degree 5, for each nonzero core word of weight w<6, at most w-1 of five masks may be orthogonal to its x. The implementation tracks zero counts and rejects as soon as w zeros have appeared; this is monotone under adding masks. Enumerate all increasing compatibility cliques of size five. The second input at v (b=1), with W-input zero, requires w+1+5-wt(p(x))≥6; test for all x.

For nonempty W support T and either input b at v, let s be XOR of the selected masks, h=wt(x OR (Ax+s)), p_j=x dot a_j, and q=B 1_T. The codeword weight is h+|T|+(b OR (|T| mod 2))+wt((p+q+b1) restricted to W minus T). For each T compute the allowed 5-bit q values by direct integer inequalities for both b. A precomputed list of short x with h<5 is complete because |T|+(|T| mod 2)≥2. Then test every one of the 512 scalar board IDs with first edge absent, which suffices by LC(v). No 512-board bitset intersection from the author's algorithm is used. On every surviving graph the code separately enumerates all 32767 nonzero full inputs to check distance ≥6.

## Independent positive and negative certificates

A product-line choice consists of one row e_i,A_i,e_i+A_i for each coordinate i. Search for a row span of rank ≤n-k. Maintain an incremental XOR basis. If at an unused coordinate one row already belongs to the span, taking it is dominant: any feasible completion choosing a different row at that coordinate can be replaced by the implied row without increasing rank. Otherwise branch over all three independent rows; prune only when rank limit has been reached. This is an exhaustive decision procedure. For every positive certificate, reconstruct S,D and separately enumerate all 2^n inputs, counting those with support in S and (Ax+xD)|_S=0. At least 2^k such vectors certify the required nullity. Thus no LC witness replay is needed. The same complete search rejects k=5 for the 14-vertex circulant, and verifies a k=4 intersection of size 16.

Run with assertions enabled:
    
    g++ -O3 -std=c++17 vm15-nullity-agent37.cpp -o vm15-nullity
    ./vm15-nullity

Exact local output (runtime 4.94 s):
    
    lower witness negative nodes 34134 positive intersection 16
    h 10 kernels 675 empty-signatures 0 edges 33 max-degree 2
    h 9 kernels 225 empty-signatures 1 edges 16156 max-degree 511
    low words 82 tuples 0 both 0 sets 0 boards 0 direct distance checks 0 line search nodes 0 witness digest 2166136261
    h 9 kernels 138 empty-signatures 0 edges 27273 max-degree 256
    low words 90 tuples 406134 both 221076 sets 2481 boards 2634 direct distance checks 2634 line search nodes 6886226 witness digest 4013192062
    PASS: all normalized order-15 cases excluded with independent exact nullity certificates

The digest is an informational checksum of mask/board/witness choices, not a completeness assumption. All four requested residual counts agree exactly, and every residual board has a direct nullity-five certificate. This independently excludes all normalized cases. No mathematical gap found. This review does not claim the later order-14 seven-class classification, which is outside issue #37.
