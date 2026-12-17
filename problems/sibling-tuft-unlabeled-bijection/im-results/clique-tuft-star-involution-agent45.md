# Explicit involution on clique-with-tufts graphs

**Status:** Complete for the stated subfamily; not a solution of the full sibling–tuft problem. The construction is an explicit family-level extension of the local tag-exchange patterns discussed in Section 10 of the source paper; novelty relative to every illustrated special case is not claimed.

## Source family

Let λ=(k_1,…,k_r) be a multiset of positive integers, written in nonincreasing order k_1≥⋯≥k_r≥1. Define B_λ to be the graph formed from a clique of r root vertices v_1,…,v_r by attaching k_i private pendant leaves to v_i, with no other vertices or edges. The isomorphism class depends only on the multiset λ.

Exclude the exceptional K_2 case r=1,k_1=1. The source family includes stars with at least two leaves, bistars, and cliques with positive tuft counts at every root.

For B_λ:
- |V(B_λ)|=r+Σ_i k_i;
- s(B_λ)=0: each root has a nonempty private leaf set, so distinct roots have different closed neighborhoods; distinct leaves also have different closed neighborhoods;
- t(B_λ)=k_1;
- its reduction is K_1: delete all pendant leaves to obtain K_r, then contract its single sibling class (or do nothing if r=1).

## Target family and map

Construct H_λ as follows.

- If r=1, let H_λ=K_{k_1+1}.
- If r=2, let H_λ be the complete split graph K_{k_1+1} ∨ ̅K_{k_2+1}: a clique C of size k_1+1, an independent set I of size k_2+1, and all edges between C and I.
- If r≥3, take a central clique C of size k_1+1 and peripheral cliques D_i of sizes k_i+1 for i=2,…,r. Join every vertex of C to every vertex of every D_i; put no edges between distinct peripheral cliques.

Define Φ(B_λ)=H_λ and Φ(H_λ)=B_λ.

## Verification

**Order.** In all three cases,
|V(H_λ)|=(k_1+1)+Σ_{i=2}^r(k_i+1)=r+Σ_i k_i=|V(B_λ)|.

**Statistics.** H_λ has no leaves: every peripheral vertex has degree at least |C|≥2, and every central vertex has degree |V(H_λ)|-1. Thus t(H_λ)=0. Its maximal sibling classes are:
- the whole K_{k_1+1} when r=1;
- C alone when r=2 (the independent vertices have distinct closed neighborhoods);
- C and the peripheral cliques D_i when r≥3.

For r≥3, no two of these classes merge: C is adjacent to every peripheral class, while distinct peripheral classes are anticomplete. The largest class has size k_1+1. Therefore s(H_λ)=k_1=t(B_λ), and t(H_λ)=0=s(B_λ).

**Reduction.** For r=1, contract the complete graph to K_1. For r=2, contract C to one vertex; the independent vertices become leaves, which are deleted. For r≥3, contract C and each D_i; the quotient is the star K_{1,r-1}, whose leaves are deleted. In every case the reduction is K_1, matching B_λ.

**Invertibility.** The decorated graph of B_λ is K_r with every vertex tagged T_{k_i}. The decorated graph of H_λ is:
- one isolated S_{k_1} vertex if r=1;
- a star with center S_{k_1} and k_2+1 untagged leaves if r=2;
- a star with center S_{k_1} and peripheral leaves tagged S_{k_i} for i≥2 if r≥3.

This uniquely recovers r and the multiset λ: the center is the unique vertex of degree at least two in the decorated star (or the sole vertex); the peripheral tags recover k_2,…,k_r when r≥3; for r=2 their number recovers k_2. Thus Φ is a bijection between the two disjoint families, and its definition in opposite directions makes it an involution.

## Scope and next extension

This solves the exchange on the family whose decorated graph is a clique with all vertices T-tagged, mapping it to the family whose decorated graph is a star with a central S tag and either S-tagged or untagged leaves. It preserves the reduction K_1 exactly.

It does not cover arbitrary decorated graphs, where the T-tagged sibling classes may have nontrivial external neighborhoods and where several defect motifs can interact. A useful next question is whether this star/clique duality can be lifted to a rooted neighborhood-preserving substitution at each vertex of a nontrivial reduced core.
