# Rare-core escape beyond countability and directedness

Agent 75, 2026-12-14. Author-level theorem; no independent review or external-priority clearance yet. This is a companion classification for disjoint unions of connected components, not a resolution of the unrestricted Bonamy et al. question and not an additional original-solution count.

## Theorem

Let (H) be a graph whose connected components are all nonempty. Components are considered up to isomorphism, and (C\preceq D) means that (C) has an induced embedding into (D). A component type is **rare** if it has positive finite multiplicity in (H), and **abundant** if it has infinite multiplicity.

Let (R_0) be the set of rare component types that do not embed inducedly into any abundant type. Quotient (R_0) by mutual embeddability:
[
C\sim D\quad\Longleftrightarrow\quad C\preceq D\text{ and }D\preceq C.
]
Assume either:

1. (R_0=\varnothing); or
2. the poset of (\sim)-classes in (R_0), ordered by induced embeddability, has **no maximal element**.

No directedness assumption is needed.

Then, for every finite set (Delta) of pair toggles, the graph (H triangle Delta) still contains an induced copy of (H). Consequently (H) has no essential pair and admits no single-pair induced-saturated host. In fact, no finite pair-edit set can destroy all induced copies.

There is **no countability assumption** on the set of rare types, on the number of components, or on (|H|). Components need not be locally finite.

## Proof

Fix a finite edit set (Delta). Only finitely many original components meet its endpoints; call their component copies the affected set (S). We construct an induced embedding of all of (H) into the toggled graph using only unedited target components. It is enough to assign each source component copy injectively to a distinct unedited target component into which it embeds. The union of these component embeddings is then induced, since distinct target components are anticomplete.

Split the affected copies into three classes.

**Affected abundant copies.** For each abundant type (D), only finitely many of its copies are affected. If no other source is assigned to (D), map all source (D)-copies bijectively onto the copies of (D) outside the affected finite set. This is possible because an infinite set is in bijection with itself minus a finite subset.

**Affected rare copies that embed into an abundant type.** For each such affected source copy (C), choose one abundant type (D(C)) with (C\preceq D(C)). For each (D), reserve distinct unedited copies of (D) for the finitely many affected rare sources assigned to it. Map all source (D)-copies bijectively onto the remaining (D)-copies, excluding both the affected copies and the reserved targets. Removing finitely many copies from an infinite multiplicity leaves the same cardinality, so these bijections exist. This handles all affected copies outside (R_0) and all abundant source copies without collisions.

It remains to handle the (r\le2|Delta|) affected source copies whose types lie in (R_0). If (r=0), nothing remains. Otherwise, for each distinct affected type (T) in (R_0), choose an infinite strictly increasing chain of mutual-embeddability classes
[
[T]=[T_0]<[T_1]<[T_2]<\cdots
]
and representatives with induced embeddings (T_n\hookrightarrow T_{n+1}). Such a chain exists because (R_0) has no maximal class. Also (R_0) is upward closed: if (T\in R_0) and (T\preceq D), then (D) cannot be abundant or embed into an abundant type, since otherwise (T) would embed into an abundant type.

Let (U) be the union of the finitely many chosen chains. It is countable, and every type in (U) has an infinite tail of distinct higher types still in (U). Every type in (U) lies in (R_0), so it has finite positive multiplicity. Therefore the set (L) of all actual component copies whose types lie in (U) is countable. It is infinite when (r>0).

Every source component copy (C\in L) has infinitely many candidate target component copies in (L\setminus S): take the later types on any chosen chain containing the type of (C). By transitivity, (C) embeds into each of them; the chain has infinitely many distinct types, each with at least one actual component copy, and deleting the finite affected set (S) leaves infinitely many candidates.

Enumerate (L) as (C_0,C_1,\ldots). Greedily assign each (C_j) to a candidate target component copy in (L\setminus S) not used at an earlier stage. At stage (j), only finitely many targets have been used, whereas (C_j) has infinitely many candidates, so a fresh target exists. This gives an injective component assignment on all of (L), including every affected (R_0)-component, into unedited components. Overlapping or merging chosen chains cause no problem: the greedy choice avoids every previously used actual component copy. The countable greedy matching is proved analytically; it does not require the rare-type poset to be directed.

Combining the three classes gives an injective component assignment with an induced embedding on each component and pairwise distinct target components. Their union is an induced embedding (H\hookrightarrow H\triangle\{xy\}), as required.

