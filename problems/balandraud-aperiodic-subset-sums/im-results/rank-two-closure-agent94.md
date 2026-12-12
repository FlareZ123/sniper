# All binary-rank-two minimum counterexamples excluded (A94, 2026-12-12)

**Conditional author-level theorem:** no lexicographic minimum counterexample to BGGH Conjecture 1.6 in a subgroup/quotient-closed class has |G[2]|=4. This uses A112's all-order paired exclusion, A100's symmetric rank-two exclusion and finite asymmetric refinement, and the 380->147 [short-section sieve](short-sum-sections-agent94.md) (exact proof blob 641e14a50de7b9282e0159c4da0104274a763b72). We close every one of its 147 residual profiles: 121 even quotients by a signed two-pool involution theorem and 26 odd quotients by exact short-sum cover. The unrestricted original remains open; independent reviews and scoped external priority HOLD.

## 1. Inputs and notation

Use F(m)=1+floor((m+1)^2/4), G=<S>, m=|S|, M=|G|, T=G[2], Q=G/T, q=M/4 and pi:G->Q. The hereditary aperiodicity, minimum-counterexample induction and universal quotient saturation give the inherited origin cap
    |S intersect P| <= A_r := max{a:r F(a)<F(m)}
for every proper nontrivial subgroup P of index r. Sign-invariant collision-freeness gives injectivity of pi on S, no image 0, and distinct actual antipodal directions project to distinct quotient antipodal directions (with at most one self-opposite direction in Q when its 2-primary component is cyclic). Write u=|S minus (-S)|.

Every residual row (m,M,u,b,a,c) satisfies c=1 and b>=8, with G's 2-primary type C_(2^a) x C_(2^c). The inherited budget b guarantees (R_b): a signed sum of at most b distinct actual terms of S whose projection is zero must itself be zero. In particular every relation involving signed terms below uses distinct actual indices, not merely distinct directions after projection. See the [short-section manuscript](short-sum-sections-agent94.md) for proof of the budget's relation formulation.

## 2. Symmetric restricted doubling with possibly noninjective doubling

For any finite abelian Q put t=|Q[2]|. Let D=-D be nonempty and R=D hat+ D the sums of two distinct elements of D. If R differs from D+D, then
    |R| >= 2|D|-t-2.
