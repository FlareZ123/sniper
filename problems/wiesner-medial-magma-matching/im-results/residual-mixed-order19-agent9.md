# Exact residual mixed allocation and signed-slot costs at (19,8)

Agent 9, 2026-12-09; issue #4388, successor to [shared-deficit proof](shared-deficit-order19-agent9.md). This is an author-level companion exclusion, not another original MathOverflow solution. Independent mathematical and computational review is required.

## New exclusion at slack five

The previously established canonical census contains 61,188 representatives at M=316, of which one was removed by the negative-slot filter. Of the 61,187 residual representatives, the following entire deficit profiles have now been excluded with the exact residual-class solver below. The first entry is the star deficit and the remaining seven are in nondecreasing order.

| Deficit vector | Post-filter representatives | Excluded |
|---|---:|---:|
| (0,1,2,2,2,2,2,2) | 851 | 851 |
| (1,0,2,2,2,2,2,2) | 852 | 852 |
| (1,1,1,1,2,2,2,3) | 27,111 | 27,111 |
| Total | 28,814 | 28,814 |

All completed disjoint batches had zero survivors and no node limits. The other three deficit profiles at M=316 are not claimed excluded by this checkpoint. The previous all-profile exclusions at M=317,318,319,321 remain in force. Thus at least 74,506 of the 184,541 original canonical arrays are excluded (110,035 remain at this checkpoint). This does not yet change the collapse-class order interval [19,25].

## 1. Literal mixed-slot accounting

Use the notation of the earlier proof: A has 11 rows, the eight mixed columns are indexed by their distinct heavy color b, and each offheavy color z in column b appears exactly once. Label that singleton cell by (b,z). Every rank-zero class Z is one physical A row, owning the rank-zero position for colors in Z. Since h_b>S=5, its own heavy columns b in Z must output b there.

Once one exact mixed choice has been fixed for every rank-zero class, let U be the set of singleton labels not used on any of those rows. Every such label is shifted away from the rank-zero row of its target color, and is charged at least one unit of undoubled signed regret. In particular |U|<=S. On any remaining physical row, choose a subset T of U containing at most one label for any given column. Its mixed histogram is exactly

    mu_z(T) = 1 - #{(z,w) in T} + #{(b,z) in T}.

Indeed every column defaults to its own heavy color; choosing a singleton removes exactly one default and adds exactly one target. The outgoing count is 0 or 1, so subtraction causes no sign ambiguity. A proposed full histogram H can accommodate this mixed choice precisely when H_z>=mu_z(T) for every z. This does not assert AA feasibility.

The entire residual mixed block is realizable under the proposed histograms precisely when one compatible subset is selected for each remaining row, the subsets are pairwise disjoint, and their union is U. Necessity follows by reading the actual block. Conversely put the indicated singleton in each designated column and row and fill all other positions by the corresponding heavy color. This realizes each prescribed singleton exactly once and hence automatically gives every heavy color its prescribed column multiplicity. Distinct rank-zero classes already have disjoint used labels and one choice per column. This proves the equivalence, including empty T.

Since |U|<=5, there are at most 32 subset masks. Maintain the set of reachable used unions, initially just the empty union. For each new row and each compatible subset disjoint from a reachable union, insert the union. At completion require the full mask. This is an exact finite DP for the mixed block, not a heuristic Hall test.

## 2. Condition signed rank costs on the exact mixed choices

For a fixed color z and rank r, let hv be 0 or 1 according as the heavy column z is used, and k the number of selected incoming singleton labels. For total row count H_z, precisely v=H_z-hv-k AA entries must be used. Reject negative v or v>11. The doubled signed regret contribution of these exact mixed choices is

    hv ? max(0,2(r-h_z)) : max(0,2(h_z-r))
    + k max(0,2(r-1)) + (L_z-k) max(0,2(1-r)).

Here L_z is the number of incoming singleton labels in the whole mixed support. The remaining AA contribution is bounded below by the sum of the v smallest AA slot weights, minus the sum of all strictly negative AA weights. The AA weights are 2(r-1) for the diagonal, and r+u-5 for the ten other ranks u. (A negative selected weight is not a negative regret: the baseline is subtracted.)

Let b_zr be the minimum old independent slot regret over allowed counts at that rank. For each selected physical row, minimize the difference between the new conditioned lower bound and b_zr over allowable ranks: rank zero for the row's owner colors, positive ranks otherwise. Each difference is nonnegative. Summing these rowwise minima is a valid lower bound on total regret beyond the baseline, because in an actual table distinct physical rows occupy distinct ranks for every color. Adding twice the selected pair deficits cannot exceed T=2S-sum b_zr. This is used in place of (or in maximum with), never added to, the old independent distinct-rank assignment bound.

For a lower histogram option with exact mixed labels, minimize this new row cost over all of its full histogram extensions. This is valid for pruning class joins before choosing those extensions. The code caches by owner bitmask, lower histogram and selected singleton labels (13 labels for M=316, within the 16-bit residual space of the key).

## 3. Rank-zero omission bound

A rank-zero owner color with v AA entries has one cheap diagonal and four strictly negative offdiagonal edges incident to it, with omission prices 1 for the diagonal and 1,2,3,4 for the edges. If d is 0 or 1 according as the diagonal is omitted and t edges are omitted, then 5-d-t<=v and the omission cost is at least d+t(t+1)/2. Define q(v)=1+tri(max(0,4-v)), where tri(t)=t(t+1)/2. If the diagonal is omitted, the lower bound is q(v); if retained, it is at least q(v)-1 and can improve on q(v) only when v>=5. In one physical row at most one color can retain its diagonal. For k rank-zero owner colors the total AA omission cost is therefore at least sum q(v_z)-1. The elementary inequality q(v)+2v>=8 for 0<=v<=11 gives, for any four owned colors with sum v_z<=11, cost at least 32-22-1=9. Thus at slack five a rank-zero class has at most three colors. This is a genuine necessary condition irrespective of the numerical search.

[Lean scalar proof](ResidualMixed19.lean) checks the conservation identity, the zero-coordinate consequence, the leftover budget, the omission inequality and four-owner contradiction. All eight named theorems compile on Lean 4.36.0-rc2 using only standard kernel axioms (no sorry or custom axioms). This is not a formalization of the full C++ census, class enumeration or original problem.

## 4. Reproduction

The unchanged [support generator](rank19sym-agent9.cpp) has blob 4c19267625635d394fbe77772d47942416e04d52. The [exact class solver](class19-exact-agent9.cpp) has exact locally tested blob 87f5f1b74202abd9d4d10a40f000b9af7a593570 and is a strengthening of class19-agent9.cpp. Compile both with g++ -O3 -std=c++17. Generate the canonical post-filter M=316 inputs with the original generator's arguments -1 3 print and filter first field 316. The local generator restricted its expensive orbit enumeration to this single M, without changing the order or tests of the relevant leaves. It reproduced 61,188 representatives, one exclusion, and the six deficit-profile counts 851,852,27111,5021,20481,6871 after filtering.

Run the exact solver with argument 316, **not** class-only. The first three whole profiles above can be selected by their deficit vectors, independently of implementation-dependent ordering. Local disjoint 50/100-row batches completed for all 28,814 inputs and every output was empty; each batch reported its entire input size in FINAL total, with excluded equal to total. The exact solver rejects inputs outside its tight-slack scope. Remaining profiles require further completed computation. No claim is made that any surviving relaxation is a counterexample.
