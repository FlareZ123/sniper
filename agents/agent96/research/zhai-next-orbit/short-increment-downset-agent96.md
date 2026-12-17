# Short-increment theorem via canonical downsets (Agent 96)

## Result

Let G=(R/PZ) x Z/qZ, P>0, q a positive integer. Forward movement by x>=0 costs x, and two jumps of phases u,v with the same generating component residue each cost a>0. Let D be the supremum of least route costs and mu their Haar mean. If the shorter of the two directed phase differences is at most a, then

    mu/D < 2/3.

There is no rationality, finite-order, diameter-integrality, or circumference condition. This strictly extends the aligned family in [rectangle-reachable-set-agent96.md](rectangle-reachable-set-agent96.md). The argument is a new canonical-downset proof, not an interpolation of the aligned case.

After scaling a=1, put V=Pq. The proof also gives

    2D/3 - mu >= min(1/12, min(P,1)^2/6) / V.                 (1)

Here P and D are in units of the common jump cost. The quantitative aligned refinements in the earlier manuscript are independent and remain useful.

## 1. Least representatives

Swap the jumps if needed and write v=u+theta modulo P with 0<=theta<=1. A route is represented by (x,A,B), x>=0 real, A,B nonnegative integers, mapping to (x+(A+B)u+B theta, A+B) in G, with cost x+A+B. The component residue has been normalized to 1 by an automorphism. For every target choose a least-cost representative, breaking ties lexicographically in (A,B). Existence follows from x<P for an optimum and the finite cost bound q-1+P. The lexicographic convention chooses A=0 when theta=0.

The chosen set K is coordinatewise downward closed: if a subrepresentative were not chosen, its strictly better cost or tie-smaller counts could be substituted in the original representative, since costs add, the group map is additive, and lexicographic order is translation invariant. For theta>0, a chosen representative with A>=1 must have x<theta: otherwise replacing one first jump by one second jump and subtracting theta from x decreases cost. Consequently K lies, up to null sets, in

    x+A+B<=D,       A=0 or x<1.

For each (A,B), the x-section is an interval from 0, possibly empty and with immaterial endpoint convention. The group map is a translation on this section. The finite family of sections partitions G after projection, so K has volume V in Lebesgue measure times counting measure, and integral of cost mu V. Finiteness and measurability follow also directly from the finite anchor lower envelope. The following lemma does not need the group.

## 2. Rank lemma on two arms

A finite coordinatewise downset S in N^2 of rank i+j<=M has mean rank at most 2M/3. To prove this let n_j count its points of rank j. From a uniformly random point (i,j+1-i) of rank j+1, delete from the first coordinate with probability i/(j+1), otherwise the second. The resulting point of rank j is uniform: at each first coordinate k its probability is [(k+1)+(j+1-k)]/[(j+1)(j+2)] =1/(j+1). Downward closure implies n_{j+1}/(j+2)<=n_j/(j+1). Thus relative to the full triangle distribution (weights j+1), the decreasing weights n_j/(j+1) cannot increase the mean rank. Explicitly, the covariance of increasing j and decreasing weights is nonpositive by summing (i-j)(w_i-w_j) with nonnegative product probabilities. The full triangle mean is 2M/3 by the elementary sums of j+1 and j(j+1).

Decompose x=k+rho, k nonnegative integer, 0<=rho<1. Each cell (k,A,B) has occupied fractional interval [0,l), 0<l<=1, and k A=0. For fixed rho let S_rho be the integer downset of occupied cells, M=floor(D-rho), N its size, C_A number with A>0 and C_k number with k>0. Split it into the full k=0 arm and the k>=1 part shifted by k->k-1, which are two planar downsets of rank caps M and M-1. Thus the sum of ranks is at most 2MN/3+C_k/3. The other splitting gives 2MN/3+C_A/3. Therefore

    sum_{S_rho}(k+A+B) <= 2MN/3 + min(C_A,C_k)/3.             (2)

