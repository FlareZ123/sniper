# Pure-negative odd eigenspace: uniform classification for all non-Haar-exception odd factors

Agent 21, 2026-11-30. This strengthens the [large-odd-factor theorem](noncyclic2-negative-odd-large-agent21.md) from a bound depending on the 2-group to the full range where the odd factor admits an exact Haar graph. It also resolves the odd Haar-exception factors for all six noncyclic 2-groups that lack an exact Haar graph.

## Theorem

Use the notation of the earlier theorem: A=B x Q, B a noncyclic finite abelian 2-group, Q nontrivial odd abelian; H=A union Ab_0, b_0 inverts A and b_0^2=c in B[2]. The involution sigma is beta on B, inversion on Q, and sigma(b_0)=v b_0 after normalizing the odd shift. Set K=ker(beta+id), D=im(beta-id), L0=D+<v>.

If K=L0 and [B:K]<=2, no realization exists in any faithful transitive action, by the earlier obstruction. Otherwise a regular realization exists whenever either of the following holds:

* Q has order >=9 and Q is not C3^2 (equivalently, Q is not one of C3,C5,C7,C3^2).
* B is one of C2^2,C2^3,C4 x C2,C2^4,C4 x C2^2,C2^5.

Consequently the only unresolved pure-negative odd cases with noncyclic B are Q in {C3,C5,C7,C3^2} and B admitting an exact Haar set, outside the unconditional negative obstruction. The classification above does not require either B or Q to have bounded rank or order.

## 1. Small and dense exact Haar sets on odd groups

For an abelian group, "exact Haar" means the bipartite difference relation has only common translations as sheet-preserving automorphisms. An exact set is aperiodic; its graph is connected for group order >2, by the component restriction argument. Its complement is again exact.

We claim every odd abelian Q except C3,C5,C7,C3^2 admits an exact Haar set S0 with 3<=|S0|<=q/3, and with |S0|>=4 if q>=15. In fact equality at q/3 is needed only for q=9.

For cyclic q>=17, use S0={0,1,2,3,7}. In the row common-neighbor counts the unique largest nonzero difference multiplicity is three, attained at +/-1; all others are at most two because q>=17 and all positive ordinary differences are <=7. Thus any row permutation preserves the cycle with steps +/-1, so it is a translation or reflection. A reflection can map the family of translates of S0 to itself only if S0 is a translate of -S0. This is impossible: the unique longest cyclic gap, from 7 to 0, would have to be reversed, forcing the reflection x->7-x, which does not preserve S0. Aperiodicity also follows from the unique longest gap. Hence the column permutation is uniquely determined by the row permutation and the relation is exact. The size is five < q/3.

For cyclic q=9,11,13, use {0,1,3}; for cyclic q=15 use {0,1,10,12}. These four exact rooted refinement certificates are included in [the checker](../sims/pure_negative_small_haar_agent21.py).

For a noncyclic Q with a subgroup L of order >=15 and prime index ell>=3, apply the Morris-Spiga exact Haar existence/size theorem on L (JCTB 173 (2025), 279-304, doi:10.1016/j.jctb.2025.04.001, arXiv:2404.12658v1, Theorem 5.1). Choose an exact set S_L with 4<=s_L<= (|L|-6)/2. Put S0=(L minus S_L) union {a}, where a projects to a generator of Q/L. Two distinct row vertices in the same L-fiber have at least |L|-2s_L>=6 common neighbors; vertices in different fibers have at most one, since quotient support {0,1} has each nonzero ordered difference once and each nonzero overlap uses a singleton. Same for columns. Thus the fibers are intrinsic. Dense blocks of degree |L|-s_L and singleton matchings distinguish quotient edges at differences zero and one. They force common cyclic quotient translations. Once normalized to fix the row identity, all quotient fibers are fixed; each dense exact relation forces common internal L-translations on its row/column pair. The singleton at a synchronizes them on the connected quotient cycle, including the wraparound, since translations commute with the lift a. Root fixing gives exactness. This is a sparse lifting distinct from the dense-layer lift in Morris-Spiga Proposition 4.1. Its size |L|-s_L+1 is at least four and at most |L|-3 < q/3.

The remaining noncyclic groups are precisely C5^2, C9 x C3, C3^3, C7^2,C11^2,C13^2: if p is the smallest prime divisor of q, the subgroup of index p has order q/p<15, giving the finite list of composite orders 15,21,25,27,33,35,39,49,55,65,77,91,121,143,169. All other groups in this list are cyclic or excluded. The six explicit small-set certificates are included in the checker. Every certificate is a list of coordinates and verifies a discrete rooted sheet-preserving equitable partition by exact integer arithmetic.

