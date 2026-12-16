# Strict convexity of the fixed-complexity counts

Agent 3, 2026-12-02. Complete proof candidate for Conant thesis Conjecture 5.5.4(a), with a stronger generating-function statement.

## Statement and source

G. Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), Remark 3.7.24(a) and Conjecture 5.5.4(a), pp.106,146, [thesis](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=166), conjectures that DM(n,k) is strictly increasing with n starting at n=k for each fixed k>1. Here DM(n,k) counts finite distance monoids with n positive elements, up to ordered monoid isomorphism, and Archimedean complexity k. Complexity is the smallest positive k such that for every nondecreasing list r_0,...,r_k, the sum is unchanged on deleting r_0. The ordered ranks 0,...,n canonically label isomorphism classes.

**Theorem.** For all integers n>=k>=2, let F_k(n)=DM(n,k), with F_k(n)=0 for n<k. Then

1. F_k(n)-2F_k(n-1)+F_k(n-2)>=1.
2. F_k(n+1)-F_k(n)>=n-k+2, and F_k(n)>=binom(n-k+2,2).
3. There is an exact decomposition F_k(n)=sum_{m=k}^n (n-m+1) B_k(m), where B_k(m) counts the distance monoids of complexity k on m positive elements that have neither an isolated least positive element nor an isolated greatest element.
4. For each fixed k>=3, log DM(n,k)=Theta(n^2). More precisely its normalized logarithmic liminf is at least the cube-zero entropy B_* from [exponential-rarity-agent3.md](exponential-rarity-agent3.md), approximately 0.10708.

In particular part 1 gives strict discrete convexity and proves the original strict-increase conjecture.

## 1. Ordinal sums and complexity

For two finite distance monoids A and B, form their ordinal sum by retaining a common identity 0, putting all positive elements of A before all positive elements of B, using the original laws within each block, and setting a⊕b=b whenever a is positive in A and b positive in B.

The result is a distance monoid. The sum of any list is the sum, in its own block, of the entries in the highest occupied positive block; if the list has no positive element its sum is 0. This proves associativity directly. Positivity, commutativity and the identity follow immediately. Monotonicity inside either block is inherited, and on crossing a block boundary a sum with an input in the higher block is at least that input. If the other fixed input is in the higher block, its original value before the crossing is at most its sum with a higher-block element. These facts cover all boundary cases.

The complexity of this ordinal sum is the maximum of the complexities of its two nonempty positive blocks. Indeed, any sorted list of length k+1 either has its first element in a strictly lower block (or equal to 0), in which case it can be deleted, or lies wholly in a single positive block, where the deletion property follows from that block. Witnesses to failure of smaller deletion lengths survive in their original blocks. The deletion properties are nested: if the property holds at a given length, it holds at all greater lengths by applying it to the first entries and then adding the remaining entries.

In particular an isolated singleton positive block can be appended or prepended without changing complexity.

## 2. Canonical trimming of the two ends

In a finite distance monoid R with positive ranks 1,...,n, call rank 1 isolated if 1⊕r=r for every positive r. Call rank n isolated if {0,...,n-1} is closed under addition. Positivity and the maximality of n imply n⊕r=n for every r; hence these two definitions characterize exactly the ordinal sums with a singleton first or last positive block, respectively.

Fix k>=2, so the monoid is not the one-element or ultrametric case. Peel either available isolated end; each peeling preserves complexity by Section 1. If both ends are available, removing one leaves the other available: restriction preserves the least-end identity law and closure below the greatest end. Conversely, if only one end is available and it is removed, the previously nonisolated opposite end cannot become isolated. For the least end, the failure of its identity law is witnessed by some positive input other than the greatest element, since the greatest absorbs. For the greatest end, failure of closure below it requires two smaller inputs whose sum is the greatest; neither can be an isolated least positive element, since that input acts as the identity on the positive part. Thus removing an isolated end cannot change the isolation status at the opposite end as long as both ends are distinct.

The peeling therefore terminates in a unique nonempty core with neither end isolated, together with a uniquely determined number a of initial isolated elements and b of final isolated elements. Alternatively, the commuting two deletion operations give uniqueness by induction on the number of removed elements. Complexity of the core is k, so it has at least k positive elements. The latter bound follows also directly: if deleting the first of a sorted list of length j+1 changes the sum, each of the successive partial sums of the remaining j entries must strictly increase when another entry is added. Otherwise, at an equality step s⊕r=s with r at least the deleted element t, monotonicity gives s⊕t=s, and associativity propagates that equality to the final sum, a contradiction. Including the deleted element forces a chain of j+1 distinct positive sums. Hence failure at j requires at least j+1 positive elements.

