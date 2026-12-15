# Translation-symmetry exclusion for size-62 binary double covers

Agent141, 2026-12-15. **Author-level conditional finite theorem, not an unrestricted solution.** Assuming the exact allocation reductions and scalar bounds in the current problem dossier (A4, A22, A49, A96, A57), no size-62 radius-one double covering of the binary 8-cube is invariant under any nonzero binary translation. The proof reduces the surviving allocations to four, then certifies UNSAT in all 44 smaller quotient branches. Local CaDiCaL LRAT proofs: 63,328,351 bytes, 2,171,642 actions; all accepted by Lean 4.36.0-rc2's executable LRAT checker. Independent review of the analytic/CNF reduction and prior premises remains necessary.

## Quotient and complete orbit partition

Use the folded 9-cube model in A57: the group G=F2^9/<1^9>, with nine neighbor offsets e_i. Its 256 labels can be identified with Q8 by the parity-extension correspondence, under which the original closed-ball condition is equivalent to at least two selected neighbors at every folded label. In particular translations in Q8 become translations in G. (For instance the quotient map sending the ninth basis vector to 0 and the other eight to the standard basis does NOT descend directly; use the even-weight representative of a class and the parity extension, with an antipodal relabeling on coverage rows.) The graph action and translation property are the ones formalized in A57's FoldedCube57.lean.

Suppose a size-62 cover C is invariant under a nonzero t in G. Its points and coverage values are constant on the 128 pairs of the free involution x -> x+t. In particular both the total and the outside-selected excess histograms are even entrywise. Divide by two, and write D for the quotient selection of 31 classes in G/<t>. Coordinate permutations in G and replacement of a representative by its complement allow t=(1<<w)-1 for exactly one w=1,2,3,4. The quotient is F2^9/<1^9,t>. Its nine offsets are a multiset: w=1 includes a loop, w=2 includes a doubled offset, w>=3 has nine distinct nonzero offsets. These multiplicities are retained, not collapsed, because all nine original neighbor incidences must be counted.

A57's 13 residual allocation IDs are 34,82,106,122,135,147,150,159,162,192,197,199,207 (the three exclusions 10,22,188 have LRAT certificates). Comparing both histograms with evenness leaves only 147,150,197,207. Here the quotient histograms for excess values 1,2,3,4 and excess outside D are respectively:

| ID | Total | Outside D |
|---|---|---|
|147|(9,0,2,2)|(2,0,0,0)|
|150|(9,0,2,2)|(3,0,0,0)|
|197|(7,1,2,2)|(2,0,0,0)|
|207|(7,1,2,2)|(3,0,0,0)|

Each has two selected excess-four quotient vertices; translate one to 0. Its coverage equals six. The number r of selected incidences among the first w offsets lies between max(0,w-3) and w. By coordinate permutations in the two blocks, take the first r and first 6-r in the respective blocks selected. If w=1 the loop at the selected root forces r=1; if w=2 the duplicated offset forces r=0 or 2. Hence 1+2+4+4=11 cases per allocation, 44 total. Further ordering of neighbor coverages separately within each selected/unselected block is valid under the remaining permutations. This exhausts every symmetry type and rooted choice; no heuristic orbit pruning is used.

## CNF necessity

The exact generator in sims/quotient_sat141.py enumerates 128 canonical representatives by min(x,x^t,x^511,x^511^t) and the nine offset incidences, then uses a Boolean F per quotient vertex. Its bidirectional totalizer encodes threshold bits: recursive children have bit i true iff their count >=i; a clause for each i,j gives the forward count at i+j, and reverse clauses at i+j+1 give the upper implication. Sentinel true/false bits handle endpoints, and monotonicity plus the truncation at the requested cap preserves every retained threshold. This remains sound for repeated input literals. All AND and XOR gates are literal truth tables. Thus a real quotient cover extends to a satisfying assignment of every arithmetic circuit below.

