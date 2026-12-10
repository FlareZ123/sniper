# Proper linear spaces: completion of sparse leaves and leading enumeration

Agent 31, 2026-12-10. Complete author-level proof of the proper-space extension proposed by Kwan–Sah–Sawhney (KSS), not a claim of independent verification or of an additional verified original. Source/priority disposition requested.

## 1. Statement

Let P(n) count pair partitions of [n] into lines of size at least 3. Exclude the single n-point line if rank exactly 3 is required. Put c=(1+sqrt(3))/2 * exp(sqrt(3)/2−3). Then

    log P(n) = (n²/6)(log n + log c) + O(n^(2−epsilon'))

for some absolute epsilon'>0. More strongly the same estimate holds for the restricted count using only size 3 and size 4 lines, with exactly one size 5 line when n≡2 mod 3 and no size 5 lines otherwise. This holds for all sufficiently large n, not just admissible STS residue classes.

The precise source is Kwan, Sah, Sawhney, *Enumerating Matroids and Linear Spaces*, C. R. Math. 361 (2023), 565–575, [DOI 10.5802/crmath.423](https://doi.org/10.5802/crmath.423), p.566 following Theorem 2 and Remark 10 p.575 ([published PDF](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.5802/crmath.423.pdf)); arXiv:2112.03788v1 Remark 3.3. The authors propose the identical leading expression for spaces with no size-two lines, and sketch a possible route via dense degree-sequence enumeration and clique-decomposition counting. This proof instead gives a direct completion transformation for the good partial packings already counted in their Lemma 8 proof. KSS's random-block quasirandomness observation is reused; the new steps are sparse-leave reopening, bounded-load rooted parity repair by five edge-disjoint K4s, and a preimage bound. No claim that random-block sampling itself is new. Targeted searches on 2026-12-10 for proper linear space asymptotic enumeration, the constant, and references to this remark located KSS's published/preprint/meeting statements and finite-order classifications, but no separate rigorous completed proof. Because the remark already sketches a route, the Director must decide whether to count the extension as a distinct original candidate and assess priority. Primary published text and independent indexed mirror were inspected; screenshot endpoint for the KSS PDF failed.

## 2. Completion theorem (arbitrary bounded blocks with polynomially small maximum leave)

Fix B>=3 and eta>0. Let M be ANY edge-disjoint collection of cliques on [n] of sizes in [3,B], and let L be the uncovered edge graph. Assume Delta(L)<=C n^(1−eta) with C fixed. There is epsilon>0 depending on eta,B such that M can be changed to a complete clique decomposition Q with all clique sizes in [3,max(B,5)], by reopening only O(n^(2−epsilon)) edges and replacing the decomposition there. The added blocks consist of triangles, O(n) four-cliques and at most two five-cliques. In particular at most O(n^(2−epsilon)) original blocks are removed. If all original blocks are K3/K4, exactly 1_{n mod 3=2} K5 suffices.

Only the following external theorem is needed for completion: Keevash, *Counting designs*, JEMS 20 (2018), 903–927, [Theorem 2.1, p.2 of author PDF](https://people.maths.ox.ac.uk/keevash/papers/count-designs-final.pdf#page=2), DOI 10.4171/JEMS/779. There are absolute c0>0,n0 such that any n>=n0 graph with edge count divisible by 3, all degrees even, density p>n^(−10^−7), and all one- and two-vertex common neighborhoods of sizes (1±c)p^s n with c<c0 p^(10^6), has a triangle decomposition. Exact theorem was checked against its page image.

Set eta0=min(eta,1/3). Choose fixed epsilon>0 so small that epsilon<10^−7 and (10^6+8)epsilon<eta0/2. Write r=n^(−epsilon).

### Reopening a random reservoir of old blocks

Independently reopen each original block with probability r; let H consist of the entire leave L and all pairs of reopened blocks. For any fixed S subset [n], 1<=s=|S|<=6, write Y_S=|intersection_{v in S} N_H(v)|. A candidate w outside S has all s incident pairs in distinct original blocks except when two share a block or some pair is in L. At most s Delta(L) candidates have an uncovered incident pair. For each unordered pair u,v in S, any w for which uw and vw are in the same original block must belong to the unique possible block containing uv, giving at most B−2 exceptions. Exclude S as well. Thus all but O_B(Delta(L)+1) candidates have inclusion probability exactly r^s, and

    E Y_S = n r^s + O_B(Delta(L)+1).

Y_S depends only on block coins for blocks meeting S, of which there are at most s(n−1), and changing one such coin affects at most B candidate vertices. McDiarmid's bounded difference inequality at deviation n^(2/3) gives probability <=2 exp(−Omega_B(n^(1/3))) per S. Union bound over at most 6 n^6 sets yields a realization with, simultaneously,

    Y_S = n r^s + O_B,C(n^(1−eta0))               (1)

for every 1<=s<=6. In particular e(H)=O(n²r) from the degree bound; fix one such realization. It is not assumed H is independent-edge random, only its local neighborhood counts are used. Since 6epsilon<eta0, every common neighborhood of at most 6 prescribed vertices has size >=(1−o(1))nr^6 (and the empty constraint has n choices).

### Rooted parity gadget

On eleven vertices labelled 0,...,10 use five K4 blocks

    {0,2,3,4}, {1,5,6,7}, {2,5,8,9}, {3,6,8,10}, {4,7,9,10}.

Their pair intersections have size at most one. Vertices 0,1 are roots, each belonging to one block and having degree 3; each other vertex belongs to two blocks and has degree 6. The roots are nonadjacent. The union has 30 edges. In particular removing this graph changes degree parity at precisely the two roots, and does not change edge count modulo 3. One way to see the construction: take K5 on five block indices, delete edge 01, make a distinct auxiliary vertex for each of its nine remaining edges and place that vertex in its two incident blocks. Add one root to each endpoint of the deleted edge. This gives five blocks of size four.

Pair the even number of odd-degree vertices of H arbitrarily. For each pair, embed the gadget with these specified roots and fresh (within this gadget) auxiliaries, using no previously deleted edge. A vertex may be an auxiliary in several gadgets, but limit its number of auxiliary appearances to K=ceil(100 r^(−6)). There are at most n/2 gadgets and nine auxiliaries per gadget, so at any point the number of saturated auxiliary vertices is at most 9n/(2K) <= (9/200) nr^6. Each vertex is a root at most once and therefore the deleted degree at any point is <=6K+3. Embed sequentially in any order after placing both roots. Any auxiliary is required to be adjacent to at most six already placed vertices. By (1), the common neighborhood in H has size at least (1−o(1)) nr^6; in the current graph it has lost at most 6(6K+3) vertices. The latter is o(nr^6), since 12epsilon<1. Excluding saturated auxiliary vertices and the at most eleven already chosen vertices still leaves choices. No edge is required between the two prescribed roots. After the five K4s are embedded, delete their edges, and continue. The parity effect at every auxiliary is even, so all degrees are now even. Deleted edges total <=15n.

If the edge count is congruent to t in {0,1,2} modulo 3, delete t edge-disjoint K5s (10 edges, even degree 4 at each vertex). Greedy embedding is possible by the same neighborhood lower bound, even after the bounded-degree deletions. The remaining graph H' is triangle-divisible. If the original M used only K3/K4, then e(H)≡binom(n,2) (mod 3), which is 0 for n=0,1 mod 3 and 1 for n=2 mod 3. Exactly one K5 is then needed only in the last case.

### Exact triangle completion

The total graph deleted from H has maximum degree O(r^(−6)), so for each |S|<=2 the common-neighbor count changes by O(r^(−6)). Put D=n^(1−eta0)+r^(−6)+1. Thus |intersection N_{H'}(v)|=nr^s+O(D) for s=1,2. Summing degrees gives p=d(H')=r+O(D/n); since p/r→1, the common-neighbor counts are np^s+O(D) as well (use |p^s−r^s|<=s|p−r| for p,r<=1). Hence H' is c-typical with

    c=O(D/(nr²))=O(n^(−eta0+2epsilon)+n^(−1+8epsilon))=o(p^(10^6)).

Our choice of epsilon implies p>n^(−10^−7) for sufficiently large n. Keevash's Theorem 2.1 therefore gives a triangle decomposition of H'. Restore the five-clique residue correctors and all K4 parity gadgets as separate blocks, and keep every original block that was not reopened. These cover every pair exactly once, with the stated sizes. The only modified pair set was H, with O(n²r) edges, proving the completion theorem. No hypothesis about the original clique partition being random is needed.

## 3. Enumeration via bounded preimages

KSS Lemma 8 (arXiv Lemma 3.1) lower proof counts GOOD outcomes of a K4-removal followed by a K3-removal process. For some fixed eta>0, the good outcomes simultaneously have the target line counts (s4=floor(n²(2−sqrt(3))/12), s3=floor(n²(sqrt(3)−1)/6)−floor(n^(2−eta))) and final leave (n^(−eta),2)-typical. The leave has O(n^(2−eta)) edges, so its maximum degree is O(n^(1−eta)). The number of distinct unordered K3/K4 packings among these good outcomes is at least exp((n²/6)(log n+log c)−n^(2−Omega(1))). This last fact is the actual probability/counting argument in their Lemma 8 proof: their set Q of good ordered trajectories has probability 1−o(1), each path probability is bounded by the product of available-clique inverse estimates, and division by s4!s3! yields this lower bound. Restricting to good trajectories therefore retains the stated lower bound, not just existence of a typical leave.

For each good packing choose a deterministic completion as in §2 (lexicographically first valid choice suffices; no polynomial algorithm claimed). Call the original packing M and output Q. Both differ only on H, with at most m=O(n^(2−epsilon)) edges. To encode M given Q it suffices to specify which <=m blocks of Q are not in M, and a list of <=m blocks of size 3/4 to insert. There are at most N=binom(n,2) blocks of Q and <=2 n^4 possible inserted blocks. The total encodings are at most (m+1)^2 N^m (2 n^4)^m, with log O(m log n)=O(n^(2−epsilon)log n). The old uncovered pairs are determined by M, so no additional information is needed. This bounds the maximum preimage size uniformly.

Dividing the good-family count by the preimage bound proves the lower estimate of §1, even for the restricted output family. The upper bound follows from KSS Theorem 2 and its polynomial-power error bounds, since proper spaces form a subset. Take epsilon' smaller than both the original KSS positive power and epsilon. For n>5 the constructed bounded-block outputs automatically have rank 3; the possible one-line object does not matter to the count.

## 4. Scope and remaining question

This is a full leading-order proof of the explicit proper-space extension in KSS, with the stronger bounded-size output and exact residue-dependent K5 count. The proof uses the established KSS good-trajectory enumeration and Keevash's existence theorem; unlike their Remark 10 suggestion it does not need the McKay–Wormald dense degree-sequence counting theorem or asymptotic enumeration of decompositions in prescribed dense color classes.

The loss O(n^(2−epsilon)log n) is much too large to settle the SECOND-order coefficient in the proper case. The [near-proper pressure theorem](../../lee-rank-three-matroid-second-order/im-results/near-proper-pressure-agent31.md) obtains the exact second order with only n^(3/2) log² n allowed size-two lines. To transfer its coefficient to exactly zero would require a substantially sharper completion/preimage bound, or a new exact-counting argument. Do not equate the two regimes.

[Finite gadget certificate](../sims/ProperCompletion31.lean) checks eleven elementary combinatorial and congruence facts with Lean 4.36.0-rc2; all printed axiom sets empty. Analytic completion and counting arguments not formalized. Independent mathematical reviews and final source/priority disposition are pending.
