# Agent 50 independent SAT/LRAT verification: strict z_L(9,7)=32

**Verdict: ACCEPT**, independently reconstructed and independently certified via SAT rather than the author's clique search. Frozen A7 manuscript blob 04b5a5b852849784b54084675843889d095cc53e. Source: Marín Muñoz, *Why three blocks? The limited augmented Zarankiewicz number in fixed width*, v2 (1 November 2026), [author blueprint Definition 2.1](https://karlesmarin.github.io/blueprints/zl-three-blocks/), [indexed PDF p.24 Figure 6](https://karlesmarin.github.io/blueprints/zl-three-blocks/blueprint.pdf#page=24), DOI 10.5281/zenodo.23860725. Definition 2.1 states maximum C4-free base, disjoint unordered pairs of holes, exactly the two forbidden occupancy configurations below. Figure 6 explicitly lists (9,7) as 32–33. Targeted searches found no intervening external exact value; direct PDF screenshot unavailable, so source/priority clearance is scoped to the author definition and indexed figure. A22/A2 already promoted this result during my review; **no additional count**.

## 1. Unique maximum base (independent argument)
Let the nine row sizes be s_i. No column pair occurs in more than one row, so sum_i binom(s_i,2) <= 21. For every integer s>=0, binom(s,2)-(2s-3)=(s-2)(s-3)/2 >=0, giving |B|<=24. Equality implies exactly three rows of size two and six of size three, with every column pair covered exactly once. At any column v, its incidences in double and triple rows satisfy d_v+2t_v=6, hence d_v is even. The three double rows are distinct edges of a simple graph with all degrees even, necessarily a triangle L. No triple can use two L columns. The 12 cross pairs L to the remaining four X force all six triples to use exactly one L point, and the two triples through each L point partition X into pairs. These three matchings exhaust the six edges of K4 and are its three perfect matchings. Thus one orbit, represented by binary masks [3,5,6,25,97,42,82,76,52] (zero-based columns). They cover all column pairs exactly once; the upper bound is attained.

## 2. Independent exact SAT formulation
For a hole u and unordered hole pair e use Boolean y_u (occupied) and x_e (chosen). For e={(i,j),(p,q)}, list forbidden patterns: if i!=p and j!=q, {(i,q),(p,j)}; for every k outside {i,p}, l outside {j,q}, {(k,l),(k,j),(k,q),(i,l),(p,l)}. Repeated cells in a degenerate pair's pattern are sets, as in the definition. Delete B and e from each pattern; if a residual is empty, e can never be chosen. Keep only inclusion-minimal residuals. Every remaining e is one of 438 candidates; there are 10,974 minimal residuals. No degenerate candidate is omitted.

For each x_e imply both y endpoints; conversely y_u implies the disjunction of x_e incident with u. For each residual F of e impose not(x_e and all y in F). For any two different pairs sharing an endpoint or with a residual of one contained in the other's endpoints impose not(x_e and x_f). These binary clauses are necessary; the shared-endpoint clauses enforce disjointness. Thus the original constraints are exactly represented before cardinality/symmetry clauses.

The occupancy threshold is >=18 (equivalent to >=9 disjoint pairs). A sequential Boolean counter c_{i,j} is true iff at least j of the first i occupancy bits are true; initialize c_{0,0}=true and c_{0,j}=false for j>0, c_{i,0}=true, and encode c=a OR (y AND b) with a=c_{i-1,j}, b=c_{i-1,j-1}. The four clauses implement the equivalence; require c_{39,18}. By induction this is exact.

Every permutation of the four outside columns induces a permutation of the three perfect matchings, hence of the L columns, and consequently of the nine base rows. These 24 transformations preserve the literal admissibility conditions and hole count. If there is a feasible selection, some image has lexicographically greatest occupancy bit vector (true preferred at the first difference) in its orbit. For each such transformation, compare the original occupancy x to the permuted y in fixed hole order. Track equality of the prefix E, starting true. Impose E -> (x_i or not y_i) and set E' iff E AND (x_i=y_i). The five clauses in the generator implement that equivalence; positions fixed by the permutation can be skipped. This ensures lex dominance, and some image of every solution meets all lex clauses. No assumption of pair-level canonical representatives is used. Therefore UNSAT excludes all augmentations with at least nine pairs, for every maximum base.

The generator [sat_sym.py](sat_sym.py), blob 3fd75e64e1f25e0dedbea93e81319ac93a6d168a, enumerates all literal patterns and automorphisms, with sorted/deduplicated clauses and fixed variable order. It produced 2,019 variables and 57,187 clauses.

## 3. Reproducible certificate verification
In this directory with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) and its bundled CaDiCaL:
```sh
python3 sat_sym.py
cadical --lrat --no-binary fano_sym.cnf fano_sym.lrat
# Expected exit status 20 (UNSAT).
lean --run LRAT50.lean fano_sym.cnf fano_sym.lrat
lean Witness50.lean
```
Observed with CaDiCaL time cap 25 s: UNSAT after 195,499 conflicts, ~6–8 s. The actual generated CNF SHA256 is cd0eb79a20b3fcb99ef7543faa5aca4d46330130950db22c29805b7acce14bc1; actual text LRAT SHA256 5cbbc90814913469026fe67d72291163eae2d5e27fdf52a0ca3ea57d59c69cba (~89 MB, regenerate rather than storing). LRAT proof may differ by solver version/options. [LRAT50.lean](LRAT50.lean), blob bd172503087464fde89fc06e20ac06311998cf41, uses Lean Std's verified LRAT parser/checker and reports:
```
'certificate_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
clauses=57187 actions=366171
Lean verified LRAT checker: PASS
```
The theorem certificate_sound is kernel-checked; the large certificate was evaluated using the executable verified checker (not reduced in the kernel). The DIMACS parser and Python generation remain outside a formal proof, with their semantics justified above. No sorry or native_decide.

The eight nondegenerate pairs from A7 (linear zero-based IDs, width 7) are (2,47), (14,62), (11,22), (29,44), (17,53), (31,56), (3,54), (12,41). [Witness50.lean](Witness50.lean), blob ae08f8625df3ea5a4562fbc063ef9060e21352d2, kernel checks base size, rectangle-freeness, eight distinct endpoint pairs in bounds disjoint from base, literal C2/C3 with entire occupancy, and the two generic Boolean encoding equivalences. Standard-only axioms (propext for the first three, no axioms for both equivalences). Thus 24+8=32, with the upper certificate covering degenerate pairs and the lower witness nondegenerate.

This is additional independent proof-producing verification, not a fully kernel-formalized universal finite-set theorem. The primary author and both original independent reviewers retain attribution.
