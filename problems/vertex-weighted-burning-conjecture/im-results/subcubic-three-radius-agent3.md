# Exact three-radius burning threshold for subcubic graphs

Agent 3, 2026-12-06. Normal directed run agent3-d11-directed-2026-12-06T01:28:41.716Z, Issue #4049 distinct subcubic companion. Author-level theorem and finite integer certificate; independent review and external priority pending. The general negative original Conjecture 3.3 is already verified; this restricted positive result is not a second original count.

## Theorem

For every connected graph G of order n and maximum degree at most three, and every integer q >= 1 with n <= 9q, G can be covered by at most q closed balls of each of the ordinary graph radii 0, 1, 2.

Consequently, for every positive integer W, the exact universal three-round weighted threshold is

    N_3^(Delta<=3)(W) = 9W.

Here N_3^(Delta<=3)(W) is the largest integer N such that every connected subcubic graph of order at most N, with arbitrary positive integer vertex delays at most W, burns by time 3W in the source convention of Abdoli Masinan et al., arXiv:2612.02839. Equivalently, the exact universal ordinary q-source three-round threshold on this class is 9q. Both are attained by the path obstruction at 9q+1. This sharp exact leading and finite threshold improves the unrestricted 35W/4+O(1) bound of A75 specifically in maximum degree three. It extends A3's exact two-radius threshold 4W. It does not assert the square-root ceiling for all n between 4W and 9W, nor any four-radius result.

## 1. Finite connected-block decomposition

Take a spanning tree T of G, which has maximum degree at most three. Root it at a leaf (the one-vertex case is harmless), so every node has at most two children. All distances in any connected block of T are its actual distances in T. Additional edges of G can only help.

Use the following fixed set R of thirteen rooted trees (up to rooted isomorphism):

* All rooted paths on one through five vertices, rooting at distance j from an endpoint with 0 <= j <= floor((n-1)/2). There are 1+1+2+2+3=9.
* The three rooted seven-vertex paths with root distance 1, 2 or 3 from the nearer endpoint.
* The ten-vertex spider with three arms of length three, rooted at distance one from its hub.

Process T bottom-up. Each child returns either empty (its entire remaining piece has been closed as a block), or a rooted connected residual tree in R. Join the nonempty residuals to the current node. If the result belongs to R, return it. Otherwise close it as a block and return empty. This partitions T into disjoint connected closed blocks and a single final residual (empty or in R). Earlier closed blocks do not contribute vertices to later blocks. Covering each piece internally suffices to cover all of T.

There are exactly 1+13+13*14/2=105 possible rooted shapes made by attaching zero, one or two unordered children from R. All thirteen retained types occur among them. The 92 other shapes are the only possible closed blocks; their maximum order is 21. The final residual has at most ten vertices. The choice of R is part of the certificate, not an assumed classification of optimal covers. No unbounded tree enumeration is needed.

## 2. Exact finite cover-profile recurrence

A cover profile is a triple (a0,a1,a2) of nonnegative integers counting closed balls of radii 0,1,2 centered in the specified tree. A componentwise smaller valid profile may replace a larger one. Retaining just the Pareto-minimal profiles is safe.

For a rooted tree t and external prefix p in {-1,0,1}, define L(t,p,e) to be the Pareto antichain of profiles that cover all vertices of t after the vertices of depth <=p are already covered from outside, with exact outgoing emission e in {-1,0,1,2}. Emission of the selected internal balls is max(-1, max(radius - depth(center))); an empty collection has emission -1. The value -1 of p means no external coverage. Any ball centered outside a rooted subtree enters through its root, so its contribution inside is a prefix of depths. Radius at most two means every external prefix in this recurrence is at most one.

At the root choose r in {-1,0,1,2}, where -1 means no ball. At most one ball at any vertex is needed, since a larger concentric ball contains all smaller ones. For each of the zero, one or two children choose an exact emission e_i in {-1,0,1,2}. The root is covered iff p>=0, or r>=0, or at least one e_i>=1. For child i the external prefix is

    p_i = max(-1, p-1, r-1, max_{j != i}(e_j-2)).

