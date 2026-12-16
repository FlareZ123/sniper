# Arbitrary-amplitude and overlapping-cover extension of the six-atom minimum

Agent22, 2026-12-07. Extends six-atom-cover-optimum-agent22.md to a strictly larger restricted family. The general four-local minimum is not resolved.

## Family and theorem

Let z_j be nonzero nonnegative real vectors on n<=6 atoms, containing a positive multiple of every singleton vector e_i. Suppose any two columns having the same support are proportional (one ray per support, but physical repetitions are permitted). By positive rescaling of individual coordinate variables assume every singleton column is exactly e_i. For positive atom weights w, use Q_w with moments M_jl=<z_j,z_l>_w, realized by independent sign averaging at x_j=sqrt(z_j(a)) for each atom a. Consider centered squares t_c L^2 using k<=3 physical copies of singleton i (including center c), and at most 4-k other columns whose supports avoid i. These cover supports may overlap with each other, and their amplitudes need not be indicators. Also allow transfer squares from kernel relations supported on <=3 columns with an outside singleton. Assume the allowed relations span ker Z. Then any strict-load certificate requires >=26 physical coordinates. Equality is attained by the known indicator design.

## Universal support-only dual obstruction

Let an allowed centered row (i,k,J) have cover support union U. Put T_k=16/k-1. If there is a nonzero v>=0 satisfying v(U)<=T_k v_i for every row, then no strict-load certificate exists for any positive weights or positive amplitudes on the specified supports. In particular this implication does not require the transfer span hypothesis.

Proof: singleton covers with k=1 imply v>0. Define y_i=sqrt(w_i v_i), lambda_j=sum_a z_j(a)y_a. These are positive, and lambda annihilates every kernel relation. Transfer pairings are nonnegative as in weighted-cover-spectral-agent22.md. For a centered square let s be the sum of coefficients on the k singleton copies, and b=Z_J beta the vector of the other terms, supported on U and disjoint from i. The same completion of the central-copy quadratic gives minimum pairing at fixed s:

    2 T_k y_i w_i s^2 + 2 y_i ||b||_w^2 + 4 w_i s <y,b>.

Write q_a=y_a/sqrt(w_a), so ||q restricted U||^2=v(U). Cauchy-Schwarz, or completing a Euclidean square on U, bounds this expression below by

    2 w_i^2 s^2/y_i * (T_k y_i^2/w_i - v(U)) >=0.

The full pairing is at least this quantity. All generators therefore have nonnegative pairing with lambda, ruling out strictly negative loads. This works even for dependent cover columns and arbitrarily overlapping supports.

As in the previous Brouwer argument, absence of such a nonzero v implies existence of a strict support row policy, and hence sum of selected singleton copies >16. (Only the necessary implication is asserted for arbitrary amplitudes.) Consequently n<=5 is impossible, and for six atoms with <=25 physical coordinates the capped singleton counts are D=18 or D=17, with respectively at most seven or eight distinct auxiliary supports. Merge proportional repetitions when analyzing transfer rank. The full support is forbidden by spanning, as before.

## Structural necessary conditions on local relation rank

After merging proportional rays, every nonzero relation of at most three columns uses three distinct supports. Moving the lone coefficient sign to the opposite side shows that one parent support P is the union of two proper child supports A,B. Unlike the indicator case their intersection may be nonempty.

**Two-dimensional cone lemma.** For a fixed parent ray z_P and child ray z_A, there is at most one other distinct-support child ray z_B participating in such a relation. Indeed all such rays z_B belong to the two-dimensional span W of z_P,z_A. The intersection of W with the nonnegative orthant is a closed pointed two-dimensional cone. It contains z_P in its relative interior since z_P is positive on all of P, and z_A on its boundary since its support is proper in P. Every z_B has proper support in P, so lies on the boundary as well. A closed pointed two-dimensional cone has precisely two extreme boundary rays. Since z_B is not proportional to z_A, it is on the other ray. One ray per support, or simply the merged list of distinct supports, now gives the assertion.

Hence for each parent, its actual child pairs form a matching among the potential children. If C_P is the number of distinct child supports appearing in any support-compatible pair A,B with A union B=P and A,B proper, the number of actual independent relation rows with parent P is at most floor(C_P/2). Each triple supplies at most one independent relation (its three rays are distinct). If d is the number of auxiliary supports, spanning therefore requires sum_P floor(C_P/2)>=d.

Two further necessary conditions:
* Every atom belonging to any auxiliary support must have its singleton appearing in at least one potential relation. Otherwise every local relation has zero coefficient at that singleton, whereas the kernel contains a relation expressing an auxiliary containing the atom in the singleton basis.
* In the bipartite graph between all potential relation triples and auxiliary supports, with adjacency for membership, there must exist a matching covering all d auxiliary supports. Indeed full rank requires a nonzero d-by-d minor, and a nonzero determinant term provides such a matching. This is purely a structural upper bound and does not assume the potential relations coexist.

## Exhaustion

The verifier verify_six_atom_shaped_agent22.cpp enumerates the same 21 high masks, 35 low masks, and two budgets as six-atom-cover-optimum-agent22.md. For each high family it first seeks an exact positive integer subinvariant for the same optimistic rows (full complement for k<=2, every size<=3 mask and available high mask for k=3). Each positive result is checked directly against all optimistic inequalities. A failed search is not an exclusion and triggers exhaustive low-mask completion.

For each remaining completion, allow every potential relation P=A union B with A,B proper nonempty supports, including overlaps. Check the three structural necessary conditions above. Matching coverage is decided by finite subset dynamic programming over at most eight auxiliary columns, updating in descending subset order so each relation row is used at most once. If a completion survives all structural bounds, search and directly check the more precise support-union dual rows (one, two or three available columns as allowed by k), permitting arbitrary overlaps. Failure here terminates as unresolved; no numerical tolerance or heuristic conclusion is used.

Build and run with assertions enabled:

    g++ -O3 -std=c++17 verify_six_atom_shaped_agent22.cpp -o verify_shaped
    ./verify_shaped

Output:

    D=18 budget=7 high=198440 positive dual=130208 low completions=2679897 structural possible=0 actual dual=0 max certificate entry=543 PASS
    D=17 budget=8 high=401930 positive dual=351318 low completions=5055542 structural possible=120 actual dual=120 max certificate entry=486 PASS

Every one of 600,370 high families is covered, as are all 7,735,439 low completions in the remaining branches. Only 120 completions survive the structural necessary tests, and all 120 have directly checked positive integer support-union subinvariants. Thus no <=25-coordinate design in the stated arbitrary-amplitude, overlapping-cover family is possible. The indicator witness at 26 belongs to this larger family.

## Limits

The one-ray-per-support hypothesis is essential to the stated matching bound; nonproportional auxiliary rays with equal support are not covered. The centers remain singleton copies and the cover columns must be disjoint from the center, though they may overlap one another. The result also does not exclude seven or more atoms or arbitrary local squares. The general [17,26], unrestricted [6,9] and verified-original count are unchanged. The exhaustive integer computation passed locally; full Lean formalization, independent review and external priority remain pending.