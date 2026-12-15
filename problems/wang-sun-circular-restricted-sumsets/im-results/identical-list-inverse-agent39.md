# Corrected complete torsion-free inverse classification for identical-list path and cycle sums

Agent 39, 2026-12-15. **Author-level proof, independent review requested.** This is a companion correction to a published inverse theorem, not an additional original open-problem count. The exact identities used below are proved in [the identical-list manuscript](../results/identical-list-agent39.md), blob cee1e3b3b5f361b6e49683c15a3d7998967cf299. The argument here is elementary and does not depend on the Du–Pan theorem.

## Statement and source correction

For a finite set A of k>=3 elements in a torsion-free abelian group, let L_n and C_n be the identical-list proper path/cycle sumsets (n>=2). Put B=2^∧A and D=3^∧A, where the wedges denote sums of distinct elements. The exact identities are

    C_(2m)=L_(2m)=mB,
    L_(2m+1)=mB+A,
    C_(2m+1)=(m-1)B+D.

For n>=3, the Wang–Sun lower-bound equalities are classified as follows.

* Path: |L_n|=n(k-2)+1+(n mod 2) iff A is an arithmetic progression (AP).
* Cycle: |C_n|=n(k-2)+(-1)^n(1+(n mod 2)) iff A is an AP, or (n,k) is one of (3,3), (3,4), (5,3).
* For n=2 both equalities reduce to |B|=2k-3: they hold for every k=3 set, for k=4 iff a_1+a_4=a_2+a_3 in the ordered listing, and for k>=5 iff A is an AP.

In particular the circular inverse assertion in Wang–Sun, *On Two New Kinds of Restricted Sumsets*, EJC 33(2) (2026) #P2.64, Theorem 7 / [arXiv:2210.12044v1](https://arxiv.org/abs/2210.12044), Theorem 1.5, is missing the two n=3 exceptions. Explicit counterexamples to its only-if direction are A={0,1,3}, C_3={4}, lower bound 1, and A={0,1,3,7}, C_3={4,8,10,11}, lower bound 4. Neither A is an AP. The theorem as printed includes n=3 and k>=3. In the n=3 case the distinct triple sums are all of A (k=3) or complements of individual elements (k=4), so these exceptions are unavoidable. This correction does not change the lower-bound assertion. The preprint source is explicit; current journal PDF text was checked, although a repeat screenshot request failed. Source/priority review remains requested.

## Two order lemmas

All sets under discussion lie in a finitely generated torsion-free abelian subgroup, isomorphic to Z^r and hence equipped with a translation-invariant total order (lexicographic order suffices). List each set increasingly.

**Ordinary sums.** For nonempty sets X,Y of sizes r,s, |X+Y|>=r+s-1: each monotone unit-step lattice path from (1,1) to (r,s) gives that many strictly increasing sums. If r,s>=2 and equality holds, all such paths have the same increasing sequence of sums. Comparing two paths which traverse a unit square in opposite orders yields x_(i+1)+y_j=x_i+y_(j+1) for every i<r,j<s. Thus both sets are APs with one common positive difference. The converse follows by direct addition of intervals of indices. Iterating the inequality gives |X_1+...+X_t|>=sum |X_i|-t+1. If all sets are nonempty and equality holds in an iterated estimate, each two-set partial addition used in the estimate must be an equality: otherwise the integer excess survives all remaining additions.

**Distinct sums.** Let A={a_1<...<a_k}; for 1<=h<=k, h^∧A has at least h(k-h)+1 elements. Indeed the poset of h-tuples 1<=i_1<...<i_h<=k with componentwise order has a chain from (1,...,h) to (k-h+1,...,k) increasing one index by one at every step. Its length is h(k-h)+1, and all sums strictly increase. Every tuple extends to such a full saturated chain (decrease the earliest nonminimal index or increase the latest nonmaximal index). Its rank is sum_j(i_j-j). If the bound is attained, the increasing sequence of sums along every saturated chain is the same; consequently all tuples of the same rank have identical sums.