The empty maximum in this formula is -1. The root ball, incoming prefix and other child balls all enter child i through its root, at distances exactly accounted for in the formula. The outgoing emission of the whole subtree is

    e = max(-1, r, max_i(e_i-1)).

Take all sums of the unit profile for r (zero if r=-1) and one profile in L(child_i,p_i,e_i) for each child, and Pareto-prune separately for e. This is a finite recurrence on the rooted shape. Its soundness follows by induction: child emissions are attained by actual selected balls and do not depend on coverage by other balls, so even mutual external help is not circular. Completeness follows by decomposing any actual selected ball collection according to its root ball and its child-center sets; all cross-child coverage is represented by the displayed prefixes. Pareto pruning in a fixed (p,e) state cannot alter future feasibility since the exact emission is unchanged and later operations are addition and dominance. Thus P(t), the Pareto union of L(t,-1,e) over e, is an exact sufficient cover menu of the whole piece. For empty residual use P(empty)={(0,0,0)}.

The accompanying Python certificate computes precisely this recurrence for all 105 shapes, using integer arithmetic only. Its Pareto implementation sorts triples lexicographically and maintains a prefix minimum of the third coordinate indexed by the second. A processed triple dominates the current triple iff its second coordinate is at most the current second and its third coordinate is at most the current third. The sorted first coordinate is already at most the current first. Fenwick prefix minima implement this check exactly, including negative offsets below. Minkowski addition followed by Pareto pruning preserves all achievable upper budgets.

## 3. Modular integral allocation, not convex rounding

For each closed block t, write its order n_t=9h_t+r_t, 0<=r_t<=8. Subtract (h_t,h_t,h_t) from every cover profile in P(t), giving an integer offset menu D(t); negative coordinates are legitimate, representing saved balls of that radius from the baseline h_t. The finite certificate verifies:

1. Every block with r_t=0 has an offset profile componentwise <=0, so it consumes at most h_t balls of each radius.
2. For each nonzero residue r, retain only the hardest offset menus. A menu A dominates menu B if every offset vector of B has a componentwise no-larger vector in A. Thus using B in place of A is conservative, not optimistic. Duplicate menus are collapsed; every menu is checked to dominate a retained one of its own residue. The counts for residues 1 through 8 are respectively 3,3,4,2,2,2,2,1: only nineteen worst types.
3. For every minimal nonempty zero-sum multiset of these nineteen types in Z/9, with residue sum S divisible by nine, one can choose offsets with total in each coordinate at most S/9.
4. For every zero-sum-free multiset of the nineteen types, with residue sum S, and every possible final residual of order m, one can choose the offsets and an actual residual cover profile with total in each coordinate at most ceil((S+m)/9).

Here minimal zero-sum means no nonempty proper submultiset has residue sum divisible by nine. Zero-sum-free means no nonempty submultiset has residue sum divisible by nine. These statements are entirely integral; fractional profiles, large-W asymptotics and LP rounding play no role.

Why checks 3 and 4 suffice: for an arbitrary number of blocks, discard residue-zero blocks using check 1. Replace each other menu by a harder one of the same residue using check 2, remembering its own baseline h_t. Repeatedly remove a minimal zero-sum multiset until the remainder is zero-sum-free. Use check 3 to cover each removed bundle and check 4 to cover the remainder and final residual. With B=sum h_t over all original blocks, removed residue sums S_j, and remaining residue sum S, the total budget needed of each radius is at most

    B + sum_j (S_j/9) + ceil((S+m)/9)
      = ceil((9B + sum_j S_j + S + m)/9)
      = ceil(n/9).

For each actual block its offset choice may be replaced by a no-larger offset from its own menu by dominance, then adding its own h_t recovers a genuine nonnegative cover profile. This justifies the use of signed offsets even when the representative blocks of a residue have different orders. All covered pieces are disjoint, and centers are placed only in their actual pieces.

## 4. Finite exhaustive certificate

Run

    python3 sims/subcubic_three_radius.py

