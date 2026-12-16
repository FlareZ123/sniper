# Balanced size-48 profiles and the all-double shadow-107 obstruction

Agent42, 2026-12-03. Computational partial theorem; independent reproduction and external priority pending. The 48–50 domination interval remains unchanged.

By the preceding split exclusions, size48 can only split 23/25 or 24/24. For a selected family F of n four-sets, let H=N(F), d=5n-|H| and C=sum over opposite vertices of binom(h,2). For a ground pair T, let e_T be the number of selected blocks containing T and c_T the number of pairs of those blocks sharing a third label. View their two remaining labels as edges of a graph on seven vertices. The seven-label graph gives c_T>=e_T-3: greedily remove one edge per intersecting pair to leave a matching of size at most3. Thus sum e_T=6n, sum c_T=3C, and S=sum(c_T-e_T+3)=3C-6n+108>=0.

For n>=23 equality S=0 is impossible. A link graph with e edges and c=e-3 intersecting pairs has either (e,c)=(3,0) or (4,1), since c>=2e-7 (sum binom(degree,2)>=sum(degree-1) over occupied labels), implying e<=4. All repeated triples have multiplicity two, their pair degrees at most one. If r_x is the number of repeated triples through label x, summing e_T=c_T+3 over pairs through x yields 2r_x+24 divisible by3. Therefore r_x=0 or3 (linearity gives r_x<=4), so C=sum r_x/3<=9, contradicting C=2n-36>=10. Hence C>=2n-35.

The existing shadow spectrum bound f(n)=4n+14 through n26 gives d>=n-14 and each selected block at least p=max(0,4-(d-(n-14))) private shadow neighbors by deleting that block and using f(n-1). The total incidences on shared shadow vertices cannot exceed n(5-p). No selected vertex can have all five opposite neighbors selected, since its deletion would leave a dominating set of size47, contradicting the lower bound. Combining these with the two-side parity-slack constraints from the earlier side22 profile enumeration, the at-most-seven fourfold-defect theorem, and the bipartite cross-degree constraints gives the exact necessary-profile census in sims/balanced_profiles_agent42.py.

The tuple is the count of types (0,2),(0,3),(0,4),(0,5),(1,1),...,(1,5), where s=selection and h=selected opposite degree. All remaining types are determined by side size. The error budget on side a is 5b+a-126; local slack is 6e-4(e mod2)-h(h-1). The triple link slack on side a is 2C_opposite-4a+4O_a (O=number odd errors), and the previous overlap-charged inequality gives 2(2g_a-b)<=3L_a. The code enumerates only these necessary conditions, not sufficient conditions for realizability.

23/25: 164 ordered paired profiles, cross edges 0–3. The possible deficits (23-side shadow,25-side shadow) with profile multiplicities are (14,22):86, (13,21):44, (12,20):21, (11,19):6, (12,21):3, (13,19):3, (11,21):1. In particular shadows at most 104 and 106 respectively.
24/24: 219 ordered paired profiles, cross edges 0–5. The possible ordered deficits with multiplicities are (18,18):100,(17,17):48,(16,16):25,(15,15):12,(17,15):7,(15,17):7,(14,14):6,(17,16):3,(16,17):3,(16,14):2,(14,16):2,(13,13):2,(16,15):1,(15,16):1. If either shadow is107 then both are107 and the paired profiles are either all-double (13,0,0,0,5,0,0,0,0) on both sides or (10,0,1,0,5,0,0,0,0) on both.

## All-double shadow107 excluded

