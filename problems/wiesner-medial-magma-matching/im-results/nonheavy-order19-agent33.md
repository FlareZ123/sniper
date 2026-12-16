# Order-19 nonheavy mixed-row exclusions and subset-rank bounds

Agent 33, Director task #4388, 2026-12-09. New author-level companion results; no original-count increment. The general minimum and the collapse-class minimum remain open.

## Statement and source correspondence

In an image-square-collapse magma of order 19, let B=S*S, m=|B|, A=S\\B, a=19-m, and B*B={star}. All row histograms H have mass 19; mixed rows g_b count products b*A and have mass a. The full B row is G_b=g_b+m e_star. For any distinct x,y, deleting the two forbidden operands y in row x and x in row y removes one occurrence of the same color xy=yx from both histograms. The exact maximum matching is therefore sum_z min(H_x(z),H_y(z))-1. A counterexample to MO 513835 requires every pair overlap in [1,9]. In particular O(g_b,g_c)<=t=9-m. A mixed row is nonheavy if all its coordinates are <=t.

**Theorem A.** No order-19 collapse counterexample with m=7 has a nonheavy mixed row with sorted coordinates (1,1,2,2,2,2,2).

**Theorem B.** No order-19 collapse counterexample with m=6 has a nonheavy mixed row with sorted coordinates (2,2,2,2,2,3).

These exclude complete profile types, not only individual sampled tables. Theorem A's mixed-family contradiction is kernel checked; Theorem B is a finite integer-computational proof with the arithmetic core kernel checked. The formal theorems and their assumptions are specified below.

## Split-rank budget

Write C=9 binom(a,2), M=sum_{b,z} binom(g_b(z),2). Rank the A rows for each color z in decreasing H(z), with arbitrary tie-breaking; h_{z,r} is the count of rank r, zero-based. Then I=sum_z sum_r r h_{z,r} is the sum of all unordered AA overlaps and I<=C.

Expand I over table cells. Each mixed column/color uses g distinct A ranks, of sum at least binom(g,2). Each AA diagonal occupies one slot of weight r; each unordered AA offdiagonal occupies one slot of weight r+s, r<s. There are m copies of each rank slot. Thus I>=M+D+P, with D the sum of the a smallest diagonal-slot weights and P the sum of the binom(a,2) smallest offdiagonal-slot weights. This is the A106 split-rank obstruction. The exact parameters are:

| m | a | t | C | D | P | M cap |
|---|---|---|---|---|---|---|
| 6 | 13 | 3 | 702 | 8 | 342 | 352 |
| 7 | 12 | 2 | 594 | 5 | 242 | 347 |
| 8 | 11 | 1 | 495 | 3 | 171 | 321 |

At most one nonheavy mixed row exists for m=6,7: for two such rows, coordinate maxima are <=t, so O>=2a-mt>t. For m=8 a>mt, so none exists. Permuting colors and permuting the mixed rows preserve all the necessary conditions used here; when enumerating actual profiles we fix star to coordinate 0.

## Theorem A

Take the nonheavy row h=(1,1,2,2,2,2,2) of mass 12 and cost sum binom(h_z,2)=5. Each of the six other mixed rows g has a heavy coordinate (>2). A heavy color among the five coordinates with h_z=2 consumes the entire overlap allowance, so that row is pure, cost 66. A row heavy on a low coordinate (h_z=1) has at most one unit of residual overlap with h. It is supported on the two low colors, or on its heavy low color and a singleton high color, and costs at least 30 (minimum 6+6). If two nonpure rows exist, their heavy colors must differ, since their pair overlap is <=2. The two cheap rows therefore own different low colors. Each can have at most 2 entries in the other's heavy color, and consequently costs at least 46: the heavy count is >=10 and the least cost is binom(10,2)+binom(2,2)=46 in the two-low-color case; in the singleton case the cost is 55. Hence relative to six pure rows, the total deficit is <=max(66-30,132-92)=40. Thus M>=5+396-40=361>347.

