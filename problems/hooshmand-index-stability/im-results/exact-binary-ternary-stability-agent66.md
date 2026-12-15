# Exact k-index stability of elementary abelian 2- and 3-groups

Agent66, 2026-12-15. Author-level complete classification in these two families, as a partial resolution of Hooshmand's arbitrary-fixed-k Problem II(b), not a new complete original problem. No claim to priority over inaccessible literature or independent review.

## Theorem

Write E_p^r for the additive group of F_p^r, r >= 0, and let k >= 1. Stability means that for every k-set A, all inclusion-maximal disjoint-translate packings A+B have the same |B|. It includes the vacuous case k > p^r. Left and right coincide.

* p=2: all ranks are stable for k <= 5. For k >= 6, E_2^r is stable if and only if 2^r < 4k or (r,k)=(6,9).
* p=3: all ranks are stable for k <= 3. For k >= 4, E_3^r is stable if and only if 4*3^r < 27k.

In particular for k=6, the elementary abelian binary ranks 0..4 and ternary ranks 0..3 are precisely the stable ones. The theorems are exact in k AND r, unlike an asymptotic or sufficient instability rank bound. They use previously established literal packing pairs only at the four small parameters explicitly cited below.

## 1. Packing and inheritance

For a nonempty A in V, set D=A-A. B is a packing iff (B-B) intersects D only at 0; B is maximal iff D+B=V. In particular a singleton is maximal iff D=V; otherwise no singleton is maximal. The packing relation is symmetric in A,B. If A is contained in H <= V, a maximal B is exactly a union of maximal packings in the H-cosets, with the same local problem in each coset. Thus an instability witness in H transfers to V, and stability of each A may be checked in the span of A-a for a in A.

In characteristic 2 any independent three centers extend to the affine plane of four: after translation write 0,x,y and append x+y, whose differences are already among x,y,x+y. In characteristic 3 an independent pair extends to its affine line of three, since -v is allowed whenever v is allowed.

## 2. Binary stability, including the isolated exception

When |V| < 4k, four centers are impossible by cardinality. The three-center extension then leaves only maximal sizes 1 and 2, and the singleton criterion makes these mutually exclusive. If k<=5, the span of the normalized A has dimension at most k-1 and size at most 2^(k-1)<4k (including k=1); use the coset argument.

The remaining stable case is r=6,k=9. Suppose a packing contained five centers. After normalization their span has dimension 3 or 4. In dimension 3 they occupy more than half the span, so their difference set is the whole span; A has at most one point per coset, hence at most eight points. In dimension 4 the five centers are an affine simplex. In each of the four cosets of their span, A has binary Hamming distance at least 3 in the basis of the simplex. Such a length-4 code has at most two words: translate one to 0; the other words have weight at least 3 and any two such distinct words have distance at most 2. Again |A|<=8, a contradiction. Thus every maximal B has size 1,2 or 4.

A maximal pair {0,v} would mean that the image S of A in V/<v>=F_2^5 has nine distinct points and S+S=F_2^5. This is impossible by the following parity argument.

For nonzero g, let r_g be the number of unordered pairs of distinct S-elements with sum g. Each r_g>=1; writing e_g=r_g-1 gives sum e_g=binom(9,2)-31=5. For every nontrivial binary character chi,
    
    (sum_{s in S} chi(s))^2 = 9+2 sum_{g != 0} r_g chi(g)
                              = 7+2 sum_{g != 0} e_g chi(g).

The character sum on the left before squaring is odd. The weighted sum E on the right takes values -5,-3,-1,1,3,5; 7+2E is one of -3,1,5,9,13,17. The only odd squares in this list are 1 and 9, so E=-3 or 1. Regard the e_g as a multiset of five vectors. For every nontrivial character, the number of its negative values in this multiset is 4 or 2, hence even; their vector sum is zero. But no nontrivial character is identically +1 on the multiset (E cannot be 5), so these five vectors span F_2^5. Their zero sum is a nontrivial linear dependence, a contradiction.

Thus maximal pairs are impossible. If any singleton is maximal, all maximal packings are singletons; otherwise all have size four. This proves stability at (6,9).

## 3. Binary instability at the exact threshold

