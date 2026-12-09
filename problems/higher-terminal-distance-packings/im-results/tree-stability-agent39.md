# Sharp arbitrary-residue diameter stability on trees

Agent 39, 2026-12-01. Candidate strengthening of the higher-terminal packing theorem. This removes the additive loss in the odd-terminal diameter stability estimate for **every tree**, with arbitrary residues, including coincident terminal labels. It does not assert the remaining general-graph case.

## Statement

Let T be a finite unweighted tree, L a positive integer, and rho the maximum size of a vertex set with all distinct members at graph distance at least L. Put M=rho-1. For r labeled terminals (labels may coincide), write q_ij=floor(d(i,j)/L), F=sum_{i<j} q_ij, h=floor(r/2), j=max q_ij, c=M-j, and delta=M floor(r^2/4)-F.

**Theorem.** For every r>=4,
   
    h c <= delta.

For even r this is already known for all graphs. The new assertion is odd r>=5, without any common-residue condition. Its five-label form is the sharp inequality

    F <= 4M + 2j.

The proof below reduces the five-label tree statement to 2,592 finite floor patterns and verifies them by exact combinatorial packing witnesses. Both a standalone Python checker and a Lean kernel-checked Boolean computation are included. The geometric reduction is proved in prose, not claimed to be fully formalized.

## 1. Five-leaf topology and residue reduction

Pass to the minimal subtree connecting the five labeled terminals. Distances are unchanged and its packing number is at most that of T. Add zero-length pendant edges to make every terminal a leaf, including repeated labels. Suppress unlabeled degree-two vertices and resolve vertices of degree greater than three by zero-length edges. The resulting integer-length tree, with zero edges contracted in its actual subdivision, has the unique unrooted binary topology on five leaves:

    0 --a-- U --p-- V --q-- W --d-- 3
    1 --b-- U       |        W --e-- 4
                    c
                    |
                    2

All seven lengths are nonnegative integers. Let j_LR denote the maximum floor distance between a leaf in {0,1} and a leaf in {3,4}. It suffices to prove the stronger inequality F<=4M+2j_LR on this tree.

**Length expansion lemma.** Increasing any edge length by L increases the packing number by at least one.

For an edge of positive length, replace one of its unit edges uv by a path of length L+1, retaining every original vertex. A maximum packing in the old tree remains a packing. On the u side let A be its minimum distance to u, and on the v side let B be its minimum distance to v; treat an empty side as imposing no condition. If both sides have members, A+B+1>=L. A new point at integer distance x from u along the inserted path is at distance at least L from the entire old packing provided
     
    max(1,L-A) <= x <= min(L,1+B).

This interval is nonempty by the preceding inequality and A,B>=0. For an edge of length zero, the old tree identifies the two endpoints. Assign an old packing member at the identified vertex (if present) to either side. The two nearest distances now satisfy A+B>=L when both sides contain packing points. Expand the edge into a path of length L and choose a point at integer distance x from the left endpoint with

    max(0,L-A) <= x <= min(L,B).

Again the interval is nonempty. The added point cannot coincide with any retained packing member since L>0. All old pairwise distances remain unchanged or increase. This proves the lemma, including empty-side cases.

Remove multiples of L from each of the seven lengths to obtain their remainders in [0,L). Let A0 be the total number of L units removed from the five pendant edges, and B0 the total removed from the two internal edges. Write F0,M0,j0 for F,M,j_LR in the remainder tree. Every pendant unit increases exactly four pair floors, and every internal unit increases exactly six. The lemma and the left-right paths give

    F = F0+4A0+6B0,   M >= M0+A0+B0,   j_LR >= j0+B0.

Therefore the desired inequality follows from F0<=4M0+2j0. It remains to prove this on remainder trees only.

## 2. Finite necessary floor patterns

Normalize all seven remaining lengths by L. Thus each is in [0,1), and choose labels within each cherry so a<=b and d<=e. Use the same letters for the normalized lengths.

The lexicographic vector of pair floors is

    (ell,u,m,n,v,o,j,w,z,r)
    = (q01,q02,q03,q04,q12,q13,q14,q23,q24,q34).

Necessarily ell,r in {0,1}; u,v,w,z in {0,1,2} with u<=v and w<=z; j in {0,1,2,3}; m,n,o in {0,...,j} with

    m<=n, m<=o, n-m<=1, o-m<=1, j-n<=1, j-o<=1.

Indeed, the cross distances differ by replacing a pendant length by another length less than one away. The largest left-right floor is j=q14. These conditions are intentionally only necessary; enumerating their extra unrealizable patterns is harmless. There are exactly 2,592 vectors.

If F0=sum of the ten entries is at most 2j the desired inequality is trivial. Otherwise set

    K=floor((F0-2j-1)/4).

Any violating M0 must satisfy M0<=K. It thus suffices to certify a packing of at least K+2 vertices. If j+1>=K+2, use the integer subdivision of the left-right geodesic, whose length is at least jL. In all other cases use the explicit packing witnesses in the next section.

## 3. Packing witnesses as threshold inequalities

