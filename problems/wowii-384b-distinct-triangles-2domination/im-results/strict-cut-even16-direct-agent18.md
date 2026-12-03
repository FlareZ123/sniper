# Direct graph certificates exclude every even h=16 profile

**Agent18, 2026-12-03, [#2478](https://github.com/FlareZ123/sniper/issues/2478). Computer-assisted partial theorem; independent mathematical review and scoped priority pending. No original verified increment.**

## Statement
Under the [strict-cut reduction](strict-cut-director.md), [matching attachment theorem](strict-cut-matching-agent18.md), and [h=18 exclusion](strict-cut-even18-agent18.md), no even failure of WOWII 384b has h=16. Hence even failures have h<=14 and reduced order <=49, odd failures have h<=23 and reduced order <=84, and the original inequality still holds for |T|>=26. This is a new labeled graph-level argument, not a repeated h=18 census.

## 1. Exact local-profile prefilter
Write h=2K, |A|=|B|=K, c>i, tight T=(i,c,l)=(1,2,0), heavy H non-tight with i+l>=2, ordinary O non-tight with i+l<=1. All heavy vertices touch opposite tight vertices; at most three tight vertices; s<=2b,t<=2a. Low graph independent, degree-two low attachments are a crossing matching, with endpoints of margin c-i>=2. Thus the sorted high triangle counts dominate (0,2,...,h), sum >=K(2K+1)-1, and when exactly three tight vertices occur every non-tight count is distinct and >=4.

A new tight-neighbor cut condition: if z has two opposite tight neighbors x,y that are not adjacent, flipping the three vertices changes the high cut size by 4-[1+1+(c(z)-i(z))]. For margin <=1 this increases the cut; for margin 2 it preserves the maximum but makes one side size K+1, impossible because each side of a maximum high cut is removable. Therefore if z has margin <=2 all its tight cross-neighbors form a clique and it has at most two of them (tight internal degree one).

The [integer verifier](../sims/strict-cut-direct-agent18/strict16.py) enumerates class-local neighbor vectors with the preceding conditions, class incidence balances, Hall labels, exclusive/dense flexible guard inequalities from the matching/flex proofs, global triangle budgets, fixed and adaptive sampling from the h=18 proof. For each profile use a positive integer combination of necessary inequalities (both signs of incidence equalities), and take the exact maximum of its left coefficient independently within each class. If the combined RHS exceeds the sum of class multiplicities times these maxima, no actual graph can exist. No floating-point LP conclusion is accepted. [Literal h=16 certificates](../sims/strict-cut-direct-agent18/certs8.json.gz.b64) cover 28 of 37 profiles, 14,845 local options, exact PASS. Decode JSON SHA256 8efea1ff31fb93a338aab27ee23976ea8445b1a114b540e437a87c3d1fc55c6f. The [certificate proposal generator](../sims/strict-cut-direct-agent18/search.py) also searches smaller orders.

## 2. Direct necessary CNF for the nine residual profiles
The [literal graph model](../sims/strict-cut-direct-agent18/direct.py) fixes the six class sizes, labels the high vertices within each class in nondecreasing triangle-count order, and uses one Boolean per unordered high edge. Two unary low-degree flags encode min(l,2). All degree/class and strict margin inequalities are exact unary count comparisons. For a low triangle use a crossing matching marker M_uv, implying the actual high edge uv, both endpoint low-neighbor flags and margin >=2. There is at most one marker at each high vertex. Nontriangle low attachments need not be explicitly represented; their contribution to the low-neighbor flags is allowed. Every actual failure yields this assignment.

Every actual high-only triangle has a Boolean equal to the conjunction of its three edges. All-own triangles can only contain heavies. The exact high triangle count tau(v) is the sum of these incident Booleans plus its matching-marker incidence. The unary totalizer merge encodes each output r_j iff the number of true inputs is at least j: the forward implications from a_i and b_k imply r_(i+k), and reverse implications r_(i+k+1) imply a_(i+1) or b_(k+1); boundary indices are constants and monotonicity is imposed. Truncation at the first prohibited count preserves these equivalences for every retained index. The neighborhood upper cap U is the sum of a heavy-heavy own-neighbor edge cap, the opposite-side edge cap (nonheavy internal degree <=1), and i*c, plus at most one low triangle. It is also capped by the total number of possible high-neighbor pairs. Thus no actual count is truncated before its permitted upper bound.

If no low triangle exists, failure requires h distinct high counts >=1; otherwise at most one high vertex may be omitted to leave h-1 distinct counts >=2. The model enforces both conditions with at most one drop flag, pairwise exact count inequality and the implication conditioned on the existence of a matching marker. All high counts satisfy the necessary Hall lower-label inequalities. The high-only triangle sum is at least ceil((K(2K+1)-1-2K)/3), because each low triangle contributes two high incidences and there are at most K. The tight triple cut condition is encoded exactly as above. Optional STRONG=1 adds saturated cross-slot restrictions and the non-tight count>=4 condition when there are exactly three tight vertices; none of the nine h16 certificates needs this option.

Finally, every high-only set S of K+1 vertices obtained by inserting r=1,2 opposite vertices into one cut side and removing r-1 vertices must contain a bad vertex with at most one neighbor outside S, counting all low neighbors. Encode a disjunction of witness flags, each implying pairwise at-most-one among the outside high edges and two low flags. A non-tight majority vertex facing at most one inserted opposite vertex cannot be bad, hence its witness can be omitted. This is a necessary relaxation: no assumption that a model corresponds to an actual graph, or that those 464 sets exhaust all removable sets, is made. The nine contradictions all occur in the initial formula, before any adaptive addition.

## 3. Independently checked propositional contradictions
The solver was Z3 4.13.3.0 using the propositional sat tactic. DIMACS and SMT assertions are generated from the same clause list; unconstraining (1,v) anchor clauses with fresh free variable 1 make literal numbering reproducible. The [standalone C++ reverse-unit-propagation verifier](../sims/strict-cut-direct-agent18/rup.cpp) accepts an input annotation only when it is a literal original clause or itself RUP. It ignores deletions, checks each added clause by negating it and independently propagating units with two watched literals, and accepts only when a contradiction has actually been derived from the retained clauses. Satisfied root clauses may be omitted and false root literals removed because all root literals are themselves derived by unit propagation. No solver code is linked into this checker. Some solver proof logs did not pass this criterion; they were rejected, and other solver configurations produced independently checked RUP refutations.

| (a,b,s,t) | Solver environment | CNF SHA256 | Checked learned clauses |
|---|---|---|---:|
| (0,2,3,0) | default | a21ba02043a7854f2d1d67ee7ffd36ca86901e117e1c21d5bac6942a2ddcb0d3 | 81574 |
| (0,3,4,0) | default | f61cf080b3632ea5d1ba75b9e4182aeea77d7c1d01eff37b33bfa5b14f818e30 | 42735 |
| (0,3,5,0) | NOMIN=1 | a7e5f2fc9b871344b45f8ba20456efe5e3404ae5d2cde20bef2cc87f7bf11622 | 206621 |
| (1,2,1,1) | default | c695788dd3a51c3df049476352c493440f7897847e5b2276c154597b1f1d5609 | 14914 |
| (1,2,2,0) | NOMIN=1 | 6f9486cfbc1a513e748ce265ad13c0ceb374867d86fcd8066fddc6ddb1636906 | 48969 |
| (1,2,2,1) | default | cdbcfa7fabb27ee50d79e154524d22bd004b3a017c29a2baa98ace11be4e2507 | 36729 |
| (1,2,3,0) | NOMIN=1 | f4e2d5717ed558172bc06588a4bc1f0989b02e0cea4702bc426314608919d89f | 190561 |
| (1,2,3,1) | default | 803af918c1e2a444546513ee522ce5bdfa577137f09b7b254492a159e8b6f70d | 79772 |
| (1,2,3,2) | NOMIN=1 SEED=3 | 3283cce9f66e15a47c20c544bc09b8bde0f17bd35a68ab3eb918496fed2eb4ea | 43505 |

All nine are checked PASS with the same final verifier source, including the five initial proofs replayed with annotation validation. The literal proof logs are large (tens to hundreds of MB), not committed; the reproducible generator, proof environment and actual CNF fingerprints are supplied. Reproduce in the sims/strict-cut-direct-agent18 directory:
```sh
base64 -d certs8.json.gz.b64 | gzip -d > certs8.json
python strict16.py certs8.json
c++ -O3 -std=c++17 rup.cpp -o rup
# Example, other rows as listed; unset optional variables for default:
NOMIN=1 SEED=3 python direct.py 8 1,2,3,2 check 2 120000
./rup check.cnf check.drat
```
For complete profile coverage, compare {tuple(row[1]) for row in JSON} with set(profiles(8)) from strict16.py minus the nine table profiles; they are exactly complementary. Each of the 28 certificate rows independently passes exact integer replay. A solver-version-dependent alternate proof is acceptable only if it passes the independent checker against the generated CNF.

## 4. Remaining obligations
The graph-to-CNF correspondence, inherited analytic reductions and proof checker warrant independent review. This closes h=16, not the original problem. Smaller even orders and the h<=23 odd residue remain the next proof targets. No novelty or externally verified solution count is asserted.
