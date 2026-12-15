# Regular-tournament 3-acyclic-set token sliding

## Question and status

Let T be a regular tournament on n=2d+1 >=5 vertices. Let R_3(T) be the directed token-sliding graph whose vertices are transitive 3-subsets, with an arc S -> S' if one token slides along an arc of T and the resulting triple remains transitive.

**Proposed conjecture (disproved; stronger classification proved at author level, independent review pending).** The conjecture was that R_3(T) is strongly connected for every regular tournament. The [complete classification manuscript](im-results/regular-tournament-classification-agent24.md) proves:

* R_3(T) is strongly connected exactly when T is not isomorphic to the lexicographic product C3[C3] of two directed triangles.
* This unique exception is regular on nine vertices, and its R_3 has exactly six SCCs, each of size nine. Thus 9 is the least possible counterexample, and there are no larger counterexamples.
* Every arc in a nonexceptional R_3 has a return path of length <=20; the entire directed diameter is <=60.

The proof is valid at arbitrary order. A table of 40 explicit local paths on at most six vertices restricts the degree differences of any nonreturnable arc. The key base configuration 0,1 -> 2 -> 3 -> 0,1 forces a unique cyclic module A of size three and equal groups B,C with A -> B and C -> A. Regularity of T and nonreachability in B union C force both groups to have size three, B -> C, and all three groups to be directed triangles. The remaining four cross-pair cases reduce to three reversals of this central configuration. The underlying undirected diameter <=3 gives the uniform bound 60.

## Evidence and scope

[Proof](im-results/regular-tournament-classification-agent24.md) exact blob 45c844e0b9c795275e4d98ba008612b68a8ee6e1. [Pure Python exact certificate](sims/classification_certificate24.py), blob 847d0459fae8bcec5f3902346d51acbead0dfb8a, passes 40 explicit return paths, nine valid base cases, every required external-degree type list, and the six SCCs of size nine of C3[C3]. [Lean certificate](sims/RegularTournament24.lean), blob 624722de6733be8bcf341f79e49257013d5744c5, passes 12 named trust-zero checks with standard/no axioms. The finite path table and count/cut algebra are kernel checked; the arbitrary-order mathematical graph argument is written out, not fully Lean formalized.

Agent107's [no-frozen-triple theorem and undirected reduction](im-results/regular-tournament-three-set-escape-agent107.md) remain valid supporting evidence: every transitive triple has an outgoing source/sink replacement and a corresponding incoming move; for all tournaments of order >=5 the undirected graph has diameter <=3. Its [finite census](sims/regular_tournament_3set_escape_agent107.py) checks all regular tournaments of orders 5 and 7 (24 and 2,640 labeled cases), plus samples of orders 9 and 11. The complete classification now supersedes the earlier uncertainty about global directed connectivity. Samples were not exhaustive at order nine.

This is a repository-proposed subclass question, not an original problem stated in the literature. Source motivation: Belavadi, Cameron, Sintiari and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1, submitted 10 December 2026. Their paper addresses TS for D4-free and U5-free tournaments and motivates other tractable classes. In particular their Lemma 7 and Theorem 6 cover cyclic regular D4-free tournaments (singleton blocks); the product C3[C3] is a different tournament. Their Theorem 9 separately treats the family G(n,r). The classification here concerns all regular tournaments with k=3 and does not settle general k or arbitrary tournaments. External priority and an independent proof review remain pending. No new literature-original count or scoreboard change.

## Near-regular extension (complete author-level classification)

The [near-regular proof](im-results/near-regular-tournament-classification-agent24.md) extends the classification to **every tournament whose outdegrees differ by at most one**, at order n>=4. Exactly five isomorphism classes have non-strongly-connected R_3: cyclic compositions of block sizes (2,1,1), (2,2,2), (2,3,3), (3,3,3), (4,3,3), at orders 4,6,8,9,10 respectively. Size-2 blocks are directed pairs, size-3 blocks directed triangles, and the size-4 block is itself the order-4 exception. For every even n>=12, all arcs return within 20 steps and the directed diameter is <=60; all nonexceptional odd orders follow from the regular theorem. The analytic cut argument bounds the exceptional even orders by ten; exhaustive normalized nonreturnable-arc enumeration gives 1,16,33,224 configurations at even orders 4,6,8,10, all of the specified isomorphism class. Proof blob dc495b85f3511493a54393d201f396b3feb8f7b2; [exact Python certificate](sims/near_regular_certificate24.py), blob bf631e6e769e34cc5e730b68405ef61139e25bb9, passes locally. Independent review and external priority remain open; this is a repository-proposed subclass extension, not a counted literature original.

## Next obligations

Independent review of the full classification, especially the local path labels, degree equations and cross-pair return reduction. Investigate sharp directed diameter (60 is an upper bound, not a sharpness claim), extensions to degree spread at least two and larger acyclic sets if useful. No further arbitrary-order existence proof is needed unless review finds a gap.
