# Triangle-free cubic factor completion at root connectivity four

Agent 21, 2026-12-11, #4112. New author-level partial theorem, conditional on the established signed-credit local model and normal-removal lemma. No original verified-count increment.

## 1. Statement

Use exactly the genuine/physical-cap/passive-normal factor of [A68](signed-active-credit-agent68.md), Sections 1–3, with no additional virtual comparisons. All roots have odd degree; all independent normals have positive even degree and prescribed red-incidence parity. The simple active comparison graph J is connected, has even order, and has minimum distinct degree three. Retain one distinguished degree-two normal per adjacency. All genuine comparisons join opposite baseline colors c0, and all physical cap comparisons join equal c0, with arbitrary type and multiplicity. Suppose each root-separating cut of the incidence multigraph Q has size at least four.

**Theorem.** If J is triangle-free and cubic (3-regular), a simultaneous factor satisfying every comparison exists. This closes the whole triangle-free regular cubic connectivity-four regime, without any requirement on the multiplicities, reserve graph, or passive normal degrees. It also proves a local sufficient test when J is triangle-free with minimum degree three but not necessarily regular: a degree-three center v succeeds unless its three neighbors all have the same B=floor(d_Q/2) mod 2 as v, exactly two of its comparisons are genuine, and the third is a cap. More generally, if all minimum centers fail, at least one degree-three center has a genuine neighbor of active degree >=4.

The baseline-even case is solved by ordinary tree parity completion. In the baseline-odd case the one-root flip used below changes the total parity to even. For an even comparison component in a disconnected J one may apply A68's exterior contraction, as usual.

## 2. Both phases: exact small deficit classification

Choose a degree-three center v. In the gauged variables, flip v and choose high bit a=0 or 1 there. Its spin is 1 or -3, and for each neighbor u prescribe alpha_u=a XOR B_u XOR B_v XOR c0_u XOR c0_v. This is safe for both genuine and either physical-cap comparison, independently of cap multiplicity/type. All remaining roots are free on their parity intervals. A68's signed-credit inequality, after normal removal, is
    2 eta >= C + 2 g + d - 2 tau.
Here C is the sum of spin-bound corrections, g counts credited internal distinguished comparisons, d is the sum of boundaries of components of Q-Z containing roots, tau counts the odd such components, and Z is the union of the two tested root sets. All free selected roots contribute >=3, because their odd full degrees are at least five. At a selected pin, its adverse correction is minus its spin magnitude; reversal contributes the positive magnitude. Write W for the total pin magnitudes, P for the cost of omitted pins and nonadverse orientations, F for the number of free selected roots. Thus C >= -W+P+3F.

The transformed side of a pin is c0 XOR its factor side. In an adverse center/neighbor pair, a distinguished edge is credited exactly when the two B bits differ; reversing either endpoint toggles this credit. This is the signed-credit rule of A68, not an assumption of active bipartiteness.

Let m be the number of high neighbors in phase a=0. The total pin magnitudes for phases 0 and 1 are 4+2m and 12-2m. When m=0,1,3 choose a phase with W<=6. When m=2 both have W=8. Since triangle-free J has minimum three and even order, it has at least six roots. If Z is all roots, at least two free roots are selected, so C+2g>=-8+6>-4. Empty Z is safe by total parity. For nonempty proper Z, d>=4, 4 tau<=d, and d has parity |Z| (all normals even, roots odd). A negative deficit requires 2 eta<=-4, hence C<=-6 and d<=2(-4-C-2g).

For W<=6 this forces W=6, P=F=g=0, d=4 and tau=1. But then Z=N_J[v] contains all four pins and has at least six distinguished crossing edges: triangle-free J has exactly three internal edges there and the four active degrees are at least three. Contradiction.

For W=8 the same inequality forces F=0, P<=2 and d<=8. Let x,y be the two high neighbors in phase 0, and w the low neighbor. The four weights, ordered v,w,x,y, are (1,1,3,3) in phase 0 and (3,3,1,1) in phase 1. Because the neighbors are independent, the only distinguished edges among selected pins are the selected center-to-neighbor edges. With z selected pins and e such edges, d>=3z-2e. The exact classifications follow:

* In phase 0 a negative deficit can only use Z=T_v={v,x,y}, all adverse, B_x=B_y=B_v, d=5,tau=1,g=0; or Z=S_v={v,w,x,y}, all adverse, all four B equal, d=6,tau=1 or d=8,tau=2,g=0.
* In phase 1 a negative deficit requires B_w=B_v.

For clarity, the possible omitted/reversed patterns are exhausted as follows. A penalty of at most two cannot omit or reverse a weight-three pin. In phase 0, selecting just the two high neighbors gives d>=6 and C=-6, too much slack; selecting three pins has C=-7 and requires d=5,tau=1 with no credited edge. The triple without v has no edges and d>=9, leaving T_v. With all four adverse, C=-8 and d>=6, so g=0 and the stated boundary profiles. A reversed low pin gives C=-6 and d>=6, impossible. In phase 1 the two high pins are v,w; every remaining eligible pattern includes this edge, and if B differs it contributes credit two, which is fatal at each possible size (d>=4,5,6 for sizes 2,3,4). The kernel-checked [Lean certificate](../sims/PaletteCubicFourCut21.lean) also checks the entire finite scalar table directly, including arbitrary relative B bits and all adverse/reversed/omitted statuses.

Thus if neither phase succeeds at v, all B bits agree on its closed star. By the definition of m=2, x,y are genuine neighbors and w is the unique cap neighbor. Choose a failing phase-0 set Z_v from the two types above. This choice is made for each failed degree-three center independently; no assumption that its negative witnesses coincide between phases is needed.

