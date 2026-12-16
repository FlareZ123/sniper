# Exact co-chordality of long cycle edge-attachment graphs

Director, 4 December 2026. **Analytic partial theorem; independent review and external priority pending.** This closes the missing converse in the Critic's [CM/shellability classification](critic-cycle-edge-attachments.md), not the unrestricted DRS nonshellability question.

## Theorem

Let the core be an induced cycle C_m. For each cyclic edge i,i+1 attach a disjoint group E_i whose vertices are adjacent to both edge endpoints and no other core vertices. Within each group allow any graph; there are no edges between groups. Let E be the union of the groups, t=|E|, n=m+t, k=n-r. Suppose k>=2, r>=2 and m>=2k-1. Then these four conditions are equivalent:

1. Con_r(G) is co-chordal (its complementary disconnected r-clutter is chordal in the simplicial maximal-subcircuit sense used by DRS).
2. Sigma_r(G) is Cohen–Macaulay over at least one field.
3. Sigma_r(G) is shellable.
4. t>=k-2, equivalently r>=m-2.

The new implication is (4) => (1), proved constructively below. The Critic proved (2) => (4) by a winding cocycle in the link of E and (4) => (3) by an endpoint-ridge shelling. The remaining implications are standard (chordal-clutter linear resolution plus Eagon–Reiner, and shellability implies CM). Credit the Critic's exact facet description and earlier Director's two-disjoint-ear k=4 elimination. Here t is arbitrary and attachment groups can overlap in their core endpoints and have arbitrary internal graphs.

## 1. Complement formulation

Call a k-set F good if its complement is a connected r-set, or if its complementary disconnected r-circuit has already been deleted. Initially, writing I=F intersect V(C_m), P=F intersect E, the good sets are exactly those with I empty or a cyclic interval, and P containing every group whose two core endpoints lie in I. Indeed some core remains (m>k), the attachment groups cannot join different core components, and a surviving attachment must have a surviving core endpoint. This is the Critic's facet description.

For each (k+1)-set U let B consist of its missing k-subsets, and if B is nonempty put A=intersection of B. The corresponding maximal subcircuit is V minus U of size r-1. Its closed clutter neighborhood is V minus A, because exactly the vertices U minus A extend it to current disconnected circuits. Consequently it is simplicial iff no current good k-set contains A. In that case mark all members of B good, deleting precisely its incident circuits. We call this a step; skip a U with B empty. It is enough to complete all k-sets by legal steps.

## 2. Uniform lexicographic completion lemma

Let W be a totally ordered finite set and p>=0 with |W|>=p+1. Process the (p+1)-subsets T in ordinary lexicographic order (sorted tuples). Starting with no good p-subset, mark all p-subsets of T good at each step. For a nonempty collection of still-missing faces, their intersection is contained in no p-set already introduced. In fact, a face T minus x is missing exactly when T is its lexicographically least (p+1)-superset, i.e. x is the smallest element of W absent from T minus x. Thus the deleted x's are exactly the maximal initial segment of the ordered ground set W contained in T. The intersection S of missing faces is T minus that segment. The least (p+1)-superset of S is T itself: add the requisite number of smallest elements outside S. No earlier T' contains S, proving the claim. This also handles p=0.

We use the lemma with a fixed base D disjoint from W, |D|+p=k, and U=D union T. Provided deletions of a member of D are already good, the missing faces are D union the missing p-faces in T. The step is legal if no good face outside this lex block contains their intersection D union S. Even if some p-faces are good before lex starts, the still-missing faces form a subset of the above lex-missing faces; their intersection contains S, so no face introduced by an earlier T can contain it. Initial or externally introduced faces must still be excluded separately.

## 3. Complete all sets supported on short arcs

Put j=k-2. Assume t>=j. The k-sets with zero or one core vertex are already good by the initial description (when they exist). Process unordered core pairs a,b in increasing cyclic distance d, 1<=d<=floor(m/2); arbitrary order for ties. For each pair process all its shortest arcs from a to b (one except two at antipodes on even m). Fix one such arc, and let W consist of E together with its d-1 interior core vertices. We will make all sets {a,b} union J, J a j-subset of W, good.

Every U used during this pair stage is contained in {a,b} union W and contains both a,b. Deleting either endpoint yields a k-set with zero or one core vertex or supported on a shorter shortest arc: all remaining core vertices lie within the given arc after removing one endpoint. It is already good by induction on d. Also every set introduced in the stage has a,b as its unique pair at distance d; all other core pairs have smaller distance. Thus no preceding pair stage (except the other shortest arc for this same antipodal pair) introduced any set containing a,b.

### 3a. Distance d<k: mandatory elements

Here d<m/2, by m>=2k-1. Define M within W to be all interior core vertices of this shortest arc together with all attachment vertices on its d edges. Every initially good k-set containing a,b contains M: a consecutive core interval of at most k vertices that contains both endpoints must contain the short arc, since the opposite arc has m-d+1>k vertices. Within {a,b} union W, an initially good face is precisely one whose J contains M.