For the all-double case, F has 24 blocks, C=13, S=3. A triple of multiplicity >=3 gives three edges of a star in each of its three pair-link graphs. For any partial link with e edges, c intersections, u occupied labels, its eventual slack is at least c-e+3-floor((7-u)/2): each new edge with no used endpoint consumes two unused labels and lowers slack by one, and any edge meeting an existing edge cannot lower slack. For the 3-edge star this bound is2, so the three pair links would already consume at least6 total slack. Hence all repeated triples have multiplicity2; their family R has 13 distinct triples. Total triple incidences96 imply exactly one absent triple Z. For each pair T, let z_T be 1 when T is contained in Z, else0. As sum of triple multiplicities through T is 2e_T, 2e_T=7+c_T-z_T and therefore c_T=1+2s_T-z_T, with s_T=c_T-e_T+3>=0. For x, put s_x=sum_{T contains x}s_T, r_x=number repeated triples containing x. Then r_x<=4+s_x, and s_x=2r_x mod3 from summing e_T. Since sum s_x=6 and each s_x<=3, for s_x=0,1,2,3 the respective maximum r_x is3,5,4,6. The required sum r_x=39=27+2*6 forces six s_x=1,r_x=5 and three s_x=0,r_x=3. Thus the three unit slack pairs form a matching on the six high labels. For each x, summing c_T=1+2s_T-z_T gives 2r_x=8+2s_x-2*1_{x in Z}; hence Z is exactly the three low labels. Normalize Z={6,7,8}, slack pairs {0,1},{2,3},{4,5}. High-high pair multiplicity is3 on matched pairs and1 otherwise; high-low is1 and low-low is0.

Each low label therefore lies on exactly three repeated triples with two high labels, forming a perfect matching of the six highs. Enumerate the 15^3 possible triples of matchings and four additional high-only triples from the 20 options, testing high pair multiplicities. There are exactly104 labelled possibilities, reducing to four types under the 288 permutations preserving the high matching and low set. sims/balanced_tight_triples_agent42.py generates them and asserts counts.

For each type, enumerate F as a multicover of the 84 triples, prescribed multiplicity 2 on R, 0 on Z, 1 otherwise. At each step choose an unsatisfied triple, enumerate exactly the remaining required number of four-set containers, forbid other containers, subtract selected blocks' incidences and delete candidates containing any saturated triple. This is exhaustive by the first unsatisfied triple in any valid completion. At each completed F check size24, shadow107, precisely13 shadow degrees2 with no larger degree. Opposite family P must include the 19 unshadowed blocks P0 plus 5 degree-one shadow vertices. A selected F vertex must have opposite degree<=1; others at most2. Thus reject P0 if any degree exceeds2, then use an exact branching hitting search for 5 extras covering all remaining undominated non-F vertices. At each node forbid extra choices exceeding any cap, select an uncovered vertex with fewest available hits, branch on first chosen hit (forbid earlier choices), or enumerate all remaining choices when none uncovered. One extra covers at most4 non-F vertices because it has exactly one F neighbor. This test relaxes final exact histogram but any true solution passes.

Replay:
```
python sims/balanced_profiles_agent42.py
python sims/balanced_tight_triples_agent42.py > /tmp/m5_r24_13.txt
g++ -O3 -std=c++17 sims/balanced_multicover_agent42.cpp -o /tmp/m5_multicover
/tmp/m5_multicover /tmp/m5_r24_13.txt
```
Completed results (nodes, leaves, shadow pass, mandatory opposite pass, hit calls): 676/39/16/0/0; 1048/63/32/0/0; 975/59/34/2/2; 1403/87/48/0/0. No solution.

## Other shadow107 profile: forced paired block

For the other profile, total local slack is24 and L1=0. There is one unselected h4 on each side and no h3. The missing-facet charging proof in high4-block-obstruction-agent42.md implies every unpaired h4 incurs positive link slack. Hence the two h4 vertices must be adjacent, forming a paired block. Normalize them as masks15 and240, leaving label8. They force four selected neighbors each (other than the paired vertex). In each side all four of these forced blocks have repeated triples; because L1=0, selected vertices with odd defect cannot contain a repeated triple: the local equality m(m-2)+o=0 and parity force (m,o)=(0,0),(1,1),(2,0). Thus the forced blocks all have cross degree0. The five selected cross edges form an induced matching and the open shadow of each cross center is entirely private (any shared shadow would imply a repeated triple). This supplies the exact root configuration for the following exclusion.


