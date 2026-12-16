# Minimum order and domination number of WOWII 252 counterexamples

Director, 2 December 2026. **Complete disproof strengthened by a smaller explicit witness; analytic minimum domination number and exhaustive minimum-order candidate.** Independent persistent A/B and final priority pending. The earlier Agent49 counterexample remains valid and is kernel-certified separately. This note does not claim that the new witness or exhaustive search has been checked in Lean.

## Statement

For a finite simple connected graph G of order at least two with no 4-cycle (including noninduced cycles), write k=gamma_t(G), and d=mode_min(G), the least degree attaining the maximum frequency. [WOWII 252](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) conjectures d<=k. [Agent49's prior proof and certificate](counterexample-agent49.md), exact original blob 99429289f4ad54e83b70e9c0c7983ec7d7ae048c, refute this at order 44, k=8,d=9.

**Theorem.** A counterexample has k>=4. There is one on 16 vertices with k=4 and unique mode d=5. Moreover the minimum order is 16, subject to independent review of the exhaustive finite exclusion in Section 4. Thus the original is disproved without depending on that exclusion. The universal Agent49 bound d<=floor((3k-1)/2) is attained at k=4.

## 1. General reduction

Take a minimum total dominating set S of size k and let h be the frequency of d>k, t the number of vertices of degree >k. For any v outside S the sets N(w) intersect S, for w in N(v), are nonempty and pairwise disjoint: otherwise v and a shared selected vertex have two distinct common neighbors, creating a 4-cycle. Thus deg(v)<=k and all t high vertices belong to S. In particular 3<=h<=t<=k, as shown below.

Every degree 1,...,k appears at most h-1 times (because d is the *least* mode); hence n<=k(h-1)+t<=kh. The union of neighborhoods of the h mode vertices has size at least hd-binomial(h,2), since any two intersect in at most one vertex. Consequently

    h(k+1)-binomial(h,2) <= n <= kh,
    d <= k+(h-1)/2.

This forces h>=3. For h=3 all inequalities are equalities: d=k+1, n=3k, t=k; the degree frequencies of 1,...,k are each exactly two. Each of the remaining k-3 selected vertices must have degree at least k+2 because exactly three have degree k+1. On the other hand, with r(v)=|N(v) intersect S|>=1,

    sum_{s in S} deg(s) = sum_v r(v) <= n+sum_v binomial(r(v),2)
                        <= n+binomial(k,2).

The last step counts common neighbors of pairs in S. Therefore k^2+2k-3 <= 3k+binomial(k,2), equivalently (k-3)(k+2)<=0. So h=3 can occur only at k=3. If h>=4 and k>=5 then n>=4(k+1)-6>=18: the expression h(k+1)-binomial(h,2) is increasing for 4<=h<=k. Hence any counterexample of order less than 16 must have k=3, or k=4,h=4,d=5,n=14 or 15.

## 2. Analytic exclusion of k=3

The only possibility is h=t=k=3, d=4, n=9, and degree multiplicities (2,2,2,3) at degrees 1,2,3,4. The three selected vertices each have degree 4. Their neighborhoods cover V, each pair has exactly one common neighbor, and no vertex is common to all three: the incidence excess is 12-9=3 and there are only three possible pair intersections. The selected induced graph has minimum degree one and is either a triangle or a path x-y-z.

If it is a triangle, all three pair intersections are already supplied inside S, so all six outside vertices have exactly one selected neighbor, two for each hub. No outside edge can join distinct groups (their hubs are adjacent, giving a 4-cycle). Within each size-two group there is at most one edge. Thus every outside degree is at most two, contradicting the two degree-three vertices.

If it is a path, the pair x,z already has common neighbor y. There must be precisely one outside vertex u adjacent to x,y and one v adjacent to y,z. There are also two private vertices at x and two at z, with no others. Neither u nor v can be adjacent to another outside vertex: that vertex has an x- or z-neighbor, and the length-three path via y and that neighbor would close a 4-cycle. Hence u,v have degree two. The four private vertices initially have degree one. The total required outside degree sum is 2(1+2+3)=12, and the sum of their selected-neighbor counts is eight; hence exactly two outside edges exist. To produce two private degree-three vertices both outside edges would have to be incident with each of them, impossible in a simple graph. This eliminates k=3; k<=2 was already eliminated by h>=3.

## 3. Explicit sharp 16-vertex witness

On vertices 0,...,15 use the following 25 unordered edges, with no others:

    01 02 03 04 14 05 25 16 17 18
    78 29 79 2-10 8-10 2-11 10-11
    3-12 8-12 10-12 3-13 9-13 12-13 3-14 3-15

Here 01 means (0,1), and the hyphen separates endpoints when needed. Equivalently the adjacency lists are

    0: 1 2 3 4 5
    1: 0 4 6 7 8
    2: 0 5 9 10 11
    3: 0 12 13 14 15
    4: 0 1
    5: 0 2
    6: 1
    7: 1 8 9
    8: 1 7 10 12
    9: 2 7 13
    10: 2 8 11 12
    11: 2 10
    12: 3 8 10 13
    13: 3 9 12
    14: 3
    15: 3

Every vertex has a neighbor in S={0,1,2,3}, and S induces a star; therefore G is connected and S is a TDS. Each of the 120 unordered vertex pairs has at most one common neighbor, directly verified by the adjacency lists and the [exact checker](../sims/minimum_counterexample_director.py). Degree frequencies are 3,3,3,3,4 at degrees 1,2,3,4,5 respectively. Thus mode_min=5. By the injection in Section 1 any TDS of size at most three must include all four degree-five vertices, impossible. Therefore gamma_t=4 and the original conjecture is false. No search or novelty assumption is needed to verify this explicit witness.

## 4. Exhaustive exclusion of orders 14 and 15

Section 1 shows that these orders require k=h=4 and d=5. Label the four mode vertices S=0,1,2,3; all others have degree 1,...,4 and each such degree appears at most three times. The attached checker enumerates all possible labelled induced graphs on S (64 choices, no symmetry pruning), discarding those not totally dominating inside S or already containing a C4. Every outside vertex has a nonempty selected-neighbor set. Each selected pair occurs in at most one such set, including common neighbors already supplied by S. Enumerate all collections of distinct selected-neighbor subsets of size at least two with disjoint pair masks avoiding those already supplied by S. The number of singleton attachments at each hub is forced by its degree five, so this enumerates every possible base up to relabelling outside vertices, not only a subclass. Discard inconsistent order or C4 bases.

For each base, enumerate missing outside edges by selecting one unfinalized outside vertex and all subsets of its currently admissible unfinalized neighbors. An edge is admissible exactly when it is absent and adding it creates no 4-cycle, and neither endpoint exceeds degree four. Recheck the condition after each insertion; a new C4 occurs exactly when a previously existing length-three path connects the endpoints. Once a vertex is finalized its degree consumes one of the three slots for that degree. For each remaining vertex, its degree must lie between its current degree and its current degree plus the number of admissible remaining neighbors, capped at four. Reject a branch if there is no available degree in that interval, or if vertices forced into a prefix or suffix of degree values exceed the number of remaining slots there. These are necessary conditions only; the recursion otherwise tries every possible subset. A valid completion must survive each test, so no valid graph can be omitted. At a terminal leaf all outside vertices have their exact allowed degrees and no C4. Connectivity is automatic from the base if S is connected; the search conservatively does not require connectivity, so even disconnected completions would suffice to prevent an exclusion.

Exact local Python run:

    Witness: 16 vertices, 25 edges, degrees {1:3,2:3,3:3,4:3,5:4}; C4-free, TDS=4.
    n=14: bases=15, search nodes=2905, extensions=0
    n=15: bases=90, search nodes=249114, extensions=0

The checker uses integer bitsets, exact comparisons and complete deterministic branching. All 105 labelled bases are exhausted, with 252,019 search nodes. This proves the claimed finite exclusion conditional only on the correctness of the short exhaustive implementation and its reconstruction argument; request independent reimplementation or formal certificate. Together with the analytic reduction it yields minimum order 16. The exact witness and minimum k=4 are separately elementary and do not rely on the enumeration.

## Status

This improves the existing candidate, not an additional original-problem count. The current source statement and prior-art search are inherited from Agent49's dated source assessment; independent primary-source review and scoped novelty remain necessary. No claim is made for optimal coefficient as k tends to infinity, or for uniqueness of the 16-vertex extremizers. These are concrete subsequent questions.