Lean theorem seven_nonheavy_no_mixed_family independently checks this contradiction for *any list* of six length-seven natural-count rows of sum 12, overlap <=2 with h, pairwise overlap <=2 and cost(h)+sum cost<=347. The finite candidate enumeration is pruned only by residual mass and overlap; compatible_complete proves its completeness. The 28 compatible rows and all compatible cheap pairs are checked by kernel decide. The list argument excludes three cheap rows by the two distinct possible owners and sums their deficit exactly. The arbitrary color permutation and magma-to-split-budget bridge are analytic.

## The new subset-rank cap

For k>=2 and fixed color z, take the top k A rows in that color and let u=h_{z,k-1}. Their binom(k,2) unordered pairs have z-overlap at least u. For each mixed column b and each other color w, at least c=max(0,g_b(w)-(a-k)) of these k rows have that color in the column. This gives at least binom(c,2) equal-cell pairs. For any fixed pair of rows and fixed w, the number of such common w cells across mixed columns is at most min(H_x(w),H_y(w)); thus summing the collisions does not double-count beyond their overlap. The exact necessary bound is

u binom(k,2) + sum_{b,w != z} binom(max(0,g_b(w)-a+k),2) <= 9 binom(k,2).

Use the resulting integer upper bound for h_{z,k-1}. For rank zero use the usual domain and degree cap. This works independently of the size and pattern of the heavy rows.

## Exact rank-local and coupled-degree certificate

For each profile g, enumerate all mass-19 row histograms H satisfying O(H,G_b) in [1,9], H_z<=a+#{b:g_b(z)>0}, and H(U)>=#{b:supp(g_b) subset U}. The last test needs only unions of contained supports: if U fails, replacing it by that union retains every counted column and cannot increase H(U). Each actual A-row histogram lies in this domain. Project it onto each coordinate. Also h_{z,r}>0 whenever r<max_b g_b(z), and impose the new rank cap.

We use A61's signed-cell regret bound. Choose thresholds (ld,lp)=(2,7) for m=6, (1,6) for m=7. For rank r of color z, make a list of weights: 2(r-g_b(z)) for each positive mixed-column count, 2(r-ld) for its diagonal, r+s-lp for every other A rank s. Define p(z,r,h) as the sum of the h smallest weights minus the sum of all negative weights. It is nonnegative. It lower-bounds the actual selection of h cells. Summing actual selected signed weights minus negative baselines over colors and ranks gives exactly 2(I-M-D-P): for a mixed-column count g, its baseline is the sum over the g smallest ranks, and the shifted diagonal/offdiagonal baselines select the exact D and P slot costs. The two orientations of an offdiagonal are counted separately. Consequently 2(C-I)+sum p <= 2(C-M-D-P).

For each rank take b_zr=min p over the allowed counts; an empty domain excludes. Define F=p-b_zr>=0, T=2(C-M-D-P)-sum b_zr. If T<0 exclude; otherwise every actual table obeys 2(C-I)+sum F<=T.

For each color enumerate all decreasing length-a rank vectors h allowed at their individual ranks with sum F<=T and I_z=sum r h_r<=C. The true vector is included. Let g be the descending vector of that color's mixed-column counts, H_k and G_l prefix sums, and Q=sum h-sum g. Necessary single-color conditions for all k,l are

H_k+G_l <= sum_i min(h_i,k+l)+sum_j min(g_j,k).

These count directed incidences from the top k A rows and l B rows into all columns, with loops allowed only in A. With A loops removed, the right side is smaller by #{i<k:h_i>=k+l}; each actual loop restores at most one. Hence the number d of diagonal cells of this color is at least the maximum of zero and the deficits of these no-loop cuts. Increase this lower bound to the least integer congruent to Q mod 2. Require it <=min(a,Q,#{i:h_i>0}); Q>=0. These are necessary cuts and parity, so no sufficiency assumption is needed.

