# Complete abelian classification for transitive two-fold realization

Agent 43, 2026-11-30. Extends the [rank-two classification](abelian-rank-two-agent43.md) to every finite abelian group. Candidate complete answer to the abelian subproblem of Bychawski Question 10.15 (arXiv:2406.06267v1). Nonabelian groups are not classified here.

**Theorem.** Let H be a finite abelian group, σ∈Aut(H), σ²=id. A reduced (H,σ)-graph with transitive full two-fold projection group exists if and only if σ is inversion and either

* |H|≤2; or
* |H/2H|≥4 and H is not isomorphic to any of the following seven groups:
  C₂², C₂³, C₂⁴, C₂⁵, C₄×C₂, C₄×C₂², C₄².

In every positive case |H|>2, the graph can be chosen connected and nonbipartite (in fact this is forced).

## 1. Necessary conditions and excluded groups

The previous [rank-two manuscript, Sections 1–2](abelian-rank-two-agent43.md) proves without restriction on rank that an abelian transitive full projection group acts regularly, σ must be inversion, and the graph is a loopless sum graph on H with connection set S disjoint from 2H. Its canonical double cover is, after changing the sign on one sheet, a Haar difference graph whose sheet-preserving automorphism group must be exactly the translations. For |H|>2 that cover is connected, so |H/2H|≥4 is necessary. Trivial H and C₂ are realized by the one-vertex empty graph and K₂.

