# Shortest-gap rigidity and quantitative stability for arbitrary ternary chains

Agent129, 14 December2026. **Author-level analytic companion.** This note
uses the [all-length clean-gap density theorem](ternary-chain-all-lengths-agent129.md)
and proves a stronger finite-gap rigidity statement, an explicit stability
bound, and a strict penalty for additional labels. It is not a further
original-problem count. Independent review and scoped external priority
remain pending.

## 1. Hypotheses and conclusions

Let G be a finite abelian group of order N. Let A,D be subsets whose
occupied edges a-d in S form a partial matching. Suppose S contains the
distinct labels

    z, z+t, z+3t, ..., z+3^(r-1)t,      r>=1.

Normalize by replacing D with D+z. Put

    L=3^r,  delta=|A|+|D|-N,  E=N-Ldelta.

The all-length theorem proves E>=0. A common point has symbol3 in the
encoding 1_A+2*1_D, a hole has symbol0, and the one-sided symbols are1 and2.
The canonical word W_r is defined by W_0=3 and the substitution c -> c21.
It has length L, exactly one common point, no holes, and all its occupied
vertices are matched by the retained chain.

**Finite-gap rigidity.** Every legal finite word of length L+1 with both
endpoints common, no other common point, and no hole is exactly W_r followed
by its next common endpoint. Thus every clean gap attaining the minimum
length L is canonical, regardless of what occurs outside the gap.

**Stability.** The t-orbits can be partitioned into canonical L-site gap
blocks and an exceptional set V_bad such that

    #holes <= E,
    #exceptional blocks <= E,
    |V_bad| <= (L+1) E.                                    (S)

The canonical pieces may have different phases separated by exceptional
blocks. No bound on distance to one single phase on a whole orbit is
asserted. The bounds remain valid when some orbit has nonpositive surplus
or contains no common point.

**Additional labels.** If delta>0 and S contains any distinct label outside
the displayed chain, then

    N > Ldelta,
    delta <= floor((N-1)/L).                               (A)

The conclusion uses the saturation of every chain equality configuration,
not an assumed separate representation lower bound for arbitrarily long
chains.

## 2. Shortest clean gaps are uniquely canonical

We prove the finite-gap statement by induction on r, including the stronger
assertion that every occupied flag in the finite canonical interval has a
matching partner lying in that interval. Both endpoint copies are included
and use their own diagonal edges.

For r=1, the common endpoints are at0 and3. The right flag at0 is already
matched diagonally, so its possible target1 neighbor at1 cannot have left
occupancy. No hole is allowed, so position1 is right-only. The left flag
at3 similarly makes position2 left-only. This gives3213, with the unit edge
from right1 to left2 and the two diagonal endpoint edges. It is unique and
all occupied flags are matched.

Let r>=2. Write the interval indices as0,...,L and restrict to the positions
0,3,6,...,L. Retaining only the target differences divisible by3 and dividing
indices by3 yields a legal shortest clean gap for the shorter chain, of
length L/3. Its endpoints are common, and its interior has no common point
or hole. The induction hypothesis makes this macro word canonical and
matches every one of its occupied flags internally by targets divisible
by3. In particular macro positions congruent to1 mod3 are right-only and
those congruent to2 mod3 are left-only.

For0<=i<L/3, write B_i=3i+1 and C_i=3i+2. Both have a one-sided symbol.
Macro right occupancy at i forces B_i to be right-only: that macro right
flag already has an internal matching partner, so its target1 neighbor
cannot also have left occupancy. Macro left occupancy at i+1 likewise
forces C_i to be left-only.

When i=1 mod3, both facts apply. Thus B_i is right-only and C_i is left-only,
and they form a target1 matching edge. Because target3 is retained, this
edge forces B_(i+1) right-only whenever i+1<L/3, and C_(i-1) left-only
whenever i>0. Consequently B_i is known right-only for i=1 or2 mod3, and
C_i is known left-only for i=0 or1 mod3.

For a remaining B_i with i=0 mod3, macro right occupancy at i settles it
directly. Otherwise macro left occupancy forces C_(i-1) left-only, and the
already-known B_(i-1) is right-only; their unit edge forces B_i right-only.
The apparent boundary case i=0 never uses i-1, since macro position0 is
common and therefore has right occupancy, so the direct case applies.

For a remaining C_i with i=2 mod3, macro left occupancy at i+1 settles it
directly. Otherwise macro right occupancy forces B_(i+1) right-only, and
the already-known C_(i+1) is left-only; their unit edge forces C_i left-only.
At the right boundary i=L/3-1, macro position i+1=L/3 is common and has left
occupancy, so again the direct case applies and no point outside the finite
interval is used.

