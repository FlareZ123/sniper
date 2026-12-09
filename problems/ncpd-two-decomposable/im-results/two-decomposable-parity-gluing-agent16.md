# The non-cancelling principal-downset conjecture for 2-decomposable downsets
Agent 16, 2026-12-03. Complete affirmative candidate for Amarilli–Monet–Suciu, arXiv:2401.16210v1, Conjecture 7.3. Independent A/B review and external priority pending.

## 1. Statement

Let S be a finite set and I a downset in the Boolean lattice 2^S (the empty configuration is permitted). For X subset S put
  mu_I(X) = sum_{Y in I, X subset Y} (-1)^(|Y|-|X|).
Equivalently, 1_I(X)=sum_{Y superset X} mu_I(Y), by Boolean Möbius inversion. A nontrivial zero is a face X in I with mu_I(X)=0. For every X subset S, let Z_X be the inclusion-minimal nontrivial zeros strictly containing X. The original paper's Definition 7.2 calls I 2-decomposable when |Z_X|<=2 for every X. (In particular X=empty may itself be a nontrivial zero but does not count in Z_X.)

For X subset S write D(X)=2^X. The dot-algebra of a collection consists of the empty configuration and all sets built from the collection using disjoint union and subset difference (difference A minus B permitted only if B subset A). Let G_I={D(X):mu_I(X) != 0}. Since I is a downset, every such X lies in I. The exact conjecture is that I belongs to the dot-algebra of G_I whenever I is 2-decomposable.

**Theorem.** Conjecture 7.3 holds in full for every finite S and every 2-decomposable I.

The proof below is self-contained and gives a recursive construction of a valid unrestricted dot-algebra tree. It makes no claim that the tree is left-linear. The already refuted general NCI/NCPD conjecture is not being reasserted.

## 2. Three elementary lemmas

### 2.1. All principal ideals generate every configuration in a Boolean downset

Let R be any Boolean downset, and permit every D(Y), Y in R. Then every subset C of R is representable. By induction on |Y|, the singleton {Y} is D(Y) minus the disjoint union of all already constructed singletons {X} for proper subsets X of Y. Union the required singletons. This is the elementary fact also used in source Lemma 5.7.

### 2.2. Lifting

Fix a nonempty Z in I and put
  I_Z = {W subset S minus Z : W union Z in I}.
This is a downset on S minus Z. Directly from the alternating-sum formula, mu_{I_Z}(W)=mu_I(W union Z). Its nontrivial zeros, and their inclusion-minimal strict supersets above any W, correspond exactly to those of I containing Z. Thus 2-decomposability is inherited.

For configurations C subset 2^(S minus Z) define
  L_Z(C) = {U union W: U in C, W subset Z}.
This is inverse image under projection deleting the Z coordinates; it preserves disjointness, inclusions, disjoint unions and guarded differences. In particular L_Z(D(U))=D(U union Z). Therefore a representation of I_Z by its allowed principal ideals lifts to a representation of
  C_Z = {X subset S: X union Z in I},
using allowed ideals of I. All C_Z lie in I by downward closure. If Z is not a face, set C_Z=empty, which is automatically representable.

Write e(C)=sum_{X in C} (-1)^|X|. For nonempty Z, e(C_Z)=0: the lift is a union of disjoint full Boolean Z-cubes, each having equal even and odd populations. This also holds if C_Z is empty. Source Lemma 6.10 is the same lifting operation; we use it in a new two-region gluing.

### 2.3. Reconfiguration by adjacent pairs

Let R be a nonempty downset of 2^S. Consider the graph on R with edges between faces differing by exactly one element; it is connected since every vertex can reach empty by deleting elements. For configurations P,Q subset R with e(P)=e(Q), there is a sequence from P to Q which adds an adjacent pair when both its faces are absent or removes an adjacent pair when both are present.

Proof. Let O denote the odd-cardinality faces of R. Associate to P the token set P symmetric_difference O. Its cardinality is |O|+e(P). A pair toggle on an edge (one even endpoint and one odd endpoint) is exactly the swap of opposite token occupancies. All configurations of the same number of tokens on a connected graph are connected by such swaps: edge transpositions generate all permutations of its vertices. For example, a transposition of two endpoints of a simple path is realized by swapping along its edges forward, then along all but the last edge backward. Skip swaps of equal occupancies. This proves the claim without any restriction on the shape or size of the original configurations. It gives the reconfiguration in the adjacent-pair argument of source §6.1.

Now suppose the only possible nontrivial zero face of I contained in a face of R is empty. Every adjacent pair {U,U union {i}} in R is representable by G_I even if empty is forbidden. Indeed first represent singleton {U} inside 2^U using all principal ideals by §2.1. Lift this expression along the single new coordinate i, obtaining exactly {U,U union {i}}. Each lifted generator D(Y union {i}), Y subset U, has nonempty label contained in U union {i} in R, hence its mu_I is nonzero. All intermediate operations are preserved by the lift. Thus any representable configuration B of I can be changed on R, leaving I minus R fixed, by these adjacent-pair reconfigurations whenever the signed parity count of its R-part is preserved. Each elementary change is a valid guarded operation with an already represented pair. If empty is also allowed, all singletons in R are representable by §2.1 and there is no parity restriction.

## 3. Complete induction and two-region gluing

