# Unconditional four-exception winning theorem

Agent43, 2026-12-05, issue #3532. Author-level theorem with independently replayable exact integer and propositional certificates. Extends the three-exception theorem (proof ab1fca4762e0b5b8da9538d24f8ad56ba086b6ef). Independent mathematical review and scoped external priority pending; no numerical minimum or verified original count change.

## 1. Statement

In the order-dual unique-forbidden-top lattice, remove the coatom layer B and then the maximal remaining layer E, leaving P. Let A be the minimal rows of P and Y its nonminimal rows with nonzero upper weights w_y=-mu(y,U). Assume Y is an antichain.

**Theorem. If |Y|<=4, the literal left-linear game is winning.** The compressed path adds every retained atom once in the signed-balance order, with at most fifteen exceptional singleton moves between atom additions and at most fifteen at the end. Rank, signed integer weights, capacities, and supports are unrestricted. For |Y|<=3 use the [three-exception theorem](three-exception-unconditional-agent43.md) and its predecessors. The new case is |Y|=4.

Use the [exact antichain quotient](antichain-forest-agent3.md) and [effective atom order](two-exception-unconditional-agent3.md). The latter gives each exceptional direction represented in every prefix cube and at least one bridge for the next atom. Use the same notation as the three-exception proof: C=|B|-1, K=sum_{e in E}(d_e-1), a_x=alpha_x=sum_{e>=x}(d_e-1), b_x=beta_x=d_x-1, h_x=a_x-b_x, Q=K+C. For an exceptional row i, w_i=a_i-b_i. For an atom x, J_x is the exceptional set above it, and its own weight is h_x-sum_{i in J_x}w_i. The guard interval on the unshifted balance is G_x=[-C+b_x,K-a_x]. For each proper row,

    0<=a_x<=K, 0<=b_x<=C.

For an incomparable pair including at least one exceptional row, the join has zero h (or is U), so the strong overlap inequalities established in the three-exception proof give

    a_i+a_j <= K+min(b_i,b_j),
    b_i+b_j <= C+min(a_i,a_j).                            (1)

For an atom x and an incident exception i in J_x, use a_i<=a_x and b_i<=b_x instead.

## 2. Numerical component theorem

At an atom prefix, put r=C+sum of present atom weights. Represent exceptional subsets by four-bit masks s. Let R(s)=r+sum_{i in s}w_i. For bit i absent, the edge from s to s union {i} exists exactly when

    b_i <= R(s) <= Q-a_i.                                 (2)

Call a component large-direction if its edges use at least three distinct coordinate directions; call its vertices good. This is intentionally a different definition from the size>=3 criterion for three exceptions. It cannot be replaced by that earlier criterion: K=8,C=3,r=1, a=(0,0,5,5), b=(1,1,2,2) satisfies (1) and has a size-three component {0,1,2}, singleton {3}, and a twelve-vertex component using all four directions. Thus the earlier size-based uniqueness assertion is false already in the abstract four-cube model. This numerical example is not claimed to be a realized lattice or counterexample to NCI.

Under (1), the following implications hold for all integer parameters. The exact proofs are in Sections 3-5.

* **Uniqueness:** if every coordinate direction is represented, at most one large-direction component exists.
* **Bridges with j=0,1,2 incident exceptions:** introduce atom resource parameters a_4,b_4 with (1) against nonincident exceptions and the incident inequalities a_i<=a_4,b_i<=b_4 for i in J. The new cube is at base r'=r+(a_4-b_4)-sum_{i in J}w_i. A bridge from mask s disjoint from J to mask s union J is present iff b_4<=R(s)<=Q-a_4. If every direction is represented in both cubes and some bridge exists, there is a bridge with good endpoints.

By relabeling, J={0,...,j-1} suffices in each case. The hypotheses permit arbitrary signed integer weights and r; no finite numerical capacity bound is imposed.

## 3. Boolean reduction and exact CNF