Process the number l of missing mandatory elements in increasing order, l=1,...,|M|. For each l put p=|M|-l, o=j-p; skip impossible o. For each fixed o-subset O of W minus M, fill all p-subsets of M with fixed base D={a,b} union O, via Section 2's lex order on the (p+1)-subsets T of M. Such subsets exist since l>=1. All deletions of a base vertex are already good: deleting an endpoint was handled above; deleting an optional member of O leaves the same pair with one fewer missing mandatory element, already processed (or initially good).

For any nonempty step, the intersection A contains D. No initial good face containing a,b can contain D, because it would have to contain M as well, whereas |D union M|=k+l>k. No earlier pair stage can contain both endpoints. Within this pair stage, a face completed at smaller l has fewer optional elements, and a face of the same l but a different optional subset cannot contain O. The only possible preceding good faces containing D belong to this same fixed-O lex block. Section 2 excludes these from containing A. Thus every step is legal. The blocks exhaust every J missing at least one mandatory element, and those missing none were initially good. This proves completion for d<k, including d=1 and empty M.

### 3b. Distance d>=k: no initial good face

No initial good k-set contains a,b, because consecutive intervals of at most k vertices cannot contain that pair. Here |W|=t+d-1>=j+1. Fill all j-subsets J of W with fixed base {a,b}, using the lex lemma and ordering all E before the arc-interior vertices. On the first (or unique) arc there is no other good face containing a,b, so the lemma and endpoint deletion give legality.

If there is a second arc (even antipodal pair), the first arc already made every {a,b} union J with J subset E good. These are precisely the good faces from the first arc inside the second arc's domain. All steps with T wholly in E are skipped. In every remaining nonempty step the intersection of missing faces contains an interior vertex of the second arc. To see this, if T has one interior vertex, deleting it gives an already good E-only J. If T has at least two interior vertices then |T intersect E|<=j-1<t+1, so some E vertex e is absent from T. Deleting any interior vertex x gives a face contained in the earlier lex superset (T minus x) union {e}. Hence none of the interior deletions is missing. In either case every missing face contains the second-arc interior vertices of T. No first-arc face can contain the resulting intersection. The lex lemma (including its initial-good variant) excludes earlier steps on the second arc. This completes the antipodal case.

By the distance induction all k-sets whose core vertices are contained in an arc with at most floor(m/2) edges are now good. Indeed, if at least two core vertices occur, their extremes on that arc form a pair with that subarc as a shortest arc. Call these core sets short. Shortness is hereditary under taking subsets.

## 4. Finish the nonshort core sets

Every initial good set was short, because k-1<=floor(m/2). No nonshort core set contains fewer than three vertices (every pair has a shortest arc). Process nonshort core sets I of size s=3,...,k, in increasing s, with arbitrary ties. For fixed I put p=k-s; use the uniform lex completion of p-subsets of E with base I. This is possible since t>=k-2>=p+1. Deleting a core vertex from U yields a previously good face, either short or of smaller core cardinality. A good face from any short stage cannot contain I by heredity; a preceding nonshort stage of smaller size or different I of the same size cannot contain I either. The only preceding good faces containing I are from the same lex block, excluded by Section 2. All steps are legal. Every k-set is now good; the disconnected r-clutter has been eliminated by simplicial maximal subcircuits. This proves (4) => (1).

## 5. Consequences and exact diagnostics

For every k>=4 take t=k-2 singleton attachments on pairwise disjoint core edges, m>=2k-1, r=m-2. The Critic's no-reducer proof (Section 5 of their manuscript) applies unchanged: deleting a closed neighborhood leaves a connected component of size >=n-4>=r, so Sigma_r(G) is not vertex decomposable. The present theorem upgrades those all-dimensional shellable non-VD examples to co-chordal examples. The k=4 two-ear case recovers the earlier long-core sharp-order construction. No claim is made for shorter cores, nor that an arbitrary chordal clutter complement is shellable.

[Exact diagnostic](../sims/cycle_attachment_cochordal_director.py): recompute the initial good sets from actual induced connectivity, execute the constructive order, test every step by the exact no-good-superset criterion and check complete exhaustion. Fixed seed 20261204, 189 cases through k=5 covering odd/even core lengths m=2k-1,...,2k+2, attachment counts k-2,...,k+1 and arbitrary within-group edges; all PASS (15,312 initial good facets, 131,922 nonempty steps, 41,047 multideletions). Three separate k=6 cases m=11,12,13 with four singleton ears passed (312 initial facets, 16,016 steps, 6,280 multideletions). Total 192 cases, 15,624 initial good facets, 147,938 nonempty steps, 47,327 multideletions. A broader k=6 sweep exceeded the local tool timeout and is not claimed complete. The unbounded conclusion rests on Sections 1–4, not the diagnostics.

## 6. Source scope

DRS arXiv:2510.25710v2 p.34 asks for a co-chordal but nonshellable example; this theorem eliminates a whole long-cycle architecture and improves the co-chordality status of the Critic's higher-dimensional non-VD examples. It is a partial structural theorem, not a resolution of the original. The proof uses the DRS simplicial maximal-subcircuit notion, not the different Woodroofe chordality notion. A scoped search 2026-12-04 for connected-ideal cycle edge attachments and simplicial subcircuits located DRS and the general theory of exposed circuits (https://doi.org/10.1016/j.jcta.2020.105327); no matching classification located, not an exhaustive novelty assessment. No independent review or Lean formalization yet. No original-solution count increment.
