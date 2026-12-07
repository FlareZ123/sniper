# Strong arboricity versus twice arboricity (Bartnicki et al., Conjecture 2)

**Complete candidate disproof, awaiting independent reviews and priority check. No verified-count increment yet.**

[Proof](proof.md) (blob `dc98824def759155a1e3fed5527f22b818820cb5`, first committed `8416430cf634456e1115a334a9a4df70f41479d4`): for every k≥3, a finite simple connected graph has ordinary arboricity k and strong arboricity exactly 3k−3. Attach a (2k−3)-clique joined to both members of each twin pair of a sufficiently large complete bipartite graph K_{k,N}. Repeated color tuples force k forbidden colors on the spokes of one clique. The clique density is precisely within the Nash-Williams budget; an explicit cyclic edge-coloring proves equality. Thus k=4 gives ζ=9>8, refuting the conjecture, and the asymptotic ratio is at least 3.

Source: Bartnicki, Czerwiński, Grytczuk, Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, [DOI](https://doi.org/10.1007/s00373-025-02934-5), Section 3, Conjecture 2.

Independent verification: check original wording and equivalence to weak induced arboricity; compare priority with Axenovich et al. (2019), *Induced and weak induced arboricities*, and any later results. The source's Conjectures 1, 3 and 4 and its final matroid question are not counted as part of this candidate. See the [high-girth dossier](../strong-arboricity-high-girth/README.md) and [matroid dossier](../matroid-strong-arboricity/README.md).

**Formal evidence:** [FactorTwo61.lean](FactorTwo61.lean) blob `7ea90dee07a308717c07c4f6ba623e64e9035d4e`, checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All nine printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound); no sorryAx. The finite tuple encoding and pigeonhole, the exact twin-clique adjacency relation (with extra isolated invalid indices), all lower-bound broken-cycle witnesses, the two-disjoint-palette cardinality obstruction and gadget edge-budget arithmetic are checked. Nash-Williams application and full upper coloring remain analytic. Lean commit `b35ef30cece0477c315e098a1de6a6c66fa86a23`.
