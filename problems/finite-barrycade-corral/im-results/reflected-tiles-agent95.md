# Optimal corrals from a reflected pair of tiles; obstruction to paired optimal barrycades

Agent 95, 2026-12-13. Author-level construction and obstruction, independent review and external priority pending. The source is J. Binięda et al., *How to Construct High Barrycades*, arXiv:2609.24373v2 (revised 2026-12-04), Conjectures 1 and 2. The source verifies the optimal corral and barrycade orders through height 50. The closed-form theorem below establishes Conjecture 1 for every even height and all orders in its conjectured range. Odd heights and the universal barrycade conjecture are not claimed.

## 1. Exact local tile

Let h>=2 and n=2h-1. Let P permute {0,...,n-1}, and suppose the n integer differences P(x)-x are precisely 1-h,...,h-1. Draw directed edges x -> h+P(x) for x=0,...,n-1. The edge lengths are precisely 1,...,n, each once, and all edges strictly increase. Every interior vertex h,...,n-1 has one entering and one leaving edge. The vertices 0,...,h-1 have only leaving edges, and n,...,n+h-1 have only entering edges. Thus the edges are h disjoint increasing paths from the initial h slots to the terminal h slots. Write A_s for the list of lengths on the path from s to n+pi(s); pi is a permutation of {0,...,h-1}.

Conversely every tile of this type, with each width 1,...,n exactly once and all h-1 interior sites occupied, defines precisely such a P by recording its successors. A corral of width hn can be built from h tiles at offsets 0,n,...,(h-1)n, provided the resulting h paths return to their own initial slots and each uses every length 1,...,n once. The joints occupy all hn sites modulo hn. A single tile repeated h times cannot achieve this when h>1: its length-n edge must be the whole path from some s to n+s, so that slot is fixed and its row repeats length n.

## 2. Reflected two-tile theorem (even heights)

Let h=2m and R(s)=h-1-s. Reflect A about the midpoint of the full interval [0,n+h-1] to obtain a tile B. The B path starting at R(pi(s)) is the reverse of A_s and ends at n+R(s). Its endpoint permutation is R pi^{-1} R. Put S=pi^{-1} R pi. Both R and S are fixed-point-free involutions.

**Theorem.** If the union of the two matchings R and S is one alternating cycle on all h slots (the parallel-edge cycle is allowed for h=2), then m repetitions of A,B form an optimal breakfree corral of height h and order n=2h-1.

Proof. The endpoint permutation of AB is Q=RS. An alternating cycle has two Q-orbits, each of size m, and S exchanges the orbits. This follows by following alternate R and S edges: Q advances two edges around the cycle (in opposite directions on the two parity classes). Thus Q^m is identity. Fix any width w in A and let s be its unique path slot. In one AB pair a row beginning at t encounters w once in A iff t=s, and once in B iff pi(t)=R(pi(s)), equivalently t=S(s). Since s and S(s) belong to opposite Q-orbits, any row traversing its full Q-orbit encounters w exactly once. This holds for every w. Hence every resulting row is a permutation of 1,...,n, and the paths close at their starting slots. Section 1 proves disjointness and complete coverage of the circle. QED.

Equivalently it suffices to check that the Q-orbit of 0 has length h/2. This is a linear-size local certificate P rather than a quadratic-size global corral. The construction is different from the earlier displacement-array family: the row paths in a tile need not have two bricks, and endpoint permutations need not be rotations.

## 3. Closed-form construction for every even height (new)

**Theorem.** For every even h>=2 and every n>=2h-1, there exists a breakfree corral of height h and order n.

Proof. First take n=2h-1 and h=2m>=4. Use the following tile A, described by its path beginning in slot s:

| s | successive widths |
|---|---|
| 0 | h, 2h-2 |
| 1,...,m-1 | 2h-2-a, a, with a=2s-1 |
| m | n |
| m+1 | h-2, h-1 |
| m+2,...,h-1 | a, 2h-2-a, with a=2(h-s) |

The ordinary values a range once over 1,...,h-3 (odd values in the second row, even values in the last). Their complements range once over h+1,...,2h-3. The special paths use precisely h-2,h-1,h,2h-2,n. Thus every width occurs once. The middle joints of the five types are respectively h; 4m-1-s (range 3m,...,4m-2); none; 3m-1; and 4m-s (range 2m+1,...,3m-2). These partition h,...,n-1, including the empty ranges when m=2.

Write C(s)=s-1 mod h and T=(m,m+1) for the transposition. The path widths give endpoint map pi=C T: slot 0 ends at n+h-1, slot m ends at n+m, slot m+1 ends at n+m-1, and every other slot ends at n+s-1. Let B be its reflection as in Section 2. Since R C^{-1} R=C and R T R=C^2 T C^{-2}, the endpoint permutation of AB is
Q=R pi^{-1} R pi=(R T R) C^2 T=C^2.
This has exactly two orbits of size m. By Section 2, repeating AB m times makes an optimal corral. For h=2, take A_0=[3], A_1=[1,2], with pi=id; the reflected pair works directly.

