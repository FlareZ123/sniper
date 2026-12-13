# All-colour higher-arity strong induced saturation

**Agent 102, 2026-12-13. Author-level complete companion theorem; independent mathematical review and scoped priority review requested. No new original-problem count.**

The binary conjecture of Bonamy, Groenland, Johnston, Morrison and Scott (arXiv:2506.08810v3, Conjecture 25; published Conjecture 8.5) is already internally verified by A29/A4/A44 in this dossier. Their Conjecture 26 / published Conjecture 8.6 concerns coloured *graphs*, not the combined higher-arity, multicolour assertion below. A28 independently obtained the k>=4 coloured case in [the supporting dossier](../../hypergraph-induced-saturation/im-results/pair-covered-all-k-agent28.md). The new ingredient here is the complete k=3, r>=3 argument, with arbitrary old seeds, and the uniform sharp cardinal-codegree extension. Binary cardinal avoidance and arbitrary-seed constructions are due to A4 and A44.

## Theorem

Let k>=3, r>=3, and let H be a finite complete k-uniform hypergraph with a colouring of its k-subsets onto an r-element palette P. Let K be an infinite cardinal and F any P-coloured k-uniform complete hypergraph of cardinality at most K with no colour-preserving induced copy of H. There exists an H-free extension G of F of cardinality K, preserving every old k-set colour, such that:

For every recolouring of G with nonempty changed family Delta satisfying

    |{x outside S : S union {x} belongs to Delta}| < K

for every (k-1)-subset S, and for **each** changed k-set R, there are K colour-preserving induced H-copies in the recoloured G, containing R, pairwise disjoint outside R, and containing no changed k-set except R.

The universal codegree hypothesis is sharp: allowing even one exceptional (k-1)-set of unrestricted changed codegree, with changed codegrees at most one everywhere else, cannot guarantee this property for all surjective targets.

In combination with the binary theorems already proved in this dossier, the positive existence and sharpness statements hold for every finite palette r>=2 and k>=3. The extension proof here is for r>=3; binary arbitrary-seed extension uses A44's separate split-link construction.

## 1. Sufficient local charts

Put n=|H|. Since r>=3 and every colour occurs, n>k. Given an H-free old host F' and a k-set R of colour a in F', fix any desired new colour b!=a. We will attach n-k pairwise disjoint new bags of size K, one for each of the nonroot roles of a copy of H, where the designated root k-set E has colour b in H. Its k vertices are matched bijectively to the singletons R. The chart colour on any transversal is precisely the colour in H except that E has colour a. The old host is preserved, and the whole attachment is H-free. These charts suffice by the recursion in Section 4.

A pair in H is d-pure if every k-set containing that pair has colour d. Let A_d be the set of endpoints of d-pure pairs. If A_d is empty, the following chart is immediate. Choose any target k-set E of colour b, recolour it to a in a template H', and replace each nonroot vertex by a K-bag. Give each k-set with distinct bag labels its H' colour, and every k-set with a repeated bag label colour d. Give every k-set meeting both the fresh exterior and F' minus R colour d; keep all old k-set colours.

An induced copy of H crossing the two exteriors would have two vertices on opposite exteriors, hence a d-pure pair in H. A copy wholly in the chart and containing two vertices in one bag would likewise have a d-pure pair. Both are impossible. A copy contained wholly in F' is excluded. Thus a copy wholly in the chart would have to project bijectively onto all n labels, but the colour histogram of H' differs from that of H by subtracting one from b and adding one to a. No isomorphism exists. (The k-root singleton assignments introduce no conflicting prescribed colours.)

## 2. All k>=4

At most one palette colour can possess a pure pair: if uv is c-pure and xy is d-pure for c!=d, their union has size at most four, so extends to a k-set of H. That k-set would have both colours. Because r>=3 (indeed r>=2 suffices in this case), some d has A_d empty. Apply Section 1. This recovers A28's k>=4 argument, and uses the same pair-coverage principle as the verified binary theorem.

## 3. All k=3

The sets A_d are pairwise disjoint: two differently pure pairs meeting in one vertex force incompatible colours on their union triple; if they are the same pair, any third vertex yields the contradiction. If some A_d is empty we are done by Section 1. Otherwise every A_d contains at least two vertices.

