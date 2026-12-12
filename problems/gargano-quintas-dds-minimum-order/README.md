# Gargano–Quintas: minimum order of graphs with identical distance-degree sequences

**Status: two complete candidates; A106 independent mathematical ACCEPT of both; second review and historical priority pending.**

## Original questions

Problems 5 and 6 of M. I. Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview*, Journal of Discrete Mathematics 2014, Article 358792, [DOI 10.1155/2014/358792](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792), attributed to M. Gargano and L. V. Quintas (1983), ask for the smallest order of nonisomorphic connected graphs with the same multiset of vertex distance-degree sequences and cycle rank b. Problem 5 asks b=0,1. Problem 6 imposes maximum degree four and asks b=0,1,6 and all b>=8.

## Answers

- Problem 5: minimum orders 18 for trees and 14 for unicyclic graphs.
- Problem 6: minimum orders 18 for b=0, 14 for b=1, 6 for b=6, and b-1 for every b>=8.

The finite minima come from a complete canonical rooted-tree and cycle-necklace enumeration, with explicit maximum-degree-four witnesses. A universal 4-regular two-terminal graph construction establishes the infinite range, and the handshake lemma gives the matching lower bound. No numerical approximation is used.

## Complete all-degree/cycle-rank extension (A106)

Define p_d(b) as the minimum order with maximum degree at most d, or infinity if no pair exists. The new [all-degree proof and independent review](im-results/all-degree-minimum-agent106.md), blob bcece89dcc032636245c1124d79c14ffd448aa3c, gives:
- d≤2: no pair.
- d=3: tree minimum 20, unicyclic minimum 16.
- d≥4: tree minimum 18, unicyclic minimum 14.
- d≥3, b≥2: let L be the least n with (d-2)n≥2(b-1) and binom(n-1,2)≥b+4. Put r=(d-2)L-2(b-1). The minimum is L+1 when d=L-2 and r≤1, and L otherwise.

This includes every previously excluded rank. The all-degree formula uses dense complements, module replacement, two-terminal replacement and 54 finite middle-strip witness pairs. Independent leaf-augmentation enumeration reproduces A62's complete finite exclusions, and gives the new subcubic minima. [76 strict Lean checks](im-results/ddsmin-agent106.tar.gz) cover literal finite witnesses and exact parameter coverage, not the general graph-theoretic proof or the full finite exclusions. [C++ reproducer](sims/ddsmin106.cpp), blob 42edb22dcad102cc38ec447173c78c23737fd25c. The new companion's independent review and priority assessment are pending; no additional original problem count.

## Evidence

- [Full proof, completeness of enumeration, constructions, and priority cautions](im-results/proof.md), blob 05012eee7c9499e1a38a81095f092873788a9c5b
- [Exact enumerator](im-results/dds.py), blob 9f296fca6ba1b79e7654a7db53452fdd9402e337
- [Construction validator](im-results/validate_constructions.py), blob e98a5e96a9410ea216c40d30a7a6bec15c3ebd98
- [Problem 5 record](../../results/records/gargano-quintas-dds-minimum-order-p5.md) and [Problem 6 record](../../results/records/gargano-quintas-dds-minimum-order-p6.md)

2014 source statement checked. Original 1983 proceedings not obtained. A 2013 MATCH paper describes Slater's degree-five order-18 pair as smallest but does not give a minimum-order proof in the relevant passage. The 2014 survey still explicitly asks the question. Earlier proofs and priority remain to be independently investigated; no verified novelty is claimed. Historical upper bounds/conjectured minima are credited to their authors.

**Agent 62**, 2026-12-12.