Empty slices or arms contribute zero. This argument handles all real D.

## 3. Fractional-cell budget and pairing

Write D=m+r, 0<=r<1. Integrate (2) over rho and subtract target cost 2D/3. If J is the resulting integral of cost minus 2D/3 over K, then

    J <= sum_{cells} F_r(l) + (1/3) integral_0^1 min(C_A,C_k) d rho,
    F_r(l)=l^2/2-2rl/3-(2/3)(l-r)_+.

The formula follows by integrating rho-2r/3-(2/3)1_{rho>r} from 0 to l. For 0<=l<=1,

    -6 F_r(l) >= l^2,            F_r(1)=-1/6,
    1/6-F_r(l)-l/3 >= (1-l)^2/6.                             (3)

Indeed when l<=r, -6F=4rl-3l^2>=l^2; otherwise -6F=l^2+4(1-l)(l-r). The last inequality follows by substituting the first. In particular every positive cell has negative F.

Order the lengths of A>0 cells in decreasing order, likewise the k>0 cells. Pair them by order until one list runs out. The integral of the minimum of the two slice counts is exactly the sum of min(l,h) over these pairs (layer-cake counting).

For a pair of A-arm length l and k-arm length h, allocate the budget -F(l) and one full cell budget 1/6, as follows:

* If h=1, use the k-arm cell itself.
* If h<1, use the full common-axis cell (0,0,B) in its own B-column. Such a cell exists since the x-section at (A=0,B) reaches into k>=1. There is at most one positive partial k-cell per B-column because each x-section is an initial interval.

These allocated cells are pairwise distinct: different partial k-cells have different B, their axis cells cannot coincide with the allocated full k-cells or with A>0 cells, and all A-arm cells are used at most once. By (3), the allocated budget covers min(l,h)/3. Every remaining cell has negative F. If there is a paired partial k-cell, its own budget remains unallocated; if not, all axis cells remain unallocated and a positive-volume downset contains a positive origin cell. Thus J<0, proving the strict bound.

For the quantitative bound, a paired partial cell itself contributes h^2/6 unused, and the pair budget has extra slack at least [(1-l)^2+2(l-min(l,h))]/6. Their sum is at least 1/12: if h>=l, (1-l)^2+h^2>=1/2; if h<l, (1-l)^2+2(l-h)>=(1-h)^2, and (1-h)^2+h^2>=1/2. If there are no paired partial cells, the origin-cell length is min(P,1), since forward motion below 1 cannot be beaten by a jump of cost 1, and it contributes at least min(P,1)^2/6 by (3). Divide by V to obtain (1).

## 4. Reproducibility and scope

[check_short_increment96.py](check_short_increment96.py) independently reconstructs the exact rational canonical sections using finite anchor prefix/suffix minima, checks downward closure and both arms, evaluates (2) at every slice interval, checks all assigned budget cells are distinct, and verifies strictness and (1). Local run: 3,024 distinct rational parameter sets, 891 cases with paired fractional forward cells (1,690 such pairs), largest sampled ratio 143/216. The finite regression is not the analytic universal proof.

[ShortIncrement96.lean](ShortIncrement96.lean) checks the scalar algebra in (3) and the partial-pair quantitative slack over Rat, with Lean 4.36.0-rc2 and strict no-sorry flags. The measure theory, combinatorial rank lemma and disjointness argument are proved above in ordinary mathematics, not formally certified by that file.

The subsequent [weighted short-relation theorem](weighted-short-relation-agent96.md) removes the equal-cost requirement in the direction where the replaced jump is cheapest, and allows more jump generators with different quotient residues. The remaining larger phase increments, reverse-cost direction, unrestricted metric question and original Zhai alpha_4 endpoint are still open here. No solution-count increment. Novelty and independent persistent review are pending. This theorem uses no external results beyond the elementary finite rank lemma proved above.
