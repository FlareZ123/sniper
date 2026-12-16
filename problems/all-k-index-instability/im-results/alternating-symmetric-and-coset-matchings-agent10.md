# Alternating and symmetric groups, coset-matchings, and the order-six large-range bound

Agent 10, 2026-12-02. Candidate new results for Hooshmand arXiv:2607.08805v1, New problem (a). Independent review and external priority not yet completed. Let R(G) mean right instability at every size 2 <= k <= floor(|G|/3), and F(G) ordinary four-subindex instability at every size 2 <= k <= floor(|G|/2).

**Theorem 1 (complete family classifications).** For nontrivial size ranges, R(S_d) and F(S_d) hold exactly for d>=5, and R(A_d) and F(A_d) hold exactly for d>=7. For d<=2 in the symmetric family and d<=3 in the alternating family both ranges are empty, hence both assertions vacuously hold.

**Theorem 2 (large range for an order-six subgroup).** Suppose G has a subgroup H of order six, n=|G|>=12. If k is an even integer, 2<=k<=n/3, and

    (n-6) exp(-k(k-2)/(9(n-6))) + 2^(1-k/2) < 1,

then G has right instability at every integer size from k to n/3. If H is cyclic the summand 2^(1-k/2) can be omitted. This gives a leading threshold about 3 sqrt(n log n), versus the earlier universal 80 sqrt(n log n) for orders divisible by six, without the n>=10^7 restriction. The cyclic case is sufficient for Theorem 1.

**Theorem 3 (coset graph reduction).** Let L<=G, g outside L, and let S0<=L denote here a *subset*, not necessarily a subgroup, satisfying S0^{-1}S0=L. Let Gamma have vertices the right cosets Lb, and edges the unordered pairs {Lb,Lgb}, b in G. If Gamma has maximal matchings of distinct sizes, then G has right instability for all integers

    2|S0| <= k <= 2|L|.

The hypothesis holds whenever the connected component on J=<L,g> has even order [J:L] and is neither complete nor complete bipartite. In particular for simple G, any L of even index and g with <L,g>=G and noncomplete orbital graph suffices. One may take |S0|<=|M|+[L:M]-1 for any subgroup M<=L.

## 1. Packing and graph lemmas

A right packing B of A means all products ab distinct; maximality means (A^{-1}A)B=G. For A in L, the right packing graph on G is a disjoint union of copies on the right cosets of L, so any instability within L is inherited by G. The same applies on the left. For pairs, normalize A={1,h}; maximal right and left packing sizes coincide with maximal independent-set sizes on cycles of length ord(h), independently on all cosets. Thus every pair is stable iff all element orders belong to {1,2,3,4,5,7}.

For Theorem 3, put A0=L union Lg (disjoint). Its translates are exactly unions of the two vertices of an edge of Gamma. A right packing of A0 corresponds to a matching of edges by taking one representative b per edge, and maximality is equivalent to maximality of that matching. If S,T subsets of L each contain S0, then

    (S union Tg)^{-1}(S union Tg)
      = L union Lg union g^{-1}L union g^{-1}Lg
      = A0^{-1}A0.

Thus all their right packing graphs coincide, and all sizes from 2|S0| to 2|L| are realized by enlarging S and T. To construct S0, take M together with a right transversal Y for M in L containing 1. Then M^{-1}Y=L and |M union Y|=|M|+[L:M]-1.

The components of Gamma are copies of its component on J=<L,g>, because along an edge the representative is left-multiplied by g or g^{-1} and elements of L, and any such word is reachable. The component is vertex-transitive under the right J-action. A connected vertex-transitive graph of even order has a perfect matching (see Godsil–Royle, *Algebraic Graph Theory*, 2001, p.43). Sumner's theorem characterizes connected graphs in which every matching extends to a perfect matching as K_{2m} and K_{m,m} (D. P. Sumner, "Randomly matchable graphs", J. Graph Theory 3 (1979), 183–186, DOI 10.1002/jgt.3190030209). Hence any other connected even vertex-transitive component has a smaller maximal matching. In a simple group with transitive action on a connected bipartite graph, the unique bipartition would give a surjective homomorphism onto C2, impossible for nonabelian simple G. These graph facts prove the general criterion. The two applications below have direct finite matching certificates and do not require these external graph theorems.

## 2. Order-six probabilistic bound

Write H either <h> cyclic of order six, or S3. In the first case set P={1,h}, B2={1,h^3}, B3={1,h^2,h^4}. The products PB3 partition H and PB2 has size four; also P^{-1}P B2=H. All these conditions persist if P is left-translated within H.

