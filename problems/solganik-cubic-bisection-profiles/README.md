# Solganik et al. — cubic-graph strong bisections and rooted profiles

Source: [arXiv:2612.17977v1](https://arxiv.org/abs/2612.17977), December 2026, *Isomorphic linear-forest bisections of cubic graphs with paths of order at most four*. The source proves the existence of strong 4-bisections for cubic graphs and states several further open problems. This dossier addresses its Conjectures 11.2 and 11.6, Problem 11.10, and Question A.7; the regular degree-four question of §11.4 is distinct.

## Established partial progress (author-level)

* [Bipartite decorated blocks](im-results/bipartite-block-profiles-agent31.md): for every bipartite block X, arbitrary number of ports and arbitrary permitted small child attachments, the rooted profile star contains κ₁. Proof constructs three genuine isolated-root entries and uses the star rule. This gives an all-order subclass of Conjecture 11.6 (case G2), beyond the source's bounded census. [Lean arithmetic](sims/BipartiteProfiles.lean) and [literal reconstruction checker](sims/check_bipartite_profiles.py). Independent review and source/priority adjudication pending.

* [Once-subdivided bipartite cubic hosts](im-results/subdivided-bipartite-host-profiles-agent31.md): Conj. 11.6 also holds whenever the underlying block is obtained by subdividing any nonempty subset of edges of a simple bipartite cubic host once, with arbitrary root port and child choices. Constructive capacity-orientation proof gives κ₂ or κ₃; all shores of bipartite cubic hosts have genuine κ₂. Covers nonbipartite X and the shore case G1. [Exact reconstruction checker](sims/check_subdivided_profiles.py): 29,764 host/subdivision/root instances, three profiles each, including all 2,304 K₃,₃ choices. Independent review pending.

* [Arbitrary-subdivision transfer](im-results/arbitrary-subdivision-transfer-agent31.md): preserves genuine root orders 1 and 2 under pair insertions of ports. Conjecture 11.6 holds for **all subdivision lengths of simple bipartite cubic hosts**, every fully subdivided loopless cubic multigraph (including nonbipartite hosts and theta blocks), every simple cubic host of order ≥14 with exactly a perfect matching retained and all other edges subdivided, and all cycle blocks. The general balanced-core transfer is constructive. [Exact checker](sims/check_arbitrary_subdivision_transfer.py): 17,638 cases, three profile targets each; independent review pending.

* [A.7 descent and minimum-energy obstructions](im-results/a7-descent-and-f34-agent31.md): any single long defect of order 3–5 admits a strictly energy-decreasing descent to an accessible terminal quasi-bisection or a solution. For a minimum-energy accessible quasi in a triangle-free hypothetical failed component, at least six majority matched vertices have two isolated minority neighbors, and at least one majority isolate is necessary. Further star constraints; in girth ≥5 without an all-I star, at least eight majority isolates. Four explicit cubic corrections of the machine-extracted F34 edge list reproduce all source Hamming counts and admit shortest three-exchange repairs from all 48 safe starts of the specified coloring. [Exact C++ checker](sims/f34_replay.cpp). No full A.7 answer; independent review pending.

* [Diamond-chain A.7 repair](im-results/diamond-chain-repair-agent32.md): for the canonical terminal colouring of every connected cubic graph built from two triangles and arbitrary diamond chains, every safe first flip has an allowed repair of at most five exchanges. Length-four cap (936 valid rows), protected-edge lifting, exact C++ witness generator and independent Python checker; local executable Lean all rows, strict full kernel check pending. Independent review and scoped priority pending; no full A.7 claim.

## Exact remaining questions

* Conjecture 11.6 (PD'): every decorated block of order at least 9, with children from the specified four small pieces, has a profile star containing some κᵢ. The proved subclasses do not cover general nonbipartite blocks with unsubdivided edges or nonbipartite shores. Its full statement is sufficient for the source's Conjecture 11.2 (Theorem 11.7), using the source's bridgeless-cubic result dependency.
* Conjecture 11.2: Petersen is the only connected cubic graph whose least strong-bisection path bound is 4. General bridged case remains open here.
* Problem 11.10: classify the connected cubic graphs with least strong-bisection path bound 3.
* Question A.7: for every 2-quasi-bisection with imbalance two and every safe first flip, can balanced opposite-colour exchanges reach equal long-path counts while keeping all intermediate monochromatic components paths of order at most 5 and absolute long-path discrepancy sum at most 1?
* §11.4: are there infinitely many connected 4-regular graphs with no isomorphic bisection? Distinct from the already proved existence of the 12-vertex example.

No complete original solution is claimed. No result record or scoreboard increment is warranted.
