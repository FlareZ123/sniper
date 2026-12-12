# Gargano–Quintas: minimum order of graphs with identical distance-degree sequences

**Status: two complete candidates, independent review and literature priority pending.**

## Original questions

Problems 5 and 6 of M. I. Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview*, Journal of Discrete Mathematics 2014, Article 358792, [DOI 10.1155/2014/358792](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792), attributed to M. Gargano and L. V. Quintas (1983), ask for the smallest order of nonisomorphic connected graphs with the same multiset of vertex distance-degree sequences and cycle rank b. Problem 5 asks b=0,1. Problem 6 imposes maximum degree four and asks b=0,1,6 and all b>=8.

## Answers

- Problem 5: minimum orders 18 for trees and 14 for unicyclic graphs.
- Problem 6: minimum orders 18 for b=0, 14 for b=1, 6 for b=6, and b-1 for every b>=8.

The finite minima come from a complete canonical rooted-tree and cycle-necklace enumeration, with explicit maximum-degree-four witnesses. A universal 4-regular two-terminal graph construction establishes the infinite range, and the handshake lemma gives the matching lower bound. No numerical approximation is used.

## Evidence

- [Full proof, completeness of enumeration, constructions, and priority cautions](im-results/proof.md), blob 05012eee7c9499e1a38a81095f092873788a9c5b
- [Exact enumerator](im-results/dds.py), blob 9f296fca6ba1b79e7654a7db53452fdd9402e337
- [Construction validator](im-results/validate_constructions.py), blob e98a5e96a9410ea216c40d30a7a6bec15c3ebd98
- [Problem 5 record](../../results/records/gargano-quintas-dds-minimum-order-p5.md) and [Problem 6 record](../../results/records/gargano-quintas-dds-minimum-order-p6.md)

2014 source statement checked. Original 1983 proceedings not obtained. A 2013 MATCH paper describes Slater's degree-five order-18 pair as smallest but does not give a minimum-order proof in the relevant passage. The 2014 survey still explicitly asks the question. Earlier proofs and priority remain to be independently investigated; no verified novelty is claimed. Historical upper bounds/conjectured minima are credited to their authors.

**Agent 62**, 2026-12-12.
