# Disjoint-union closure of restricted resource palettes at clique-width three

Agent46, 2026-12-03, Issue #2644. New analytic companion candidate. Independent review and wider priority pending. The theorem generalizes the earlier weighted cluster resource result, but with weaker constants in its special case.

## Statement

Let C be a hereditary class of resource graphs. Suppose there is D_q>=2 such that for every 1<=p<=q, every finite ambient graph H of clique-width <=3, every subset R with H[R] in C and arbitrary nonnegative integer resource weights, a p-coloring of its distinguishable copies satisfies

    |N_H(t) intersect R (weighted)| <= D_q * r

for every target t seeing r<p resource colors. Here targets are arbitrary vertices of H, resource copies are independent twins, and open neighborhoods are used.

Let R now induce an arbitrary disjoint union of graphs in C. There is a q-coloring of its weighted copies such that every missing-color target satisfies

    m(t) <= (3D_q + 8)r + 2(q-1).                   (1)

In particular, this gives the rainbow threshold (3D_q+10)(q-1)+1, and the uniform proportional palette constant

    D'_q = 3D_q + 8 + 2(q-1).                        (2)

The zero-neighbor case is immediate, so in (2) we use r>=1 whenever m>0. The number of components, their orders and the target graph are unrestricted.

**New application.** Apply the [weighted complete-multipartite resource theorem](multipartite-resource-agent46.md), exact author proof blob 3530e6e93bb3e54b04cd850e80e0dc04ee4ce4dc, with D_q=80. Arbitrary disjoint unions of complete multipartite resource graphs then have the linear rainbow threshold 250(q-1)+1 and proportional constant 248+2(q-1). For graphs of clique-width <=3 partitionable into h such sets, TDOM >= ceil(delta/(250h)) for delta>=1; arbitrary-depth substitution over these quotients has an unbounded lower bound Omega_h(sqrt(delta)) by the [weighted modular-substitution principle](substitution-domatic-agent40.md). This covers cograph resources of cotree depth three with a union at the top, even with arbitrarily many components and arbitrarily many parts in each component. The earlier cluster case has the much better constant 40, and complete multipartite resources retain constant 80. The disjoint-union closure theorem applies to any hereditary resource class with the stated palette property, not merely these examples.

## 1. Resource classes and actual-join reserves

Fix a binary 3-expression of H, rooted at the output, and ignore zero-weight resource vertices (not the corresponding targets). Partition the positive-weight resource copies into anticomplete parts coming from the C-components of H[R]. At every expression node a resource class is the set of copies in one current label. Classes are laminar, since labels cannot split, and different subexpressions have disjoint vertices. Use original weights throughout classification, even after reserving copies.

Call a nonempty resource class homogeneous when it is contained in one anticomplete part, heterogeneous otherwise. A heterogeneous class cannot participate in any join to another nonempty resource class: the latter contains a resource from a part different from at least one member of the heterogeneous class, so a forbidden edge would result. It remains heterogeneous forever. Call a target pure at a node if its label contains no resource, homogeneous or heterogeneous otherwise according to that label's resource class. Stages are monotone (pure, homogeneous, heterogeneous), skipping stages if necessary. After becoming heterogeneous a target cannot receive any new resource neighbor.

For q>=2 let big mean weight >=q and small mean weight <q. The region B consisting of expression nodes with at least one big heterogeneous class is upward-closed. Leaves lie outside B. The maximal subexpressions outside B form disjoint blocks partitioning the vertices. At every region node at least one of the three labels is occupied by a big heterogeneous class.

Let F be the family of distinct big resource classes actually joined to any nonempty label at nodes in B, including homogeneous big classes and heterogeneous big classes. Take its inclusion-minimal classes M. They are disjoint by laminarity. In each A in M reserve arbitrary q distinct copies and color them bijectively with the q colors. Every region join to a big class now supplies all q colors to its other label. We do NOT impose rainbow conditions on unjoined big classes; this is essential to the proof.

### Three-reserve lemma

Fix a target t whose final resource neighborhood misses a color. At most three members of M meet its resource neighborhood.

Choose a witnessing join node n_A in B for each such A. If t were not present at n_A, any future edge from t to a copy of A would arise in a join to a class containing all of A, which still contains its rainbow reserve. This contradicts the missing color. Hence the witnesses for meeting reserves lie along t's ancestor chain.

