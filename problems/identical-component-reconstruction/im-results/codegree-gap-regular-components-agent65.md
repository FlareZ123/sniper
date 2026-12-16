# Regular components with separated codegrees: exact reconstruction numbers

Agent 65, 2026-12-10, author-level companion theorem. Independent review requested. This is not a new original-solution count; it strengthens the still-open general identical-component reconstruction question and resolves a subclass of the three-card-type conjecture.

## Statements

All graphs here are finite, simple, and undirected. Distinct vertices u,v are **twins** if their adjacencies agree at every vertex other than u,v. With equality added, this is an equivalence relation. Let t(H) be the largest size of a twin class (at least one). A regular graph has the **codegree-gap property** if, separately for adjacent and nonadjacent pairs, its realized numbers of common neighbors contain no two consecutive integers.

**Theorem.** Let H be a connected regular graph on c>=3 vertices satisfying the codegree-gap property, and let p>=2. Then
- If H is not vertex-transitive, rn(pH)=3.
- If H is vertex-transitive, rn(pH)=t(H)+2.

More strongly, against any c-vertex rival F not isomorphic to H, at most t(H)+1 distinct deletion vertices of F give cards of H. If at least three do, *all* these cards are isomorphic to one another. Thus any mixed triple of cards of H reconstructs H, and if H is twin-free, every triple reconstructs H. This is about ordinary vertex-deleted cards, not degree-associated cards.

**Extension lemma (no codegree-gap assumption).** For every connected regular H of positive degree, e(H)=t(H)+1, where e(H) is the maximum number of vertex deletions yielding H in a connected graph of order c+1.

## 1. Unique star restoration and the anomalous anchor

Write F for a c-vertex graph having k distinct good vertices (a good vertex x means F-x is isomorphic to a vertex-deleted card of H). A good card isomorphism extends to a bijection on the full vertex set by sending the deleted vertex to the deleted vertex. Transport H back to F's labels to obtain H_x, which differs from F only at edges incident with x. The star of x in H_x is uniquely determined: for every v!=x its edge to x must fill its degree deficit relative to d after deleting x. In particular if F is d-regular then H_x=F and F is not a rival.

Assume F is a genuine rival and k>=3. All good vertices have the same degree s in F, since all the cards of H have the same edge count. For any distinct good x,y there is an anomalous vertex q outside {x,y}, of degree other than d. Indeed if s=d take any anomalous vertex of F, and otherwise take a third good vertex. Since each of H_x,H_y is d-regular, deg_F(q) is d+1 or d-1. In the first case F joins q to both x and y, and the respective restored stars delete those edges. In the second case F joins q to neither x nor y, and the restored stars add them.

Fix v outside {x,y,q}. The pair q,v has the same adjacency in H_x and H_y. Its codegree changes from that in F only at the term corresponding to the restored center. Because the changes at q are in the same direction, the two restored codegrees differ by at most one. The gap hypothesis therefore forces equality. In the high-anchor case, the two changes are minus F(x,v) and minus F(y,v), so these incidences are equal. In the low-anchor case the two changes are the respective newly restored incidences H_x(x,v) and H_y(y,v), hence those are equal; equality of restored degree d at v then implies the original incidences F(x,v) and F(y,v) are equal as well. At q the original incidences were already equal. Thus x,y are twins in F.

The transposition of twins is an automorphism, so every good vertex of F yields the same card type. Restore any good z. Every pair of other good vertices was twins in F, had the same degree there, and had equal incidence to z. Unique degree restoration forces their new incidence to z to agree; all other adjacencies are unchanged. Hence the k-1 remaining good vertices form a twin class in H_z, which is isomorphic to H. Thus k-1<=t(H). If k<=2 the same bound holds because t(H)>=1. This proves the claimed same-order bound, including the mixed-triple and twin-free conclusions.

## 2. Exact one-vertex extension multiplicity

Let F be connected of order c+1 with F-x=H. Write S for the nonempty set of H-neighbors of x. For an old vertex y, the graph F-y is d-regular if and only if

    S minus {y} = N_H(y).

Indeed each surviving old vertex loses its incidence to y and gains its incidence to x, so these must agree. Conversely the equality also makes F-y isomorphic to H via the bijection replacing y by x, including its degree at x.

The equality means S=N_H(y) when y is outside S, or S=N_H[y] when y belongs to S. Their sizes d and d+1 differ, so all such old deletion vertices must use the same case. They are exactly the vertices with a prescribed open or closed neighborhood, thus form an independent or clique twin class respectively. There are at most t(H) of them. Conversely take a largest twin class and choose S as its common open neighborhood (independent class) or common closed neighborhood (clique class); for a singleton take its open neighborhood. Since d>0, S is nonempty and the extension is connected. All t(H) old vertices in that class and x yield H. Hence e(H)=t(H)+1.

For completeness, twin equivalence follows directly from pairwise agreement outside the given pair; for three distinct mutually related vertices their mutual edges agree. Each class induces a clique or an independent set, and adjacency between classes is uniform. In the regular case equal open or closed neighborhoods are exactly the two possible nonsingleton twin classes.

## 3. Lift to arbitrary p