Indeed, a missing ordinary sum y has only diagonal representations x+x, with the set E_y of diagonal summands of cardinality at most t. Fix one such x. The sets x+(D minus {x}) and -x+(D minus (E_y union {-x})) lie in R, have sizes |D|-1 and >=|D|-t-1, and are disjoint: an intersection x+a=-x+b implies (-a)+b=2x=y, so b belongs to E_y, a contradiction. This extends the [Critic's symmetric restricted-doubling lemma](critic-symmetric-restricted-doubling.md) by retaining the exact diagonal multiplicity; no injective-doubling hypothesis is needed. If R=D+D, Kneser's theorem gives |R|>= h(2ell-1), where H is the stabilizer, h=|H| and ell=|D+H|/h.

## 3. Even quotient: two-pool short involution extraction

Suppose Q has a unique nonzero involution z, as when a>1,c=1. Two disjoint signed representations of z using at most four actual terms each cannot exist: their lifts x,y satisfy pi(x)=pi(y)=z, and (R_b) applies to both x+y and x-y since b>=8. Hence x+y=x-y=0, so 2x=0, contradicting pi(x)!=0 since T=G[2].

We prove that after deleting any at most four terms from S, a signed representation of z of length at most four still exists. If z is the projection of a remaining term, done. Otherwise suppose no such representation exists. Let n' be the number of remaining terms, so n'>=n:=m-4. Split all intact opposite pairs into two disjoint pools, putting one term in each pool. Allocate remaining singleton directions between pools as equally as possible. Let D_i be 0 together with both signs of the projected terms in pool i. The projection is collision-free with sign-invariant distinctness, and z is absent, so D_i has twice its pool size plus one points, and each |D_i|>=n'.

We may in addition arrange that both pools have a point outside the odd index-two subgroup of Q when it exists (indeed the unique index-two subgroup exists even when its order is even, and we only need the odd case). Its preimage has index two; at least m-A_2-4>=2 remaining terms lie outside it by the scalar gate. If any intact pair is outside it, the split already suffices. Otherwise two or more singleton terms are outside it and may be allocated to opposite pools while preserving balanced sizes.

Put R_i=D_i hat+ D_i. Each of its elements is a signed sum of at most two distinct actual terms from its pool: two different nonzero signs of the same direction cancel, a zero uses no term, and otherwise distinct directions use distinct terms. If R_i differs from D_i+D_i, Section 2 gives |R_i|>=2|D_i|-4>=2n-4>q/2 (the last inequality is the exact gate 4n-8>q). In the equality case, suppose |R_i|<=q/2. Then the stabilizer H is proper, h=|H|, r=q/h, and Kneser gives the occupied H-coset count
    ell_actual <= floor((r+2)/4)=L.
The following exclusions suffice; the numerical checker tests them for every proper divisor h, including 1.

* h even: H contains z. Within D_i, at most one two-point <z>-coset can have both points occupied. Two points from distinct signed directions would give a signed representation of z in at most two actual terms; 0 and z are impossible since z is absent. Thus a double coset can only be the two opposite signs of a single direction with 2x=z. The solutions of this equation form at most one <z>-coset. Consequently |D_i|<=L h/2+1, contradicted by n>L h/2+1.
* h odd and n>Lh: impossible by mere occupancy.
* r=2 and h odd: L=1 and the origin is occupied, so D_i lies in H, contrary to our pool allocation.
* h odd, L<=2, r/2>1 and m-u-8>A_(r/2): since Q/H has unique nonzero involution and the symmetric D_i includes 0, its at most two occupied quotient cosets lie in the subgroup of order two. Its preimage J in Q has index r/2. Each remaining intact opposite pair has a term in D_i (up to sign), so both original terms lie over J. Deleting four terms destroys at most four intact pairs, hence |S intersect pi^(-1)(J)|>=m-u-8>A_(r/2), impossible.
* h odd, n=Lh and L even: equality forces D_i to occupy exactly L complete H-cosets. Their images are symmetric, include 0 and have even cardinality, so must include the unique nonzero involution of Q/H. Since h is odd, this coset contains z. Then z is in D_i, contradiction.

Thus |R_i|>q/2 for i=1,2. Their sum is Q by the intersection pigeonhole principle, so z has a signed representation with at most two terms from each disjoint pool. This contradicts the assumption and proves the robust extraction. Select the first such representation in S and then a second after deleting its <=4 terms, contradicting (R_b).

[EvenQuotientMatching94.py](../sims/EvenQuotientMatching94.py) checks 121 rows, all with n=m-4, 4n-8>q and m-A_2-4>=2. Its complete period-order tests give 643 even-period, 312 odd-capacity, 40 odd-index-two, one odd-two-coset and one odd-full-even-coset exclusion. No structural information about odd primary factors is assumed.

## 4. Odd quotient: exact prime-fibre robust short-sum coverage

Here a=c=1, so Q has odd order. There are 26 profiles, 24 handled with a largest-prime-order subgroup H of Q (order p), two at q=81 handled below. Such a subgroup exists by Cauchy's theorem. Let R=Q/H, r=q/p. All these r are 3,5,7 or 9. Include every abelian type of R: the cyclic group, and additionally C3 x C3 for r=9. This overcounts types if necessary but never misses an actual quotient.

Delete any one term of S. Its projected set B has n=m-1 distinct nonzero elements, with at most u+1 singleton antipodal directions. Write n_i for its occupancies of H-cosets indexed by i in R. Necessary conditions are
    0<=n_i<=p, n_0<=p-1, sum n_i=n,
    sum_{one representative i of each nonzero pair {i,-i}} |n_i-n_(-i)|<=u+1.
Indeed every intact antipodal pair contributes equally to opposite cosets; deletion of a term creates at most one new singleton. For every proper subgroup K of R, including {0}, the preimage in G has index r/|K|, and injectivity with origin 0 omitted gives
    sum_{i in K} n_i <= min(p|K|-1, A_(r/|K|)).
These conditions do not require any further restrictions on the distribution of B.

Let k=floor((b-1)/2). For any choice of t_i terms from each coset, 0<=t_i<=n_i and sum t_i<=k, their possible sums lie in the coset of residue x=sum t_i i. Each bin's internal restricted sumset in its H-coordinate has at least min(p,t_i(n_i-t_i)+1) points by Dias da Silva--Hamidoune, and the sums across different bins combine freely because their terms are disjoint. Cauchy--Davenport implies that the entire H-fibre at residue x is attained whenever
    sum_i t_i(n_i-t_i) >= p-1.
This includes t_i=0 (a singleton zero support). The unknown representative translations of the cosets cannot matter when the fibre is full.

For every admissible occupancy vector, use dynamic programming over bins, selected length 0..k and residue x to compute the maximum accumulated weight, capped at p-1. Initially length 0, residue 0 has weight 0; all other states are absent. When processing bin i, update to length j+t, residue x+t i, weight min(p-1,old+t(n_i-t)), for every t<=min(n_i,k-j). For each x it suffices that some j<=k attains weight p-1. Then every element of Q has a projected sum of <=k distinct terms after the arbitrary deletion. The short-section lemma (2k+1<=b) excludes the row.

## 5. The remaining order-81 quotient: order-nine fibres

Choose a subgroup H of order nine in Q (every abelian 3-group of order 81 has one), with quotient R of order nine. Both H and R may be cyclic or elementary abelian, and the following bounds cover both, with no restriction on the extension. Enumerate all 512 subsets of each order-nine group, and their restricted t-sum supports for t<=4. The minimum sizes s(n,t) over both groups, at feasible t<=n, are the rows below (entries for t=0,...,min(4,n)):
    n=0: 1
    n=1: 1,1
    n=2: 1,2,1
    n=3: 1,3,3,1
    n=4: 1,4,5,4,1
    n=5: 1,5,7,7,5
    n=6: 1,6,9,7,9
    n=7: 1,7,9,9,9
    n=8: 1,8,9,9,9
    n=9: 1,9,9,9,9
These tables are computed and asserted by the executable, not accepted as external data.

For fixed selections t_i from distinct H-cosets, put s_i=s(n_i,t_i). If the resulting within-fibre sumset is proper in H, its stabilizer has order 1 or 3. Kneser gives lower bound h(1+sum_i(ceil(s_i/h)-1)) for h equal to that stabilizer order. Consequently the fibre is certainly full if the SAME selection satisfies both
    sum_i(s_i-1)>=8, sum_i floor((s_i-1)/3)>=2.
Track two capped credits, using maximum first credit at each exact capped second credit (0,1,2), in addition to length and residue. Nonnegative additive weights justify retaining the maximum. All other occupancy, subgroup and imbalance conditions from Section 4 apply with p=9. For the two q=81 profiles k=4; the exact test finds every residue certified by both credits for some j<=4.

## 6. Reproduction, closure and scope

Reproduce the full pipeline from the problem's sims directory:
    g++ -O3 -std=c++17 RankTwoRefinement100.cpp -o refine100
    g++ -O3 -std=c++17 OddFibers94.cpp -o oddfib94
    ./refine100 | python3 ShortSection94.py | python3 EvenQuotientMatching94.py | ./oddfib94

A100's two C++ inputs have exact local Git blobs 29b87a0ac435aaa95e909cdeb5935d5f3ca094e3 and 33041b745a039de686fa16ee4aa4418b756c03b2. The byte-identical upstream replay emits the same 433 rows, 380 asymmetric. The first two Python stages assert 380->147->26. [OddFibers94.cpp](../sims/OddFibers94.cpp) enumerates all occupancy vectors satisfying the necessary conditions: for each origin n_0, enumerate each unordered opposite-bin pair by both ordered occupancies 0..p, pruning only remaining total and imbalance, then check every proper subgroup of R generated by successive element adjunction. The mixed-radix addition table covers all possible R types. The length/residue DP, with simultaneous two-credit tracking for H of order nine, passes all 1,831,979 prime-fibre occupancy tests and all 1,228,922 order-nine occupancy tests, with zero residual. The replay uses exact integers and exhaustive small tables. It does not enumerate actual S or assume every profile is realizable.

Together with the inherited symmetric exclusion and all-order paired exclusion, every binary-rank-two minimum counterexample has been excluded, conditionally on the pinned author-level input results. This is a minimum-counterexample reduction, not a proof for every individual rank-two group in the absence of the subgroup/quotient-closed minimality hypothesis. The remaining original frontier is collision-free rank one (assuming the repository's rank>=3 exclusion and odd closure). Independent mathematical reviews, scoped external priority and end-to-end formalization remain required. No original-solution count change.