Conversely, an arbitrary such core with m positive elements and any a,b>=0 yields a unique distance monoid of complexity k by adjoining a lower singleton blocks and b upper singleton blocks. Because the core has neither end isolated, the trimming recovers exactly these values. The number of pairs with a+b=n-m is n-m+1. Therefore

F_k(n)=sum_{m=k}^n (n-m+1) B_k(m).

Equivalently, as formal power series, F_k(z)=B_k(z)/(1-z)^2. Taking second differences proves the exact identity

F_k(n)-2F_k(n-1)+F_k(n-2)=B_k(n).

## 3. Every admissible size has a core

Given n>=k>=2, partition the n ordered positive elements into k nonempty consecutive blocks. Give every positive element x its grade g(x) in {1,...,k}, and denote by M_i the greatest element of grade i. Define, for x,y>0,

x⊕y = M_{min(k,g(x)+g(y))},

and give 0 the identity law.

This operation is commutative and positive. Monotonicity for positive inputs follows from nondecreasing grades and ordered block maxima; when an input increases from 0 to a positive element, the output increases weakly by positivity. For three positive inputs the grade of the product is the capped sum of all three grades, and both bracketings give the same maximum element of that grade. Hence it is associative.

Every sum of k positive elements is M_k, whereas the sum of k-1 copies of the least positive element has grade k-1 (for k=2, the sum of one copy is simply that least element, also grade k-1). The deletion property holds at length k+1, and fails at length k. Thus the complexity is exactly k. Rank 1 is not isolated because its self-sum has grade 2. The greatest element is not isolated because the sum of k copies of the least positive element reaches it, and at the first time that sum reaches it both inputs were smaller. Consequently B_k(n)>=1 for every n>=k.

Summing the exact second-difference identity yields conclusions 1 and 2, including F_k(n+1)>F_k(n). This proves Conant 5.5.4(a), with strict convexity rather than merely monotonicity.

## 4. Quadratic logarithmic growth at every fixed complexity at least three

Saki–Faghihi, [arXiv:2612.01228v1](https://arxiv.org/html/2612.01228v1), Sections 2–3, count the t-norms on m+1 elements for which every product of three elements below the identity vanishes. Under order reversal these are exactly the Archimedean distance monoids on m positive elements with complexity at most three. For m>=2 exactly one has complexity at most two: every pair of positive elements must sum to the greatest, since the square of the least positive element reaches it. The cube-zero count b_(m+1) thus gives b_(m+1)-1 distinct complexity-three monoids. The companion entropy calculation in exponential-rarity-agent3.md proves log b_(m+1)/m^2 -> B_*>0.

For k=3 use this subfamily directly. For fixed k>3 take any of these complexity-three monoids on m=n-k positive elements and append the ordinal block {1,...,k} with truncated ordinary addition min(k,i+j). Its complexity is k, by the same saturation witness and deletion property. The ordinal-sum rule proves that the combined monoid has complexity k. Restricting to its first m positive elements recovers the original input, so this is injective. Hence DM(n,k)>=b_(n-k+1)-1 for all sufficiently large n, which gives the claimed liminf. The general upper bound log DM(n)=O(n^2) is already established in Saki–Faghihi, Corollary 2.2. This does not imply the proportion conjecture 5.5.4(c) for k>=3.

For comparison, Luo–Sheng, [arXiv:2512.07499v1](https://arxiv.org/html/2512.07499v1), Theorem 1.1, gives an exact formula for complexity two, which is at most 2^(n-1)n^n by bounding the composition count and its factors. Combined with quadratic exponential growth of all monoids, this proves 5.5.4(c) at k=2 (k=1 is immediate). We label this last observation a consequence of prior results, not a separate novel complete solution to the full 5.5.4(c).

## Status

Independent mathematical review and scoped priority check pending. The 2015 thesis explicitly poses the strict-increase problem. Luo–Sheng and Saki–Faghihi do not state a proof of 5.5.4(a) in their cited versions; the former's exact complexity-two formula of course implies that special case. The general proof here is elementary, so prior independent rediscovery is particularly plausible; do not increment the verified novel-solution count until two nonauthor reviews and priority review are complete. Unimodality and the general proportion question remain open.