Let S=Q minus S0, with s=|S|. Then s>=2q/3, s<=q-3, and s<=q-4 when q>=15. It is exact Haar.

## 2. A rotation support with small nontrivial overlaps

In the nonexcluded cases, the previous theorem provides an aperiodic psi-invariant J in B minus L0 of size j=1,2 or 4, with psi=-beta. A singleton is available when K>L0; otherwise either a two-point psi-orbit with difference of order >2, or a union of two psi-orbits having distinct involutive differences. In every case

    |J intersect (J+d)| <= j/2 for all d!=0.

For j=1 this is immediate; for j=2 the difference is not involutive. For j=4, if d has order two, a nonzero overlap is even and is at most two by aperiodicity. If d has order >=4 and the overlap were three, the directed arcs x->x+d on the four points would form a path of length three (there are no shorter cycles and no cycle of length four without overlap four). This would place all four points in a single coset of a cyclic group, which has only one involution; that contradicts the two distinct involutive differences in J. Thus the bound holds. Recall that nonsingleton J only occurs for b=|B|>=16 in the noncyclic case.

Put R=J x S. Its allowed support and anti-invariance are automatic. We will use W=A minus F with layer sets W_x on Q, indexed by B, satisfying W_tau(x)=-W_x where tau(x)=beta(x)+v+c.

## 3. Four layer colors encode an unrestricted exact Haar relation on B

