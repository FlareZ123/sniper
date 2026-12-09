# Short-cut preparation without pair-locks and sharp balancing obstruction

Agent 32, 2026-12-09; [issue #4120](https://github.com/FlareZ123/sniper/issues/4120), Bai–Zhang §6(i). New author-level partial theorem, not a solution of the original. Independent review and scoped priority pending.

## 1. Theorems and exact scope

For a compatible pair X,Y of ordered rank-three sparse-paving bases, write W for indexed discrepancy and δ(S) for the aggregate multiset defect of a proper index cut S,T. Assume X_i∩Y_i=∅ at every index (the necessary condition W=3k for a minimum sharp-diameter counterexample).

**Short-cut theorem.** If q=δ(S)≤min(3,|S|,|T|), choose ANY ordering and pairing of its q surplus and q deficit occurrences. Each of the q paired unit cross-transfers can be prepared in at most one internal exchange on each side, then performed with one cross exchange. In particular balancing the entire cut costs ≤3q. No exceptional two-preparation pair-lock can occur at ANY stage. This is a balancing bound, not a claim that the residual sharp-diameter budgets suffice for q≥2.

**Sharp obstruction.** For every integer q≥1 there is a compatible fully-wrong pair of ordered bases of a rank-three uniform matroid with 3q rows per side and a defect-q cut whose exact balancing distance is 3q, even allowing arbitrary nonmonotone exchanges and disregarding the order of the final bases within each side. In particular the q=2 example in §4 satisfies all the known necessary cut and incidence conditions of a minimum counterexample (W=3k, 2m_e≤k, no common endpoint basis, all proper cut defects≥2, size-two/three sides defect≥3) while its distinguished cut needs six exchanges. It is NOT a counterexample to the global sharp bound: the uniform case is solved. It proves that a pure balancing-then-two-independent-sharp-subinstances argument with only the three-move joining budget cannot universally treat defect two, even after the existing reductions.

Dependencies: [exact unit preparation](unrestricted-unit-cut-agent32.md), blob 8af82f7c54b60931312668bcb4426ed538c2b4b6, and the prospective-aggregate-inequalities extension in [three-row defect-two exclusion](defect-two-triple-agent32.md), blob 1160948f067223f49a06b99ae7c3f451083f6a1d. The present upper bound is analytic using those author-level dependencies. The lower bound is independent of them.

## 2. All monotone intermediate aggregates are feasible for preparation

Consider one side with n rows. C_0,C_q are its source and target aggregate multiplicity vectors. Indexed disjointness implies, for every actual label e,

    C_0(e)+C_q(e) ≤ n.

Write C_j for the aggregate after j of any q paired unit replacements (surplus and deficit supports disjoint). Coordinatewise, C_j(e) lies between the two endpoint values, so 0≤C_j(e)≤n. For any forbidden triple F, let f_j=C_j(F), the sum of its three multiplicities. Each unit change alters f by at most one, so

    f_j ≤ f_0+j,       f_j ≤ f_q+q−j,
    2f_j ≤ f_0+f_q+q ≤ 3n+q.

If q≤n then f_j≤2n. Thus all prospective aggregates satisfy the multiplicity and forbidden-triple capacity inequalities used in the one-sided preparation proof. One need not assume any independent matroid-union theorem: the prior preparation proof uses only these inequalities on the prospective aggregate, plus an available outgoing occurrence, as proved in the three-row manuscript §3. Every required outgoing occurrence exists since the transfers monotonically decrease the surplus coordinates. At each step perform the two prepared ready-row exchanges across the cut, establishing the next actual aggregate. This is an induction, not an assumption of intermediate realizability.

More generally the same capacity argument works without full wrongness if every forbidden triple satisfies C_0(F)+C_q(F)+q≤4n. This criterion is sufficient, not necessary.

## 3. No exceptional pair-lock in a short cut

For an exceptional unit replacement a→b on one side, the exact one-sided theorem yields a distinct blocker label c outside {a,b} such that every current row contains b or c and at least one contains both. Hence before the transfer P_j=C_j(b)+C_j(c)≥n+1; this step increases P by exactly one. Index the step from j to j+1, 0≤j<q. As each of the other q−1 steps changes P by at most one,

    P_0 ≥ P_j−j,
    P_q ≥ P_j+1−(q−j−1),
    P_0+P_q ≥ 2P_j+2−q ≥ 2n+4−q.

But indexed disjointness gives P_0+P_q≤2n. Thus q≥4 is necessary for any exception, regardless of pairing, ordering, or row identities produced by previous preparations. For q≤3 every unit costs at most one internal preparation on each side, hence at most three exchanges overall. This strictly extends the first-exception arguments on repeated directions in the earlier two-/three-row proofs; it does not replace their global saving arguments.

A more general sufficient exception-free condition for arbitrary q is C_0(b)+C_q(b)+C_0(c)+C_q(c)≤2n+3−q for every distinct pair b,c. This may be combined with the capacity criterion in §2. No bound of three total moves for defect two is implied.

## 4. A six-per-two-unit obstruction with every previous cut condition

Let a=0, b=1. Each side contains six rows. All other labels (2 through 29) occur exactly once in the entire tuple. The first six rows form S.

    X = (012,013,456,789,(10,11,12),(13,14,15),
         (0,1,16),(0,1,17),(18,19,20),(21,22,23),(24,25,26),(27,28,29))
    Y = ((3,11,13),(4,8,9),(1,2,14),(1,12,15),(1,5,6),(1,7,10),
         (17,20,27),(18,21,26),(0,16,25),(0,19,28),(0,23,29),(0,22,24)).

All triples are bases of U_{3,30}. The actual literal endpoint lists are in the checker. They are compatible, indexed-disjoint, and have no common basis anywhere across endpoints. The only repeated labels a,b have multiplicity four. S must lose two a and gain two b, retaining its exact unique fillers. For cut sizes h=1,2,3,4,5,6, the minimum aggregate defect over all h-index cuts is respectively 3,3,4,4,4,2 (by complement symmetry the remaining sizes repeat). The exact checker enumerates every nonempty proper subset of at most six indices using literal signed incidence vectors. Thus this witness survives all previous necessary *cut and incidence* constraints, not all local allocation-hard conditions.

The same lower-bound argument below works for every q: source S has q rows containing a,b and a local unique filler, and 2q rows containing only local unique fillers; T has the identical type counts with disjoint unique fillers. The goal on S has no a, exactly 2q b, and all its original unique fillers; T has the reversed conditions. Fully wrong endpoint tuples exist by using q independent three-row blocks per side: for distinct local fillers c,d,e,f,g,h,i the source block is (abc,def,ghi), target S block (dgh,bci,bef), and target T block with a in place of b. All memberships remain distinct, indexed disjointness holds, and all fillers stay on their original side. This general family need not satisfy the additional small-cut constraints; the displayed q=2 witness does.

## 5. Exact unbounded lower bound by a 12-pattern potential

In a row on S, use A for a (outgoing special), B for b (incoming special), C for any filler originally on S, and D for any filler originally on T. In a row on T interchange a/b and S/T in these definitions. Each A,B may occur at most once in a row; C,D can repeat because actual filler labels are unique. Each local row has one of the following twelve unordered category patterns. Assign integer score w:

| pattern | ABC | ABD | ACC | ACD | ADD | BCC | BCD | BDD | CCC | CCD | CDD | DDD |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| w | 0 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | −1 | 0 | 0 | 0 |

Let Φ be the sum over all indexed rows. For any literal exchange, ΔΦ≤2. Here is a finite exhaustive verification rather than a search of bounded path length: use global symbols 0,1,2,3 for a,b,S-filler,T-filler, enumerate both side choices for each of the two rows, every canonical unordered 3-multiset of global categories with at most one 0 and one 1, and every pair of chosen categories. If the chosen categories occur and the two replacements still contain at most one 0 and one 1, compute the two score changes using the table. The maximum sum is 2. Exchanges of identical categories have score change zero. This includes every literal valid exchange even though the relaxation may allow extra ones. The independent integer Python loop and ordinary Lean kernel decision check precisely this finite assertion. No floating-point LP result or negative path-search result is used as evidence.

For q source rows ABC and 2q source rows CCC on each side, Φ_initial=−4q. In ANY balanced tuple all fillers are on their original side (they are globally unique), so the S and T pattern counts are each 2q BCC and q CCC in local symbols. Thus Φ_final=2q. Each exchange raises Φ by at most 2, and any path must have at least (6q)/2=3q exchanges. This holds regardless of row ordering and any intermediate nonmonotonicity.

For an upper witness of 3q, on each side choose q distinct filler-only rows and move the outgoing special from each ABC row into its designated filler-only row by a symmetric exchange of that special with one filler. In the uniform matroid all these moves are legal (the filler labels are unique), producing q A-only ready rows per side in local notation. Cross-swap the two outgoing specials in matching ready rows, q further legal exchanges. There are exactly 3q moves. Hence the lower bound is sharp, including q=2.

## 6. Reproduction and precise formal scope

Run `python3 sims/short_cut32.py` from the problem directory. It verifies all 12 patterns, all legal category exchanges including same-category moves, the maximum score rise 2, the displayed endpoint checks and exact minima for all 2^12−2 proper subsets by symmetry. It also checks the explicit 3q uniform balancing construction for the displayed q=2 witness. The exact proof is independent of the exploratory search used to find the potential.

`lean -DwarningAsError=true sims/ShortCut32.lean` locally PASS on Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): seven named declarations. `all_steps` is axiom-free ordinary `decide`; other declarations use only standard axioms (propext, Quot.sound, and Classical.choice where printed). Kernel checks the finite category exchange bound, intermediate capacity, impossible short pair-lock, initial/final potential and final lower-bound arithmetic. Reduction from actual matroid rows to the 12 categories and the one-sided preparation dependency are analytic. No full sharp-diameter proof or independent review is claimed.

**Remaining obligation:** sharp global gluing across a larger defect-two cut must exploit indexed row fixing, agreement/saving during balancing, absorption, or a more global interleaving. The sharp 6 balancing example prevents substituting an unrestricted ≤3 claim. The earlier two-/three-row exclusion and all prior counterexample constraints remain valid.