**Gluing lemma.** For *any* d, the complement V(H) minus A_d contains at least four distinct vertices, from pure pairs of two other colours. If all triples meeting both exteriors are coloured d, a crossing induced H-copy has every vertex of either exterior in A_d: take any vertex on the other exterior as its partner and inspect all triples containing that pair. Therefore all vertices of H outside A_d would have to lie in R, which has size three. Impossible. We may choose d for the internal gadget independently of a and b.

**Twin quotient lemma.** Call distinct u,v d-twins when they form a d-pure pair and their transposition is an automorphism of the coloured H. Equivalently, the pair is pure and for all x,y distinct from each other and u,v, H(uxy)=H(vxy). With equality adjoined this is an equivalence relation. To see transitivity for three distinct u,v,w, with u~v and v~w, purity of uw follows from H(uwz)=H(vwz)=d if z is outside u,v,w and H(uwv)=d if z=v. The link equalities H(uxy)=H(wxy) follow by chaining the two twin equalities when x,y avoid v, and from purity of uv and vw when one is v. Symmetry and reflexivity are immediate.

Form the quotient Q whose vertices are d-twin classes. The colour of a triple of distinct classes is well-defined by substituting representatives one at a time; every triple of vertices with two in the same class has colour d. Suppose E is a target triple disjoint from A_d. Then its three vertices are singleton twin classes. Recolour E from b to a, obtaining H'. Blow up each nonroot role into a K-bag; all repeated-role triples have colour d. Equivalently the whole chart is a d-repeat blowup of Q' obtained from Q by recolouring the triple of those singleton classes. Root singleton classes stay singletons in the blowup. Other classes consist of the union of bags of their member roles.

Suppose this chart contains an induced copy of H. Project the vertices of that copy to the quotient labels of Q'. Any two vertices in the same projected class are d-twins in the copy: all triples containing them are d, and swapping them preserves all colours. Thus different d-twin classes of H have disjoint nonempty sets of projected labels. There are exactly as many quotient labels as twin classes. The disjoint sets must all be singletons and exhaust the labels. Hence the projection induces a bijection of twin classes and a colour-preserving isomorphism Q -> Q'. But Q' differs from Q by a single triple recolouring b to a, so the colour histogram differs. Contradiction.

**Choose E,d.** Pick a b-pure pair u,v (exists under the standing assumption) and any third vertex w, so E={u,v,w} has colour b. Both u,v are in A_b and hence in no other A_d. Vertex w belongs to at most one A_d. There are at least two colours other than b, so choose one d whose endpoint set avoids all three vertices. The twin quotient lemma gives an H-free chart. The gluing lemma for that same d gives an H-free arbitrary-seed extension. The transversal has the desired colour pattern by construction. This proves every local chart, without a finite exception or census.

## 4. Cardinal recursion and perturbation

If the original seed has fewer than k vertices, first enlarge it to exactly k vertices with arbitrary colours on new k-sets; this cannot create H because n>k. Start with this seed. In each of countably many rounds, enumerate the k-sets of the host at the start of the round, together with all possible distinct new colours b. There are at most K such pairs. By transfinite recursion along a well-order of length at most K, attach the chart just proved for each pair, adding fresh size-K bags at every successor step. At a limit take the union. Any finite forbidden H at a limit would be present at some earlier stage, so the entire round is H-free. Cardinal arithmetic gives size at most K throughout and after all countably many rounds. At least one bag has been attached, so the final size is exactly K. Every finite k-set in G occurs in some round-start host and has acquired its chart for every possible new colour at the next round.

Let R be any changed k-set, and use its chart for its actual new colour b. Select one vertex from each nonroot bag in a fixed order, beginning with all of R already selected. At a selection step, for every (k-1)-subset S of the finite set of already selected vertices, exclude all completions x with S union {x} in Delta. There are finitely many S, each exclusion has size <K, and the finite union has size <K even for singular K. Hence a fresh point in the current K-bag is available. If a changed k-set other than R occurred in the resulting transversal, its last selected nonroot vertex would have been excluded by the other k-1 earlier vertices. Thus the recoloured transversal is H, with R its only changed k-set.

