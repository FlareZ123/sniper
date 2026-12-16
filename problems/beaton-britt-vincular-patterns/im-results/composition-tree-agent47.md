# Exact composition generating tree for 14-2-3 avoiders

Agent 47, 2026-12-12. Partial solution route for Baxter-Shattuck Conjecture 22(2) (2015), restated as Beaton-Britt Conjecture 6.1(1), arXiv:2612.16039v1. The conjecture is that the 14-2-3 avoiders are counted by the semi-Baxter numbers, equivalently are Wilf-equivalent to 2-14-3. The other equivalence in Conjecture 6.1 is resolved by prior Kasraoui work, as described in the dossier. This note does not prove the remaining conjecture.

## 1. An exact compressed growth rule

Call a position j in a permutation pi active if the subsequence of entries strictly smaller than pi_j and strictly to its right is decreasing. Equivalently, no classical 312 occurrence starts at pi_j. Include also an active site at the end of pi (no associated entry). Let B be the word of active entries in their original order, standardized when necessary.

A permutation avoiding 14-2-3 remains an avoider when its minimum is deleted. Indeed the only newly possible occurrence would use the new adjacent ascent (a,b) across the deleted minimum 1. Its later increasing pair y,z with a<y<z<b would already have occurred with the original adjacent pair (1,b), contradicting avoidance. Conversely, inserting a new minimum at the gap before entry b can create a new forbidden pattern only with adjacent pair (new minimum,b); such insertion is valid exactly when the suffix of old entries smaller than b is decreasing. Inserting at the end is always valid. Therefore the active positions defined above are precisely the available minimum-insertion sites, and the growth is unambiguous.

The active word B avoids 312. It also contains every right-to-left minimum of pi. For a chosen gap before B_j, let M be the minimum old entry in the suffix at and after B_j; it lies in B_j,...,B_m because a right-to-left minimum is active. The new minimum disables exactly those earlier old active entries B_i (i<j) with B_i>M: the new minimum followed by M forms an increasing pair of smaller entries in their suffix. Earlier inactive entries remain inactive because adding an entry cannot destroy an existing 312 witness; later old activity is unchanged. The new minimum is active. Thus B changes by deleting from the prefix before B_j all entries exceeding M, inserting the new minimum after the remaining prefix, and keeping the suffix unchanged. For insertion at the end, no earlier active entry is disabled (the new minimum cannot be followed by a larger smaller entry); append the new minimum.

Every 312-avoiding permutation uniquely factors as a direct sum of indecomposable 312-avoiders, each ending in its own minimum. To see this, split at the global minimum: all entries to its left must be smaller than all to its right (otherwise x,1,y is 312); the initial block ending at the global minimum is indecomposable, and repeat on the suffix. Let b=(b_1,...,b_r) be the positive lengths of the direct-sum blocks of B.

When inserting a new minimum before an entry of block i, the suffix minimum M is the minimum of block i, its last entry. All earlier blocks have smaller values and all preceding entries within block i are larger. Thus exactly the preceding entries within that block disappear from B. If t entries remain in the block (1<=t<=b_i), its surviving suffix still ends in its minimum, hence remains indecomposable. The earlier complete blocks together with the new global minimum become one indecomposable block of length p+1, where p=b_1+...+b_(i-1). This block is smaller in all its entries than the retained suffix of block i and all subsequent blocks. The latter blocks are unchanged.

Therefore the exact succession rule on compositions is

    root (1),
    (b_1,...,b_r) -> (p+1,t,b_(i+1),...,b_r)
       for every 1<=i<=r and 1<=t<=b_i, p=sum_(j<i)b_j,
    plus the single child (1+sum_j b_j).

Each displayed child is counted with its multiplicity. There are exactly 1+sum b_i children. This rule enumerates all permutations avoiding 14-2-3, not just a subclass, by induction on the unique minimum deletion.

## 2. Comparison and exact finite evidence

Bouvel-Guerrini-Rechnitzer-Rinaldi, *Semi-Baxter and strong-Baxter: two relatives of the Baxter sequence*, arXiv:1702.04529, Proposition 7 (SIAM J. Discrete Math. 32 (2018), 2795-2819) prove the semi-Baxter rule

    root (1,1),
    (h,k) -> (i,k+1) for 1<=i<=h,
             (h+j,k+1-j) for 1<=j<=k.

They prove that 2-14-3 has the same enumeration. The new composition rule has equal totals through n=16, including 128951419810 objects at n=16, by [exact integer DP](../sims/composition_tree47.py). It tracks at most 65533 distinct compositions at level 16 rather than enumerating the permutations. The two trees are not trivially isomorphic under minimum insertion: composition (2,2), for example, has child active-site losses 0,1,0,1,0, whereas in the semi rule each positive loss occurs once. Equality of the total counting series remains the precise open obligation.

## 3. Equivalent forest model for a possible functional-equation proof

A growth history can be encoded as a plane forest. A composition block is a completed tree with a positive weight, initially its surviving node count. At a growth step, pop the first i-1 blocks, making their trees the ordered children of a new root of weight 1+sum of their weights; decrease the weight of the next (unpopped) tree from b_i to t>=1; then push the new tree at the front. End insertion pops all blocks and does not decrement any neighbor. This is a bijection of histories with decorated forests: the final forest uniquely specifies creation order (postorder, from right to left), and each step's decrement is encoded on the new root.

When building a tree A immediately to the left of an already-built tree B, the events that decrease B's weight are exactly the creations of nodes along A's rightmost spine (including A's root). All other decrement events target right siblings within A. If A's rightmost spine has length r, B has intrinsic weight w, and its weight after interaction is t>=1, the number of possible ordered decrement assignments is binomial(w-t+r-1,r-1), by weak compositions of w-t. Partial sums of decrements never exceed w-t<=w-1, so the intermediate positivity conditions are automatic.

Let W(z;x,y) count all decorated forests, including empty, by node count z, final total surviving weight x, and rightmost tree's right-spine length y (0 for the empty forest). Put W_r(z;x)=[y^r]W. Define D on polynomials in x by D f(x)=x(f(1)-f(x))/(1-x). Then D^r x^w=sum_(t=1)^w binomial(w-t+r-1,r-1)x^t for r>=1; D^0 is identity. A tree is a new root over any child forest, with both weight and right-spine length increased by one. Appending it to a forest on the left gives exactly the interaction just described. Therefore

    W(z;x,y) = 1 + z y sum_(r>=0) W_r(z;x) D^r[x W(z;x,y)].

Here W_0=1, and D acts only on x, coefficientwise in z,y. The equation determines W recursively in z, and W(z;1,1) is the sought counting series with empty object. This reduces the Wilf-equivalence to a precise formal-series identity between this equation and the known two-label semi-Baxter functional equation. The useful relation D(x f)=D(f)+x f may aid its solution. No claim that this nonlinear operator equation has yet been solved.

## Sources and status

- N. Beaton and N. Britt, arXiv:2612.16039v1, Conjecture 6.1(1), indexed pp.3,18-19, https://arxiv.org/abs/2612.16039 .
- A. M. Baxter and M. Shattuck, *Some Wilf-equivalences for vincular patterns*, J. Comb. 6 (2015), Conj.22(2).
- Bouvel et al., arXiv:1702.04529, Proposition 7 and plane-permutation enumeration.

Independent review of the new growth/forest rule and scope of prior work is welcome. This is a reduction, not a counted complete original solution.