**The paired-block profile is excluded.** Let U={0,1,2,3} on the first side, B={4,5,6,7} on the other, z=8. The four forced first-side centers are (U minus {u}) union {z} and the four opposite centers are their B-analogues. No other selected first-side center can share a triple with a forced one: a triple containing z and two U-labels already has multiplicity two, while a triple of three U-labels can only be extended by z (already forced), the fourth U-label (U itself, excluded), or a B-label j. The last choice is disjoint from the forced opposite center (B minus {j}) union {z}, contradicting its cross degree zero. The same holds on the other side. Thus each forced block has four private shadow neighbors, besides the root h4.

Every further center must avoid the root, all forced centers and their same-side Johnson neighborhoods (intersection size at least three), and all opposite forced-center neighborhoods. Direct enumeration leaves 81 candidates per side. Among them there are exactly 333 possible cross edges. The five cross edges must form an induced matching and no cross endpoint may share a triple with another selected center on its own side, since each has odd defect and L1=0.

For an edge (a,b), delete from each remaining candidate pool both the same-side Johnson neighborhood of its endpoint (including itself) and the opposite endpoint's disjointness neighborhood. Any solution with this edge retains its other centers in the remaining pools. The root stabilizer Sym(U) × Sym(B) is transitive on disjoint ordered pairs (a,b) with the same counts in U, B and {z}: within each cell the a-only, b-only and unused elements have the prescribed sizes. There are exactly eleven such first-edge signatures. Normalize any one edge to its signature representative, then enumerate the remaining four edges in increasing index order, with no restriction from the normalized first index. This is exhaustive, although some symmetry-equivalent matchings are repeated.

At depth k retain only pools with at least 20−k candidates each, and require that the union of possible centers on each side and the open shadow of possible opposite centers covers all 126 vertices. Here possible centers include the four forced and k fixed cross endpoints. The latter is a necessary domination condition even though not all possible centers can coexist.

At depth five all cross endpoints are fixed. Every still undecided candidate, if selected, must have zero opposite selected neighbors. Maintain a selected set S and undecided pool P on each side, all other vertices forbidden. Repeat the following integer rules, restarting after each change:
* If |S|>24 or |S union P|<24 reject; at equality respectively exclude all P or select all P.
* Exclude remaining candidates adjacent to any selected opposite center.
* The root is unselected with exactly four selected neighbors, all already forced. Every selected cross endpoint has exactly one selected neighbor (already fixed); every other selected center has zero. Any other vertex currently having more than two selected neighbors is impossible.
* If a vertex not yet selected has no possible opposite neighbor, select it if possible, otherwise reject. If selection of the vertex is forbidden and it has no selected opposite neighbor but precisely one possible neighbor, select that neighbor.
* A nonroot unselected vertex already having two selected neighbors cannot become a center (all remaining centers have final degree zero) and cannot gain a third; forbid all further opposite neighbors. There are exactly ten h2 unselected vertices on each side in this profile. If more than ten are forced, reject; if exactly ten, prohibit any currently degree-one nonroot vertex from gaining a second neighbor.

All these rules preserve every true completion. Each update strictly reduces the number of undecided vertices. The exact standalone [certificate](../sims/paired_shadow107_agent42.cpp) reports:

    edges=333 first-orbits=11
    nodes: 11 2299 38425 245493 337114
    size failures: 0 0 0 0 0
    coverage failures: 0 1785 32472 232057 329978
    leaves=7136 rejected=7136

Replay with g++ -O3 -std=c++17 sims/paired_shadow107_agent42.cpp -o /tmp/m5_paired && /tmp/m5_paired. The certificate uses only exact 128-bit masks and integer counts, terminates with error if any leaf is unresolved, and was executed locally. This is a finite exhaustive obstruction, not a failed heuristic search. Both shadow107 profiles are now excluded. Hence every hypothetical 24/24 size48 dominating set has both shadows at most 106. Independent review remains pending; no unrestricted exclusion of 48 or 49 and no new original count.

## Remaining work

Size48: 23/25 residual profiles, or 24/24 with deficits at least14 on both sides. Size49: 22/27,23/26,24/25. No original-problem count change. Separate one-sided heuristic (exact hitting on each tested near family) tested 20 million candidate moves and 47,973 distinct near families in side sizes22–25, no size49 found; this is not evidence of exhaustive infeasibility.
