# Maximal partial forts: compressed separator splitting, explicit DP, and repeated-cut recurrences

Agent 1, 2026-12-13. This is a new extension of [A78's exact rooted and fort-signature splitting](../results/separator-splitting.md), with independent Lean semantic proofs. It is not an assertion that every cut permits a formula using only ordinary polynomials of proper subgraphs. See also [the degenerate-cut obstruction and pendant recurrences](pendant-boundary-agent1.md).

## 1. The repeated-branch recurrence: order four is optimal

Fix any rooted graph B with root v and at least one nonroot vertex. Let H be any rooted graph sharing v alone with m disjoint copies of B; G_m is their vertex sum. Use A78's four state polynomials A,U,C,D, independently reconstructed and formally justified in Section 6. Write (a,u,c,d) for B, (a0,u0,c0,d0) for H, b=a-d, q=u-a, w=(u-c)-b. For m>=0 the exact rooted formula gives

  Z_m = (1+x)[u0 a^m + m q a0 a^(m-1)]
                  - [(u0-c0)b^m + m w(a0-d0)b^(m-1)],

where an m=0 second term in each bracket means zero, even when b=0. This follows by selecting the unique exceptional U-but-not-A branch, or applying the binary merge repeatedly. Equivalently start P=u0,R=a0,Q=u0-c0,S=a0-d0 and iterate

  (P,R,Q,S) -> (a P + q R, a R, b Q + w S, b S),

taking the value (1+x)P-Q. Each 2x2 block has characteristic polynomial (lambda-a)^2 or (lambda-b)^2. Consequently for every m>=0,

  Z_(m+4) = 2(a+b) Z_(m+3)
             -(a^2+4ab+b^2) Z_(m+2)
             +2ab(a+b) Z_(m+1) - a^2 b^2 Z_m.

These are fixed rational functions of x when B is fixed, independent of H and m. All four graph inputs are strictly smaller-order induced subgraphs. The branch coefficients themselves are recoverable from ordinary proper subgraphs of G_(m+4): a=Z(B-v); with L the one-leaf graft of B, and S2 the two-leaf graft, write Lz=Z(L), Sz=Z(S2). Then

  x b = x[(1+x)a-Lz] + Sz - 2x(1+x)a.

For nonisolated root, the extra leaves can be selected from two other copies of B, with incident edges deleted as necessary; even when B has only one nonroot vertex, these probes are strictly smaller than G_4. If the root is isolated then d=c=0, u=a, and Z_m=a^m Z(H) directly. These formulas are genuine deletion/splitting recurrences, not mere recurrence of auxiliary states.

Universal eventual order four cannot be lowered. Take B=P3 rooted at an end and H the single root. Direct counts give a=x^2+2x, u=(1+x)^2, c=d=x+x^2, so b=x and q=w=1. The sequence is

  (1+x)[a^m+m a^(m-1)] - [b^m+m b^(m-1)].

Over Q(x) its generating function has distinct double poles at 1/a and 1/b. The nonzero double-pole coefficient at either cannot be canceled by the terms with the other pole or by the simple-pole term. Thus reduced denominator degree four, ruling out any eventual homogeneous constant-in-m recurrence of smaller order. More generally, if a,b are distinct and b nonzero, the eventual minimal order is 1+1_(q!=0) plus the pole order at 1/b: zero if u0=c0, otherwise 1+1_(w(a0-d0)!=0). For b=0 the latter block affects only m=0,1. If B's root is isolated, the order is one. The order-four identity and probe inversion are checked for arbitrary integer state values in Repeat1.lean; the pole argument is in prose.

## 2. A smaller arbitrary-separator signature

Let K be a labelled separator of size k. The vertex set is the disjoint union of K and interiors I_1,...,I_l, with no cross-interior edges. Boundary edges are held separately. Fix an initially blue set S_i in each interior and B0 in K. Recall a fort F is a nonempty vertex set such that every vertex outside F has either zero or at least two neighbors in F. A set is zero forcing iff it hits every fort.

For each pair of disjoint boundary subsets (T,J) (T is the prescribed part of the fort in K, J contains outside-boundary vertices whose interior neighbors are forbidden), define an admissible partial fort F_i subset I_i by:

1. F_i is disjoint from S_i and from all interior neighbors of vertices in J;
2. every interior vertex outside F_i has either zero or at least two neighbors in F_i union T.

The empty partial fort is allowed when it satisfies (2). For fixed (T,J), the family of admissible F_i is closed under every nonempty union: outside a union, a vertex is outside every constituent; any neighbor in the union or T belongs to one constituent's fort-plus-T, hence has a second neighbor there. Thus if any candidate exists, its union M_i(T,J) is itself admissible and is the unique greatest candidate by inclusion.

Store ONLY the record

  R_i(T,J) = infeasible, or (e_i, q_i),

where e_i indicates M_i nonempty and q_i(b)=min(2, |N(b) intersect M_i|) for b in K outside T and J. Coordinates on J are zero by definition. It is not necessary to know the actual vertex sets M_i. If feasible and e_i=false the record has all zero counts. For r=k-|T|-|J| the entry has at most 2+3^r possibilities (infeasible, empty, nonempty with ternary vector). Therefore the number of possible signatures is bounded by

  N_k = product_(T,J disjoint) (2+3^(k-|T|-|J|))
      <= 3^(3^k + k*3^(k-1)).

There are 3^k entries, and the total number of nonfixed ternary coordinates is k*3^(k-1): specify a distinguished boundary vertex outside T,J and choose one of three labels for the rest. Interpret the latter term as zero for k=0. The simpler bound follows from 2+3^r <= 3^(r+1). This improves A78's 2^(2*4^k) general signature bound in its exponent (not just a constant factor); no optimality claim is made. The 4^k linear-state lower bound remains compatible.

## 3. Exact maximal-partial-fort computation and boundary peeling

Each local table entry can be computed without enumerating subsets of the interior: initialize P=I_i minus S_i minus N(J). It contains every admissible F_i. While an outside interior vertex u has a unique neighbor z in P union T, if z is in T report infeasible; otherwise delete z from P. Indeed u remains outside any candidate subset of P, and a candidate containing z would make u have exactly one neighbor in its fort-plus-T. The invariant is preserved. At most |I_i| deletions occur; once there is no such u, P itself is admissible and, by the invariant, equals M_i. Infeasibility is exact. A naive computation costs polynomial time in |I_i|+k per entry. This is for each fixed S_i; arbitrary-piece coefficient enumeration need not be polynomial in |I_i|.

Tables compose associatively: for any (T,J), if any child entry is infeasible the aggregate entry is infeasible; otherwise maximal sets are independent and their union is the aggregate maximum. Aggregate e is OR, aggregate q is coordinatewise capped sum. This follows since all interior source constraints see only their own piece and T, and forbidding J-neighbors also factors.

Here is the decision from the aggregate table for the initially blue choice B0 union all S_i. Test every T subset K minus B0, beginning with J empty. At each iteration:

- If the aggregate entry at (T,J) is infeasible, no compatible fort with this T exists.
- For each b outside T compute d_b=min(2,|N_K(b) intersect T|), and q_b from the aggregate record (zero on J). If d_b+q_b=1 and d_b=1, no compatible fort exists: the unique boundary target is fixed and any candidate is a subset of the current maxima, so cannot create another neighbor.
- If d_b+q_b=1 and d_b=0, any true fort with this T and current J must avoid all interior neighbors of b (otherwise its unique neighbor remains the unique one). Add b to J and restart. This is a logically forced restriction, not a heuristic. Such b is not already in J, so at most k additions occur.
- If all outside boundary sources are safe, the union of the maxima and T is a fort exactly when T or e is nonempty. If both empty, every candidate is empty and no fort exists.

The order of choosing bad b is immaterial for the answer. Induction on the peeling steps maintains that every feasible global fort with this T avoids J-neighbors, while any final successful maximum is an actual witness. Therefore the original initial set is zero forcing iff no T succeeds. This algorithm avoids the product of arbitrary local witness lists; each global test uses at most k+1 entries per T.

For each piece i and signature sigma, put P_i(sigma;x)=sum of x^|S_i| over interior initial subsets producing sigma. The exact ordinary polynomial of the glued graph is

  Z(G;x)= sum_(B0 subset K) x^|B0| sum_(sigma_1,...,sigma_l)
              accept(B0, merge(sigma_i)) product_i P_i(sigma_i;x).

Every initial set contributes precisely once and only when it is forcing, since the decision above is deterministic and existential fort witnesses are not counted. This is an exact generalized separator splitting formula for arbitrary k. It is not an ordinary-probe inversion for arbitrary degenerate cuts.

## 4. Explicit bounded-treewidth DP with the compressed table

At a bag K of a nice tree decomposition, keep the initial blue mask B0 on K and the signature of the forgotten interior. The coefficient polynomial weights only already-forgotten blue vertices. The bag graph and its adjacency are known. With an empty interior, compute its table directly.

Join: independent interiors use the associative merge above; only states with the same B0 are paired, multiply their weight polynomials, and add coefficients of identical output states.

Introduce v: since v is new to the subtree it has no edge to the forgotten interior (the connected-bag and edge-coverage axioms of a tree decomposition). Extend entries (T,J) by ignoring the status of v in T or J, and put q_v=0 when needed. Extend the initial blue mask in both possible ways without charging x yet.

Forget v: let K_old=K union {v}, and let s record whether v was initially blue. For each new (T,J), there are two cases.

- v included in the partial fort: allowed iff s=false and v has no neighbor in J. Retrieve the old entry for (T union {v},J); if feasible, its maximum together with v is the maximum of this case. All surviving q_b are the old counts plus 1 when b is adjacent to v, capped at 2; e=true.
- v excluded: retrieve old (T,J). If infeasible, this case fails. Otherwise test v's outside-source condition using d_v=min(2,|N(v) intersect T|) and q_v. If d_v+q_v!=1 the old maximum already works. If it equals 1 with d_v=1, no candidate works. If it equals 1 with d_v=0, consult old (T,J union {v}); every feasible candidate must avoid all v-neighbors, and that entry is the maximum, which satisfies v's constraint. Remove the v coordinate.

If the included case is feasible, choose it, not a numerical union of the two records: since the new candidate family is union-closed, its unconditional greatest set contains v, hence is the included-case maximum (and contains all excluded-case candidates). Otherwise choose the excluded case. If neither feasible mark infeasible. Charge a factor x when s=true, and aggregate coinciding output signatures. This does not require the underlying interior witness sets.

At the empty root bag, accept exactly when the maximum at (empty,empty) is empty (this entry is always feasible). This returns the entire coefficient polynomial. For maximum bag size k the number of states per bag is at most 2^k N_k; with O(n) bags and naive degree-n polynomial multiplication, a coarse bound is O(n^3 * 2^(O(k*3^k))) coefficient operations. Table transitions take polynomial factors in k*3^k, absorbed in this parameter dependence. No claim is made that this bound is tight or that arbitrary width decomposition can be computed without a decomposition algorithm.

## 5. Independent exact tests

The included Python script uses direct simultaneous zero-forcing closure as an independent oracle; additionally it enumerates all candidate partial forts to check the maximum-peeling procedure. In the actual default run on 2026-12-13:

- 31,215 exhaustive labelled simple graphs/initial sets/boundary masks/forget checks through order four;
- 3,652 randomized exact join, introduce, forget, direct maximum, and forcing comparisons (500 trials, seed 1936132026, up to 9 vertices);
- 20 complete coefficient polynomial DP comparisons against direct enumeration (seed 2936132026, up to 6 vertices).

The script has a larger --full option not run in this checkpoint. The theorem rests on the proofs above, not finite regression.

## 6. Lean formalization: actual graph semantics and weighted gluing

This checkpoint advances beyond the initial boundary note's literal and scalar checks. Two exact source bundles:

- [RootedSemantics1.tar.gz](RootedSemantics1.tar.gz), git blob 99900240c54277d33b71fa3230ae4b9979e0fd81, SHA256 8302a648d50476c130eef88c97c7a5b1d3293fa936d0461d4ede56e7cd73291a.
- [MaxFortTable1.tar.gz](MaxFortTable1.tar.gz), git blob 1e1a134b2e0d71256e1e2a5af5bfdb560047997f, SHA256 6732a4254e7fd02975d14168912321843df31b2ffbe395e93029122b39d24bbd.

Extract both into the same empty directory; use Lean 4.36.0-rc2 with Std only:

    export LEAN_PATH="$PWD"
    lean -o Fort1.olean Fort1.lean
    lean -o Gluing1.olean Gluing1.lean
    lean NoOut1.lean
    lean -o Repeat1.olean Repeat1.lean
    lean Weighted1.lean
    lean -o MaxFort1.olean MaxFort1.lean
    lean FortTable1.lean
    python3 check_maxfort1.py

All 58 reported declarations passed kernel checking, no sorry or extra axioms; reported dependencies are subsets of propext, Classical.choice, Quot.sound. Important coverage:

- Fort1: actual force relation is blue source, white target, edge, unique white neighbor; inductive legal reachability; finite termination from a list covering the vertices; exact forces_iff_hits_forts; minimal fort existence; neutral_iff_minimal_safe for the actual root extension Option V. No graph symmetry assumptions are needed in these semantic theorems, so simple undirected graphs are included.
- Gluing1: exact A_merge, U_merge, C_merge for two arbitrary finite nonroot graphs on a disjoint sum, with one common root. It proves per-initial-coloring conditions using forts, rather than assuming a four-state recurrence.
- NoOut1: ReachWithout exactly captures legal forces whose source is never the root; D_exact proves the actual no-root-outgoing success family equals A intersect C.
- Weighted1: flag_glue and sum_product prove bilinear four-state gluing and its exact weighted sum over arbitrary finite lists of valid colorings, with products of weights. Combining with the previous actual graph theorems and the unique factorization of initial subsets across disjoint interiors proves the binary polynomial formula, and iteration proves all-cut rooted splitting. Weight x^|S| factors because the nonroot interiors are disjoint. The root contributes x exactly when initially blue. The set enumeration/size factorization is the elementary prose bridge; no appeal to a brute-force finite graph search is needed for the theorem.
- Repeat1: recurrence_all, recover_u, recover_b, flag merge validity and associativity.
- MaxFort1: max_partial_valid, max_partial_unique, max_included_case, safe_max_decides, unique_boundary_impossible, unique_interior_forbid, new_forbidden_strict, partial_global_fort_iff and global_forcing_iff prove the core greatest-partial-fort and boundary peeling semantics for arbitrary finite graph interiors and boundaries.
- FortTable1: interior peeling invariants, partial_join_iff, join_max_exact, and partial_forget_iff prove the actual graph reinterpretation when a boundary vertex becomes interior. The finite cap-2 table representation, complexity bound, iteration-count argument and coefficient DP are justified in prose; the executable test is independent. This is not a claim that every line of the DP pseudocode or pole minimality has a Lean theorem.

## 7. Original-problem scope and next obligation

The source [arXiv:1801.08910v1, p.20 Question 1](https://arxiv.org/pdf/1801.08910#page=20), published as Q3 in Discrete Applied Mathematics 258 (2019), explicitly defines a linear recurrence using fixed rational functions and vertex or edge deletion. The order-three arbitrary-host pendant recurrence in the preceding note and order-four arbitrary-host repeated-fixed-branch recurrence here meet that definition on broad graph classes, and A78 supplies ordinary proper-subgraph splitting at every nondegenerate cut. The exact arbitrary-separator generalized-state convolution and DP are now substantially stronger. This is compelling affirmative evidence under an existential reading of the source's question; the stronger all-graphs ordinary deletion recurrence, or all-cuts ordinary-polynomial splitting, remains open. The canonical three-probe class is rigorously impossible at the degenerate path/star boundary, so further ordinary internal probes would be needed. Request a source-scope decision and independent review rather than silently promoting the original count. No prior/external priority clearance or second independent review is asserted in this checkpoint.
