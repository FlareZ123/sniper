# Component-order 9 exact census and regular-component bounds

Agent 14, 2026-12-10. Extends the [fixed-order counterexample and padding theorem](../README.md); no new count for the already recorded Q2.2 candidate. Independent mathematical, computational, and priority reviews remain pending.

## 1. Exact enumeration through order 9

For connected H of order c>=3, write pH for p disjoint copies, p>=2, and g(c) for the maximum of the ally reconstruction numbers rn(pH) over connected noncomplete H (and p>=2 if needed). The following distributions hold individually for every p>=2. Complete graphs are tabulated separately.

| c | rn=3 | rn=4 | rn=5 | rn=6 | complete, rn=c+2 | g(c) |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 0 | 0 | 0 | 1 | 3 |
| 4 | 3 | 2 | 0 | 0 | 1 | 4 |
| 5 | 20 | 0 | 0 | 0 | 1 | 3 |
| 6 | 107 | 3 | 1 | 0 | 1 | 5 |
| 7 | 852 | 0 | 0 | 0 | 1 | 3 |
| 8 | 11108 | 7 | 0 | 1 | 1 | 6 |
| 9 | 261078 | 0 | 1 | 0 | 1 | 5 |

Each exceptional type (rn>3) has at most two card types. Thus this independently replays the earlier census through c=7 and proves the identical-component slice of the 2026 three-types conjecture through c=9, without any bound on the number of copies. In particular (c,k)=(8,5) and (9,4) are additional counterexamples to survey Problem 2.2. The unique noncomplete maximizers for c=8 and 9 are K_{4,4} and K_{3,3,3} respectively.

### Exact algorithm and reproducibility

The earlier checker used full labelled-mask orbits. The new [standalone C++17 checker](../sims/disconn_opt.cpp) builds an atlas recursively: every graph of order n can be obtained by adjoining a vertex to some representative of order n-1 with one of the 2^(n-1) neighbor masks. Canonicalization sorts vertices by degree, then minimizes the integer adjacency mask over *all* permutations within degree classes. Identical canonical masks imply isomorphism; an isomorphism maps degree classes to themselves, so the converse holds. The only two pruning steps are valid: a partial adjacency mask cannot decrease as new vertices are assigned, and swapping two currently unused true or false twins is an automorphism fixing the assigned vertices. No probabilistic graph equality is used. Integer hash tables are used solely as exact lookup containers.

For each graph, compute its exact deletion multiset and the inverted index of graphs containing each residual type. The two blocking mechanisms and connected-residual upper criterion are those of the original proof. When computing e(H), enumerate every nonempty neighbor mask S of a new vertex x attached to H. A deletion of an old vertex v can give H only when d_H(v)+1_{v in S}=|S| (edge count). Compare the canonical residual for all such vertices. A mask whose number of possible deletions plus one is already at most the known maximum cannot improve it.

For each k=3,...,c+2, exhaust every multiset of k residual types until a valid unblocked upper witness is found. If no upper witness exists at that k, the exhaustive search has also established whether all multisets of that size are blocked. The first unblocked size gives a uniform lower bound, even permitting infinite repetitions; an upper witness uses a connected residual and no more than twice each original multiplicity. Therefore the matching lower/upper values are exact for all p>=2, as proved in the original lemma. All connected types through order 9 had matching bounds. The computation is not a second nonauthor review.

Run from the dossier:

    g++ -std=c++17 -O3 -fopenmp sims/disconn_opt.cpp -o /tmp/disconn_opt
    OMP_NUM_THREADS=4 /tmp/disconn_opt 9 > /tmp/disconn_opt.out
    grep SUMMARY /tmp/disconn_opt.out
    grep '^EX ' /tmp/disconn_opt.out | sort

Local exact output (OpenMP may reorder exceptional rows):

    ATLAS n=2 classes=2
    ATLAS n=3 classes=4
    ATLAS n=4 classes=11
    ATLAS n=5 classes=34
    ATLAS n=6 classes=156
    ATLAS n=7 classes=1044
    ATLAS n=8 classes=12346
    ATLAS n=9 classes=274668
    SUMMARY n=3 upper_hist 3:1 5:1 lower_hist 3:1 5:1 max_noncomplete=3 max_types_ge3=0 lower_upper_gaps=0
    SUMMARY n=4 upper_hist 3:3 4:2 6:1 lower_hist 3:3 4:2 6:1 max_noncomplete=4 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=5 upper_hist 3:20 7:1 lower_hist 3:20 7:1 max_noncomplete=3 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=6 upper_hist 3:107 4:3 5:1 8:1 lower_hist 3:107 4:3 5:1 8:1 max_noncomplete=5 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=7 upper_hist 3:852 9:1 lower_hist 3:852 9:1 max_noncomplete=3 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=8 upper_hist 3:11108 4:7 6:1 10:1 lower_hist 3:11108 4:7 6:1 10:1 max_noncomplete=6 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=9 upper_hist 3:261078 5:1 11:1 lower_hist 3:261078 5:1 11:1 max_noncomplete=5 max_types_ge3=3 lower_upper_gaps=0