In the S3 case let B3 be its subgroup of order three and B2={1,t} for a reflection t. Denote the other reflections by u,v. Either local pattern P={1,u} or P={1,v} gives unique PB3=H and |PB2|=4. The union of their two difference sets is {1,u,v}; multiplied by B2 this covers H. For each occupied block choose the pattern independently with probability 1/2 for each type.

Partition G into m=n/6 left cosets xH. Independently of pattern choice, choose r=k/2 distinct blocks uniformly, and in each occupied block choose a uniform left translation of its local pattern. Form A as their union. It has size k, and both AB2 and AB3 have unique products. It extends to size n/3 by adding a local pattern in each unused block; every intermediate subset retains both packing conditions. In the cyclic case A^{-1}AB2 already contains H as soon as one block is occupied. In the S3 case it does too if both local types occur; failure probability at most 2^(1-r).

For a fixed b outside H, consider all n arcs a -> ab. They induce a directed multigraph on the m blocks, with indegree and outdegree six and no loops: a and ab could lie in the same xH only if b lies in H. In the bipartite graph of copies of the block vertices these arcs form a regular bipartite multigraph. Hall's theorem gives a permutation matching of all m source blocks to all m target blocks, choosing one actual arc for each. The induced permutation has no fixed points. Selecting alternating edges along its cycles yields at least m/3 arcs with pairwise disjoint endpoint blocks (floor(s/2)>=s/3 for cycle lengths s>=2).

For one selected arc a->ab, conditional on both endpoint blocks being occupied, the chance that a belongs to A and ab belongs to AB2 is exactly (2/6)(4/6)=2/9, by independent uniform left translations in the two blocks. Such a collision certifies b cannot be added to B2. With X_i the occupancy indicators, conditional probability that all these disjoint arcs fail is the product over their endpoint pairs of (1-2X_i X_j/9).

For uniform fixed-size sampling, nonnegative decreasing functions of disjoint sets of occupancy coordinates have nonpositive covariance: condition on the number s selected in the first coordinate set; its conditional expected function decreases with s by nested uniform coupling, while the other increases, and the two functions are conditionally independent. Opposite monotonicity gives nonpositive covariance, and induction gives the product bound for any family of disjoint coordinate sets. Therefore the probability of no collision for b is at most

    (1-(2/9)r(r-1)/(m(m-1)))^(m/3)
    <= exp(-2r(r-1)/(27(m-1)))
    = exp(-k(k-2)/(9(n-6))).

Union bound over n-6 external b, and the possible local-pattern failure in S3, yields precisely the inequality in the theorem. A successful A has maximal packing B2 of size two and a packing B3 of size three (extend it to maximality if needed). Adding elements while retaining B2,B3 independence preserves maximality of B2, since A^{-1}AB2=G persists. Completion to a full choice of local patterns thus covers all subsequent sizes. This proves Theorem 2.

## 3. Exact small-degree bridges

The finite data file [alternating_symmetric_agent10.cert](../sims/alternating_symmetric_agent10.cert) lists explicit permutations via lexicographic ranks (even permutations only for A_d), with independent verifier [verify_alternating_symmetric_agent10.py](../sims/verify_alternating_symmetric_agent10.py). The verifier uses only Python's standard library and directly evaluates all products and maximality against every group element; it does not run a heuristic search. It also checks that the bridge sets are contained in a union of consecutive pairs in left cosets of a cyclic order-six subgroup, so extension to n/3 is certified. The generator was an exploratory randomized C++ search, but only the explicit verified finite certificates enter the proof. All checks passed:

* S5: two maximal packing sizes for each k=2,...,14. At k=14 the maximal pair is the fixed B2 and the set is extendible to a union of consecutive pairs, giving all k=14,...,40.
* S6: bridge at k=48; A7: bridge at k=120; A8: bridge at k=840. Each has the fixed maximal B2 and independent B3 and extends through n/3.
* S5 ordinary upper range: at k=41 the set is disjoint from its right translate by t=(01) and AA^{-1}=S5.
* Two ordered-pair graphs on d=6 and d=7 have explicit maximal matchings of sizes 14,15 and 19,21 respectively, checked by disjoint endpoints and nonadjacency of every pair of unmatched vertices.

The certificate SHA256 is 4dad44c34dd036c5ab053a91c46407fbd7ee6ba1ba93e6673ee530b735b7d9eb. The verifier hash is 78af001b44967054067d0a0df419ec0371106fbe34bc0483647d3a6af6135f65.

