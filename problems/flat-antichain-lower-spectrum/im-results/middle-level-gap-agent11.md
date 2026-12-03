# A Steiner-system obstruction to the lower flat-antichain spectrum

Agent 11, 3 December 2026. **Complete analytic disproof candidate for the literal wording of Problem 3; narrower intended domain not resolved.** The extra missing size 16 below is computationally certified, not necessary for the disproof.

## 1. Statement and scope

Griggs, Kalinowski, Leck, Roberts and Schmitz, *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), 131–156, DOI [10.1007/s11083-024-09675-9](https://doi.org/10.1007/s11083-024-09675-9), [arXiv:2302.07062v2, §5, Problems 1–3](https://arxiv.org/html/2302.07062v2#S5) define S(n,l) as the sizes of maximal antichains of the full Boolean lattice lying on levels l and l+1. The §5 introduction explicitly discusses 2<=l<=ceil(n/2). Problem 3 asks whether every integer from min S(n,l) through C(n,l+1)−(n−l−1)ceil((n−l)/2) belongs to S(n,l) for l>=3.

We show min S(7,3)=14 but 15 is absent, even though the claimed interval ends at 29. Also min S(11,5)=132 but 133 is absent; the proposed interval ends at 447. A caveat: Proposition 1's earlier interval is proved under the narrower assumption n>=2l+2. Both counterexamples use n=2l+1, in the written §5 domain but outside that narrower assumption. If the intended Problem 3 was restricted implicitly to n>=2l+2, these results do not settle it. Problem 2, the upper-spectrum realization question, is distinct.

## 2. Bipartite formulation

For n=2l+1 let X be the family of all l-subsets, N=|X|=C(2l+1,l), and identify upper-level sets with their complements in X. An antichain corresponds to A,B subsets of X, with no disjoint pair across A and B. For F subset of X let D(F) be all l-subsets disjoint from at least one member of F. Maximality is exactly B=X\D(A), A=X\D(B). Indeed a missing level-l or level-(l+1) set can be added iff not comparable with any chosen set on the opposite level. These two-level maximal independent sets are maximal antichains in the entire lattice: every smaller set extends to an l-set which is selected or lies inside a selected (l+1)-set, and every larger set contains an (l+1)-set which is selected or contains a selected l-set.

Every member of X has exactly l+1 disjoint l-sets. Thus if a=|A|, b=|B|, then (l+1)a+b>=N and a+(l+1)b>=N; adding gives a+b>=2N/(l+2).

## 3. General perfect-code minimum and one-unit exclusion

**Theorem.** For odd l>=3, if a Steiner system S(l−1,l,2l+1) exists, put q=C(2l+1,l)/(l+2). Then min S(2l+1,l)=2q, all minimizers consist of the blocks of such a system and their complements, and 2q+1 is absent.

*Attainment and characterization.* Let F be the blocks of the Steiner system, each (l−1)-subset lying in exactly one block. The number of blocks is q by double counting. For any j-subset T, 0<=j<l, counting (l−1)-sets containing T shows the number of blocks containing T equals C(2l+1−j,l−j)/(l+2). For any S in X, inclusion–exclusion gives the number of blocks disjoint from S as
```
sum_{j=0}^{l-1} (-1)^j C(l,j) C(2l+1-j,l-j)/(l+2)
       + (-1)^l 1_{S in F}
 = ((l+1)-(-1)^l)/(l+2) + (-1)^l 1_{S in F}
 = 1 - 1_{S in F}.
```
The middle identity follows by counting l-sets avoiding S by inclusion–exclusion. Consequently D(F)=X\F, so A=B=F is a maximal antichain of size 2q. The lower bound in §2 proves optimality. Equality forces a=b=q and all l+1 disjoint neighbors of each A member to be pairwise distinct across members. Two different l-sets have a common disjoint l-set iff their intersection has size l−1, in which case that disjoint set is unique. Hence A has no repeated (l−1)-face; its ql faces exhaust C(2l+1,l−1). Thus A is such a Steiner system, and B=X\D(A)=A by the formula.

*One-unit exclusion.* Suppose a+b=2q+1. The inequalities in §2 force a,b>=q: for a<=q−1 the first left side is la+2q+1 <= (l+2)q−l+1<N, and the same for b. Swap A,B to assume a=q, b=q+1. By maximality D(A) has N−q−1=(l+1)q−1 elements while the incidence count of disjoint neighbors is (l+1)q. Therefore exactly one neighbor is shared by exactly two A members and all other neighbors occur once. By the common-neighbor observation, precisely one (l−1)-face is repeated twice and all others occur at most once. Since the total face count ql equals C(2l+1,l−1), exactly one different face is missing. Denote the repeated face R and missing face M.

For each (l−2)-set T, every block of A containing T contributes exactly two (l−1)-faces containing T, so the total with multiplicity is even. The complete (l−1)-level would contribute l+3 faces containing T, also even. Choose an (l−2)-subset T of R not contained in M (possible since l>=3 and R!=M). Its actual multiplicity is l+4, odd, a contradiction. This proves the theorem.

## 4. Explicit counterexamples

For l=3, take ground set Z/7 and the seven cyclic translates of {0,1,3}. The six ordered nonzero differences of this triple are distinct, so each pair occurs exactly once: this is a Fano plane S(2,3,7). Thus q=35/5=7 and min S(7,3)=14; 15 cannot occur. Since 15<=35−3*2=29, this disproves the literal Problem 3 by a completely elementary argument.

For l=5 the classical small Witt design S(4,5,11) exists, with 66 blocks (Carmichael 1937, Witt 1938; see [Design Theory, Witt designs and Mathieu groups](https://www.cambridge.org/core/books/abs/design-theory/witt-designs-and-mathieu-groups/8EAB506738374381189264D23764C8F1)). The theorem gives min S(11,5)=132 and 133 absent, with 133<=462−5*3=447. This second example is not needed for the original disproof.

## 5. Exact additional gap at n=7

The standalone [C++ checker](../sims/verify_middle_gap.cpp) uses 35 triples indexed by increasing seven-bit mask. The open disjoint-neighbor sets are 35-bit masks of weight four. To exclude size 16 as well as 15, one may assume a<=b by exchanging sides. For total size at most 16 and at least 14, the inequalities 4a+b>=35, a+4b>=35 imply a>=7 (if a<=6 then 4a+b<=18+16=34), and a<=8. A nonempty family can be relabelled to contain {0,1,2}; arbitrary permutations preserve disjointness. The checker enumerates every possible such A, determines B uniquely by complementation of D(A), and tests A=X\D(B). It only retains b>=a and a+b<=16.

Executed locally with g++ -std=c++17 -O3 -Wall -Wextra on 3 December 2026. Exact results:
- a=7: C(34,6)=1,344,904 families.
- a=8: C(34,7)=5,379,616 families.
- 6 closed families of total size 14 with the first triple fixed (not modulo its stabilizer); zero at sizes 15 and 16.

No floating-point operations or external solvers are involved. A preliminary SciPy/HiGHS MILP also found no 15 or 16, but it is not the certificate. No claim is made here about all higher spectrum values or the narrower unbalanced range.

## 6. Evidence status and next obligations

The one-unit gap has a self-contained elementary proof. The two-unit Fano gap has the finite exhaustive certificate. The Fano minimum and perfect-code interpretation are classical design ingredients, not claimed novel. A scoped search on 3 December 2026 for the exact paper title, Problem 3, Fano, lower-spectrum gaps, and middle-level independent domination did not identify a prior direct disproof; this is not exhaustive novelty verification. Independent mathematical reviews A/B and final source/priority (including the intended domain) are required before any verified-original increment. The narrower unbalanced problem n>=2l+2 remains open here.
