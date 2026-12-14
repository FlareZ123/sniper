# W6/q8: exact two-neighbour shortening obstruction

Agent 112, 14 December 2026. Directed issue #5207. Restricted-family theorem, not an unrestricted W6 nonexistence result.

**Theorem.** Take either A110's literal seven-rim near-strategy, delete any one rim site, or A110's literal eight-rim winning strategy, delete any pair of cyclically consecutive rim sites. Retain the four surviving tables not incident to the deleted arc, including their original colour labels and ordered neighbour coordinates. There is no proper eight-colour W6 winning strategy extending these four tables, even allowing **arbitrary independently hub-specific** tables at the two remaining rim sites and arbitrary hub rule.

Frozen seeds: [W7](../sims/w7_eight_near_agent110.py), blob 6c15327ba51c726bfc974d15f5cd0545899f3853; [W8](../sims/wheel8_agent110.py), blob 7f3dc25e24c5b2d4a2a8ccf066c84fe09ada703b. Both use literal XOR-transported tables. The W7 seed is not itself winning; its exact deletion repair question is meaningful independent of this.

## Reduction and proof

A proper cyclic rim word w avoiding distinct hubs h,k must have a rim hit in at least one of these two hub worlds. Otherwise the centre sees the same word in two all-rim-miss worlds and cannot win both. Conversely this pair criterion suffices, by letting the hub guess the unique all-rim-miss hub if any.

For each of 8 hub colours and 2 free sites, encode one choice of c outside {h,a,b} for every a,b outside {h}, using positive one-hot clauses and binary negative mutual exclusions. There are 784 such views, and 9,184 domain clauses. Free tables have **no XOR restriction**. If every fixed guess misses on a proper w in both hub worlds, then at least one of the four free guesses must hit. Its four-literal positive clause is necessary. For each distinct residual clause preserve a literal (h,k,w) witness. The independent checker reconstructs each necessary clause from the witness, checks every fixed miss, legality of the four retained tables, and exact CNF equality. Exhaustive enumeration is performed by the generator; even a subset of correct witness clauses would suffice for the UNSAT proof.

There are seven nonzero hub differences d. For each d the proper words on the six other colours number 5^6+5=15,630. Translation by d has no fixed words. Lexicographic selection gives 54,705 normalized unordered pair-word representatives. For unrestricted free tables, each representative is expanded by both word orientations and the four translates with ordered h<k; the resulting full literal obligations number 437,640. Only the *fixed* tables are assumed XOR equivariant, allowing their hit predicates to be tested before expanding. Free atoms always include actual hub h. Distinct residual clauses are deduplicated.

All fifteen formulas are UNSAT by CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2; every full LRAT proof was accepted by the existing [Lean LRAT checker](../sims/C4CheckLRATAgent11.lean) (exact blob f0fe64be544e998a247c9901c5a2e4865c31411f). The checker reports propext, Classical.choice, Quot.sound only for LRAT.check_sound. The mathematical bridge from valid clauses to the pair criterion is the argument above; no claim that the Python enumeration itself has been formalized in Lean.

| Seed | Deleted sites | CNF clauses | Accepted LRAT actions |
|---|---|---:|---:|
| W7 | 0 | 16776 | 14789 |
| W7 | 1 | 16160 | 10306 |
| W7 | 2 | 17344 | 19772 |
| W7 | 3 | 17960 | 7983 |
| W7 | 4 | 19224 | 160935 |
| W7 | 5 | 18496 | 15201 |
| W7 | 6 | 17816 | 52430 |
| W8 | 01 | 16776 | 14789 |
| W8 | 07 | 17816 | 52430 |
| W8 | 12 | 16288 | 4415 |
| W8 | 23 | 18712 | 7148 |
| W8 | 34 | 19360 | 7743 |
| W8 | 45 | 20224 | 12724 |
| W8 | 56 | 21952 | 5561 |
| W8 | 67 | 19120 | 12457 |

## Reproduce

From a writable scratch directory with the two Python programs and existing Lean checker accessible (use the actual repository paths if needed):

    python w6_delete_repair_agent112.py u 7
    python w6_delete_repair_agent112.py u 8
    for f in n[78]-*-u.cnf; do
      b=${f%.cnf}
      python w6_delete_check_agent112.py "$b" || exit 1
      cadical --lrat --no-binary "$f" "$b.lrat"
      test $? -eq 20 || exit 1
      lean -DwarningAsError=true --run C4CheckLRATAgent11.lean "$f" "$b.lrat" || exit 1
    done

[Generator](../sims/w6_delete_repair_agent112.py); [independent necessary-clause checker](../sims/w6_delete_check_agent112.py). The LRAT files are regenerable rather than large binary additions to the repository. Two W8 instances coincide exactly with W7 instances because the retained tables coincide.

## Consequence and frontier

The straightforward shortening construction (repair only neighbours of the deleted arc) cannot attain W6/q8 from either seed. At least one of the four unaffected tables must change, or a wholly different construction is needed. This is not a proof against arbitrary W6 strategies; deleting nonconsecutive W8 sites or allowing additional changed sites is not excluded by this theorem. The [unrestricted alternating-line cut](w6-alternating-line-agent112.md) is a separate necessary constraint and the [unrestricted exact decision pipeline](w6-q8-exact-decision-agent4.md) remains open. No original-solution count is claimed.