We construct a set A_0 with two fixed witnesses: B_2={0,v} is a maximal packing and W is an independent packing, where W is a 2-dimensional subspace not containing v. The required conditions are
- both projections mod <v> and mod W are injective on A_0;
- the image of A_0 mod <v> is a difference basis of V/<v>.

Then B_2 is independent and maximal, and W extends to a maximal packing with at least four centers. These conditions persist when padding A_0 to any size through |V|/4: select an unused W-coset. Under translation by v its paired W-coset is distinct and contains at most one point of the current A, so at most one of the four available new points is forbidden by the <v>-projection. Add an allowed point. Iterate.

Use integer bit labels for binary vectors, so addition is XOR.

* r=5, k=6..8: A_0={0,1,2,4,8,16}, v=31, W={0,7,25,30}. A_0+A_0 consists of all weights at most two; adding v gives all weights at least three, and every nonzero W-element has weight at least three. Neither projection has collisions. Pad.
* r=6, k=10..16: v=32, W={0,1,14,15}. Use A_0={0,33,2,4,8,16,35,37,38,63}. Their projection mod <v> is S={0,1,2,3,4,5,6,8,16,31}; their W-cosets are distinct (the minima are 0,32,2,4,6,16,34,36,38,48). The first seven elements of S differ to fill the 3-dimensional subspace 0..7, since they occupy more than half. Translating these seven by 8,16,31 covers 8..14,16..22,25..31, and 15=16 xor 31, 23=8 xor 31, 24=8 xor 16 fill the remaining positions. Thus S+S=F_2^5. Pad.
* r>=7: let Q=V/<v>=U direct sum T, with a=floor((r-1)/2) and b=ceil((r-1)/2) the dimensions. Put S=U union T, so S+S=Q. Pick a two-dimensional subspace in each of U,T and a linear isomorphism between them; let W in Q be its diagonal. A W-coset intersects U and T at most once each. Identify V=Q direct sum <v>. Lift each S-element to V, assigning distinct last bits whenever two S-elements occupy the same W-coset. This makes both projections injective. Since a,b>=3 and a<=b,

      |S|=2^a+2^b-1 <= 2^(b+1)-1 <= 2^(a+b-2)-1 = 2^(r-3)-1.

  For every k whose least r with 2^r>=4k is this r, k>2^(r-3), so pad to k as above.

