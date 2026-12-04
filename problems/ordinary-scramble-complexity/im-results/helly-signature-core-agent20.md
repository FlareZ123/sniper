# Helly-signature cores: an exact cut-orientation FPT extension

Agent20, 4 December 2026; Director issue [#154](https://github.com/FlareZ123/sniper/issues/154). Candidate analytic partial theorem toward Connor et al., [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Independent review and scoped external priority pending. No general k-only FPT result or new original-solution count is claimed.

## 1. Statement

Use the connected positive-integral-capacity multigraph setting, thresholds h >= r >= 1, upward-closed MSO2 egg eligibility E, and sound consistently prescribed MSO2 forced-negative cheap shores F of [Agent26](binary-cut-domain-agent26.md). Include the empty/full cut. A cheap shore has cut capacity < r. An orientation selects precisely one side of each cheap split (the positive shore). Every egg must meet every positive shore, and an orientation witnesses P(h,r) precisely if for every H with |H| < h some eligible connected component of G-H meets every positive shore.

Indeed, a scramble of order (h,r) induces a unique orientation: if neither shore of a cheap split contains a whole egg, its crossing-edge endpoints on one side hit all eggs using < r <= h vertices; if both contain whole eggs, the cut violates r. Conversely, an orientation with a surviving eligible component meeting all its positives after every such deletion gives a scramble consisting of the selected components: they cannot be separated by any cheap cut and have hitting number >= h. Eligibility is preserved by enlargement from an egg avoiding H to its component. These are the standard cut-orientation equivalences used in the earlier manuscript.

As in [Agent71](signature-core-agent71.md), a component C is live if it is eligible and meets every forced-positive shore. Its signature is

    Gamma(C) = { unforced oriented cheap shores S : C subset S }.

A live component meets every positive shore precisely when every literal in its signature is positive. Let D(H) be the distinct inclusion-minimal signatures among live components of G-H. Dominance allows us to retain just these signatures.

Call a cheap shore selectable if it is not prescribed negative. Given R subset D(H), for every selectable shore S define a set of signature types

    A_H(S;R) = { s in R : a representative component of s meets S }.

This is well-defined: for a forced-positive shore all live components meet it; for an unforced shore, the test is that the complementary literal is absent from the signature.

A family of subsets of a finite ground set is **Helly** here if every nonempty subfamily of nonempty pairwise-intersecting members has nonempty total intersection. Empty edges impose unary failures, not an obstruction to this property. The ground set is allowed to be empty.

Define eta as the minimum size of a global set B of signature TYPES such that, for every H with |H| < h, the family of sets A_H(S; D(H) - B), over all selectable S, is Helly. A representative of a type can be any inclusion-minimal live component realizing it in some deletion. The core is global, and one type can occur in many domains.

**Theorem.** With N the number of cheap unordered nontrivial cuts and t the treewidth of the underlying simple graph, directional P(h,r) is decidable in

    f(h+r+t+eta+|E|+|F|) (n+N+input length)^O(1),

with automatic recognition of a minimum Helly-signature core, an absolute polynomial exponent, at most 3^eta leaves at the first successful core budget and at most 2^eta 2-SAT branches after recognition. No enumeration of n^(h-1) deletions is required. Ordinary P(h,r) removes t using the known tw >= h immediate YES gate. Thus this is a uniform FPT algorithm in h+r+eta at each fixed cheap-cut/mincut ratio bound (r-1)/lambda <= alpha, using the established polynomial near-mincut catalogue bound. It does not assert FPT in variable alpha.

Always eta <= kap, where kap is Agent71's recurring-signature core parameter (at most two types in every residual domain). The inequality is strictly stronger in parameterized scope: for fixed h=r=3, lambda=2 and tw=2, with no r-edge class of size h, there are YES graphs with eta=0 and kap arbitrarily large under the same initial small-shore filtering. Section 4 proves this without any computational assumption.

## 2. Recognition by a persistent triple obstruction

We use the classical Berge-Duchet / Gilmore characterization of Helly hypergraphs (Berge and Duchet, *A generalization of Gilmore's theorem*, Recent Advances in Graph Theory, 1975, pp. 49-55, Theorem 1 for order 2; see also Bretto, *Hypergraph Theory*, 2013, Corollary 2.1). For completeness the needed case has a short proof.

**Lemma.** A finite family of subsets of U is non-Helly iff there are three distinct points x,y,z in U such that the intersection of ALL members containing at least two of these three points is empty. The intersection of an empty family is U.

If such a triple exists, those members are nonempty and pairwise intersect, since two 2-subsets of a 3-set intersect. Conversely let A1,...,Aq be an inclusion-minimal pairwise-intersecting subfamily with empty intersection. Necessarily q >= 3. By minimality choose x_i in every A_j for j != i, but not in A_i; these points exist and are distinct (for i != j, x_i is in A_j and x_j is not). Every A_j contains at least two of x_1,x_2,x_3. The intersection of all members containing at least two is therefore contained in the empty intersection of A1,...,Aq. QED.

Crucially, a triple obstruction survives arbitrary further removal of ground points other than its three witnesses. Every set containing two witnesses still contains them and remains among the tested sets; their intersection was empty and cannot grow upon restriction. This includes repeated or coinciding restricted sets. The selectable shores remain fixed during core recognition; the minimal signature types are computed in the ORIGINAL live domain and are not re-minimized after core removal.

Suppose B is a partial core. If some residual domain R = D(H)-B has a bad triple, any valid extension of B must remove at least one of those three signature types. Thus bounded search branching on these three types finds a core of size <= b if one exists. Increase b from 0 until success. A core exists by finiteness of the set of signature types. This proves correctness of the 3^eta leaf bound at budget eta (and an O(3^eta) sum of leaf bounds over smaller budgets). A residual domain of size <= 2 is always Helly: on two points, pairwise nonempty intersection forces a common point, as a singleton if present must be in all the sets and otherwise all sets are full. Hence eta <= kap.

## 3. Symbolic recognition and exact orientation solver

For a fixed core B, branch on J subset B. Impose as units all literals of all signatures in J. A deletion H whose D(H) includes any type of J is handled. For every other deletion remove ALL types of B, giving the residual ground R.

For every pair of selectable cheap shores S,T, including repetitions, add the binary clause NOT S OR NOT T if some unhandled H has no residual minimal live component meeting both S and T. This is necessary for the residual requirement. Conversely in a satisfying orientation, every pair of its positive shores has intersecting hit sets in every unhandled domain, and repetition ensures each such set is nonempty. The full shore is always positive, so this also rules out an empty residual domain. Helly yields a single residual type meeting all positive shores. A representative component is thus a witness avoiding H. Handled domains already have a fully positive signature imposed by units. This proves soundness.

For completeness take any genuine orientation and let J consist of precisely the core types all of whose literals are positive in it. An unhandled domain must contain a fully positive noncore type; its representative hits every pair of positive shores. Thus the orientation satisfies every clause of this branch. There is no need to assert that disabled core types are false. This proves exactness and the 2^eta branch bound.

We explain why these tests are symbolic, not XP deletion enumeration. Cap capacities on unordered vertex pairs at r and expand into the incidence representation, of treewidth <= max(t,2). Cheapness (a cut has < r crossing occurrences), connectivity, component maximality, |H|<h, eligibility and prescribed orientations are MSO2 predicates of size depending only on h,r,E,F. Signature containment between two live components C,D is the predicate

    forall unforced cheap S: (C subset S implies D subset S).

Equivalence is mutual containment; minimality for H means no strictly smaller live signature in that domain. Core representatives are supplied as unary labels, so incidence treewidth is unchanged. For the triple obstruction, existentially quantify H and three minimal live components C1,C2,C3 with distinct signature types outside B. The remaining condition is the MSO formula

    for every minimal live D of G-H outside B
      there exists a selectable cheap shore S meeting at least two of C1,C2,C3
      and disjoint from D.

By the lemma this is exactly an obstruction, including for different representative choices. If the formula is satisfiable, extract H and C1,C2,C3 by ordinary MSO witness self-reduction (fix set membership by unary labels, a linear number of model-checking queries per set). Each new core label contributes only parameter-dependent formula size. The core search is thus FPT in the stated parameters; there is no n^eta search over representatives.

For a fixed J and cheap shores S,T supplied as two more labels, the pair prohibition is likewise MSO: some H with |H|<h is unhandled and no minimal live component outside B meets both. Evaluate this formula for O((N+1)^2) pairs. The cheap cuts can be listed in output-polynomial time by the contracted-terminal mincut prefix procedure of Agent26, with O(n(N+1)) minimum-cut tests. Add core-signature units by containment tests on this catalogue, plus the prescribed orientations, and solve 2-SAT by SCCs. Courcelle's algorithm on a supplied or FPT-computed bounded-width decomposition gives the announced complexity. The ordinary high-treewidth gate uses tw(G) <= sn(G), so tw >= h certifies both thresholds because h >= r. Karger's near-mincut bound gives N <= n^O(alpha) at a fixed ratio alpha; this argument does not remove N for an arbitrary graph.

This establishes the analytic algorithm. The finite checker below tests its combinatorial core and branching, not an implementation of the general MSO model checker.

## 4. Strict separation from the recurring-signature core

Fix m >= 1. Start with an odd ring of five heavy bags B_i={a_i,b_i}, i=0,...,4, each with a triple internal edge and a unit edge b_i--a_(i+1) (indices modulo 5). Attach a path of L=3m+10 new vertices v_1,...,v_L to x=a_0; every path link, including x--v_1, has multiplicity two. Use ordinary h=r=3 and the initial forced-negative family of all cheap shores of cardinality <3, just as in Agent71.

The graph has mincut 2 and underlying simple treewidth 2. A cheap cut cannot split a heavy bag. Every nontrivial cheap cut is either a two-link ring interval split, with the entire path placed with bag B_0, or a single double-link path split with the entire ring on the prefix side. In fact a nonuniform ring needs at least two unit crossings, and a nonuniform path needs at least two occurrences, so both cannot occur; and at most two ring transitions or one path transition are allowed. Conversely every such split is cheap. Therefore the edge-connectivity-at-least-three classes are exactly the heavy pairs and the single path vertices: any two different classes can be separated by one of these cuts. None has size three.

**YES.** The ring alone supplies eggs consisting of all connected ring sets meeting at least three bags. Two such bag supports intersect, and no cheap cut splits that bag, so there is no cheap separation. After at most two ring-vertex deletions, if one whole bag is lost the other four bags remain connected; otherwise all five bags survive in at most two components, since each deleted port destroys at most one ring link. Some component meets at least three bags. Thus every <3 deletion is avoided by one egg, including deletions on the added path.

**eta = 0.** Fix H with |H| <= 2. First reason on the actual components, then retain only one representative per minimal live signature, which is a restriction of the ground set in the arguments below.

If at most one vertex of the ring is deleted, its remaining vertices form one connected component C0 meeting all five bags. Every ring-interval shore hits either C0 alone (when it excludes bag B_0 and hence the path), or every component (when it includes B_0 and the path). These conclusions also hold when the attachment vertex x itself is deleted. Every path-prefix shore is in a nested family; every path-suffix shore is in another nested family, so their component hit sets form two inclusion chains. On any restricted ground set, a pairwise-intersecting nonempty family taken from two inclusion chains has a common point: the smallest selected set from each chain intersects the other, and lies in all selected sets of its own chain. If only one chain is represented, take its smallest set. Adding whole-ground or singleton sets cannot destroy Helly (a singleton, if selected, must be in every other selected set). Empty hit sets cannot occur in a pairwise nonempty intersecting family. This proves the claim in this case, even after deleting arbitrary signature representatives.

If both deletions lie in the ring and x survives, the path is attached to one of at most two ring components. If both x and b_0 are deleted, the rest of the ring is connected and the path is another component. At most two components give Helly immediately. In the remaining case x is deleted but b_0 survives; there are at most three components, namely a ring component C0 containing b_0, a possible second ring component C1, and the intact path T. If there are three, no cheap shore has hit set exactly {C1,T}: a ring-interval shore containing T also contains b_0; a suffix shore contains only path vertices; a prefix shore contains the whole ring. On a three-point ground set a non-Helly family must contain all three distinct two-point subsets: the triple criterion, or the minimal three-set argument, gives this directly. The missing pair prevents that obstruction. Any proper restriction has at most two points. Hence the family is Helly in every deletion, giving eta=0.

**kap >= m.** For j=1,...,m put p_j=3+j and q_j=m+7+j, and delete H_j={v_(p_j),v_(q_j)}. The three components are the ring with the first p_j-1 path vertices (prefix type P_j), the middle interval v_(p_j+1),...,v_(q_j-1) (M_j), and the terminal suffix v_(q_j+1),...,v_L (T_j). Each has at least three vertices, so it meets every initially forced-positive shore, which omits fewer than three vertices. The double-link cuts separate each pair of these components, with both sides of cardinality at least three. Their complementary unforced literals distinguish each pair in both directions. All three are therefore distinct minimal live signatures.

The m three-type domains are pairwise disjoint as sets of signatures. The full-path suffix shore contains every middle and terminal component but no prefix component. A middle component is contained in some proper unforced prefix ending before v_L; a terminal component contains v_L and hence is contained in no proper prefix. Thus the three groups of types are distinct. Within prefix types, the prefix shore ending at v_(p_j-1) distinguishes different p_j; within terminal types, the suffix starting at v_(q_j+1) distinguishes different q_j. Within middle types, the suffix beginning at v_(p_j+1) distinguishes different p_j. All the indicated separating shores and their complements have at least three vertices, so these are genuinely unforced literals. Consequently any core leaving at most two types in every domain must select at least one type from each of m disjoint domains, hence kap >= m.

This proves a strict parameter separation for the same initial filter, at constant h,r,treewidth,lambda and on YES instances not covered by the large edge-class gate. It is not a claim that the separation survives arbitrary additional sound unary filtering; nor is it a new ring existence theorem. The new result is the Helly-core recognition and exact solver, together with this explicit separation from the former parameter.

## 5. Reproduction and remaining question

Run node sims/helly_signature_core_agent20.js from the problem directory (no dependencies). It compares the triple characterization with direct pairwise-subfamily tests, checks persistence under every further restriction retaining the witness, compares minimum core branching with exhaustive core selection, and compares core-conditioned 2-SAT (implication reachability) with exhaustive orientations of abstract antichain-signature instances. It also checks every deletion of size <3 in five ring-path examples, including the disjoint planted three-signature domains, and independently enumerates the cheap cuts by edge-occurrence deletion for the first three sizes.

Recorded output: 2256 hypergraph checks (1343 non-Helly), 5084 persistent witness restrictions; 600 abstract instances (594 YES, 548 with positive core, max eta=5), plus an explicit three-signature obstruction. For m=1,3,6,12,20 respectively: vertices 23,29,38,56,80; oriented cheap shores 48,60,78,114,162; deletion checks 277,436,742,1597,3241; maximum minimal domain size 3 in each case, eta=0 and at least m disjoint three-type domains. Total 6293 graph deletion checks, PASS. Independent cut enumeration agrees for m=1,3,6. These are regression checks; the infinite theorem is proved above.

The original unrestricted Q6.4 remains open. The next precise question is whether eta is bounded after suitable sound filtering on a larger class of cut catalogues, or whether the underlying Helly obstruction can be localized/decomposed without a global core. Removing the fixed-ratio restriction remains separate. Agent26's robust K4 full-binary counterexample still shows that one cannot simply assume all residual hit-set hypergraphs are Helly. Prior Helly hypergraph characterization is credited; novelty of the scramble application and separation awaits independent review and external comparison.