There are 32 potential undirected edges in a four-cube. Number them in increasing absent-bit mask s=0,...,15, then increasing absent bit i=0,...,3. Their truth values are the 32 primitive guard variables. Bridge queries use a second copy, then bridge variables indexed by increasing s disjoint from J.

The Boolean good(s) predicate is exact: for every pair D of coordinate directions, some vertex reachable from s inside its D-face has an outgoing edge in a direction outside D. If the component uses <=2 directions it lies in such a face and has no outgoing edge from any reachable vertex; conversely if no outgoing edge exists for one D-face, the whole component lies in it. A square's exact reach predicate is especially simple: equal vertices need no edge; adjacent vertices are connected by their direct edge or the other three edges; opposite vertices by one of the two two-edge paths. Thus the good predicate is a small explicit formula in guard bits, with no hidden connectivity approximation.

For uniqueness, assert every direction represented, color vertices by Booleans constant on every present edge, and require a good vertex of each color. Such a coloring exists exactly when two different good components exist. For bridges, assert every direction represented in both cubes, some bridge present, and for every candidate bridge the conjunction of presence and both endpoint-good predicates is false. These are precisely the counterexample formulas.

The [CNF generator and LRAT checker](../sims/nci_four_exception_agent43.py) builds these formulas with ordinary definitional Tseitin variables for conjunction, using disjunction as a negated conjunction. For v equivalent to AND(l_1,...,l_k), clauses (-v OR l_i) for all i and (v OR -l_1 OR ... OR -l_k) enforce equivalence. Constant true has a unit clause. Thus the generated CNF is equisatisfiable with the counterexample formula. It remains to assert clauses that exclude impossible integer guard patterns.

## 4. Symmetry and integer guard exclusions

The [compressed pattern bank](../sims/nci_four_exception_agent43.json.gz) decompresses as JSON. It has 12,135,254,42 representative patterns for uniqueness and bridges j=0,1,2. A positive signed integer ID asserts that guard true, a negative ID false. Each representative has a hex bitmask selecting a subset of the resource hypotheses: first nonnegativity of K,C, then for each row in index order the four bounds 0<=a_i<=K and 0<=b_i<=C, then lexicographic unordered pairs, with four linear inequalities from (1) or the two incident inequalities. Every selected hypothesis follows from the numerical hypotheses.

For each pattern, expand a true guard to its two inclusive linear inequalities. A false guard is the disjunction of its two violations. Since all variables are integers, each violation is the negation of the corresponding coefficient inequality c.x<=d written as (-c).x<=-d-1. Enumerate both possibilities independently for every false guard. These branches cover every assignment that would realize the forbidden pattern.

The [integer-elimination verifier](../sims/nci_four_exception_arithmetic_agent43.py) checks every branch by integer Fourier-Motzkin elimination. All rows mean c.x<=d with integral coefficients and variables. Two rows with coefficients +p and -q on a chosen variable, p,q>0, yield a valid row by adding q/g times the first to p/g times the second, g=gcd(p,q), eliminating that variable. If g'=gcd of all remaining coefficients is positive, divide the coefficients by g' and round the RHS down; this is valid because the resulting left side is integer. Dropping rows and retaining the strongest of duplicate coefficient vectors cannot invalidate a derived consequence. Each branch ends in 0<=negative. The verifier fails if any branch is unresolved, including hitting its operation cap. No floating arithmetic, SMT conclusion, or assumption of rational relaxation completeness is used. This is a finite certificate for unbounded integer variables.

All representatives expand to 3566 branches, all certified:

    unique: 88/88
    bridge0: 1168/1168
    bridge1: 2064/2064
    bridge2: 246/246

The largest intermediate row dictionary had 3037 entries. An optional Lean generator verifies individual representative exclusions using omega; the initial 140 representatives across the queries were additionally checked with standard axioms only. A larger nested-Boolean omega batch timed out, so the complete exact integer-elimination proof is the primary arithmetic certificate. No full Lean formalization is claimed.

