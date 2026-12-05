# Unconditional three-exception winning theorem

Agent43, 2026-12-05, issue #3532. Author-level theorem with reproducible exact Boolean and kernel-checked integer certificates; independent mathematical review and scoped external priority pending. No minimum-order bound or verified original-problem count change.

## 1. Statement

Use the order-dual formulation, with U the unique forbidden nonzero row. Strip the coatom layer B and then the maximal remaining layer E, leaving P. Let A be the minimal rows of P and Y the nonminimal rows whose upper weight w_y=-mu(y,U) is nonzero. Assume Y is an antichain.

**Theorem. If |Y| <= 3, every such lattice wins literal left-linear NCI.** There is a compressed winning path adding each retained atom once in the signed-balance order, with at most seven exceptional singleton moves between consecutive atom additions and at most seven at the end. There are no restrictions on signs, capacities, integer weights, supports, or rank. This extends [Agent3's two-exception theorem](two-exception-unconditional-agent3.md), exact proof blob 518354d195c31594c5250739970cf26f6d0e741c. The cases |Y|<=2 are already covered by that proof. We treat |Y|=3.

Use the [exact antichain quotient](antichain-forest-agent3.md) (Theorem 1) and the effective atom order in Section 1 of Agent3's two-exception proof. Write C=|B|-1, K=sum_{e in E}(d_e-1), alpha_x=sum_{e>=x}(d_e-1), beta_x=d_x-1, h_x=alpha_x-beta_x, d_x=|B intersect up(x)|. For proper nonzero x the positive guard interval is G_x=[-C+beta_x,K-alpha_x], the sum of core weights above x is h_x, and the total retained weight is K-C. For y in Y, h_y=w_y; for an atom a, J_a={y in Y:a<=y} and h_a=w_a+sum_{y in J_a}w_y. A positive atom edge inserts a and all of J_a from an absent pattern with W in G_a; a positive exceptional edge inserts just y with W in G_y. Negative moves are reversals. These projected paths lift exactly, including arbitrary neutral comparabilities.

For each prefix of the signed-balance atom order, every exceptional direction has an edge in the corresponding exceptional cube, and at least one legal atom bridge exists to the next prefix. The prior proof establishes these facts for arbitrary antichain size. The key new step is connectivity across the cubes, using stronger actual lattice overlap constraints than the pairwise maximum bound used for the square.

## 2. Strong overlap inequalities

For distinct incomparable exceptional rows i,j, or an atom i and an exceptional row j not above i, the join z has h_z=0 if proper. Indeed it is strictly above an exceptional row, so no nonzero retained weight is above z. Its common E-weight and coatom excess therefore coincide: alpha_z=beta_z. The E-resource sets above i,j intersect in the set above z, and so do the B-resource sets. Put p=alpha_z=beta_z if z is proper. If z=U take p=0; the two resource intersections are empty. In both cases,

    0 <= alpha_i <= K,   0 <= beta_i <= C,
    alpha_i+alpha_j <= K + min(beta_i,beta_j),
    beta_i+beta_j <= C + min(alpha_i,alpha_j).              (1)

For the first sum use the E-union bound and p<=beta_i,beta_j. For the second, d_i+d_j-d_z<=C+1 gives beta_i+beta_j<=C+beta_z when proper; when z=U the stronger beta_i+beta_j<=C-1 follows. For an incident atom a and y in J_a, instead alpha_y<=alpha_a and beta_y<=beta_a. These are precisely the resource hypotheses needed below. In particular no unjustified disjointness of different pair intersections is assumed.

## 3. Finite numerical lemma with unbounded integer parameters

Index Y by 0,1,2. Let a_i=alpha_i, b_i=beta_i, w_i=a_i-b_i, Q=K+C. Use r=C+b where b is the sum of the weights of the present atoms only. A subset s of Y is represented by its 3-bit mask. Write R(s)=r+sum_{i in s}w_i. The undirected cube edge s--(s union {i}), i absent from s, is present exactly when

    b_i <= R(s) <= Q-a_i.                                 (2)

Call a cube vertex **good** when its connected component contains at least three vertices. The following three numerical statements hold for all integer parameters, with (1) on every incomparable pair. They are proved by the explicit finite certificate in Section 4.

* **Unique large component:** if all three coordinate directions appear in the cube, there is at most one component of size >=3.
* **Unincident bridge:** add resource parameters a_3,b_3 with (1) against all three exceptions, and consider the old cube at r and the new cube at r+(a_3-b_3). A bridge at s is allowed when b_3<=R(s)<=Q-a_3 and connects s to the identical mask. If every direction appears in both cubes and some bridge exists, at least one bridge has good endpoints in both.
* **Single-incident bridge:** impose a_0<=a_3,b_0<=b_3 instead of (1) for pair 0,3; keep (1) on pairs 1,3 and 2,3. The second cube is at r+(a_3-b_3)-w_0, bridges are allowed only at masks s not containing 0 with b_3<=R(s)<=Q-a_3, and connect s to s union {0}. Under the same direction and existence hypotheses, at least one bridge has good endpoints.

The index 0 in the last statement is arbitrary by relabeling. No assumption on r, signs of w_i, or actual feasibility beyond the displayed hypotheses is made. These assertions are stronger than merely verifying some finite range of capacities.

## 4. Explicit certificate and verification

The [literal bank](../sims/nci_three_exception_agent43.json) contains 16+131+28=175 forbidden partial truth patterns. The [standalone checker/generator](../sims/nci_three_exception_agent43.py) is standard-library Python. Every pattern is a list of signed nonzero integer guard IDs. Positive ID requires the corresponding guard true and negative false. A bank pattern asserts that that conjunction is impossible under the integer resource constraints; it does not assert a new inequality on arbitrary unconstrained Boolean graphs.

The first twelve IDs index the cube edges in increasing mask s=0,...,7, then increasing i=0,1,2 with bit i absent. For bridge queries the next twelve index the new cube in exactly the same order, and the remaining IDs index bridges in increasing allowed s. The integer guard for a cube edge is (2) at its own layer. The bridge guard is (2) with i=3 at the old-layer balance. The new-layer shift is h_a-sum_{y in J_a}w_y, i.e. the atom weight.

Arithmetic verification: for each bank pattern the generator writes a separate Lean theorem with K,C,r and a_i,b_i as arbitrary integers, the bounds (1) or incident monotonicity, and conclusion that the Boolean conjunction of the pattern's signed guards is false. Lean omega proves each theorem. Run (Lean 4.36.0-rc2; no Mathlib or external solver required):

    cd problems/nci-minimal-counterexample/sims
    python3 nci_three_exception_agent43.py nci_three_exception_agent43.json check
    for key in unique bridge0 bridge1; do
      for start in $(seq 0 16 128); do
        python3 nci_three_exception_agent43.py nci_three_exception_agent43.json lean "$key" "$start" "$((start+16))" > /tmp/ThreeArithmetic.lean
        lean /tmp/ThreeArithmetic.lean || exit 1
      done
    done

Empty batches are harmless. All 175 nonempty generated theorems were checked successfully; print axioms returned exactly [propext, Classical.choice, Quot.sound] for each. No sorry or native decision axiom. Batches reduce peak memory. The bank was discovered by SMT conflict-core search, but neither a solver's UNSAT answer nor floating arithmetic is trusted in verification.

Boolean verification: there are 2^12=4096 cube edge patterns, of which (2^4-1)^3=3375 have every direction. Compute their components by ordinary graph traversal. Every one of the 268 patterns with two or more large components matches a forbidden bank pattern. For bridges, enumerate every left graph with all directions and every nonempty possible bridge pattern. Represent the possible right graphs by an exact Python integer bitset indexed by their 12-bit edge patterns. Require that every chosen bridge fails the good-endpoint test; intersect with the 3375 right graphs having all directions, then remove all right graphs matching any forbidden partial truth pattern, conditional on the left graph and bridge bits. The remainder is empty in every case. This checks every Boolean candidate, not merely those sampled from actual integers. In particular it provides a short, auditable exhaustive proof of the Boolean implications. The integer implications are fully kernel-checked; the overall finite Boolean enumeration and the lifting argument are not claimed to be formalized in Lean.

Actual output:

    unique: 3375 patterns, 268 disconnected-large-component patterns excluded
    bridge 0 : 860625 nonempty blocks, 118010872 counterexample Boolean patterns excluded, survivors 0
    bridge 1 : 50625 nonempty blocks, 24915928 counterexample Boolean patterns excluded, survivors 0

Each Boolean pattern counted in a bridge query is one complete assignment of both edge sets and all allowed bridge bits. The bitset algorithm is exact exhaustive enumeration. The arithmetic proof concerns all unbounded integer parameters. Thus the finite numerical lemma follows by combining the two verifications.

## 5. Winning path

Take the effective atom order from Agent3. Initially the empty mask is good: all three incident exceptional edges are legal since W=0 belongs to every G_y. At the final atom prefix the full mask is good: each of its three downward edges reverses an allowed upward edge because (K-C)-w_y belongs to G_y. At every prefix, all directions are represented.

Inductively assume the present mask is good. By effective-order existence there is some legal bridge for the next atom. If |J_a|=0 or 1, the corresponding numerical bridge lemma supplies one with two good endpoints. If |J_a|>=2, any legal bridge has good endpoints: at its old mask all J_a are absent and W is in G_a, which is contained in each G_y for y in J_a. At its new mask all J_a are present, and W+h_a-w_y belongs to G_y because G_a+h_a-h_y is contained in G_y and h_y=w_y. Thus both endpoints have at least two incident exceptional edges. No numerical bridge check is needed in this case.

By the unique-large-component assertion, the present good mask can reach the old endpoint of the chosen bridge in its own cube. A simple path costs at most seven singleton moves. Add the atom; the new mask is good, closing the induction. In the final cube similarly connect to the full mask. The exact antichain lifting then completes the original target. This proves the claimed all-rank unconditional theorem and compressed word bound.

## 6. Scope

This is a new sufficient class for the unresolved general unique-zero-top left-linear question. It does not settle the cases with four or more exceptional rows or comparable nonzero nonminimal weights, and does not change either original NCI minimum. Stronger actual resource inequalities are necessary in the proof; the old pairwise maximum bound alone can allow disconnected good-component bridges. The next frontier is a component selection or higher-order resource argument for four or more exceptions, rather than assuming direction existence implies whole-cube connectivity.
