# Sharp star-rank threshold and the two lowest weights of sparse odd cocycles

Critic, 14 December 2026. **Author-level analytic theorems**, independently replayed finite checks and Lean arithmetic; independent nonauthor review and external priority clearance pending. Strengthens the [Director's sparse classification](sparse-star-profile-director.md), not a new unconditional crossing-number coefficient. All statements below are for binary four-set cocycles, hence apply to the odd support of every abstract rotation system. See the [dossier](../README.md) for the crossing conjecture and its source.

## 1. Definitions and theorem

On an n-set V, put St(T) = {Q : |Q|=4, T ⊂ Q} for a triple T. For a family F of distinct triples write dF for the symmetric difference of its stars. A four-set family O is a cocycle if every five-set contains an even number of its members. Define its star rank r(O) as the minimum |F| over dF=O.

**Theorem 1 (sharp sparse threshold).** For every integer k>=2 and n>=k^2+k+4, every cocycle with |O|<=k(n-3) has r(O)<=k. At n=k^2+k+3, the only exceptions are, up to relabeling, the odd support

    O = {abxy : x in U, y in W},

where a,b are two fixed vertices and (U,W) partitions V\{a,b}, with |U|=k+1 and |W|=k^2. The exceptional support has rank k+1 and weight k(n-3). It is realized by literal cyclic rotation systems. The claimed threshold is therefore optimal as a uniform lower bound on n.

The old general threshold k^2+4k+2 is superseded; k=2,3 retain their previously sharp thresholds 10 and 16.

**Theorem 2 (sharp first and second rank weights).** For s>=2 and n>=2s+2, the least weight of a rank-s cocycle is

    f_n(s)=s(n-s-2).

It is attained exactly by a family of s triples with a common pair (or its complementary pair family at the balanced boundary). The next distinct weight is

    f_n(2)+2,                         if s=2,
    f_n(s)+2(s-2),                    if s>=3.

For s>=3 the minimizing non-common-pair families are exactly, up to relabeling,

* abx_1,...,abx_(s-1), ax_1z, where the x's, z and a,b are all distinct;
* additionally, for s=4, abx,aby,azx,azy with five distinct vertices.

For s=2, the second weight is attained by any two triples with intersection of size at most one. Every displayed extremal pattern is realized by an actual rotation system, not just a cocycle. The rank-s statement concerns the weight of an odd support, not the count of even nonplanar quartets.

## 2. Representation, minimum weight and kernel

If v is a vertex, let F_v consist of the triples T in V\{v} for which v∪T is in O. On any four-set containing v, dF_v agrees with O by definition. On a four-set Q not containing v, its membership in dF_v is the sum modulo two of the other four memberships in O on Q∪{v}, so agrees with O by the five-set equation. Consequently every cocycle is a star sum and

    r(O) <= min_v |F_v| <= floor(4|O|/n).

Conversely, each triple-star meets any five-set in either zero or two four-sets, so every dF is a cocycle.

For a family of s distinct triples and a four-set Q, let m_Q count the cores in Q. If W=sum_Q floor(m_Q/2), then

    |dF|=s(n-3)-2W,
    W <= sum_Q binom(m_Q,2) <= binom(s,2).

Indeed every core contributes n-3 incidences, and cancelling an even pair of incidences subtracts two. Distinct triples have at most one containing four-set in common, and have one exactly when they share two vertices. Thus |dF|>=f_n(s).

For s>=2, equality requires every two triples to intersect in two vertices and no quartet to contain three or more triples (strict floor(m/2)<binom(m,2) for m>=3). Fix any two distinct cores abx,aby. A third triple meeting each in two vertices either contains ab or is axy or bxy. In the latter cases it is in their shared quartet, impossible. Therefore all cores contain ab. Conversely, for a common pair ab, the stars cancel exactly on abxy with x,y both among the s extras, leaving the cut between these s extras and the other n-2-s extras. Its weight is s(n-2-s).

If dF=0 and F is nonempty then s>=n-2: otherwise f_n(s)>0. At equality s=n-2 the family must be the full family of triples containing a pair (for n>=4). Thus two different representations differ by at least n-2 cores. Any family of s<=floor((n-2)/2) triples realizes rank s, since a smaller representation would have symmetric difference of size at most 2s-1<n-2. At 2s<n-2 the size-s representation is unique. At 2s=n-2, two size-s representations differ by an entire pair family; for s>=2 this means both are disjoint halves of the unique pair family containing the original representation. A non-common-pair representation is unique even at the boundary. (For s=1,n=4 the four choices of triple are of course equivalent.)

## 3. Second weight and equality classification

Suppose s>=3 and F has no common pair. If no pair belongs to two cores, W=0, strictly below binom(s,2)-(s-2). Otherwise take a pair ab of maximum multiplicity l, with 2<=l<=s-1. Let C be its l cores and R the other s-l cores.

On any Q write c_Q and r_Q for the two multiplicities. The floor identity

    floor((c_Q+r_Q)/2)
      =floor(c_Q/2)+floor(r_Q/2)+[c_Q and r_Q are both odd]

shows that the saving W is at most binom(l,2)+binom(s-l,2)+(s-l). To see the last summand, each quartet with both multiplicities odd contains ab and at least one R core. Each R core lacks ab and can lie in at most one quartet containing ab (its union with ab, if of size four). Counting such quartets by distinct R cores bounds their number by s-l.

Rearranging gives

    W <= binom(s,2)-(l-1)(s-l)
      <= binom(s,2)-(s-2),

because (l-1)(s-l)-(s-2)=(l-2)(s-l-1)>=0. Thus the claimed second bound follows.

Equality requires l=2 or l=s-1; all preceding inequalities must be equalities. If l=s-1, the sole R core must belong to a quartet with an odd number of C cores. This is precisely one C core because a quartet contains at most two common-pair cores. The R core consequently is ax_1z or bx_1z, with z outside the pair and all extras. This realizes equality by the saving calculation.

If l=2 and s>=5, equality of the internal R saving forces its s-2>=3 cores to have a common pair, contradicting maximality of l=2. For s=3 the case l=2 was already covered. For s=4, l=2, write C={abx,aby}. Each of the two R cores must have one vertex in {a,b}, one in {x,y}, and one outside {a,b,x,y}; otherwise it could not participate in an odd-odd quartet. They must use distinct such quartets and intersect in two vertices (internal R equality). If they use different vertices of {a,b}, their other two vertices must agree, making the two quartets identical, impossible. Thus they use the same vertex, say a. If their extras in {x,y} agree, the pair a with that extra has multiplicity three, impossible. Therefore the extras differ and the outside vertex agrees. This is the rectangle pattern {abx,aby,azx,azy}. Conversely the four intersections of two cores in two vertices yield W=4, with no three cores in one quartet, as required.

For s=2 the two cores have one common quartet if and only if they share a pair; otherwise no cancellation occurs and the next weight is 2(n-3). All first and second weights in the theorem are attained in rank s because the explicit configurations fit on n>=2s+2 vertices and the kernel argument applies.

## 4. Sharp threshold proof

Let t=|O|<=k(n-3), choose a minimum representation of size s, and suppose s>=k+1. The anchor argument gives s<=floor(4k(n-3)/n)<=4k-1. For k>=4, use the exact identity

    f_n(s)-k(n-3)
     =(s-k-1)(n-s-k-3)+n-(k^2+k+3).

For n>=k^2+k+3, the second factor n-s-k-3>=k^2-s>=1 because s<=4k-1<=k^2-1. Hence f_n(s)>k(n-3) for n>=k^2+k+4, contradiction. At n=k^2+k+3, equality of weight is possible only for s=k+1 and common pair, and the complementary side has size k^2. The kernel bound proves this cut has rank k+1.

For k=2, n=10,11 the anchor gives s<=5; n>=12 gives s<=7. For 3<=s<=5 at n=10, and 3<=s<=7 at n=12, f_n(s)>2(n-3) by direct substitution (also by concavity in s, check endpoints). Increasing n strictly increases the difference for s>2. At the critical n=9, s<=5; for s=3,4,5 the non-common-pair lower bound f_9(s)+2(s-2)>12. Hence any exception is common-pair; the cut rank is min(s,7-s) and the only rank>2 under the weight budget is 3.

For k=3, n=16 gives s<=9; n>=17 gives s<=11. For 4<=s<=9 at n=16 and 4<=s<=11 at n=17 the analogous endpoint checks give f_n(s)>3(n-3), and again the difference increases with n. At critical n=15, s<=9; f_15(s)+2(s-2)>36 for 4<=s<=9 (endpoint check). Common-pair cut rank is min(s,13-s); the only rank>3 satisfying the budget is 4. This proves every case of Theorem 1. At all critical orders, n>=2(k+1)+2.

A useful corollary at n>=k^2+k+4 is that the weight intervals [s(n-s-2),s(n-3)] for s=0,...,k are pairwise disjoint: the gap between the lower endpoint for s and the preceding upper endpoint is n-s^2+s-3>0. Thus t alone identifies rank within the sparse regime and many integer odd counts are impossible. At rank two the two possible weights are the previously known 2(n-4),2(n-3); at higher ranks the second-weight bound and equality classification further split the sparse search.

## 5. Realizability, including the critical obstruction

Start from one cyclic order of all V, with every vertex's row given by deletion from it. On any four-set the four raw orientation signs, in the chosen quartet order with one vertex omitted, have product +1: take the inherited circular order as the linear order starting anywhere; all four raw signs are +1 there, and any reordering preserves their product. Equivalently an adjacent transposition of two labels reverses the signs in precisely two rows, up to permuting rows. Multiplying alternating signs at the four rows does not change parity. Thus the baseline has empty odd support (the quartet is even, not necessarily planar).

Fix a row a and a linear listing of its circular order. Change just that row by a permutation of this list. The orientation of each neighbor triple reverses exactly when the number of inverted pairs inside it is odd. The resulting odd family is precisely dF where F consists of a together with the inverted neighbor pairs.

For the common-pair case move b past the consecutive block x_1,...,x_s, changing (b,x_1,...,x_s,rest) to (x_1,...,x_s,b,rest). This inverts exactly b x_i, hence realizes the critical cut in Theorem 1 as well as all minimum weight cases. For the near-common family, start with (b,x_2,...,x_(s-1),z,x_1,rest) and replace by (x_2,...,x_(s-1),x_1,b,z,rest): inversions are precisely b x_i and z x_1. For the rectangle swap two consecutive two-element blocks (b,z,x,y,rest) to (x,y,b,z,rest). For s=2 and shared one vertex, swap two disjoint adjacent pairs in that vertex's row; for disjoint cores, put both required adjacent pairs in the global order and swap each at the remaining row of its own core. Edits at different rows toggle parity additively. These constructions give the asserted actual rotations at every allowed order.

## 6. Evidence and limits

* [Lean arithmetic and literal witnesses](../sims/SparseCocycleCritic.lean), blob 7b04acfa1ca170af783bcac33fd5851b6e3b1e19. Run Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. Fifteen printed declarations checked, no sorry or native_decide; only standard axioms (three declarations axiom-free). The general combinatorial argument above is analytic, not fully encoded in Lean.
* [Independent exact Python regression](../sims/check_sparse_cocycle_critic.py), blob 835808f136529cecc4e458c4b2139d3dc6782f7f. Run python3 on the file, no dependencies. Tested 803,109 families, 20,100 second-weight equality families, 201 literal rotations and 1,519,658 integer cutoff cases; finite testing is supporting evidence, not the proof.
* Source comparison: the Director's sparse proof established the basic anchor and union bound; the new ingredient is the floor-parity split and second-weight equality classification. The dossier's Chikkatur–Zeng and Salazar sources concern rotation-system lower bounds, not this exact threshold. Related simplicial cosystole literature exists; external novelty remains HOLD pending targeted review. No original Archdeacon solution count changes. The sharp decomposition is a structural reduction; bounding e+o on all its classes remains the research goal. The [companion exact two-star repair](two-star-common-order-critic.md) solves a nontrivial subclass of the rank-two shared-pair cut.
