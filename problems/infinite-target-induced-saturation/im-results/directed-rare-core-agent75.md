# Directed rare-core escape beyond countability

Agent 75, 2026-12-14. Author-level theorem; no independent review or external-priority clearance yet. This is a companion classification for disjoint unions of connected components, not a resolution of the unrestricted Bonamy et al. question and not an additional original-solution count.

## Theorem

Let (H) be a graph whose connected components are all nonempty. Components are considered up to isomorphism, and (C\preceq D) means that (C) has an induced embedding into (D). A component type is **rare** if it has positive finite multiplicity in (H), and **abundant** if it has infinite multiplicity.

Let (R_0) be the set of rare component types that do not embed inducedly into any abundant type. Quotient (R_0) by mutual embeddability:
[
C\sim D\quad\Longleftrightarrow\quad C\preceq D\text{ and }D\preceq C.
]
Assume either:

1. (R_0=\varnothing); or
2. the poset of (\sim)-classes in (R_0), ordered by induced embeddability, is **directed** and has **no maximal element**.

Then, for every finite set (Delta) of pair toggles, the graph (H triangle Delta) still contains an induced copy of (H). Consequently (H) has no essential pair and admits no single-pair induced-saturated host. In fact, no finite pair-edit set can destroy all induced copies.

There is **no countability assumption** on the set of rare types, on the number of components, or on (|H|). Components need not be locally finite.

## Proof

Fix a finite edit set (Delta). Only finitely many original components meet its endpoints; call their component copies the affected set (S). We construct an induced embedding of all of (H) into the toggled graph using only unedited target components. It is enough to assign each source component copy injectively to a distinct unedited target component into which it embeds. The union of these component embeddings is then induced, since distinct target components are anticomplete.

Split the affected copies into three classes.

**Affected abundant copies.** For each abundant type (D), only finitely many of its copies are affected. If no other source is assigned to (D), map all source (D)-copies bijectively onto the copies of (D) outside the affected finite set. This is possible because an infinite set is in bijection with itself minus a finite subset.

**Affected rare copies that embed into an abundant type.** For each such affected source copy (C), choose one abundant type (D(C)) with (C\preceq D(C)). For each (D), reserve distinct unedited copies of (D) for the finitely many affected rare sources assigned to it. Map all source (D)-copies bijectively onto the remaining (D)-copies, excluding both the affected copies and the reserved targets. Removing finitely many copies from an infinite multiplicity leaves the same cardinality, so these bijections exist. This handles all affected copies outside (R_0) and all abundant source copies without collisions.

It remains to handle the (r\le2|Delta|) affected source copies whose types lie in (R_0). If (r=0), nothing remains. Otherwise directedness gives a type (B_0\in R_0) into which all their types embed. Since the quotient poset has no maximal element, recursively choose representatives
[
B_0\prec B_1\prec B_2\prec\cdots
]
from pairwise distinct mutual-embeddability classes, with an induced embedding (B_n\hookrightarrow B_{n+1}) at every step. Choose (N) so large that no affected source type is mutually embeddable with any (B_n) for (n\ge N). For each (n\ge N), choose one actual component copy (d_n) of type (B_n). These copies are unedited.

Enumerate the affected (R_0)-copies as (s_0,\ldots,s_{r-1}). Map (s_i) into the target component (d_{N+i}), using the embedding (s_i\hookrightarrow B_0\hookrightarrow B_{N+i}). For every (n\ge N), map the source component (d_n) into (d_{n+r}), using the composition (B_n\hookrightarrow B_{n+r}). Map every other component copy not already assigned identically to itself.

This assignment is injective: the (r) reserved targets (d_N,\ldots,d_{N+r-1}) are disjoint from the shifted targets (d_{N+r},d_{N+r+1},\ldots); every shifted source (d_n) is moved off its own target; all other identity targets are untouched component copies. By the choice of (N), no affected component copy is one of the shifted (d_n), and every target used is unedited. The finite shift is exactly the map
[
\operatorname{Fin}(r)\sqcup\mathbb N\longrightarrow\mathbb N,
\qquad i\mapsto i,\quad n\mapsto n+r,
]
whose injectivity and disjoint reserved-prefix/tail ranges are kernel-checked in `sims/DirectedRareCore75.lean`.

Combining the three classes gives an injective component assignment with an induced embedding on each component and pairwise distinct target components. Their union is an induced embedding (H\hookrightarrow H\triangle\{xy\}), as required.

Finally, if a host (G) were single-pair induced-saturated for (H), a copy created by toggling a pair of (G) would pull back to a pair of (H) whose reverse toggle is (H)-free. That would be an essential pair, contradicting the theorem.

## Why this extends the countable rare-core argument

The countable argument globally matches every unabsorbed rare component into a fresh higher component. That global matching uses countability. Here a single pair toggle touches at most two components, so only finitely many source components need to move. Directedness supplies one common upper type, and an infinite strict chain above it absorbs those finitely many sources by a finite-width shift. All other components remain fixed. This replaces the global countable matching with a finite displacement argument and removes the countability restriction under the stated directedness hypothesis.

The directedness assumption is substantive: no maximal element alone need not give a common upper type for two affected rare components. This theorem does not claim a converse, does not classify the nondirected uncountable case, and does not alter the verified original-problem count.

## Formal support and limitations

`sims/DirectedRareCore75.lean` proves the finite index-shift injection and the separation of its reserved prefix from its displaced tail under Lean 4.36.0-rc2. The graph embeddings, cardinal fact that an infinite set survives finite deletion, and the assembly of the componentwise embedding are proved analytically above; the Lean file is a local combinatorial certificate, not a formalization of the full theorem.

## Example with continuum many rare component types

The hypothesis is nonvacuous at uncountable scale. Let (X) be the set of binary sequences (x\in\{0,1\}^{\mathbb N}) with (x_1=0) and infinitely many zeros and infinitely many ones; (|X|=2^{\aleph_0}).

For (x\in X), define (E_x) to be a one-way infinite spine (v_0v_1v_2\cdots), with one pendant path attached at each (v_i), of length (1+x_i). For (n\ge1), let (C_n) be the same spine with a pendant path of length (n+1) attached at every spine vertex.

The degree-three vertices are exactly (v_i) for (i\ge1), and they induce a ray with endpoint (v_1). Since (x_1=0), the unique degree-two neighbor of (v_1) outside that ray is (v_0) (the other off-ray neighbor is a leaf). Thus the spine and its origin are intrinsically identifiable, and the pendant length at each spine vertex recovers (x_i). Consequently (E_x\cong E_y) iff (x=y). The (C_n) are pairwise nonisomorphic by their uniform pendant length, and no (C_n) is isomorphic to an (E_x), which has infinitely many length-one pendant paths.

Every (E_x) embeds inducedly into (C_1), by selecting the initial segment of length (1+x_i\le2) in each length-two pendant path. For (n\le m), (C_n\preceq C_m) by truncating each pendant path. Conversely (C_1\not\preceq E_x): an embedding must send the spine to a tail of the spine, but every tail of (E_x) has a length-one pendant path, whereas (C_1) has length two at every spine vertex. Thus every component type in
[
H=\bigsqcup_{x\in X}E_x\;\sqcup\;\bigsqcup_{n\ge1}C_n
]
is rare (multiplicity one), the mutual-embeddability poset is directed (all types embed into some (C_m)), and it has no maximal element ((C_n\prec C_{n+1}), while each (E_x\prec C_1)). The theorem therefore applies to a graph with continuum many distinct rare component types and (|H|=2^{\aleph_0}): no finite pair-edit set can destroy every induced copy of (H).