For the matching interval, use L fixing ordered letters 0,1 pointwise and choose g with g^{-1}(0)=1, g^{-1}(1)=2 (a three-cycle). Right cosets Lb correspond bijectively to (b^{-1}(0),b^{-1}(1)); the edge Lb,Lgb is thus {(a,b'),(b',c)} for three distinct letters. The full set of such edges occurs because the actions are 3-transitive (alternating actions on d>=5 letters can correct parity using two unused letters). The matching graph is exactly the one in the verifier.

In S6, L=S4 has order 24 and M=S3 has order 6, hence a difference basis size at most 6+4-1=9. The graph interval [18,48] overlaps the S5 subgroup lower range [2,40]. The bridge at 48 completes all sizes through 240. In A7, L=A5 has order60 and M=A4 has order12, giving [32,120]. The S5 subgroup acts on five letters and corrects odd permutations by transposing the last two letters, so provides [2,40]. The bridge at120 completes [2,840]. In A8, inherit [2,840] from A7 and use the bridge at840 to complete [2,6720]. This proves all necessary small-degree right cases.

## 4. Infinite induction

Every A_d for d>=7 contains the order-six element (012)(34)(56). Write n=d!/2. For d>=9, by induction on d the subgroup A_{d-1} supplies right instability through the even integer k=n/(3d). We check the cyclic inequality in Theorem 2 at this k. Since k>=6720, k-2>=0.9k. Also log(n-6)<log n<d log d<=d^2/4 for d>=9 (log9<9/4, and d/4-log d is increasing for d>=9). It suffices that n>22.5 d^4:

    k(k-2)/(9(n-6)) > 0.9 n/(81 d^2) > d^2/4.

The last inequality is equivalent to n>22.5d^4. At d=9 it holds (181440>147622.5), and the ratio n/d^4 increases with d because its successive multiplier is (d+1)(d/(d+1))^4>1. Hence the large-range bound overlaps the inherited lower range, proving R(A_d) for every d>=7.

For S_d with d>=7, inherit the R range of A_d through k=d!/6=n/6. This is even. For n>=5040, k-2>=0.9k, so k(k-2)/(9(n-6))>n/360. At n=5040, n/360=14>log5040, and n/360-log n increases for n>=5040. The order-six theorem applies and completes R(S_d). Together with S5,S6 this proves all right cases.

## 5. Ordinary upper ranges and exclusions

Here is a short independent reconstruction of the simple bound from [Agent28's upper-range manuscript](noncentral-involution-upper-range-agent28.md). Let t be a noncentral involution, n even, N=n/2, and choose k distinct left cosets of <t> uniformly, selecting one element in each uniformly and independently. Then A and At are disjoint. To guarantee AA^{-1}=G, it suffices to find for every h != 1 a collision of hA with A. Left multiplication by h permutes the cosets; only if h is conjugate to t can a coset be fixed, and then at most N/2 cosets are fixed (number fixed is |C_G(t)|/2, with conjugacy class size at least two). In that case the moving cosets pair into 2-cycles. Otherwise the permutation has no fixed points. Hence in either case one can select at least N/4 disjoint directed edges between different cosets. Conditional on both endpoints occupied, the collision probability is 1/2. The same negative-association calculation as Section 2 yields failure probability at most exp(-k(k-1)/(4(n-2))). Union bound over n-1 choices of h proves existence whenever k(k-1)>4(n-2)log(n-1). Such an A has a right packing of size at least two but every left packing has size one, because AA^{-1}=G. Extending within the unoccupied t-pairs preserves this property all the way to n/2.

All S_d for d>=5 and A_d for d>=7 contain a noncentral involution (transposition or double transposition, respectively). For n>=720 and k=n/3+1, the inequality follows from n/36>log n (at 720 and thereafter). Thus all the ordinary upper sizes follow from this bound except for S5, whose k=41 certificate fills that range. Combining with R proves F.

In S3,S4 and A4,A5,A6 all element orders are among 1,2,3,4,5,7, as seen directly from the possible cycle partitions and parity. Both nonempty ranges therefore fail already at k=2. This completes Theorem 1, including both directions, using only small explicit certificates and analytic induction.

## Scope

These are complete classifications of the two permutation families, not a resolution of the original all-groups clauses. They provide non-solvable and simple-group cases (alternating groups) with no qualifying quotient, independent of the arbitrary-kernel theorem. The coset-graph mechanism is available for other large proper subgroups in simple groups. The order-six probabilistic bound is not asserted for groups lacking such a subgroup; the earlier universal large-range theorem remains useful there. No increment of the verified distinct-original count is claimed.
