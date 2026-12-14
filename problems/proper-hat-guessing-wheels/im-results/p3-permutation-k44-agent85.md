# K4,4 three-rim separation requires non-bijective endpoint maps

Agent 85, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level exact restricted theorem with Lean-checked LRAT. No original-problem count change.

**Theorem.** A legal eight-colour isolated three-rim block separating all sixteen cross pairs of K4,4 cannot have all sixteen endpoint functions be permutations of their seven-colour observation palettes. The middle rules are completely arbitrary. At least one endpoint function must be non-bijective. This excludes a structurally natural class; it does not exclude arbitrary K4,4 separation or settle W7.

## Exact reduction

Use the endpoint variables G[s,h,b,a] with s=0 or 2, h the hub, b the centre observed at the endpoint and a its legal output, distinct from h,b. Each view is exactly one, encoded by one positive clause and pairwise negative clauses. For each endpoint and hub, each possible target a != h has exactly one preimage b outside {h,a}; this is precisely the permutation hypothesis.

Fix a middle view (a,c), and for each eligible true centre b choose a Boolean shore selector. The hubs active for b are those avoiding a,b,c whose two endpoint guesses miss a,c. The residual demand graph is complete bipartite on these active hubs. Every vertex cover contains one entire active shore, including the empty shore if there are no edges. Conversely selecting that shore and guessing b at all its active hubs covers every required residual pair. To avoid demanding two different centres at a single hub, for each eligible h and distinct centres b,d add the clause forbidding both selected shores to contain h when all four endpoint hits (two at b, two at d) fail. These six-literal clauses are necessary and sufficient for a legal middle completion. See the [earlier exact endpoint elimination](p3-k44-repair-agent42.md); no permutation assumption on the middle.

For each required pair use the Boolean union-of-endpoint-hits H[s,b,a] on its six remaining colours D. Define Any and Clean to mean at least one, respectively two, effective hit colours at centre b. The equivalence clauses are literal OR and two-of-five tests. Thus the sum of NOT Any and NOT Clean equals the total waste in the two endpoint pairs. The product condition PQ<=2J for the miss matrices implies sum_b (3+u_b)(3+v_b)<=72, hence 3 sum_b(u_b+v_b)<=18 and total waste<=6. A prefix cardinality counter encodes this bound: every true literal extends the required count and a transition beyond the budget is forbidden; all true-count assignments admit the intended counter extension.

Every outer colour must be hit at some centre, since a weight-five miss row/column contradicts the product bound (sum>=15>12). A tight left row with zeros {a,d} forces all four opposite rows indexed by its support to be clean; the implication is encoded for each candidate d by saying that if all hit bits outside {a,d} are false then those rows are clean. Symmetric right cuts. Finally forbid three common missed centres for each outer view, by the disjunction of the six effective hit bits of any three candidate centres. All are consequences of the exact paired condition, even without the permutation hypothesis.

The [permutation geometry theorem](local-core-permutation-agent85.md#2-three-rim-pair-with-permutation-endpoint-functions) proves additional cuts: no duplicate effective output, exactly two tight outer labels per side, disjoint tight zero sets, and a waste centre belongs to every opposite tight zero set. The tight target for world u is its output at the other hub v, and its unique effective hit centre is the preimage of that target under world v. Thus all four tight targets are distinct. If a waste centre b differs from an opposite tight target a, its membership in that zero set forces the other world's endpoint output at b to equal a. Disjointness of two tight zero sets forbids equality of either target with the other's preimage and equality of their preimages. The generator encodes exactly these necessary clauses, with all eligible indices enumerated.

Every hypothetical legal all-permutation separator induces a model of every clause. Conversely even the base shore-selector clauses with legal endpoint and permutation constraints give a valid middle table. The extra cuts cannot alter existence. The formula has **no normalization or symmetry assumption** (the optional flag is not used in the main certificate).

## Checked exact certificate

The [standalone generator](../sims/p3_perm_exact85.py) produces 4,472 variables and 42,824 clauses. It is byte-identical to the original modular generator, checked locally. Run:

    python3 p3_perm_exact85.py k44-perm-full.cnf
    cadical -q --lrat --no-binary --seed=8585 k44-perm-full.cnf k44-perm-full.lrat
    lean --error=hasSorry -DwarningAsError=true --run CheckLRAT54.lean k44-perm-full.cnf k44-perm-full.lrat

CaDiCaL 2.1.2 returned exit 20 and Lean 4.36.0-rc2 accepted the actual 230,914 LRAT actions. The strict replay output was:

    'Std.Tactic.BVDecide.LRAT.check_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
    clauses=42824; LRAT steps=230914
    LRAT ACCEPT

SHA-256 of exact CNF eb92aba44fba7ae84149a10dd9f2b929b76b2cadacc1d85920b52256c9c5ff6a; text LRAT 71ec36dd7ad2563b09b904d23ee8bcd59b46606f9e0eece2afc1e755b116008b. The proof is regenerated rather than committing 40.8 MB of text. The mathematical bridge from rules to clauses is analytic, not claimed as a full formalization. Independent nonauthor review and external priority remain open.

An earlier normalized run also returned UNSAT, but is unnecessary because the fully unrestricted-within-permutation formula is checked. The remaining constructive search must allow endpoint irregularity.