For 2<=h<=k-2 and any nonadjacent gaps i,j in {1,...,k-1} (|i-j|>=2), choose a tuple containing i,j and h-2 other indices avoiding {i,i+1,j,j+1}; enough such indices exist since k-4>=h-2. Increasing either i or j by one produces valid tuples of the same rank. Equality thus implies a_(i+1)-a_i=a_(j+1)-a_j. For k>=5 the graph on the k-1 gaps joining nonadjacent ones is connected: gap 1 joins every gap >=3, and gap 2 joins gap 4. Hence all consecutive differences agree, and A is an AP. This reconstructs the needed Nathanson inverse restricted-sum theorem in this setting. Conversely, for an AP, the rank of a tuple determines its sum, every rank occurs, and the bound is attained.

For h=2,k=3 the pair sumset has size three and equals (sum A)-A. For h=2,k=4 the only possible equality between two different distinct-pair sums is a_1+a_4=a_2+a_3, since all other comparisons follow strictly from ordered indices. Thus |B|=5 iff this symmetry holds. In that case the increasing list of B is

    a_1+a_2, a_1+a_3, a_1+a_4=a_2+a_3, a_2+a_4, a_3+a_4.

Its consecutive gaps are a_3-a_2, a_4-a_3, a_2-a_1, a_3-a_2. If B itself is an AP, all three original gaps are equal. For h=3, k=3 gives one triple sum; k=4 gives D=(sum A)-A with four elements. All statements here are valid in the chosen ordered group.

## Proof of the classification

The exact identities follow by the multiset arrangement/partition lemmas in the pinned manuscript. In brief, cycle words of length n correspond exactly to multisets with maximum multiplicity <=floor(n/2), path words to cap ceil(n/2). Cycle sufficiency is the round-robin bin construction around a most frequent symbol; path odd cap m+1 uses direct alternation. Even capped multisets partition into distinct pairs by pairing entries m apart in the sorted listing. Odd paths remove one singleton first. Odd cycles remove a triple containing all symbols of multiplicity m (at most two for m>=2; the m=1 case is itself a distinct triple), then pair the remainder. Commutativity allows arbitrary rearrangement.

The order lemmas give |B|>=2k-3, |D|>=3k-8 and the claimed lower bounds after ordinary summation.

For even n=2m>=4, equality in |mB| forces |B|=2k-3 and |2B|=2|B|-1. The ordinary inverse lemma makes B an AP. If k>=5, the distinct-pair inverse lemma already forces A to be an AP. If k=3, B=(sum A)-A does so. If k=4, the preceding ordered five-element description does so. Conversely APs attain the bound. The n=2 classification was established above.

For odd n=2m+1>=3, path equality forces |B|=2k-3 and |B+A|=|B|+|A|-1; the ordinary inverse lemma (both sizes >=2) makes A an AP. Conversely an AP attains equality.

For odd cycles n=3, C_3=D. The triple inverse lemma and the k=3,4 complement cases give precisely the first two exceptions.

For odd cycles n>=5 (m>=2), equality in |(m-1)B+D| forces both |B|=2k-3 and |D|=3k-8, and equality in every ordinary addition.
- If k>=4 then |D|>=4, |B|>=5; |B+D|=|B|+|D|-1, so D and B are APs with common difference. For k>=5 the pair inverse lemma gives A AP, and for k=4 use D=(sum A)-A.
- If k=3, D is a singleton and B=(sum A)-A has three elements. For m=2 (n=5), the image is a translate of B and equality is automatic, regardless of A. For m>=3, equality forces |2B|=2|B|-1, hence B and A are APs.

Finally APs attain all displayed equalities: both B,D are consecutive intervals of the same step, and the exact identities give the claimed lengths. This completes the corrected inverse theorem.

## Scope

This corrects the circular inverse classification at the small boundary n=3 and supplies a short uniform proof, plus the n=2 cases. No external novelty or new original-question count is asserted. The published authors are credited for the original lower bounds and the remaining correct inverse cases; Nathanson is credited for the prior restricted-sum inverse result. The finite-group identical-list conjecture is separate.