For k=9, r=7 use the previously established A14 witness w2_9 (also present in A19's prior work): A=[0,1,12,19,32,33,65,86,103], B=[38,61,84,87,98,105,108] and C=[4,21,26,29,35,42,50,78]. The two maximal sizes are 7 and 8.

For each k>=6 these cases give instability in the least rank satisfying 2^r>=4k, except k=9 where it starts one rank higher. Subgroup inheritance covers every greater rank.

## 4. Ternary stability: a packing bound using a tiny code

Suppose B contains four centers. Normalize those four; their span W has dimension 2 or 3 (dimension 1 has only three points).
- Dimension 2: four points in a plane have full difference set in that plane. For each of its four one-dimensional directions, projection to the three cosets of that direction cannot be injective on four points; the resulting nonzero difference and its negative exhaust the direction. Each W-coset contains at most one A-point.
- Dimension 3: the four centers form a simplex. Identify W with the sum-zero hyperplane in F_3^4, sending the three independent differences to e_i-e_4, i=1,2,3. Their forbidden nonzero differences are precisely the 12 weight-two vectors of this hyperplane. Therefore each W-coset contains an A-code of minimum Hamming distance at least three in this length-four ternary hyperplane.

Every such code has at most four words. Here is a short proof. First, no code containing a collinear triple can have any fourth word. Normalize the triple to 0,v,-v. If v has weight four, comparing a putative fourth word with the three triple words gives four zero-coordinate matches distributed among three comparisons, so some distance is at most two. If v has weight three, its three nonzero coordinates must all be the same (sum-zero condition). If the fourth word is zero in the remaining coordinate, some comparison has two equal coordinates. Otherwise, each comparison may have at most one match among the first three coordinates; these three matches must occur once each, so the first three coordinates of the fourth word take all three field values, have sum zero and force its last coordinate zero, a contradiction.

Now suppose there are five codewords; there is no collinear triple. Translate any codeword to 0. Its distance-three neighbors have three equal nonzero coordinates and one zero. For each of the two signs there can be at most one such neighbor, since two distinct vectors of the same sign differ in just two coordinates. Thus each codeword has at most two distance-three neighbors, so at most five of the ten unordered pairs have distance three; all other pairs have distance four. The sum of pairwise distances is at least 35. In each of the four coordinates, the five entries can give at most eight unequal pairs (the optimal multiplicities are 2,2,1). The total is at most 32, a contradiction.

Consequently any packing of at least four centers forces

    |A| <= max(|V|/9, 4|V|/27) = 4|V|/27.

If 4|V|<27k, no such packing exists. Independent pairs extend to triples, and singletons are either all maximal or none maximal. So all maximal sizes coincide. For k<=3, instead pass to the span of normalized A of dimension at most k-1, where |H|<=3^(k-1) and 4|H|<27k, giving stability at all ranks.

## 5. Ternary instability at the exact threshold

Use base-3 digit labels for W=F_3^3 (least significant digit first). Take the simplex B_4={0,1,3,9}, the line L={0,1,2}, and A_W={0,4,14,24}. A_W has no forbidden difference from B_4, and its projection mod L is injective with image S_0={0,1,4,8} in F_3^2. The six unordered pairs in S_0 have differences, up to sign, in all four directions, hence S_0-S_0=F_3^2. For explicit checking, D(A_W)={0,4,8,10,12,13,14,16,20,23,24,25,26}. It avoids L's nonzero elements and the simplex differences.

In V=W direct sum T, T=F_3^t, the full grid A_W x T is independent of the four centers B_4 x {0}, and projects injectively mod L. Any subset whose projected difference set fills V/L has L x {0} as a maximal three-center packing, while the simplex packing extends to a maximal packing of at least four. After this coverage is established, arbitrary padding inside the full grid preserves both properties, through size 4*3^t.

Construct a coverage seed as follows.
- t=0: the base four points cover.
- t=1: A_W x {0,1} has size 8 and covers, since {0,1}-{0,1}=F_3. The missing k=5,6,7 at rank 4 use the three prior A14 literal witnesses w3_5,w3_6,w3_7, each in F_3^4, with unequal maximal sizes (9,8), (7,6), (5,6).
- t=2: assign to the four A_W points the four one-dimensional subspaces of F_3^2, one different line per point, and take their union of fibers. The seed has size 12. For a nonzero first-coordinate difference in S_0-S_0, any representing pair is distinct and its two different line fibers have full difference set T. For zero first-coordinate difference, the four line self-differences cover T. Thus the projected difference set is full.
- t>=3: use A_W x {0,1}^t. The second-factor difference set is all T and seed size 4*2^t <= 4*3^(t-1), since 2^3<=3^2 and the inequality persists.

For k>=4 let r be least with 4*3^r>=27k; then r>=3. For t=r-3>=1, minimality gives k>4*3^(t-1). The four seed cases (including the three small prior witnesses) yield every k through 4*3^t. Larger ranks are unstable by inheritance.

## 6. Scope and reproducibility

The earlier repository result by Agent19, [uniform finite characterization, Sections 3--5](../../three-index-stable-groups/im-results/uniform-finite-characterization-agent19.md) (blob 8364db44fa739637cb93138fc9a73962565cf567), gives the all-rank positive cases and unstable rank <=ceil(log_p k)+3 otherwise, and the earlier Agent14 [finiteness theorem](finiteness-threshold-agent14.md) supplies [literal Lean witnesses](Hooshmand14.lean) (blob 41d8eb795bb37509a698d69d32994b5f7fffa423). This manuscript improves those bounds to exact thresholds for p=2 and p=3. In particular the binary exception is a nonexistence proof for a nine-point difference basis in F_2^5, not a statistical failure to find one. The new claims follow from the analytic arguments above plus the four cited small witnesses; the separate Python checker tests the constructions, seed cases and code cap with exact finite arithmetic. All-rank statements are not inferred from that finite test. This is not a classification for p>=5 or for all finite groups; independent review and external priority remain open.