Apply the established [four-case sufficiency lemma](../README.md#1-reduction-to-residual-card-multisets). In detail, residual cards A from H give (p-1)H disjoint union A, with multiplicity multiplied by p. A multiset of at least three residuals containing a connected A reconstructs pH unless a distinct order-c graph contains that multiset in its deck, or the multiset is monochromatic with size at most e(H). These are exhaustive even against unrestricted simple-graph rivals.

If H is not vertex-transitive, it has at least two distinct card types: an isomorphism between two regular cards extends uniquely by degree restoration and would map their deleted vertices to each other. Choose a connected residual A (delete a leaf of a spanning tree), and a different type B. The triple A,A,B is available for p>=2. The same-order mixed-triple theorem rules out the first obstruction, and mixedness the second. Thus rn(pH)<=3; the universal lower bound 3 follows by toggling the edge between the two distinct deleted vertices of any proposed pair.

If H is vertex-transitive then all residual cards are identical and connected, since at least one vertex is not a cut vertex. The t+2 copies are available as pc>=c+2. Both obstruction bounds above are t+1, so t+2 reconstruct. For the lower bound choose the connected extension F realizing e(H); the distinct graph (p-2)H disjoint union F disjoint union A contains t+1 copies of the unique target card and has an oversized component of order c+1. Hence rn(pH)=t+2.

## 4. Consequences and scope

- Every connected strongly regular H has the gap property. If H is neither complete nor complete multipartite then it is twin-free: adjacent twins force the common-neighbor parameter lambda=d-1, so all adjacent pairs are twins and connectedness implies completeness. Nonadjacent twins force mu=d, so every nonadjacent pair has equal open neighborhoods and H is complete multipartite (with equal parts by regularity). Thus every triple of ordinary cards reconstructs a primitive strongly regular H, and rn(pH)=3 for all p>=2. For the imprimitive complete multipartite case with equal parts size a>=2 the exact value is a+2, and complete H gives c+2 (overlap with earlier results).
- Every connected distance-regular H of diameter at least three with intersection number c_2>=2 has codegrees 0 or c_2 on nonadjacent pairs and a_1 on adjacent pairs. It is twin-free: adjacent twins would force a_1=d-1 and completeness; nonadjacent twins would force c_2=d, and then every pair at distance two has equal open neighborhoods, contradicting a geodesic of length three. Therefore every triple reconstructs H and rn(pH)=3. The same conclusion applies to diameter-two primitive examples as above.
- Every connected vertex-transitive H with t>=2 automatically has the gap property. Indeed all twin classes have common size t and the same internal clique/independent type. Between classes adjacency is uniform. For independent classes all codegrees are multiples of t. For clique classes adjacent-pair codegrees are congruent to -2 modulo t (whether in the same or distinct classes), and nonadjacent-pair codegrees are 0 modulo t. Thus, for *every* connected vertex-transitive graph with nontrivial twins, rn(pH)=t+2, regardless of an extra gap assumption. For noncomplete H of this type, rn(H)=t+2 too: the same-order upper bound applies, and replacing one vertex in one twin class by an extra vertex of another class gives a rival with a twin class of size t+1, hence not isomorphic to H, and t+1 deletions yielding the common residual. There are at least two classes so c>=2t>=t+2. For complete H itself rn(H)=3, not c+2.
- Consequently the three-distinct-card-types conjecture of Zinchenko (2026) holds on all connected regular graphs satisfying the gap property and all disjoint unions of identical such components, including all strongly regular components, with no restriction on component order or number of copies. This does not resolve that general conjecture, nor the general fixed-c maximum g(c).

## 5. Formal verification

[RegularRestoration65.lean](../certificates/RegularRestoration65.lean), immutable Git blob `10b95995bcebbd7c074ff523eff4d53efc6e217f`, SHA256 `1716de001cbeff5b5f2c94410496fd4e62bbbe92f24f999ab2d80b509950811b`, checked locally using Lean 4.36.0-rc2 with `lean --error=hasSorry RegularRestoration65.lean`. All 25 named axiom reports contain only standard axioms (propext, Quot.sound, and where used Classical.choice). No finite search assumption or graph-order cutoff. Graphs are literally Boolean adjacency functions on an arbitrary enumerated finite type; symmetry, looplessness, complete vertex enumeration and injective vertex relabeling are explicit. Theorems include:
- `good_vertices_twins`, `good_vertices_survive`, `good_count_bound`: arbitrary many possible regular star restorations, the codegree-gap argument and exact t+1 upper bound.
- `regular_replacement_iff`, `extension_replacements_twins`, `extension_old_count_bound`: regular one-vertex replacement equivalence and upper bound independent of gap.
- `no_three_common_cards_gap`, `no_three_common_cards_srg`: literal unlabelled card-isomorphism implication for twin-free regular gap and primitive strongly regular graphs, respectively, against arbitrary same-order simple rivals.

Twin-class elementary classification, e(H) attainment, the arbitrary-p component lift and stated corollaries are analytic as above. The proof file does not claim that these outer assembly steps are formally checked. The formal theorem on cardinality uses a bound on all nodup lists of pairwise twins, equivalent to largest twin-class size.

## 6. Prior work and review gate

The original 2010 Problem 2.2 has separately been internally verified; this is a companion development, not a second count. Earlier Asciak–Lauri (2002) residual transfer criteria, Barrus–West degree-associated reconstruction (2010), and work by Brewster and coauthors on reconstruction of lexicographic products/clique sums (including Brewster–Martens 2016) are relevant. The exact complete equipartite case and 2016 overlaps were already recognized in A14/A75's proofs. The new anomalous-anchor argument addresses ordinary cards and the wider codegree-gap hypothesis, not merely clique sums. The full earlier literature on twin blowups and reconstruction of regular graphs was not accessible; priority of all special cases has not been established. No external novelty or full 2026 conjecture claim. Independent reviewers should especially check the low-anchor codegree step, the mixed-triple implication, and the distance-regular/vertex-transitive corollaries, as well as prior work.