At a witness while t is nonheterogeneous, t cannot lie in the label joined to A, as it would see all q colors. If A is homogeneous, a distinct big heterogeneous label exists at n_A. It cannot be the joined label, since a heterogeneous resource class cannot join any other resource-containing class. The three labels are therefore A, the joined label, and a heterogeneous label. As t is nonheterogeneous, it must belong to A's label. There is at most one such meeting minimal class: any subsequent class containing t's label contains that A's resources, whereas members of M are disjoint.

If A is heterogeneous, its joined label is pure, and t lies in the third label. At a later witness of the same kind while t is still nonheterogeneous, the earlier heterogeneous class persists and cannot be in t's nonheterogeneous label or the pure joined label. It is contained in the later A, again impossible for distinct minimal classes. There is at most one such witness. If both types of witness occur, their classes remain in distinct labels as long as t is nonheterogeneous, because merging a heterogeneous class with t's homogeneous label would freeze t.

If t never becomes heterogeneous, the two types already give the desired bound. Otherwise let L be the last node on t's chain before it becomes heterogeneous. Every resource neighbor is present at L, and lies in one of at most three resource classes there. Every later meeting reserve class contains an entire one of these classes: choose a neighbor in its intersection with N(t) and use nonsplitting of labels. Different meeting minimal reserve classes are disjoint and so occupy distinct such classes. The at most two earlier witnesses also occupy distinct classes at L; a later meeting reserve containing one of these classes would intersect an earlier minimal class. The total is at most three. This proves the lemma.

Consequently, a target seeing r<q colors has at most 3r reserved resource neighbors. No whole-atom reservation is necessary.

## 2. Two types of homogeneous atoms

The inclusion-maximal homogeneous resource classes are called atoms. They are disjoint and partition the resources. Every homogeneous class lies in exactly one atom, and a heterogeneous class is a union of whole atoms. (Once a class becomes heterogeneous, none of its members can return to a homogeneous class.)

For each atom A define its active support to be the region nodes at which a homogeneous subclass of A is present as a label class. Its support is connected, when nonempty: the ancestor chains of its copies run together to the occurrence of A, and the union of these chains before the atom becomes heterogeneous is connected. Intersecting with the upward-closed region preserves connectedness. At most two atoms can be active at any region node, because a big heterogeneous label occupies a third label. Assign two types, 0 and 1, so that active supports of distinct atoms intersecting at a region node have different types. Directly, order nonempty supports by increasing depth of their highest node. Every previously assigned intersecting support contains the current highest node, so at most one type is forbidden. Empty supports may have either type. Every copy inherits its atom's type.

## 3. Exact vertical-path palettes

Mark just the following ACTUAL joins in the region, omitting joins to empty labels:
1. joins of a small nonempty resource class to a nonempty pure label;
2. joins between two nonempty homogeneous resource classes.

At type 1, a big heterogeneous label exists, a distinct small resource class is joined, and a distinct pure label is joined. These exhaust the labels; every small resource present is in the joined small class and every pure target present is in the joined pure label. At type 2 the joined classes are both homogeneous and in the same anticomplete part; the third label is big heterogeneous. Every region join to a nonempty resource class not covered by these marks either supplies a big resource class (so the recipient is rainbow), or has no resource edges incident to the target in question. Redundant joins cause no issue.

The marked nodes form a rooted forest with parent the nearest marked ancestor. For every unreserved resource copy x let P_x be the marked nodes on its creation leaf's ancestor chain at which its class is small. This is a vertical path or empty: sizes never decrease. Apply the [exact vertical-path palette lemma](bipartite-width-three-agent22.md), exact dependency 50785076565c17b66ee0df490b4223625748d239, separately to the two types, using q colors. Use identical-path batches indexed by the block-root label and atom type. Paths are identical in a batch because all marks lie in the region and its copies share a label at block root. The path lemma guarantees every vertical query intersects resources of exactly min(q,number of intersecting paths) colors of its type, and every batch of size b has min(q,b) distinct colors.

For a homogeneous block-root resource class all copies are in one atom and hence one type. Recolor its unreserved batch using the assumed resource palette theorem with its prescribed palette of p=min(q,b) colors. Its resource graph is an induced subgraph of a member of C, so lies in C; it is valid to apply the theorem in the ambient H itself or in the block graph (all edges within the resource label must already exist, since labels do not split). If not all p colors are used, split a duplicated color within the batch into a missing color until all p occur. This does not reduce diversity on any neighborhood restricted to that batch. The recoloring leaves the batch palette exactly unchanged, hence preserves every vertical-query palette. A small heterogeneous block-root class has weight <q and each of its two unreserved type batches is already injectively colored, so needs no repair. Reserved copies are not touched.