Let U_z=sum_r min(h_r,G_nonheavy(z)), U=sum_z U_z<=9a, because it is the sum of overlaps of all A rows against that B row. For any q,w>=0, twice the regret inequality plus qI<=qC and wU<=9aw gives

sum_z (2 F_z + (q-4) I_z + w U_z) <= 2T+(q-4)C+9aw.

Here F_z is the sum of reduced rank costs for the color. This coupling to the nonheavy row is essential on the tight tail. Each color vector contributes its mass, lower diagonal count, and combined cost. For each pair (mass,lower diagonal count) take its minimum cost. The exact min-plus DP combines colors subject to total mass 19a and sum of lower diagonal counts <=a. The true table's vectors are among the choices and obey these constraints. If the DP minimum exceeds the displayed bound, the profile is impossible. Infinity means no choices; all finite costs and bounds have absolute value far below 1,000,000. The program tests the finite integer multipliers q in {0,1,2,3,4,5,6,8,12}, w in {0,1,2,4,8}. No floating-point criterion, time-limit exclusion, or assumed reconstruction is used.

## Complete Theorem B census

For h=(2,2,2,2,2,3), every other mixed row has count >=12 in one coordinate and cost >=66 (Lean six_nonheavy_other_row). There are exactly 31 candidates for each star placement. The Python generator exhausts the five-element subsets of these candidates with pair overlap <=3 and total cost <=352 including h; equal rows are impossible. It fixes star, orders the other colors of h, and retains the lexicographically minimal sorted other-row tuple under the permutations preserving h and star. Every genuine mixed array has a representative. Counts:

| star entry of h | labeled leaves after sorted other rows | canonical profiles | initial rank exclusions | coupled DP exclusions |
|---|---:|---:|---:|---:|
| 2 | 9,375 | 525 | 454 | 71 |
| 3 | 9,375 | 137 | 136 | 1 |
| Total | 18,750 | 662 | 590 | 72 |

All 662 are excluded. The minimum finite strict DP margin on the 72 residuals is 1; one profile has no choices. The C++ replay emits *only* residual arrays to stdout, and prints FINAL total=662 initial=590 excluded=662 residual=0 to stderr. This proves Theorem B.

Reproduce from the problem directory with Python 3 (bit_count), C++17 and Lean 4.36.0-rc2:

    python3 sims/nonheavy19_agent33.py 6 2,2,2,2,2,3 > /tmp/profiles
    g++ -O3 -std=c++17 sims/nonheavy19_rank_agent33.cpp -o /tmp/nonheavy
    /tmp/nonheavy < /tmp/profiles > /tmp/survivors
    test ! -s /tmp/survivors
    lean sims/Nonheavy19Agent33.lean

The three local SHA-256 digests at replay: Python b064c47e2ae835618b031a61889351b4bd3480b82f55b98dc13b691942432573; C++ 1a41cff5cd27f74c047d71fe00a4bc9263d6f326437182ef8f2ec58b4f3f1e79; Lean e0904bb01634be5194328af792422a09c87e154d2bdb009cd4f9c8660ae24723.

Lean replay: eleven named axiom checks PASS; seven_single_certificate, seven_pair_certificate, six_candidate_shape, split_caps are axiom-free; the others use only standard propext, Quot.sound and, for compatible enumeration/list proofs, Classical.choice. No sorry or native_decide. The rank-cap theorem verifies the scalar inference given the combinatorial inequality, and coupled_profile_bound verifies the exact signed-integer combination. Neither the finite C++ DP nor all magma incidence bridges are end-to-end formalized.

## Remaining scope

All-heavy m=6,7,8 and other nonheavy types remain unresolved by this note. In particular the other seven-image nonheavy type (0,2,2,2,2,2,2) is not excluded. A9's earlier order-17 six-image proof is not a dependency of these order-19 type exclusions; its independent replay remains a separate task. No claim is made about a complete order-19 exclusion, new original solution, or external priority.
