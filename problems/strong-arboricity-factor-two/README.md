# Strong arboricity versus twice arboricity (Bartnicki et al., Conjecture 2)

**Complete candidate disproof, awaiting independent reviews and priority check. No verified-count increment yet.**

[Proof](proof.md) (blob `dc98824def759155a1e3fed5527f22b818820cb5`, first committed `8416430cf634456e1115a334a9a4df70f41479d4`): for every k≥3, a finite simple connected graph has ordinary arboricity k and strong arboricity exactly 3k−3. Attach a (2k−3)-clique joined to both members of each twin pair of a sufficiently large complete bipartite graph K_{k,N}. Repeated color tuples force k forbidden colors on the spokes of one clique. The clique density is precisely within the Nash-Williams budget; an explicit cyclic edge-coloring proves equality. Thus k=4 gives ζ=9>8, refuting the conjecture, and the asymptotic ratio is at least 3.

Source: Bartnicki, Czerwiński, Grytczuk, Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, [DOI](https://doi.org/10.1007/s00373-025-02934-5), Section 3, Conjecture 2.

Independent verification: check original wording and equivalence to weak induced arboricity; compare priority with Axenovich et al. (2019), *Induced and weak induced arboricities*, and any later results. The source's Conjectures 1, 3 and 4 and its final matroid question are not counted as part of this candidate. See the [high-girth dossier](../strong-arboricity-high-girth/README.md) and [matroid dossier](../matroid-strong-arboricity/README.md).