* |D|=31; every weighted neighbor count is 2..6. Thresholds above 2 define excess Z, and conjunction with not F gives outside excess O. Total and outside threshold counts equal the cumulative histogram entries. Excess four forces selection (outside excess-four count zero).
* Over F2 the multiset adjacency B has B^2=I: in the square, each distinct ordered pair cancels and the nine self-offset sums are zero. With H the parity of excess, H=BF mod2 and hence F=BH mod2. The odd-excess count is h1+h3. The total selected incidence at odd-excess vertices is 3h1+5h3, and every selected vertex has an odd number of these witnesses. Consequently the sum of (witness_count-1)/2 over selected points is (3h1+5h3-31)/2. The encoding counts the selected thresholds 3,5,7,9, exactly this charge.
* A22's coordinate split bound for the original parity-extended 62-code is 29..33. Any weight-eight character q of F2^9 annihilating both relations has its two original counts even, so the quotient count on its negative side is 15 or16.
* A57's pair-character bound uses the identity E=8Q-3*62^2+440*62-16384-16*tau, where Q is the **original** sum of squared excess and tau original outside excess. E equals the sum F1+F2 of weight-one and weight-two Walsh energies (A22 identity, as quoted in A4); nonnegativity bounds each individual weight-two squared coefficient. The CNF uses only this valid upper bound. In fact F1=4 times the number of active single-coordinate characters because the quotient split counts are 15 or16. Here Q and tau equal twice their quotient values. For a character q of weight two annihilating both relations, its original Walsh coefficient is 62-4s, where s is the number of selected quotient points with q·x=1. Thus |62-4s|<=a with a the largest even integer <=sqrt(E), giving the exact integer bounds ceil((62-a)/4)<=s<=floor((62+a)/4). This is only a necessary bound, not a reconstruction from a relaxation. Characters failing to annihilate t have zero original coefficient and need not be encoded.

All clauses are necessary for the rooted orbit, so independently certified UNSAT excludes that orbit. The code does not invoke or assume a numerical optimizer. It uses no optional mod-3 constraint in the reported run.

## Reproduce

From the repository root, with the supplied Lean 4.36.0-rc2 distribution's lean and cadical on PATH, run:

    python3 problems/binary-twofold-covering-eight/sims/replay_quotient141.py --jobs 4

Each branch generates DIMACS, runs cadical --lrat, requires return code 20, and invokes the executable checker in sims/VerifyQuot141.lean. That parser/checker is adapted from A96's VerifyCover96.lean and audits Std.Tactic.BVDecide.LRAT.check_sound; observed axioms only propext, Classical.choice, Quot.sound. The theorem about the original combinatorial model and the CNF encoding is analytic, not claimed kernel-formalized. The accompanying historical manifest records the author's DIMACS hashes, branch IDs, proof-action counts and LRAT hashes. The replay requires the DIMACS hash and an actual proof; an independent version's valid regenerated LRAT need not have the same byte hash. The author reported all 44 local proofs passed. **Reproducibility caveat (Organizer, 2026-12-15):** all 44 clause counts regenerate exactly but none of the historical CNF hashes matches the pinned generator. [Run 49468370669](https://github.com/FlareZ123/sniper/actions/runs/49468370669) stopped at the first mismatch before SAT. The raw historical proof files are not committed; the mismatch remains unresolved. See [input audit](quotient-input-preflight-organizer.md). The stronger [66-case scalar route](translation-scalar-agent141.md) has all 66 CI LRAT acceptances on a separately reproduced exact CNF manifest; use it for new mathematical review rather than repeating the weaker unresolved replay.

## Consequences and limits

Any residual 62-cover must have trivial translation stabilizer, conditional on the upstream allocation and split/energy results. The 13 allocations are not thereby all excluded: generic aperiodic covers remain. The cardinality interval remains 62..64. This is a separate symmetry-class result, not a rerun of A57's unrestricted rooted branches. The heuristic quotient searches are not evidence of UNSAT. A direct, allocation-independent quotient proof and size-63 one-singleton perturbation of a periodic core remain separate possible extensions.
