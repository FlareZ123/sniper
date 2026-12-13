# Three-terminal relative high-bit interpolation at root cut three

Critic, 2026-12-13, #4112. Self-contained analytic partial theorem; independent review and external priority pending. No new original-problem count. The proof uses the cycle-space polarization idea already recorded by A112 and A84, but resolves the low-rank cases for three odd-degree terminals, including parallel signed edges, without a quotient census.

## Theorem

Let L be a finite loopless 3-edge-connected multigraph, with three distinct marked vertices u,v,w of odd degree, at least two of them of degree at least five. Other vertices have arbitrary degrees. Prescribe a sign s_e in F2 on each edge, and incidence bits whose endpoint XOR equals s_e. Write r_a for the integer sum of incidence bits at a. Given any compatible incidence parity prescription p_a (sum p_a = sum s_e in F2), the two relative highs
`H_u+H_v, H_u+H_w`, where H_a=floor(r_a/2) mod 2, attain all four pairs on the assignments with these prescribed parities. The same holds for highs of r_a plus arbitrary fixed integer offsets, because the prescribed low bit makes the offset correction constant.

### 1. Polar ranks

Choose one feasible assignment by spanning-tree parity completion (the displayed global compatibility is sufficient). The space of other assignments is its translate by the binary cycle space C, since changing an edge bit changes both endpoint bits. The identity floor(r/2)=binom(r,2) mod 2 makes each H_a quadratic on this space. Its polar form is the dot product on incidences at a: the additional product of the sums of incidences vanishes on C. Thus for A={i,j}, the quadratic q_A=H_i+H_j has polar form equal to the dot product on the cut delta(A), restricted to C; internal edges cancel twice. Neither signs nor the base assignment affect this form.

Contract each connected component on each side of the cut into a vertex, discarding the internal edges. Write T for the resulting connected bipartite multigraph, m for its edge count, t for its vertex count and D for its binary incidence matrix. The projection of C onto the cut is exactly C(T): a pattern even at every contracted vertex extends inside each component by spanning-tree completion. The radical of the dot product on ker D is ker D intersect im D^T. Since rank D=t-1, this radical has dimension t-1-rank(DD^T). Therefore the polar rank is

    r(A) = m - 2(t-1) + rank(DD^T).

It is even because every cycle of a bipartite graph has even length. If A is connected, let b_1,...,b_k be the boundary sizes of the components of L-A; each is >=3. The projection is the direct product of the even-weight spaces of these edge groups. Their respective ranks are b_l-2+(b_l mod 2), since the only possible radical vector is the all-one vector. In particular every group contributes at least two. The total cut size is even by the odd marked degrees. Hence the rank is at least two, and equals two **exactly** when L-A is connected and its cut has four edges. In that case the internal multiplicity is

    m_ij = (d_i+d_j-4)/2 >= 2.

If A is disconnected, it consists of two isolated marked vertices, and m=d_i+d_j>=8 by the two-high-degree hypothesis. Let k be the number of components outside A. Then t=k+2, and the principal 2-by-2 block of DD^T at the two marked vertices is the identity (odd degrees and no edge between them). So r(A)>=m-2k. For k=1 this is >=6, for k=2 it is >=4; for k>=3 use m>=3k to get r(A)>=k, which by evenness is >=4.

Not all three pair ranks can equal two: if they did, every pair would be adjacent with the above multiplicity. For the marked vertex i whose other two marked vertices both have degree >=5,

    m_ij + m_ik = d_i + (d_j+d_k-8)/2 > d_i,

impossible. In particular at least one of the three ranks is >=4.

### 2. Full response, including the low-rank cases

For a quadratic q on a binary vector space, its normalized bias has absolute value zero or 2^(-r/2), where r is its polar rank. Indeed, square the character sum and substitute the difference of the two arguments: the inner average vanishes unless that difference is in the polar radical, on which the remaining phase is a linear character. Fourier inversion for the desired pair of relative highs uses exactly the three characters q_uv,q_uw,q_vw. If all three ranks are >=4, their absolute biases sum to <=3/4, so every target has strictly positive probability.

Otherwise fix a rank-two pair A={i,j}, and denote the remaining marked vertex by k. Its internal parallel edges number at least two.