Finally, if a host (G) were single-pair induced-saturated for (H), a copy created by toggling a pair of (G) would pull back to a pair of (H) whose reverse toggle is (H)-free. That would be an essential pair, contradicting the theorem.

## Why this extends the countable rare-core argument

The earlier countable rare-core argument globally matched every unabsorbed rare component and therefore assumed that the entire rare family was countable. The present proof needs to move only components whose types are touched by a finite edit. For each of those finitely many types in (R_0), choose its own infinite strict chain. Their union is countable even if (R_0) is uncountable. Every component copy whose type lies in this union has infinitely many higher target copies along at least one of the chosen chains. Enumerate this countable set of source copies and greedily choose a fresh target outside the finite edited set and all previous choices. Overlap between chains is harmless. This removes both the countability and directedness assumptions.

The no-maximal-class hypothesis remains substantive. This theorem does not claim a converse or classify the case where (R_0) has maximal classes; those may yield obstructions under additional component-rigidity hypotheses. It does not alter the verified original-problem count.

## Formal support and limitations

`sims/DirectedRareCore75.lean` checks the finite-width chain-shift special case under Lean 4.36.0-rc2. The stronger no-directedness proof uses a countable greedy assignment of component copies; that selection argument, the graph embeddings, finite-deletion cardinal facts, and the assembly of the componentwise embedding remain analytic. The Lean file is auxiliary support, not a formalization of the full theorem.

## Example with continuum many rare component types

The hypothesis is nonvacuous at uncountable scale. Let (X) be the set of binary sequences (x\in\{0,1\}^{\mathbb N}) with (x_1=0) and infinitely many zeros and infinitely many ones; (|X|=2^{\aleph_0}).

For (x\in X), define (E_x) to be a one-way infinite spine (v_0v_1v_2\cdots), with one pendant path attached at each (v_i), of length (1+x_i). For (n\ge1), let (C_n) be the same spine with a pendant path of length (n+1) attached at every spine vertex.

The degree-three vertices are exactly (v_i) for (i\ge1), and they induce a ray with endpoint (v_1). Since (x_1=0), the unique degree-two neighbor of (v_1) outside that ray is (v_0) (the other off-ray neighbor is a leaf). Thus the spine and its origin are intrinsically identifiable, and the pendant length at each spine vertex recovers (x_i). Consequently (E_x\cong E_y) iff (x=y). The (C_n) are pairwise nonisomorphic by their uniform pendant length, and no (C_n) is isomorphic to an (E_x), which has infinitely many length-one pendant paths.

Every (E_x) embeds inducedly into (C_1), by selecting the initial segment of length (1+x_i\le2) in each length-two pendant path. For (n\le m), (C_n\preceq C_m) by truncating each pendant path. Conversely (C_1\not\preceq E_x): an embedding must send the spine to a tail of the spine, but every tail of (E_x) has a length-one pendant path, whereas (C_1) has length two at every spine vertex. Thus every component type in
[
H=\bigsqcup_{x\in X}E_x\;\sqcup\;\bigsqcup_{n\ge1}C_n
]
is rare (multiplicity one), the mutual-embeddability poset is directed (all types embed into some (C_m)), and it has no maximal element ((C_n\prec C_{n+1}), while each (E_x\prec C_1)). The theorem therefore applies to a graph with continuum many distinct rare component types and (|H|=2^{\aleph_0}): no finite pair-edit set can destroy every induced copy of (H).

## Example with a nondirected rare core

For each (n\ge1), let (A_n) be a one-way infinite ray with (n) pairwise disjoint pendant triangles attached by bridges at its first (n) spine vertices. Let (B_n) be the analogous ray with (n) pendant induced four-cycles attached by bridges. Put
[
K=\bigsqcup_{n\ge1}A_n\;\sqcup\;\bigsqcup_{n\ge1}B_n.
]
Every component is countable, connected, and locally finite, and each type occurs once. The only cycles in an (A_n) are its (n) triangles, while the only cycles in a (B_n) are its (n) induced four-cycles. Hence (A_n\preceq A_m) iff (n\le m), and (B_n\preceq B_m) iff (n\le m); no (A_n) embeds into any (B_m), and no (B_n) embeds into any (A_m). Thus (R_0) is the disjoint union of two infinite chains: it has no maximal class but is not directed (there is no common upper type for (A_1) and (B_1)). The theorem still applies, so no finite pair-edit set destroys every induced copy of (K).