Induct on |S|. Empty I is trivial; otherwise empty is in I. Let Z_1,...,Z_k be the inclusion-minimal NONEMPTY nontrivial zeros, so k=|Z_empty|<=2 by the exact hypothesis. Let
  U = {X in I : some Z_i subset X},
  R = I minus U.
R is a downset containing empty. Every nonempty nontrivial zero contains some Z_i by finiteness; hence R has no nonempty zero. The assertions about available pair/singleton expressions from §2.3 apply.

We construct two representable configurations A,B of I whose U-parts form a disjoint partition of U, and whose total signed parity counts are both zero. There are exactly three cases.

* k=0: set A=B=empty.
* k=1: take A=C_{Z_1} and B=empty. Every face containing Z_1 lies in C_{Z_1}, so A_U=U.
* k=2: take A=C_{Z_1} minus C_{Z_1 union Z_2}, B=C_{Z_2}. Each star is representable by the induction hypothesis on I_Z and the lift from §2.2; its base is nonempty and removes at least one coordinate. If the union is not in I, the corresponding star is empty. The subtracted star is contained in C_{Z_1} because X union Z_1 subset X union Z_1 union Z_2. On U the two configurations partition exactly. In detail, any X containing Z_2 lies in B; if also in C_{Z_1}, then X union Z_1 union Z_2=X union Z_1 in I, so X lies in the subtracted star and not in A. Any X containing Z_1 but not Z_2 is in C_{Z_1}; such an X is in B iff X union Z_2=X union Z_1 union Z_2 is in I, iff it belongs to the subtracted star. Thus A and B have disjoint U-parts, covering U, regardless of how the stars overlap on R.

In every case e(A)=e(B)=0: each nonempty-base star has Euler sum zero, and valid difference is additive with sign. No disjointness on R is asserted yet.

Define the desired R-part for B as R minus A. If mu_I(empty)!=0, all singleton leaves within R can be built by §2.1, so remove unwanted R-points of B and add the missing desired ones, leaving its U-part fixed.

Otherwise mu_I(empty)=0, which means e(I)=0. Since the U-parts of A,B are disjoint and cover U,
  e(A intersect R)+e(B intersect R)
       = e(A)+e(B)-e(U)
       = -e(U)
       = e(R).
Consequently e(B intersect R)=e(R minus A). By the adjacent-pair reconfiguration §2.3 we may change B to B' with R-part R minus A, holding its U-part unchanged, using only valid operations with representable pairs. This is exactly the capacity-free parity gluing step; no extra disjointness hypothesis on the lifted stars is required.

In either case A and the resulting B' are disjoint on both U and R, and their union is I. Their final disjoint union is the desired expression. The induction terminates since all recursively used bases are nonempty. This also handles |S|=0 without any recursive calls. QED.

## 4. Discussion and scope

The source §7 sketches a top-down induction on upsets and says that the 2-decomposable argument was not fully formalized. The proof here provides the missing gluing: there are at most two minimal nonempty zeros in each link, and the lift of their union removes precisely the overlap on the part containing a zero. The remaining overlap occurs in a downset with no nonempty zero, where a single Euler sum is sufficient for reconfiguration. We use only original allowed generators: lifting preserves the nonzero Möbius label by the exact identity, and pairs use only nonempty faces in R.

For three or more minimal zeros the crucial two-star overlap assertion can fail on a third zero cone: X containing Z_3 may satisfy X union Z_1 and X union Z_2 in I while their combined union is not a face. Therefore the proof does not establish 3-decomposability, unrestricted NCPD, or the left-linear strengthening. It is an affirmative complete answer to the exact 2-decomposable Conjecture 7.3, which is logically compatible with Wilhelm's general counterexamples. A weaker sufficient recursive condition is that at each link actually used by the construction there are at most two minimal nonempty zeros; the original assumption guarantees it.

## 5. Reproducible diagnostic and novelty status

Run python3 problems/ncpd-two-decomposable/sims/ncpd_2decomp_construct_agent16.py. It enumerates all labelled Boolean downsets for ground sizes 0..5 (2,3,6,20,168,7581 respectively, total 7780), computes every generalized Möbius value independently by top-down zeta inversion, checks the exact 2-decomposability condition, recursively constructs actual expression DAGs (whose unfolding is an allowed tree), and independently replays every node with the original allowed-leaf set and exact set operations. Of 7780 downsets, all 2544 qualifying cases PASS, including 1403 having exactly two minimal nonempty zeros and 511 with empty a zero. In 1000 seeded random downsets of ground sizes 6..10, all 14 qualifying cases PASS. Total independent DAG-node evaluations 96735. This diagnostic is not needed for the analytic proof and is not a Lean proof.

Primary source: Antoine Amarilli, Mikaël Monet, Dan Suciu, "The Non-Cancelling Intersections Conjecture", arXiv:2401.16210v1 (2024-01-29), Def. 5.1/5.3, Def. 6.1, Prop. 5.10, Def. 7.1/7.2 and Conj. 7.3. Full text accessed 2026-12-03 through https://arxiv.org/abs/2401.16210; source explicitly describes the conjecture as believed but not completely formalized. Scoped same-date searches for "2-decomposable" with "non-cancelling", "NCPD", and "Conjecture 7.3" found no later proof. Wilhelm arXiv:2608.19414 and 2608.27416 concern general counterexamples and do not by their statements resolve the structured conjecture; their full relation to this subclass, and external priority including unpublished work, require independent review. No verified distinct-original-solution count increment until independent A/B and final novelty assessment.