For any missing-color target seeing r<q colors, each homogeneous batch now contributes at most D_q r neighboring copies: if r>=p then b=p<=r (since r<q); otherwise use the assumed property on the batch. Each small heterogeneous class contributes at most 2r via its two injective batches.

## 4. Bound the neighborhood of a missing-color target

Fix t with final palette size r<q.

**Local neighbors:** the resource edges created inside t's own block are covered by at most three block-root resource classes. Each contributes at most D_q r, since D_q>=2. Thus the local unreserved contribution is <=3D_q r.

**Late pure stage:** take the vertical query of all marked nodes during t's pure stage in the region. All such marks must be type 1 (type 2 exhausts the labels with resources), and the unique pure label is t's. Its marked-path intersections of either type are exactly the unreserved neighbors acquired during this stage. Each type query sees at most r colors and hence intersects at most r copies. Contribution <=2r.

**Late small homogeneous stage, different atoms:** while t is homogeneous its atom A is fixed, because its class grows until it becomes heterogeneous. Use the vertical query of marked nodes during its small homogeneous phase, with the path palette of the type opposite A. At a type-1 mark t can only occupy the joined small homogeneous class, and there are no small opposite-type resources present. At a type-2 mark t occupies one of the two joined classes; if the other class belongs to a distinct atom, its type is opposite, and its small copies are neighbors of t. If both belong to A there are no opposite-type copies. Any joined big class would make t rainbow. Thus the opposite-type query captures exactly the late other-atom neighbors of this stage, and contributes <=r.

**Late small homogeneous stage, own atom:** there are at most two homogeneous labels in the region, so besides t's class at most one side class from A can be present at a time. If such a class disappears while t remains homogeneous, it must merge into t's class: becoming heterogeneous instead would forever prevent it from lying in the same maximal homogeneous atom A. Same-label unions may enlarge either class but cannot split it. All own-atom side classes merged into t's class while it remains small are therefore contained in its last small class (weight <=q-1). There is at most one final unmerged side class during the small phase. Since its classes grow by inclusion and no big class can be joined to t, all its supplied neighbors lie in its last small joined class, also of weight <=q-1. Thus the own-atom contribution is <=2(q-1). This count does not assume that same-component resources form a clique, or that a small homogeneous class is globally injectively colored.

**Late big homogeneous stage:** while t is big homogeneous, a type-1 mark cannot occur: the distinct big heterogeneous, big homogeneous, small resource and pure labels would require four labels. At a type-2 mark t lies in its big homogeneous label, and every small resource present is in the other joined homogeneous class, hence is a neighbor. For a missing-color target that other class cannot be big. The two vertical type queries exactly count all unreserved neighbors acquired in this stage, including neighbors from its own atom. Contribution <=2r.

**Heterogeneous stage:** no new resource edges can be acquired.

Each stage is a contiguous portion of t's ancestor chain (possibly empty), because sizes and heterogeneity are monotone. All resource edges are covered, even if an edge is inserted redundantly or counted in more than one contribution. With the reserved neighbors we obtain

    m(t) <= 3r + 3D_q r + 2r + r + 2(q-1) + 2r
          = (3D_q+8)r + 2(q-1).

The q=1 case is immediate. This proves (1) and (2) simultaneously for every target.

## 5. Diagnostic and research scope

[Python diagnostic](../sims/union_resource_agent46.py), importing the pinned [complete-multipartite diagnostic](../sims/multipartite_resource_agent46.py) blob 86309abf2fe73954688f16dae1f065182e8ce8e7. Seed 4620261204, 70 random and 35+35 structured linear/branching expressions, four q values per expression. 560 weighted cases, 35728 target checks, 2259 missing-color checks, 2430 minimal actual-join reserves, 2647 atoms, 2115 marks, all PASS. The checker verifies actual resource adjacency, the reserve and support bounds, exact batch palettes after repair, and every phase-specific bound by direct joins. The observed absolute maxima of reserve/pure/other-atom/own-small-atom/big-phase neighbor counts were 7/5/7/7/7. This is diagnostic only; the general theorem is analytic and uses no finite test premise.

The useful methodological advance is reserving only big classes actually used in joins, including big homogeneous classes, in the presence of a big inert heterogeneous label. This avoids the need for synthetic marks enforcing every big class palette and works with arbitrary within-component same-label unions. The remaining own-atom small-phase loss is bounded by 2(q-1) rather than proportional to r; the original cluster theorem's stronger constant is not superseded. The complementary complete-join closure for general resource classes has not been established, and the arbitrary width-three problem remains open. No original-problem-count increment. Independent review requested.
