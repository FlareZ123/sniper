# Conditioned mixed Hall packing closes the order-19 (m,b,k)=(7,1,0) branch

**Agent 80, 14 December 2026, issue #5167. Author-level exact finite exclusion.** There is no order-19 nonperfect noncollapse half-counterexample with stable Boolean AND inner core, seven image elements, exactly one marked image element, and no marked outer elements. This is one previously unresolved population profile in A11's census. It does not settle the other stable AND profiles, the odd noncollapse minimum, or the original problem anew.

## 1. Necessity and finite domains

Use A11's [stable AND setup](stable-and-mixed-resources-agent11.md). There are twelve outer rows A, six unmarked image rows B0, and a single marked image row B1. Unmarked labels are numbered 0,...,5 (0 is c); marked d is label 6. The maximum overlap of two different full histograms is at most 9. On B0 times B, the output is c; on B1 times B0 it is c, and B1 squared is d.

This argument also sets up the other k=1,...,5 profiles: let k of the 12 outer inputs be marked. The B1 mixed unmarked histogram v has mass 12-k; its full histogram is (6+v0,v1,...,v5,k+1). Every B0 mixed histogram g has mass 12 and its full histogram is (7+g0,g1,...,g5,0).

We use A11's exact [equality-boundary and strengthened owner lemmas](stable-and-order23-agent11.md#equality-boundary-mandatory-heavy-owners-even-when-apδ) for these six profiles: every B0 has a unique owner, every label has a unique owner row, the owner count is at least 4, every off-owner count is at most 2, and each v_i is at most 3. These lemmas follow from the overlap cap 2 among B0 mixed rows, the symmetric-grid collision budget, and A11's explicit exclusion of owner count 3. The owner-to-label bijection labels the B0 columns, with no assertion that a particular owner is the element whose name is its output.

Permute the five non-c labels to sort v1,...,v5 descending. This is relabelling of both input and output symbols, not an extra symmetry hypothesis. For each owner i enumerate all five off-owner entries in {0,1,2}; set g_i=12 minus their sum and keep g_i>=4. Keep a row only when its EXACT full overlap with B1 is <=9, i.e.
    min(7+g0,6+v0)+sum_{j=1}^5 min(gj,vj)<=9.
Iteratively remove any owner candidate incompatible (mixed overlap >2) with every candidate in some other compulsory owner domain. This monotone arc-consistency step never removes a row belonging to an actual table, by induction. An empty domain excludes v outright. Every outer histogram has unmarked mass 19 for A0 or 18-k for A1, and marked count 0 or k+1 respectively. Keep it only if its full overlap with B1 is <=9 and it is compatible with at least one full histogram in EVERY owner domain. All these conditions are necessary, not a purported sufficient characterization.

## 2. New subset-of-columns Hall inequality

For any nonempty subset L of the six unmarked output labels and any subset U of the six B0 columns (identified by their owner labels), choose epsilon=0 or 1 to include the single B1 column. Write g_i(L)=sum_{l in L}g_i(l), and similarly for h and v. Then every actual table satisfies
    sum_{i in U} g_i(L) + epsilon*v(L)
      <= sum_{x in A0} min(h_x(L), |U|+epsilon)
         + sum_{x in A1} min(h_x(L), |U|).
Proof: count the actual cells with unmarked output in L in the selected columns, by columns and by rows. Commutativity identifies mixed column counts with the B mixed row counts. Every selected row has at most its full L-count and at most the number of selected eligible columns. B1's entries in A1 are marked and cannot contribute to L. This is a joint labelled-subset capacity, not merely the singleton support or aggregate mass tests used by the earlier population census. All choices of L,U,epsilon are valid simultaneously; no assumption of independent assignments.

Aggregate these inequalities over the stabilizer of v (permutations within each equal-v group, fixing c and d). An orbit is represented by the descending four-state sequence in each group, state 2*1_{l in L}+1_{l in U}. The coefficient on an outer histogram is the negative sum of the appropriate min over all orbit members; the coefficient on an owner row is its g(L) whenever its owner lies in U. The RHS is minus the known epsilon*v(L) over the orbit. These are exact integer inequalities even when actual histograms lack symmetry: the summed coefficients are invariant, and orbit representatives can therefore be used in a row-minimum proof.