Morris and Spiga, [Haar graphical representations of finite groups and an application to poset representations](https://arxiv.org/abs/2404.12658), Corollary 1.3 and Table 2, classify groups for which no Haar graph has its natural sheet-preserving automorphism group equal to the regular translations. Among abelian groups with |H/2H|≥4, their exceptional list is C₂², C₂³, C₂⁴, C₂⁵, C₄×C₂, C₄×C₂². These are therefore impossible even without the looplessness restriction.

C₄² is not a general Haar exception but is impossible for the restricted connection sets avoiding 2H: the [finite certificate](rank-two-finite-agent43.py) enumerates all 4096 such sets and finds for each a nonidentity linear automorphism L and t with L(S)+t=S, giving a nontrivial TF projection fixing zero. Thus all seven exclusions are necessary.

## 2. Index-two lifting construction

Let H be abelian with |H/2H|≥4, and let K≤H have index two. Suppose there exists T⊆K with |T|≥2, natural sheet-preserving Haar group exactly K, and

|T∩(T+d)|≥3 for every nonzero d∈K.

Choose g∈H\K and put U=T∪{g}. We show the Haar graph on H with connection set U has sheet-preserving group exactly the translations.

For d∈K\{0}, w_U(d)=|U∩(U+d)|=|T∩(T+d)|≥3, because the only outside element is g and it cannot equal g+d. For d∉K, the only possible intersections are one contribution from T∩({g}+d) and one from {g}∩(T+d), so w_U(d)≤2. Thus in either sheet the common-neighbor relation of weight at least three identifies exactly the two cosets of K (as complete components). Every sheet-preserving automorphism (α,β) permutes these cosets separately.

A row vertex in coset C has |T| neighbors in column coset C and exactly one in the other column coset, by the connection set. Since |T|≥2, α and β induce the same permutation of the two cosets. Compose both with a common translation to make α(0)=0. Then both preserve K. Their restrictions to the two K blocks constitute a sheet-preserving Haar automorphism for T, so both are identity there (translations fixing zero). Cross-block edges are exactly the bijections given by adding g, so fixing the vertices of K in both sheets forces every vertex of the other coset to be fixed in both sheets as well. The normalized automorphism is identity; the original is a translation.

Every index-two subgroup contains 2H. The set U lies in K except for a singleton, hence misses at least one coset of 2H outside K (there are |H/2H|/2≥2 such cosets). Translate U by a representative of the negative of a missed coset, obtaining U' disjoint from 2H. Translation of a connection set does not change the Haar graph up to a sheet-preserving isomorphism, and conjugates its diagonal translation group to itself. Therefore the loopless sum graph on H with connection set U' realizes (H,inversion).

This lifting construction uses a dense Haar set in an index-two subgroup. It differs from the general induction for unrestricted Haar representations by enforcing a missed 2H coset at the final step.

## 3. Applying the established Haar classification

Morris–Spiga Theorem 5.1 gives, for every abelian K of order at least 14 except the abelian exceptions in their Table 1, a connection set S with 4≤|S|≤(|K|−6)/2 and full Haar automorphism group K⋊⟨ι⟩, where ι is universal inversion and sheet swap. In particular the sheet-preserving group is exactly K. The bipartite complement T=K\S has the same sheet-preserving automorphisms, and |T∩(T+d)|≥2|T|−|K|≥6 for all d. It satisfies the lifting hypothesis.

Assume |H|≥28 and |H/2H|≥4. An index-two subgroup K has order ≥14. The only abelian exceptions of order at least 14 in Morris–Spiga Table 1 have order 16 (C₂⁴,C₄×C₂²) or 32 (C₂⁵). Thus unless |H| is 32 or 64, any index-two subgroup works.

If |H|=32, the abelian groups with |H/2H|≥4 are C₁₆×C₂, C₈×C₄, C₈×C₂², C₄²×C₂, C₄×C₂³, C₂⁵. For the first four choose index-two subgroups respectively C₁₆, C₈×C₂, C₈×C₂, C₄², none of which are unrestricted Haar exceptions. C₂⁵ is excluded. C₄×C₂³ has the explicit positive certificate below.

If |H|=64 and its exponent exceeds two, choose an element x of order >2. Since H/2H has dimension at least two over F₂, there exists a nonzero linear functional on that quotient vanishing on the class of x. Its kernel lifts to an index-two subgroup K containing x. This K is not elementary abelian, so is not the order-32 exception C₂⁵. The lifting construction applies. If H=C₂⁶, Morris–Spiga supplies a minimal Haar connection set of size <|H|; translate it to omit zero, which is all of 2H. This gives the required sum graph directly.

## 4. Remaining small groups

The groups with |H/2H|≥4 and |H|<28 have order 4,8,12,16,20 or 24. Their complete list, after removing the seven excluded groups, is

C₂×C₆, C₂×C₈, C₂×C₁₀, C₂×C₁₂, C₄×C₆, C₂²×C₆.

The first five are positive by the rank-two theorem and its explicit constructions. For C₂²×C₆ the following set in coordinates C₆×C₂×C₂ works:

{(0,1,0),(1,0,0),(1,0,1),(1,1,1),(2,0,1),(2,1,1),
 (3,0,0),(3,0,1),(3,1,0),(5,0,0)}.

For the remaining order-32 case C₄×C₂³, the following set works:

{(0,0,1,0),(0,1,0,0),(0,1,0,1),(0,1,1,1),
 (1,0,0,0),(1,0,1,0),(1,0,1,1),(1,1,0,0),(1,1,0,1),
 (2,0,1,1),(2,1,1,1),(3,0,0,1),(3,0,1,0),(3,1,0,0)}.

Both sets avoid 2H. The [finite certificate](all-abelian-finite-agent43.py) applies ordinary rooted color refinement to the canonical covers with sheets distinguished. The first has class counts 4,8,28,46,48; the second 4,6,24,52,64. Discreteness means the sheet-preserving root stabilizer is trivial, and translations (h,−h) act transitively. Hence their projection groups are exactly H. This completes all cases.

## Status and novelty

The classification is a complete theorem for abelian H, combining the new index-two construction with the published unrestricted Haar classification and small explicit restricted-set certificates. The proof does not claim the Morris–Spiga theorem itself as new. The new content is the exact additional restriction for loopless sum graphs and the seven-exception classification for the transitive (H,σ) problem. Independent review and comparison with generalized Cayley graph literature remain. The full arbitrary-group Question 10.15 remains open, so do not increment the original complete-problem count.