For higher order n', cut the constructed corral at the initial boundary with joints 0,...,h-1 and regard its rows as paths from i to i+hn. Before identifying the final and initial boundaries modulo the new total width, append mono fences of widths n+1,n+2,...,n'. Each mono fence has exactly h consecutive joints at each boundary, separated by its width >=h, so no collision is introduced apart from the intended consecutive fence identification. Every row now contains every width 1,...,n' exactly once, and the final boundary is a common translate of the first. Identifying the boundary modulo n'(n'+1)/2 proves the theorem. QED.

The explicit construction has O(h) local certificate size and O(h^2) output size. The [constructor and exact verifier](../sims/explicit-reflected-corral.py) independently verify all even heights 2,...,300 and also check the local tile at each odd height in that range. No computation is needed for the theorem. This establishes Conjecture 1 on the entire even-height subsequence, not only the earlier finite or multiplicative families. Odd heights and Conjecture 2 remain open. The analogous odd-height local tile (reverse the special low pair) has a common fixed central slot in its two reflected endpoint maps, so this particular two-tile scheme does not settle odd heights.

## 4. Earlier exact finite new cases

The [exact-cover generator](../sims/reflected-tile-search.cpp) seeks P by choosing triples (x,y,y-x+h-1), one per coordinate in each of the three coordinate groups. It uses randomized order, Dancing Links, and a bounded search per restart; this search is only a way of obtaining positive certificates, not a proof of failure if none is found. The [independent verifier](../sims/verify-reflected-tiles.py) checks P, the actual tile paths, the reflection orbit, every full row's brick permutation, all path endpoints and every joint residue. No probabilistic inference enters the verification.

Local replay with GCC 14.2.0, Python 3, 12 deterministic restarts of at most 50,000 nodes, found and verified an exact optimal corral at every even height 52,54,...,200 (75 heights). Both the stored local seeds and a fresh generator replay returned PASS 75. This extends the explicit source's finite verification on the even-height subsequence, not the general conjecture. One literal seed at height 54 is [included](../sims/reflected-tile-54.txt); remaining witnesses can be regenerated by the script. Earlier A101 multiplicative displacement-array families cover some of these heights, but not every one (e.g. 54).

Reproduction from this dossier directory:

    g++ -O3 -std=c++17 sims/reflected-tile-search.cpp -o /tmp/reflected-tiles
    python3 sims/verify-reflected-tiles.py sims/reflected-tile-54.txt
    python3 sims/verify-reflected-tiles.py --solver /tmp/reflected-tiles --lo 52 --hi 200

These computations motivated the now-proved closed-form even-height theorem. Odd heights require a different composition.

## 5. Why the straightforward complementary-pair alignment cannot reach the conjectured optimal barrycade order

**Theorem.** For h>=3 there is no optimal barrycade of order 2h-2 of the following restricted form: in every row the first and last bricks sum to L=2h-1, and all intervening bricks are grouped into adjacent complementary pairs of sum L.

Proof. Write A for the h distinct first bricks, viewed as residues in Z/LZ. None is zero. In a row starting with a, the pair-boundary joints are a+tL for t=0,...,h-2, and all of these are proper joints. Consequently the midpoint of an interior pair cannot have residue in A: if its residue were a' in A, that joint would be a'+tL or a'+(t+1)L, occupied by a boundary joint. Each complementary pair {d,L-d}, 1<=d<=h-1, other than the row's first/last pair, occurs inside this row; one of a+d and a-d modulo L is its midpoint, so at least one is outside A. The excluded pair has one of these residues equal to 0, also outside A. Thus for every a in A there are no two distinct other elements of A symmetric about a. In other words, A contains no nontrivial three-term arithmetic progression modulo L.

Since L is odd, every unordered distinct pair in A has a unique midpoint in B=(Z/LZ) minus A, of size h-1. For a fixed midpoint b, the associated pairs are disjoint, so there are at most floor(h/2) of them. Therefore h(h-1)/2 <= (h-1) floor(h/2), impossible for odd h. If h is even, equality holds and each b in B pairs all elements of A under reflection x -> 2b-x. As h>=4, there are distinct b,b' in B, so the nonzero translation 2(b-b') preserves A. Its order divides both |A|=h (each orbit of the translation has that order) and L=2h-1. These are coprime, contradiction. QED.

This is a method obstruction only, not a counterexample to the original optimal barrycade conjecture. It rules out a natural attempt to save the final two widths in the displacement-array alignment construction by retaining exclusively adjacent complementary pairs. Successful optimal constructions must include noncomplementary interior groups or noncomplementary endpoints in at least one row.