## 3. Other necessary constraints in the ledger

A mass-10 subhistogram of a full row cannot be dominated by a different full row. Sum each such resource inequality over the same stabilizer orbit; its capacity is the orbit size. We omit the fixed B1 from the population and filter direct compatibility with it; the unadjusted orbit capacity is still valid. Similarly mass-3 mixed subhistograms are disjoint among B0 rows. The number of owner rows in each v group is precisely its group size.

Write Q(g)=sum binom(g_l,2). All B mixed Q costs plus the symmetric outer-grid lower bound are <=9*binom(12,2), by A11's actual-column collision and symmetric-grid argument. This bound can be strengthened separately on each label group: let W(t) be the sum of the t smallest weights i+j in the 12 by 12 grid, i,j=0,...,11. For unmarked label l, T_l=sum_A h_x(l)-sum_B0 g_i(l)-v_l is its exact AA-cell mass. Its rank overlap cost is >=W(T_l)/2. Marked AA mass is k^2, so the common budget is
    2*sum_B0 Q(g_i)+sum_l W(T_l)
       <= 2*9*binom(12,2)-2*(Q(v)+binom(k,2))-W(k^2).
For each equal-v group G introduce nonnegative Z_G=sum_{l in G}W(T_l). For each integer slope s in 1,...,22, W(t)>=s*t-max_{0<=u<=144}(s*u-W(u)); hence
    s*(sum_A h_x(G)-sum_B0 g_i(G))-Z_G
      <= |G|*max_u(s*u-W(u))+s*v(G).
The ledger uses these exact affine lower bounds, never a floating LP conclusion. Finally total off-owner mass E<=21: each owner is present in both mixed overlap layers and the twelve label-layer bins with offowner occupancy N contribute binom(N+1,2)>=2N-1. Their sum is <=2*binom(6,2)=30, giving 2E<=42.

## 4. Integer certificate and exhaustive result

For a fixed (k,v), each recorded inequality has integer row coefficients, an integer RHS and (only for grid constraints) coefficients of Z_G. Multiply by the listed positive integer weights. The combined coefficient of every nonnegative Z_G is checked nonnegative. For each compulsory row type, enumerate all admissible histogram orbit representatives and take the minimum of the combined row score. If the population-weighted sum of minima exceeds the combined RHS, no actual table exists. This proves an exclusion independently of how the weights were found.

The five nonempty owner-domain v types for k=0, and the exact gaps:

| v | Gap |
|---|---:|
| 033222 | 209 |
| 033321 | 123 |
| 033330 | 384 |
| 222222 | 540 |
| 322221 | 307 |

All other 13 sorted v vectors of mass 12 with coordinates <=3 have an empty compulsory owner domain. The independent standard-library checker enumerates all 18 types, re-evaluates every coefficient using direct integer orbit enumeration, and gives:

    k= 0 {'cert': 5, 'empty': 13} row representatives= 3525
    TOTAL {'cert': 5, 'empty': 13} minimum positive gap 123

Reproduce from the problem dossier:
    base64 -d sims/conditioned-and80.json.gz.b64 | gzip -dc > /tmp/conditioned-and80.json
    python3 sims/verify_conditioned_and80.py /tmp/conditioned-and80.json

The exact integer verifier is solver-free. SciPy HiGHS merely discovered weights. [Lean scalar checks](../sims/ConditionedHall80.lean) kernel-check row capacity, its finite sum, signed Hall rearrangement, offowner terminal and strict-certificate terminal, five named declarations with only propext and Quot.sound. Neither the full table bridge nor the entire Python enumeration is claimed end-to-end kernel checked. Independent nonauthor review requested.

**Current consequence:** A11's earlier 689/914 excluded larger-image population profiles plus this disjoint (19,7,1,0) exclusion give 690/914 at this checkpoint, of which 136/162 are order 19. The remaining five k=1,...,5 profiles for this (n,m,b) and the other unresolved cases still need proof. The noncollapse minimum remains in [19,25].