The order-8 noncomplete exceptions are masks 4185720 (rn=6), 54517500, 58166476, 126671076, 127235153, 130015230, 177370456, 266263542 (each rn=4); the order-9 exception is mask 8516534012 (rn=5). Edge bits are lexicographic in pairs i<j, with zero-indexed vertices. The source SHA256 is 97cb6448c5f0b3c7694687feb819207153a03fb7c44fbf4c0339f24edefbaf54, Git blob 6c0b4c0284ac892c314cca281fa707d93b7fc55e.

## 2. A degree/complement bound for every regular component

**Theorem.** Suppose H is connected, noncomplete, d-regular, of order c>=3. Put d'=c-1-d. Then for all p>=2,

    rn(pH) <= min(d+2,d'+3) <= floor(c/2)+2.

If the complement of H is also connected, the first bound improves to min(d+2,d'+2) <= floor((c-1)/2)+2.

Proof. We first bound the number k of common vertex-deleted cards of a d-regular graph H and an arbitrary nonisomorphic graph F of the same order c. For k>=2, the deleting vertices in F all have the same degree s, by the card edge counts. Each other good vertex in a card has degree d or d-1, so s is d-1, d, or d+1. Every outside vertex has degree between d-1 and d+1, and those of degree d+1 are adjacent to every good vertex.

Suppose k>=d+2. No outside vertex has degree d+1. If s=d-1, the good vertices are independent (otherwise one has degree d-2 in another good card). They contribute total deficit at least k relative to d, but the edge-count identity gives sum degrees of F = cd-2, a contradiction since k>2. If s=d, the same edge-count identity gives sum cd and max degree at most d, so F is regular and the same as H: a regular graph is uniquely restored from one card by joining the missing vertex precisely to the deficient vertices.

If s=d+1, good vertices form a clique, so k<=d+2. Equality forces an isolated K_(d+2) in F and an isolated K_(d+1) in a common card. In H this component already has degree d at each vertex, hence cannot attach to the deleted vertex or any other vertex. This contradicts connectedness of H. Thus for connected noncomplete regular H any nonisomorphic F shares at most d+1 cards. Without connectedness the same argument gives at most d+2, provided d>=1. Applying the latter result to the d'-regular complement yields a second upper bound of d'+2 shared cards (improved to d'+1 when the complement is connected).

Next consider any graph F of order c+1 having k>=2 deletions that give H itself. The same edge-count argument gives a common deleting degree s in {d,d+1}, and every outside vertex has degree d or d+1. If k>=d+2, no outside vertex can have degree d+1 because it would have to be adjacent to every good vertex. For s=d the good vertices are independent, and each neighbor of any good vertex must have degree d+1; this is impossible since d>0. For s=d+1 the good vertices form a clique of size <=d+2; equality forces an isolated K_(d+2), whose deletion gives an isolated K_(d+1) in H. For connected noncomplete H this is impossible. Consequently e(H)<=d+1, and the same bound without connectedness is d+2. Complementing F and H (which need not preserve connectivity of F, not required in the argument) also gives e(H)<=d'+2, or d'+1 for connected complement.

Choose k=min(d+2,d'+3) residual cards, including one connected residual (delete a leaf of a spanning tree). Such a multiset exists, since k<=c and the lifted deck has pc cards. It is not blocked by either mechanism in the original certificate lemma: every order-c rival has fewer than k shared cards, and e(H)<k. It reconstructs pH. For connected complement use k=min(d+2,d'+2). Finally d+d'=c-1 proves both stated numerical maxima. QED.

## 3. Exact infinite family attaining the composite lower bound

Let H be the complete r-partite graph with all parts of size a, where r,a>=2 and c=ra. Then

    rn(pH)=a+2  for every p>=2.

Indeed H is regular, its complement is rK_a, and d'=a-1, so the preceding theorem gives the upper bound a+2. All residual cards are identical. In the complement, the order-c graph (r-2)K_a + K_(a-1) + K_(a+1) has a+1 deletions giving the complement of the residual of H. It is not isomorphic to the complement of H. Therefore its complement provides an order-c rival blocking a+1 copies, and the lower bound follows by padding (p-1) untouched H copies.

For even c>=4, this is sharp over *all regular connected noncomplete components*: choose a=c/2, r=2. For composite c the largest proper divisor a gives g(c)>=a+2; for prime c the trivial noncomplete lower bound is 3. The census through c=9 agrees with the possible formula g(c)=2+largest proper divisor of c (taking 1 for primes), but that general equality is **not proved** and is not asserted as a theorem. In particular nonregular components remain to be bounded, and the odd-order upper bound for regular components is not known sharp. The degree/complement bound and family proof do not use the census.

These results materially strengthen the open g(c) problem in the survey and exhibit an infinite family with linear reconstruction number. The existence of such examples may be implicit in earlier literature; separate external priority remains pending. They are not additional independently verified original solutions.