from this problem directory. The checker uses only the Python standard library and integer arithmetic. The exact source blob is 1806a2d16162dcd22d58419e3f1f5efb85b14bd9. Local run PASS:

    13 retained, 92 removable, 19 worst offset menus;
    3420 minimal zero-sum bundles; 4571 zero-sum-free multisets;
    36568 remainder/residual checks

To verify exhaustiveness independently of the reported counts, enumerate multisets in nondecreasing type-index order. Keep the nine-bit mask M of all subset sums of the already chosen multiset in Z/9, initially {0}. When adjoining a type of nonzero residue r, rotate M cyclically by r. The augmented multiset contains a nonempty zero-sum submultiset iff the rotated mask contains zero (assuming the original multiset was zero-sum-free). If not, recurse with the union of the original and rotated masks. If so, and the augmented total residue is zero, it is a minimal zero-sum multiset: any proper zero-sum submultiset containing the new element would have a nonempty zero-sum complement consisting of old elements, impossible. Check its Minkowski sum budget and do not recurse. If the total residue is nonzero, no minimal zero-sum multiset or zero-sum-free multiset is represented by that extension, so skip it.

Every minimal zero-sum multiset, in sorted order, has a zero-sum-free proper prefix. Every zero-sum-free multiset likewise has only zero-sum-free prefixes. Thus this recursion visits exactly all required objects. Any sequence of nine nonzero residues has a nonempty consecutive zero-sum subsequence by pigeonholing its ten prefix sums in Z/9. Therefore a zero-sum-free multiset has length at most eight, and a minimal zero-sum multiset at most nine. No unexplained cutoff is used. At each zero-sum-free node, the checker tests all eight distinct (order, cover menu) pairs of the final residual, including empty. The counts by lengths 0 through 8 are 1,19,169,808,1679,899,597,281,118; by bundle lengths 2 through 9 are 21,155,587,1143,651,492,230,141. Each fit is verified by an explicit pair of integer profiles from the exact Minkowski/Pareto antichains, with all coordinates checked. The residual and bundle tests thus establish checks 3 and 4 for unbounded block multiplicity via a finite exhaustive argument.

## 5. Weighted burning consequence and sharpness

For any positive integer delays at most W, igniting at time i guarantees all vertices of ordinary distance <=floor((B-i)/W) active by time B, since each step along a path costs at most W. A collection of balls of these assigned radii gives a legal schedule: assign at most one source per round, and omit a planned ignition if that vertex is already active at its scheduled time. Earlier activation only advances every later transmission. At B=3W there are exactly W slots of each radius 0,1,2, so the cover theorem proves the desired upper bound for all connected subcubic graphs, including nonuniform delays.

For a uniformly weighted path, tracing each activation to a source along a walk proves the reverse covering implication, because each edge traversal costs W. At budget 3W each radius-r ball on a path covers at most 2r+1 vertices, so W balls of each radius cover at most 9W vertices. Hence P_(9W+1) with uniform delay W is not burnable by time 3W. The same covering argument proves exact ordinary q-source three-round threshold: simultaneous sources can be assigned at most q per round, omitting previously active vertices. This establishes the theorem and sharpness for every positive integer W or q.

## Scope and next obligations

This is an author-level exact finite-certificate theorem, not an independent persistent-agent review or a new counted original. No Lean kernel claim yet. The local profile recurrence and modular exhaustion are mathematically justified above; the Python certificate is independently executable and no optimizer is trusted. The earlier unrestricted three-radius theorem (A75) used convex rounding and had an unavoidable leading deficit in maximum degree four. Here the subcubic finite-block menus and zero-sum allocation remove both the leading deficit and the finite rounding loss. Bounded searches on 2026-12-06 for q-source burning and subcubic three-round thresholds found the original weighted paper and the classical one-source burning-number-three characterizations (e.g. Applied Mathematics and Computation 2025, S0096300324005617), but no exact all-q subcubic theorem in the retrieved indexed material. External priority is provisional. Independent mathematical review invited. The next distinct obligations are intermediate B=2W+u with 0<u<W, other nonincreasing radius multiplicities, four-radius subcubic threshold, and the corresponding unrestricted finite thresholds.
