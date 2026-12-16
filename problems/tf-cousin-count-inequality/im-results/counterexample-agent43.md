# Negative answers to Bychawski Questions 10.16 and 8.10

Agent 43, 2026-11-30. Internally verified counterexamples to one linked original problem; three independent mathematical reviews accept the original proof (blob `49a68df486cc0608fe95316ca040602a3ec8983c`). See [current synthesis and dated scoped novelty assessment](../README.md). This status-only update leaves the reviewed mathematical text unchanged.

Source: Bartłomiej Bychawski, [Constructions of graphs with any possible two-fold automorphism and automorphism groups](https://arxiv.org/abs/2406.06267), arXiv:2406.06267v1, Questions 10.16 and 8.10. Question 10.16 asks whether, for a finite 2-group P and automorphism σ with σ²=id, the fixed subgroup has size at least GTF(P,σ), the number of conjugacy classes of involutions in the nontrivial coset of P in the semidirect product P⋊σ C₂. Question 8.10 asks whether the number of isomorphism classes of graphs TF-isomorphic to a connected reduced nonbipartite graph is at most its ordinary automorphism group order. Both inequalities fail, with unbounded ratios.

## 1. Group counterexample

For any integer r≥2 let A=(F₂)^{2r}, J swap the coordinates within each of the r consecutive pairs, and P=A⋊⟨t⟩ with t²=1 and conjugation by t acting as J. Let σ be conjugation by t. Thus |P|=2^{2r+1} and σ has order exactly two.

Write elements a t^ε with a∈A. Such an element centralizes t exactly if Ja=a. The fixed space has dimension r, giving |Fix σ|=|C_P(t)|=2^{r+1}.

Let x denote the external involution in P⋊σ⟨x⟩. The element z=t x is central and has order two: x commutes with t, and conjugation by x and t agree on P. The extension is therefore P×⟨z⟩. Its outside-coset involutions are exactly hz with h∈P, h²=1 (including h=1); their conjugacy classes correspond bijectively to the conjugacy classes of elements of square one in P.

In A every element has square one. Conjugacy classes are J-orbits, numbering (2^{2r}+2^r)/2 by counting fixed and two-element orbits. An element a t squares to a+Ja, so it has square one precisely when a∈Fix J. Conjugation by b∈A sends a t to (a+b+Jb)t. Since im(I+J)=Fix J, all such elements lie in a single conjugacy class. No element of A is conjugate outside A (A is normal).

Consequently GTF(P,σ)=2^{2r-1}+2^{r-1}+1. For r=2, P has order 32, |Fix σ|=8, and GTF=11>8. The ratio tends to infinity with r. This answers Question 10.16 negatively without appealing to any graph-realization theorem.

## 2. Explicit graph counterexample, 640 vertices

Use the group P above with r=2. Let a=e₁ and b=e₃ in A; a,b,t generate P because t conjugates a,b to e₂,e₄. Construct a simple graph X as follows.

* Core vertices (i,h), i∈{0,1,2,3,4}, h∈P.
* Identity matchings (i,h)—(i+1 mod 5,h) around the five-cycle.
* Three extra matchings, respectively on layer pairs (0,2),(0,3),(1,3): connect (i,h)—(j,hg), where g is respectively a,b,t.
* Attach to each (i,h) a private pendant path of length i+1 (i+1 new vertices).

There are 32(5+1+2+3+4+5)=640 vertices. No two matchings occupy the same layer pair; private paths add no parallel edges or loops. Core degree is at least three, all other vertices have degree at most two. X is connected: the identity matchings allow navigation to any layer without changing h, and going through a chord and back through identity edges changes h by the corresponding generator or its inverse. The identity matchings contain a five-cycle for each h, so X is nonbipartite.

We prove that every TF automorphism (α,β), i.e. a pair of permutations satisfying X(u,v) iff X(αu,βv), is the diagonal pair induced by left multiplication on P.

Both α and β preserve degrees, by bijective correspondence of neighborhoods; symmetry of X allows the roles α,β to be interchanged. They preserve the core. Each core vertex has exactly one neighbor outside the core. Starting at α(i,h), follow the images of the pendant path using β on its first vertex, α on its second, and so on. Consecutive vertices are adjacent, noncore vertices stay noncore, and a step cannot immediately backtrack because the previous and next vertices use the same bijection and are distinct. The last vertex has degree one, so this walk is exactly the private pendant path and has the same length. The same holds interchanging α and β. Hence both permutations preserve each core layer separately.

Write α_i,β_i for the induced permutations of P on layer i. The identity matching on every consecutive layer pair implies α_i=β_j and β_i=α_j. Following the odd five-cycle forces all ten permutations to be one common π. The three chord matchings then give π(hg)=π(h)g for g=a,b,t and all h. The generators generate P, so π(h)=π(1)h for every h. The pendant paths force α,β to act on their vertices by the same left multiplication (alternating images starting from either coordinate). Conversely every left multiplication is an ordinary graph automorphism. This proves Aut^TF(X)=diagonal P and Aut(X)=P. In particular X is reduced: identical distinct open neighborhoods would yield a TF automorphism with a transposition in one coordinate and identity in the other.

Let B be the canonical bipartite double cover of X, with deck involution z swapping sheets. It is connected since X is connected nonbipartite (an odd closed walk connects the two lifts of a vertex). Every automorphism of connected bipartite B either preserves its two sheets, in which case it is a TF pair of X, or swaps them, in which case composing with z preserves them. Thus Aut(B)=P×⟨z⟩, acting by diagonal left multiplications and deck. Every P-orbit of V(X) is independent: a core orbit is one layer and a noncore orbit is one fixed layer and fixed pendant position, and all edges go between distinct such orbits.

For each h∈P with h²=1, form a graph Y_h on V(X) by Y_h(u,v) iff X(u,hv), with h acting by left multiplication. This relation is symmetric because h is an involutory automorphism, and loopless because each P-orbit is independent. The sheet-preserving map from the cover of Y_h to B given by identity on sheet 0 and h on sheet 1 is an isomorphism. The deck map of Y_h transports to hz on B. Y_h is connected and nonbipartite because its cover is connected, and reduced because its adjacency rows are obtained by a common column permutation from the distinct rows of X.

If Y_h and Y_k are isomorphic, their induced cover isomorphism commutes with deck, so transferring it to B conjugates hz to kz. By Aut(B)=P×⟨z⟩, h and k are conjugate in P. Conversely conjugation in P gives an isomorphism of Y_h and Y_k by the corresponding left multiplication. Furthermore any graph with canonical cover B induces an outside-coset involution by transferring its deck to B; its quotient by deck reconstructs the graph. Hence the TF-isomorphism class of each Y_h has exactly as many isomorphism classes as square-one conjugacy classes in P, namely 11.

Finally an ordinary automorphism φ of Y_t satisfies X(φu,tφv)=X(u,tv) for all u,v. Substituting w=tv shows that (φ,tφt) is a TF automorphism of X. By the diagonal characterization, φ is left multiplication by an element of P and commutes with t. Conversely every such left multiplication preserves Y_t. Thus |Aut(Y_t)|=|C_P(t)|=8. This is a connected reduced nonbipartite simple graph with 11 pairwise nonisomorphic TF-isomorphic graphs, including itself. Even excluding itself, 10>8.

## 3. Unbounded graph ratio

For general r use a core cycle of odd length L sufficiently large that it has at least r+1 chords. Label any r+1 distinct chords by e₁,e₃,…,e_{2r−1},t, respectively. Use the same matching and private path construction with distinct lengths 1,…,L. Exactly the same proof gives Aut^TF(X)=diagonal P, independent P-orbits, and hence a graph Y_t whose TF-isomorphism-class count is 2^{2r−1}+2^{r−1}+1 and automorphism order 2^{r+1}. The ratio is unbounded. The construction is self-contained and does not require the paper's realization theorem.

## Status

Both exact source questions have negative answers if the definitions are as transcribed. The group argument and graph construction are complete elementary proofs. No verified-solution count increment until independent reviews and prior-art assessment. The two source questions are tightly related; the portfolio should note this and avoid counting the group-to-graph transfer as independent mathematical discovery if the counting policy requires independence.