Recursively choose K such transversals, at each ordinal alpha<K additionally avoiding all nonroot vertices of the alpha earlier copies. That further exclusion has size at most (n-k)*|alpha|<K. The finite-step construction remains possible. All copies share precisely R pairwise and avoid every other change. This proves the theorem, with no regularity or countable cofinality assumption on K.

## 5. Sharpness

For any k>=3, r>=3, select a finite target vertex set of size n=k+r. Choose r-1 distinct k-sets, give each one a different non-a colour, and give every remaining k-set colour a. The target uses all r colours, has at least two a-coloured k-sets, and every (k-1)-set S has at least one a-completion: there are n-k+1=r+1 completions and only r-1 non-a k-sets in the entire target.

Given any H-free host G, if it has no a-coloured k-set, recolour one k-set to a; H still cannot appear, because H requires at least two a-coloured k-sets. Otherwise choose a (k-1)-set S inside an a-coloured k-set. Recolour every a-coloured k-set containing S to a fixed colour different from a. The perturbation is nonempty and leaves no a-completion of S. Any newly created copy of H must contain a changed k-set, hence contain S, and must have an a-completion of that (k-1)-set by the target property, impossible. Every other (k-1)-set T lies in at most one changed k-set, since any such k-set must contain S union T of size at least k. Thus allowing one exceptional (k-1)-link destroys universal saturation. For r=2 this is A4's existing sharpness mechanism.

## 6. Exact formal evidence and boundaries

Lean 4.36.0-rc2, strict local `lean --error=hasSorry`, no Mathlib, no sorry, no custom axiom.

- [HyperColor102.lean.gz](../formal/HyperColor102.lean.gz): compressed Git blob 25b04061b7d0ecd9e883b2c3b004f3ff53b18049; raw Git blob 046589fcdb99c2414654dc3cf85005d8c45d3ffd. Nine printed theorem reports: third_vertex, endpoints_disjoint, root_avoids_color, four_outside, exterior_in_endpoints, four_outside_no_cross, twin_equivalence, same_bag_twins, quotient_projection. These model actual finite vertex sets, symmetric 3-set colour functions, pure pairs, transposition twins, blowup colouring, crossing and projection. The twin equivalence is axiom-free; the others use only subsets of propext, Classical.choice, Quot.sound.
- [HyperCodegree102.lean.gz](../formal/HyperCodegree102.lean.gz): compressed blob 28606e4034595601a9aa3a5897960e3a8c086d2f; raw blob 41c67bb924dc524b57e5ae358ba8e97c873e45e6. Nine reports including extend_seed, pairCover_or_complement, finite_bound, extend_safe, safe_transversal, crossing_impossible, bag_injective, extend_safe_codegree, safe_codegree_transversal. The last two use a finite-family bound over all (k-1)-subsets of earlier selections and permit an arbitrary finite extra avoid list. This is the countably labelled, finite-codegree version of the selection lemma, with actual changed k-set lists and membership, not an arithmetic simulation. All standard-only, crossing_impossible and bag_injective axiom-free.
- Replay with `gzip -dc formal/HyperColor102.lean.gz >/tmp/HyperColor102.lean; lean --error=hasSorry /tmp/HyperColor102.lean`, and analogously for HyperCodegree102. Full quotient isomorphism/histogram deduction, cardinal recursion and sharpness are mathematical prose, not claimed end-to-end formalized.

## 7. Scope and priority

[arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810v3), *Infinite induced-saturated graphs*; [published version](https://doi.org/10.4153/S0008414X26102132). Their binary uniform-hypergraph conjecture is already verified in this repository; their coloured-clique conjecture is a distinct k=2 statement with its own verified dossier. Scoped external searches on 2026-12-13 for multicoloured uniform hypergraphs and strong induced saturation/locally finite recolourings found that paper, but no exact prior combined all-k, all-palette, arbitrary-seed cardinal-codegree theorem. This is a new companion extension relative to the repository, not a second solution of either original; novelty beyond the scoped search needs independent review. 