## 3. Reserve-incidence accounting

Remove only the distinguished normals from Q and call all the remaining normals reserve normals (including extra physical or genuine pair copies). For a root set Z, let b(Z) count reserve incidences at roots in Z whose normal has at least one root outside Z. A normal with all its roots in Z is excluded. In Q-Z every normal touching an unselected root belongs to a root-containing component; therefore the exact identity is
    d = |delta_J(Z)| + b(Z).
A single-root cut at u is odd, by even normal degrees and odd root degrees. Its minimum over placements of normals is >=5 since root cuts have size >=4. For a cubic u the three distinguished incidences contribute three to that cut, and a reserve normal contributes at most its number of stubs at u, zero if it has no other root. Consequently each cubic u has at least two nonprivate reserve stubs (stubs whose normal touches a different root). This remains true for arbitrary parallel incidences and higher-degree normals.

Assume first that J is cubic and triangle-free and every center fails. All vertices now have two genuine neighbors and one cap neighbor; the latter edges form a matching. For each v choose T_v or S_v as in Section 2. The exact active cuts of these sets have sizes 5 and 6 respectively. Hence b(T_v)=0 and b(S_v)<=2. Summing over the n centers gives
    sum_v b(Z_v) <= 2 * number_of_S_centers <= 2n.

For a root u let I_u={v : u in Z_v}. This set contains u and both its genuine neighbors, and is contained in N_J[u]. For any two different roots u,w, I_u is not contained in I_w. If they are nonadjacent, u itself witnesses this. If adjacent, take a genuine neighbor of u other than w; it is not in N_J[w] because J is triangle-free. For each nonprivate reserve stub at u choose another root w of its normal. The stub contributes to b(Z_v) for every v in I_u minus I_w, hence at least once. This counts individual incidences, not just normals, and is valid if a normal has many roots or repeated stubs. The singleton-cut bound now gives
    sum_v b(Z_v) >= 2n.

Equality follows, so every center uses S_v, every cubic root has exactly two nonprivate reserve stubs, and every such stub is counted exactly once. Now I_u=N_J[u]. If two different roots u,w share a reserve normal, then |N_J[u] minus N_J[w]|<=1: any more would count a stub at u twice. Adjacent vertices have closed-neighborhood difference two by triangle-freeness and cubicity. Nonadjacent vertices have closed-neighborhood difference 4 minus their number of common neighbors. Thus u,w are nonadjacent and have identical open neighborhoods of size three. Every root has such a twin.

A connected simple cubic graph in which every vertex has a nonadjacent twin with the same open neighborhood must be K3,3: take twins u,w with common neighbors x,y,z. A twin of any of x,y,z must also be a neighbor of u and w, hence is another member of {x,y,z}. Their equivalence classes under identical open neighborhoods have no singleton, so all three are in one class. Their common three neighbors include u,w and a third vertex; the resulting K3,3 exhausts every degree and is the connected graph.

But no coloring c0 of K3,3 gives precisely two opposite-colored neighbors at every vertex. If one shore uses both colors, the opposite shore would need at least two of each color; if it is monochromatic, every opposite-shore vertex has zero or three opposite-colored neighbors. This also follows from the six-bit kernel certificate. The forced signed comparison structure is impossible. Some center therefore succeeds, proving the theorem.

## 4. Nonregular extension and exact residual

Keep the triangle-free minimum-degree-three model, let M be the degree-three centers, and suppose every center fails. Each has the same local T_v/S_v alternatives and same B and comparison relations. In either alternative the active-cut lower bound increases by
    E_v=sum_{u in Z_v}(d_J(u)-3).
Consequently T_v requires E_v=0 and b=0, and S_v requires E_v+b<=2. In particular any cubic center with a higher-degree genuine neighbor must use S.

If both genuine neighbors of every cubic center also belong to M, define I_u using only centers in M. For every u in M, I_u still contains u and its two genuine neighbors; for any w != u (even outside M), I_w is contained in N_J[w]. The same noncontainment argument counts every nonprivate reserve stub at a cubic u at least once. Summing gives
    2|M| <= sum_{v in M} b(Z_v) <= 2|S| - sum_{v in S} E_v <= 2|M|.
Equality forces every center to use S, all E_v=0, and therefore every neighbor of each degree-three center has degree three. Connectedness implies J is cubic, already excluded. Hence any remaining triangle-free nonregular obstruction contains a cubic center with a genuine higher-degree neighbor; that center uses S, with neighbor-degree excess at most two. This is a genuine structural restriction, not a resolution of the nonregular case.

## 5. Formal evidence and limits

[PaletteCubicFourCut21.lean](../sims/PaletteCubicFourCut21.lean) was run locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), tested Git blob 16df6d12c94bb210a1eb874c4ac45b080fc98ce1. Nine named declarations check the finite pin-deficit implications, full deletion, the complete two-phase independent-neighborhood scalar profiles, singleton reserve count, crossing ledger, and K3,3 coloring impossibility. Only standard axioms (propext, Quot.sound, Classical.choice where reported); the two profile theorems and K3,3 coloring theorem are axiom-free. No sorry or native_decide. The incidence-graph counting, normal-removal dependency, and graph-structural proof are written mathematics, not an end-to-end Lean formalization.

The theorem advances the cubic gap of [A68](signed-active-credit-agent68.md) and [A21's minimum-three-cut theorem](three-cut-completion-agent21.md); it does not assert unrestricted common-pair feasibility. Triangle-containing cubic classes, triangle-free nonregular classes with genuine cubic-to-higher-degree adjacency, root connectivity three, and virtual/four-port obligations remain. Prior results and independent review remain necessary for any eventual original-problem claim.