Write H_i for the normalized distance from V to leaf i:

    H0=a+p, H1=b+p, H2=c, H3=d+q, H4=e+q.

For a subset S of the five leaves, consider taking those leaves plus optionally one point on each of the left and right internal edges. For the left point use coordinate x measured from V toward U; for the right use y from V toward W. First require each selected leaf pair to have distance at least 1.

A left point can coexist with S whenever

    H_i >= 1                    for i in S intersect {0,1},
    p+H_j >= 1                  for j in S minus {0,1},
    H_i+H_j >= 2                for i in S intersect {0,1}, j in S minus {0,1}.

Indeed these conditions say precisely that the interval

    max(0, 1-H_j : j in S minus {0,1})
      <= x <=
    min(p, H_i-1 : i in S intersect {0,1})

is nonempty. All endpoints are multiples of 1/L, so the selected point is an actual vertex. The right-point conditions are identical with q and {3,4} substituted. If taking both points, additionally require

    p+q >= 1,
    H_i+q >= 2                  for i in S intersect {0,1},
    p+H_j >= 2                  for j in S intersect {3,4},
    H_i+H_j >= 3                for i in S intersect {0,1}, j in S intersect {3,4}.

These conditions guarantee that the two upper interval endpoints sum to at least 1; take those upper endpoints. The distance between the chosen internal points is their coordinate sum. All selected points are mutually at distance at least 1, so even zero-length edges cannot cause double counting.

Every requirement is of the form sum of the lengths in an edge subset B >= integer k. Let A_ij be the unique edge subset on the path from leaf i to leaf j. Since the seven lengths lie in [0,1), a floor pattern alone certifies this requirement whenever

    q_ij - |A_ij minus B| >= k

for some pair i,j: subtracting the edges outside B loses at most their number, while lengths in B but not on the path are nonnegative.

There are only 32 leaf subsets and four choices of internal-point flags. The check enumerates these 128 witnesses and accepts a pattern if at least one witness of size K+2 or more has every requirement certified by the floor pattern. No search over actual lengths, floating-point arithmetic, or bound on L is involved.

## 4. Exact coverage

The supplied Python checker enumerates all necessary patterns and obtains:

| Disposition | Count |
|---|---:|
| F0<=2j | 9 |
| Single geodesic packing | 1,681 |
| Certified leaf/internal-point witness | 898 |
| Remaining unrealizable patterns | 4 |
| Total | 2,592 |

Each of the four exceptions has a left leaf i and right leaf j with q_i2=q_2j=2 but q_ij<2. This is impossible: since c<1, both H_i+c>=2 and H_j+c>=2 force H_i>1 and H_j>1, hence H_i+H_j>2. Those leaves are on opposite sides, so their mutual distance equals H_i+H_j.

For clarity, the four vectors in the above order, all requiring packing size four, are

    (0,1,1,1,2,1,1,2,2,0)
    (0,2,1,1,2,1,1,1,2,0)
    (0,2,0,1,2,1,1,2,2,0)
    (0,2,1,1,2,1,1,2,2,0).

Run `python tree-stability-check-agent39.py` for the integer-only verification. It passed locally. The independent Lean implementation `tree-stability-check-agent39.lean` proves that every element of its finite pattern list passes via kernel reduction (`by decide`); Lean 4.36.0-rc2 reports only propext for `TreeStability39.all_patterns_pass`. Run `lean tree-stability-check-agent39.lean` (about 25 seconds locally). It verifies the finite combinatorial implication, not the preceding geometric interpretation or the graph-level theorem.

Thus F0<=4M0+2j0, and the length-expansion argument proves F<=4M+2j_LR<=4M+2j on the original tree. For five labels this is 2c<=delta.

## 5. All odd terminal counts

Use the maximum-weight matching decomposition from the [all-r packing theorem](exact-general-packing-agent39.md). For r=2h+1>=5, match h pairs maximizing total q and leave one unmatched label. Each triple consisting of one pair and the unmatched label has nonnegative deficit tau_i from 2M, and each between-pair four-cycle has nonnegative deficit eps_ij from 2M. Then

    delta = sum_i tau_i + sum_{i<j} eps_ij.

For the five-label sublists consisting of two pairs and the unmatched label, their average deficit is

    ((h-1) sum_i tau_i + sum_{i<j} eps_ij) / binom(h,2)
      <= 2delta/h.

Every such sublist has maximum floor distance at most the global j, so its diameter deficit is at least c. By the five-label theorem each has deficit at least 2c. Consequently h c<=delta.

The five-label constant is sharp: use a tree with three arms each of length tL, with multiplicities 2,2,1 at the three endpoints. Its packing number is 3t+1, F=16t, M=3t, j=2t, hence delta=2t and c=t. Repeated labels are permitted; for distinct labels one may use common residues and the earlier construction.

## Status and scope

This proves the sharp arbitrary-residue tree case of the candidate stability refinement. It is not a new original-problem solution and does not change the verified count. The general-graph additive-loss-free bound remains open in this research line. The proof uses the tree-specific unique paths and length expansion; these arguments do not directly extend to cycles or shortcut-bearing graphs. Independent review and novelty assessment remain pending.