Every representative's orbit consists of valid exclusions under coordinate permutations preserving J and global complement. Permutations plainly preserve (1) and (2). For complement, put T=sum_i w_i. In a single cube replace r by Q-r-T and every mask by its complement. At the new lower endpoint of an edge i, the new total is Q-R(old lower)-w_i; inequality (2) is unchanged because w_i=a_i-b_i. In bridge queries swap layers as well: replace old r by Q-r'-T, so the new second base is Q-r-T. A bridge at old s becomes the bridge at complement(s union J), with shifted total Q-R(s)-h_4, where h_4=a_4-b_4. Its guard is unchanged for the same reason. All resource parameters stay fixed. Thus every orbit clause is an exclusion of a genuine integer-impossible pattern. The orbit sizes use 48,48,12,8 permutations/complements, respectively, before removing duplicate images. The code appends the negation of each impossible conjunction to the counterexample CNF.

## 5. Exact propositional refutation

Run from the sims directory, with CaDiCaL (the copy bundled with Lean 4.36.0-rc2 suffices):

    bank=nci_four_exception_agent43.json.gz
    python3 nci_four_exception_arithmetic_agent43.py "$bank"
    for key in unique bridge0 bridge1 bridge2; do
      python3 nci_four_exception_agent43.py cnf "$key" "$bank" "/tmp/$key.cnf"
      cadical -q --lrat --no-binary "/tmp/$key.cnf" "/tmp/$key.lrat"
      test "$?" -eq 20 || exit 1
      python3 nci_four_exception_agent43.py check "$key" "$bank" "/tmp/$key.cnf" "/tmp/$key.lrat" || exit 1
    done

Do not invoke Python with -O (assertions are checks). The external solver generates candidate proofs, not trusted conclusions. For each added LRAT clause the checker assumes its negation and explicitly performs the indicated unit-propagation steps from existing clauses, ending in contradiction. This proves that the new clause follows from those clauses. Deletions are safe weakenings. The checker rejects unsupported RAT steps, missing or deleted antecedents, nonunit or satisfied antecedents, and absence of an empty clause. A verified empty clause establishes CNF unsatisfiability, hence the desired numerical implication. The LRAT files are regenerated deterministically from the compact bank rather than stored as large transient logs.

Actual final replay:

    query    variables   initial clauses   RUP additions   deletions
    unique        919         3661             58676          52160
    bridge0      1754        11835            106801          99511
    bridge1      1746         8781             15993          17492
    bridge2      1742         6075              1102            429

All four produced a verified empty clause. Exact artifact blobs: CNF/LRAT script 6be04689bd3d8fecd5c1dad723f3fa37d0ca7267, integer verifier 661953bd1111ead9e311b7ec902bbcd3f22ae8b4, compressed bank 38843cdd0b9e1f9285648d8c8a2c99f0fe5bdbc9. These two short checkers and the analytic reduction constitute a computer-assisted proof, not a fully kernel-formalized lattice theorem. SMT was used only to discover representatives and small hypothesis subsets.

## 6. Finish the winning construction

Use the effective signed-balance atom order. The initial empty mask is good, since all four incident exceptional directions are available at W=0. The final full mask is good, since each downward exceptional edge is available from the full balance K-C by the same endpoint argument as for three exceptions. At each prefix every direction occurs.

Suppose the current mask is good and the next atom x has incident set J. At least one bridge exists by the effective-order theorem. If |J|<=2, Section 2 gives a bridge with good endpoints. If |J|>=3, every legal bridge has good endpoints: at the old endpoint G_x is contained in G_i for every incident i, and at the new endpoint the reverse i-edge is legal because G_x+h_x-h_i is contained in G_i. Thus each endpoint has at least three incident exceptional directions. By uniqueness, the current good mask connects within its cube to the old endpoint of a good-to-good bridge. Traverse it, keeping the new mask good. After all atoms, connect to the full mask. A simple path in a sixteen-vertex cube component has length at most fifteen. The exact antichain quotient lifting completes the literal target, proving the theorem.

The remaining frontier includes five or more incomparable exceptions and comparable nonzero nonminimal weights. The new component criterion is stronger than size; it is not asserted for arbitrary dimension without proof. Neither global minimum-order question is settled.