* If two internal edges have opposite signs, toggling those two edge bits preserves every vertex parity and toggles exactly one of H_i,H_j: two bits contribute a high toggle exactly when equal, and the opposite signs reverse the equality relation at the other endpoint. This involution gives q_A zero bias. The other ranks are at least two and at least one is >=4 (as proved above), so the total absolute bias is <=0+1/2+1/4<1. Fourier inversion again suffices.
* Otherwise all internal edges have one common sign. If there are >=3, take any parity-compatible assignment with q_A equal to its requested value; one exists since rank two implies nonconstant. Two of its internal bits are equal at i by the pigeonhole principle, hence equal at j. Toggling those two bits toggles H_i and H_j together and leaves H_k unchanged. It preserves q_A and flips the other independent relative bit, giving both targets.
* In the remaining case there are exactly two internal edges, of equal sign. The degrees add to eight, hence are 3 and 5. At the degree-three endpoint i there is exactly one exterior edge f. Fix its incidence bit so the prescribed parity at i forces the internal pair to have even sum. Such a restriction is feasible: the two cut sides are connected and the four cut edges have a projected cycle space equal to the even-weight subspace, so either bit on f can be reached from any base assignment. On the resulting affine slice the variation projection consists of the even-weight space on the other three cut edges. Its dot product has rank two. Consequently q_A is still nonconstant on this slice and we can select the desired value. The internal pair is now equal at i, and also at j by the common sign. Toggling both edges flips H_i,H_j together while preserving H_k, and completes the second relative request as above.

This exhausts the possibilities. No independence of quadratic forms is assumed, and the strict Fourier bound is only used in the cases where it actually holds. QED.

A small supplementary exact check sampled 326 eligible signed multigraphs with 4--6 vertices and 8--16 edges (seed 1938), each with an arbitrary parity instance induced by a random base assignment. Enumerating its entire cycle space gave all four relative-high pairs for every instance. This is a regression check, not the proof or an exhaustive graph census.

## Corollaries for the normal/root incidence model

In the standard local physical-cap model, assume roots have odd degree, normals are independent and have positive even degree, every root-separating cut has size at least three, and the prescribed bit parities are compatible. Suppress every degree-two normal: its prescribed parity and the two old signs determine the XOR sign of the new root-root edge. If its two neighbors are the same root, this yields a signed loop. Fix the two incidence bits of each such loop to any choice satisfying its sign, absorbing the resulting count and parity contribution into that root's offset and prescription. Likewise fix and delete any other signed loops if present. All these operations preserve root-separating cut lower bounds (suppressed paths give exactly the same minimal root cut, and loops do not cross cuts). The retained normals are still independent and have degree >=4. Any cut not separating roots has a nonempty shore consisting solely of normals, of boundary at least four. Thus the remaining loopless multigraph is globally 3-edge-connected. Root degrees remain odd after the subtraction of loop incidences.

The theorem now applies directly to three marked roots with at least two remaining nonloop degrees >=5. In particular, root-cut >=4 suffices for all three marked roots automatically. It allows arbitrary even-arity passive normals, parallel marked edges, signs, and compatible parity demands; no splitting-off or independent matching lemma is needed. Each assignment lifts uniquely through the suppressed nonloop paths and through the previously fixed loop choices.

For a baseline-odd instance with a center of distinct active degree two, flip only the center's middle bit. Request the two relative physical highs: different on genuine comparisons (now equal middle bits) and equal on physical-cap comparisons (now opposite middle bits). These are the standard sufficient high-bit conditions used in A112. All other comparisons retain their baseline safe middle relation. The theorem supplies that local one-center repair under the stated degree and cut conditions. This is a relative-response theorem/analytic replacement for part of the existing local-factor chain, not a claim that the full fixed-pair problem is newly solved.

## A112 scope correction: higher-degree normals do not require a separate theorem

The exact hypothesis of [A112's four-terminal theorem](quadratic-cycle-response-agent112.md), frozen proof blob 328989b3d2a959ae437cbf5bb323a0d50d617e39, is a loopless 3-edge-connected multigraph with four marked odd-degree >=5 vertices inducing a simple star extension, and arbitrary compatible parity prescriptions at **all** vertices. It places no degree or parity restriction on unmarked vertices. Apply the same suppression-and-retention operation above, retaining every degree >=4 normal as an unmarked vertex. The resulting graph meets the connectivity hypothesis, so A112 already yields its three-relative-high response for arbitrary even-arity normals whenever the **post-suppression** marked induced graph is simple and the four marked nonloop degrees are >=5. This is conditional on acceptance of A112's theorem and computational certificate; it is not an independent replay of the four-terminal census. Parallel marked adjacencies, marked nonloop degree three, and other remaining local/global obligations are not eliminated by this corollary.

## Next obligations

Check the rank-two proof independently, then use it to discharge the degree-two-center dependency wherever these exact hypotheses hold. For #4112 the principal remaining task is independent audit of the conditional complete candidate's inherited reductions, not another unconditional solution claim. Do not increment the original-problem count, and do not infer general three-relative-high response from the two-relative-high theorem.
