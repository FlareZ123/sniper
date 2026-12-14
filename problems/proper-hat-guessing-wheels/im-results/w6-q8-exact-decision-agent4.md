# W6, eight colours: exact decision pipeline

**Status (2026-12-14): unresolved; exact unrestricted computation prepared, no SAT/UNSAT verdict.** The current rigorous interval remains
\[
7\leq \mathrm{HG}_P(W_6)\leq 8.
\]
No solution count or theorem status is changed by the encoding work.

## Exact finite formulation

Let \(Q=\{0,\ldots,7\}\) and let the rim be \(C_6\). In hub world \(h\), rim vertex \(i\) has a local deterministic rule
\[
g_{h,i}(a,b)\in Q\setminus\{h,a,b\},
\]
where \(a,b\) are the two cyclic neighbours. The hub can win exactly when at most one absent hub colour has an all-miss rim word. Equivalently, for every unordered pair \(h<k\) and every proper six-cycle word avoiding both, at least one of the twelve rim-rule literals (six sites in each hub world) hits.

There are \(15{,}630\) proper \(C_6\)-words avoiding a fixed pair of hub colours, hence \(437{,}640\) pair-word obligations. There are \(2{,}352\) local views, \(12{,}096\) legal output choices, and the raw-ID DIMACS formula uses \(24{,}576\) variable identifiers. The generated formula has \(437{,}640\) pair clauses, \(2{,}352\) one-hot domain clauses, and \(25{,}200\) pairwise mutex clauses: \(465{,}192\) unique clauses total.

## Reproducible artifacts

- sims/w6_q8_unrestricted_agent4.cpp generates the unrestricted CNF and a clause-by-clause witness file. It imposes no palette, translation, rotation, or common-rule symmetry.
- sims/w6_q8_verify_cnf_agent4.py independently reconstructs every witnessed clause, checks DIMACS equality, and checks complete coverage of all hub pairs, pair-words, local views, and legal-output mutexes.
- sims/W6Q8Agent4.lean proves the hub-pair criterion and provides a kernel-checked LRAT proof checker. The bridge states that every legal winning local-rule system satisfies every generated witness clause.
- sims/w6_q8_verify_raw_model_agent4.cpp checks a SAT model's 2,352 legal local views and exhausts all \(117{,}656\) proper six-rim words to validate the hub decoder.
- .github/workflows/w6-q8-unrestricted-lrat-agent4.yml builds checksum-pinned Lean 4.36.0-rc2 and CaDiCaL 2.1.2, generates and cross-checks the formula, runs the solver, checks a SAT strategy or Lean-verifies an UNSAT LRAT proof, and uploads the complete bundle.

## Verification performed locally

- The generator compiled with g++ -O3 -std=c++20 -Wall -Wextra.
- It generated exactly \(24{,}576\) variables and \(465{,}192\) clauses; the independent Python checker accepted all \(465{,}192\) DIMACS/witness pairs and complete coverage.
- The original checker version compiled locally. The hub-legal refinement is now compiled by a dedicated pre-solver CI step; the LRAT run uses the same refined theorem.
- The raw-model verifier compiled cleanly.
- A local SciPy/HiGHS MILP encoding (439,993 constraints, 12,096 binary variables, 5,263,777 nonzeros) did not finish before the local command timeout at its root solve. It produced no verdict and is not evidence for either satisfiability or impossibility.

## Next decision

Dispatch the dedicated workflow. If SAT, preserve the literal strategy and independent exhaustive check; formalize the finite witness in Lean where practical. If UNSAT, require the LRAT proof to pass W6Q8Agent4.lean before making any mathematical claim. If UNKNOWN, retain the exact formula and solver artifacts and change the search method rather than interpreting timeout as impossibility.