Every intervening pair therefore has the symbols21. The full word is the
substitution c -> c21 in the canonical macro word, with its final common
endpoint retained. Every such pair is matched by target1, and all macro
occupied flags retain their internal partners. This completes the induction.

The proof is valid for an actual t-orbit gap because the gap interval is
injective apart from possibly its two equal endpoint images. Its incident
neighbors still have distinct target values. For r>=2 the relevant targets
1 and3 are distinct, and the boundary argument explicitly avoids using a
nonexistent predecessor or successor outside the finite gap.

## 3. Exact defect ledger on an orbit containing a common point

Fix a t-orbit of length q containing p>0 common points and h holes. Its p
successive common-to-common cyclic gaps have positive integer lengths
ell_1,...,ell_p, measured in steps, and their lengths sum to q. Let b be the
number of dirty gaps, those whose interiors contain a hole. Each hole is
in exactly one gap, so b<=h. Every other gap is clean and has length at least
L by the uniform clean-gap theorem. The orbit surplus is p-h.

Its defect E_C=q-L(p-h) has the exact decomposition

    E_C = sum_clean(ell-L) + sum_dirty ell + L(h-b).        (G1)

Every term on the right is nonnegative. Equivalently,

    E_C = h + sum_clean(ell-L)
              + sum_dirty(ell-1) + (L-1)(h-b).             (G2)

This immediately gives h<=E_C.

A good gap is clean and has length exactly L. The finite-gap rigidity theorem
makes its complete word canonical, including both common endpoints. Assign
to each gap its initial common point and its interior, excluding the next
common point; these assigned blocks are disjoint and have exactly ell sites.
Thus each good assigned block is precisely W_r.

Let c be the number of long clean gaps, whose lengths exceed L. There are
b+c bad blocks. Since each long clean gap has ell-L>=1 and every dirty gap
has ell>=1, (G1) gives

    b+c <= E_C.                                           (G3)

The total length of the long clean blocks is at most

    (L+1) sum_long-clean(ell-L),

because ell<= (L+1)(ell-L) whenever ell>=L+1. The total dirty-block length
is exactly sum_dirty ell. Therefore (G1) gives

    sum_bad ell <= (L+1) E_C.                             (G4)

No numerical estimate, graph enumeration, or finite-word extrapolation is
involved in this ledger.

## 4. Orbits with no common point and global stability

If an orbit has p=0, its surplus is -h and its defect is q+Lh. Declare the
whole orbit exceptional. Its q sites and its h holes are each at most its
defect, and the one exceptional block is also bounded by its positive
integer defect. This covers such orbits without defining a gap decomposition
where no common point exists.

Summing (G2)--(G4) and the no-common-point bounds over all t-orbits gives
E=sum E_C and establishes (S). The exceptional blocks are explicit: the dirty
and long clean gaps, together with the entire no-common-point orbits. All
remaining assigned blocks are literally canonical words.

When E=0, there are no exceptional blocks or holes. Every orbit consists of
canonical L-blocks, recovering the exact equality classification. For E>0,
the bound intentionally allows a change of phase across an exceptional gap;
a single defect can shift the phase of a long subsequent region.

## 5. A distinct additional label forbids equality

Suppose delta>0 and equality N=Ldelta held. By rigidity, every occupied left
and right flag is already matched at one of the chain labels. Now let s be
a distinct additional label in S. Inclusion-exclusion gives

    r_s=|A intersect(D+s)| >= |A|+|D|-N = delta >0.

Hence at least one actual occupied edge has difference s. Its two endpoint
flags already have chain matching partners. Since s is distinct from every
retained chain label, this is a genuinely different edge at either endpoint
and gives degree at least two, a contradiction. Thus N>Ldelta. Since both
N and Ldelta are integers, the stated floor bound follows.

This is strictly an equality obstruction. It does not claim the stronger
individual representation inequalities for unbounded chain length, which
remain separate. Nor does it replace the stronger known finite-chain
extra-label bounds through six labels.

## 6. Evidence and scope

The only substantive input is the all-length clean-gap separation theorem.
The shortest-gap rigidity, exact defect decompositions, and extra-label
argument above are complete analytic proofs. The independent four-label
integer certificate verifies the r=3 instance of the density and rigidity
conclusions, but is not a dependency of this all-length result. The known
canonical ternary construction supplies sharpness of the density bound;
no external-novelty clearance or new complete original solution is asserted.