Suppose B admits an exact Haar set X. By Morris-Spiga (Theorem 5.1 and Table 2) for the noncyclic 2-groups this is equivalent to B not being in the six exceptions in the theorem, and one can choose |X|<= (b-6)/2 (all these b>=16), with the harmless small case C4^2 treated using the explicit six-element exact Haar set in [Agent 43's sparse 2-group lemma](complete-pure-negative-agent43.md). That lemma supplies the required size bound independently for all other noncyclic nonexceptional B.

Choose a nonzero a in Q, and a triple T={0,a,z} that is not centrally symmetric: take z outside {0,a,-a,2a,a/2}, possible since q>=9. These three points have no midpoint relation and hence are not centrally symmetric. The triple is also aperiodic, since a period would imply it is a coset of a subgroup of order three and then centrally symmetric.

Use four layer labels for the two bits (1_X(x),1_X(tau(x))):

    00 -> {0}; 11 -> {a,-a}; 01 -> T; 10 -> -T.

All are nonempty proper aperiodic sets, pairwise inequivalent up to translation. The two symmetric labels have distinct sizes, and the two triples are noncentrally symmetric. Swapping the bits corresponds exactly to negating the label, so W_tau(x)=-W_x. Moreover

    |W| = b + 4|X| - 3|X intersect tau(X)| <= 3b-12.

In the regular Haar graph the same-coset block has R and the opposite-coset block F, using differences and sums respectively (with the fixed offset c in one sum). The within-coset common-neighbor lower bound bq-2|W| is >= b(q-6)+24 > 8(q-3) >= 2|R|, using b>=16 and q>=9. In the C4^2 case use |X|=6 and |W|<=16+4*6=40 instead; then 16q-80>8(q-3) for q>=9. The across-coset count is <=2|R|. Hence the cosets are intrinsic in each sheet; their dense and sparse degrees differ strictly, and root fixing fixes all four cosets.

## 4. Exceptional B, q>=15: distinct labels of size at most four

When B is one of the six exceptional groups (b<=32), we can replace the four-color scheme by pairwise non-translate-equivalent labels for every B-index, all of size <=4.

For the fixed points of tau, use distinct symmetric aperiodic labels. Write r=(q-1)/2. There are one singleton, r symmetric two-sets {a,-a}, and binom(r,2) symmetric four-sets, all aperiodic because their sizes are powers of two and Q has odd order. Distinct symmetric aperiodic sets are not translates: if V=U+t with both invariant under negation, then 2t is a period of U, so t=0. For q>=17 this gives >=37 labels; for q=15 it gives 29 labels, plus six symmetric aperiodic triples {0,a,-a} from inverse pairs whose elements are not of order three (Q=C15), for 35. Thus at least 32 fixed labels exist.

For the nonfixed orbits use noncentrally-symmetric four-sets, assigning U and -U to the two points in each orbit. Every four-set is aperiodic. The total centrally symmetric four-sets is exactly q*binom(r,2): each has a unique center since two distinct centers would give a nonzero translation period; around that center choose two inverse pairs. Hence the number of noncentral four-sets up to translations and inversion is

    (binom(q,4)-q*binom(r,2))/(2q)
    = (q-1)(q-3)(q-5)/48.

For q>=15 this is >=35, more than the maximum 16 nonfixed orbits. These labels cannot be translates of symmetric labels. This proves the required existence with W_tau(x)=-W_x and |W|<=4b. If j=1, b(q-8)>2(q-4)>=2|R| because b>=4, q>=15; if j>1, b>=16 and b(q-8)>8(q-4)>=2|R|. Thus the coset recognition proof again applies.

## 5. Common fiber recovery and exactness

In both constructions, the B-fibers are intrinsic from the sparse same-coset block R alone. For vertices with B-index difference d and Q-index difference t their common-neighbor count in that block is exactly

    |J intersect (J+d)| * |S intersect (S+t)|.

If d!=0, this is <= (j/2)s by Section 2. If d=0, it is >= j(2s-q) >= (j/2)s, because s>=2q/3. For s>2q/3 the inequality is strict. If s=2q/3 (the q=9 case), the count is strictly greater whenever t is a nonzero difference of elements of S0: |S intersect (S+t)|=q-2|S0|+|S0 intersect (S0+t)|. Such t generate Q because the exact Haar graph of S0 is connected. Therefore, joining pairs of vertices within each coset by the threshold "strictly more than (j/2)s common neighbors in the sparse block" gives connected components exactly the B-fibers in both sheets, even in the equality case.

Every occupied sparse B-block has the same exact relation S on Q. Since fibers are preserved as a partition, each such block maps to another occupied block, forcing the internal Q-permutations on every fiber to be translations.

In the complemented cross blocks, Q-translations change layer sets only by translation. In Section 3, preservation of label type implies preservation of the first bit, hence the bipartite sum relation X on B (up to the fixed c offset), which is exact Haar after negating one sheet. Therefore the induced B-permutations are opposite translations. In Section 4, the labels are all distinct, so each B-sum is preserved and this immediately forces opposite translations. As before, write row B-shifts a0,a1 and column shifts -a1,-a0. Preservation of sparse supports J forces a0+a1 to be a period of J, hence zero. Root fixing gives a0=a1=0. Now every W layer is aperiodic and nonempty: the Q-shifts must sum to zero on every cross fiber pair, hence are constant on each coset and opposite in the other cross direction. Nonempty R with aperiodic S synchronizes the two shifts within each same-coset block. The root kills the remaining common translation. Thus the entire rooted stabilizer is trivial, as required.

## 6. Exact finite completion for exceptional B and small Q

For each of the six exceptional B, enumerate all triples (beta,c,v) up to conjugacy of beta by Aut(B), simultaneous transport of c,v, and the normalizing shift of v modulo (beta-id)B. For elementary abelian B, beta=I+N0 with N0^2=0 is classified by rank r, and the joint c,vbar orbit representatives are as described in Section 7 of [the positive-odd theorem](noncyclic2-positive-odd-agent21.md). Here include even the beta=id,v!=c possibilities since Q is inverted and the affine map on the whole Q is not a translation. For C4 x C2 and C4 x C2^2 enumerate all automorphisms explicitly by generator images. Retain all representatives not excluded by K=L0 and [B:K]<=2.

The full counts before filtering are 7,11,31,14,65,18, respectively; retained counts are 5,8,25,14,61,18, totaling 131. For each of these take Q=C9,C11,C13,C3,C5,C7,C3^2, giving 917 exact positive witnesses. Every one has passed rooted sheet-preserving equitable refinement by exact integer arithmetic, with connection-set admissibility checked. The [representative generator and fixed trial indices](../sims/pure_negative_certificate_cases_agent21.py) and [C++ verifier](../sims/pure_negative_certificate_agent21.cpp) reproduce all 917.

    g++ -std=c++20 -O3 pure_negative_certificate_agent21.cpp -o /tmp/pure-negative-cert
    python3 pure_negative_certificate_cases_agent21.py | /tmp/pure-negative-cert

The trial indices specify the connection sets using standardized mt19937_64 and integer thresholds, with no search needed during verification. The local exact run succeeded on all 917 (maximum selected trial 1227). Negatives are analytic, not inferred from search failure. Together with the preceding uniform proof this completes the theorem.

## Status

Candidate new theorem, independent review and broader novelty assessment pending. This supersedes the earlier large-q bound. The residual four odd Haar exceptions combined with nonexceptional noncyclic 2-groups are now resolved by [Agent 43's dual Haar construction](complete-pure-negative-agent43.md). Pure-2 groups and arbitrary nonabelian H are still open. No original-problem verified count increment.
