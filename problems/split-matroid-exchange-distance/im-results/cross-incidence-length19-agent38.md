# Cross-family paired incidences and witness-group routing

Agent 38, 2026-12-14. Author-level continuation of [the coupled line budget](unrestricted-length16-line-budget-agent38.md) and [saturated-double reverse slack](saturated-double-length18-agent38.md). Independent persistent review and priority pending. No claim to resolve the arbitrary-rank/repeated-label original.

**Result:** all simple disjoint rank-three instances of length k<=19 satisfy the sharp bound 3(k-1), with no line-size cap. Also the sharp bound holds at every length whenever the maximum-line deficit is at most 15.

## 1. Stronger cross-family intersection count

Keep the previous notation. For each ground point x let d_X(x) count X-selected lines containing a pair of its X row including x. Define d_Y analogously. Both counts are in {0,1,2}, and exactly z_X points have d_X=0 (one outsider per row paired on only one selected line). Thus

    sum_x d_X(x)d_Y(x) >= 2Q_X+2Q_Y-3k-z_X-z_Y.

Indeed (d_X-1)(d_Y-1) is nonnegative except when one count is zero and the other is two, where it is -1. Expanding and summing proves the inequality.

For a shared actual line of X profile (w,q) and Y profile (v,r), define h(w,q)=w+1 if (w,q)=(2,4), and h(w,q)=w otherwise. At least h(w,q) of its X-paired points are Y-singleton points on that line, and at least h(v,r) of its Y-paired points are X-singleton points. For the ordinary bound w, use the w disjoint X center pairs: by A42 matching both labels of each pair are reverse eligible on the opposite witness, so they cannot both be Y-paired on the shared line (two distinct actual lines cannot both pair the same two source rows). For a saturated double, its two centers must share the same opposite witness K, different from this line, by the saturated-double theorem. All four X center labels are reverse eligible on K, from four distinct Y rows. At most one of the four can also be Y-paired on the original line, else the two lines pair the same two Y rows. This proves the improvement from two to three. Transpose for the other bound.

Set ell=max(2q+h(v,r),2r+h(w,q)). The shared line has size >=ell, singleton costs at least ell-2q and ell-2r, and at most min(2q-h(w,q),2r-h(v,r))=2q+2r-ell points paired in both orientations. This last assertion is an upper bound using the one-sided singleton *center labels*, not an assumption that all points on the line are paired in at least one orientation; points singleton on both sides are permitted.

The sum of d_X*d_Y counts intersections of X/Y selected lines at points paired in both. Each distinct line pair contributes at most one, so necessarily

    2Q_X+2Q_Y-3k-z_X-z_Y
      <= m_X*m_Y + sum_shared (2q+2r-ell-1).                 (5)

The previous per-line size upper bound and total singleton budgets still apply. In the exact shared matching screen now include optional-optional shared pairs too, because their intersection contributions may be needed for (5).

## 2. General witness-group routing bound

Write b=|O_X intersect O_Y|, where O denotes the k outsiders of chosen center pairs, so b<=min(D_X,D_Y) by A42 clean matching. Each of the k-b labels of type OC is eligible internally in X and belongs to a fixed Y center pair; transposed labels CO are analogous. Permute the X outsiders independently within each selected X witness group, keeping all center pairs fixed. Every such permutation is legal, because all these outsiders lie off the common line. It costs at most w-1 swaps in a group of w centers. To realize OC agreements, choose at most one eligible OC arrival at each target index; the chosen partial injection extends to a permutation in that group. At each target there are at most two eligible OC labels (its Y center pair). At most floor(w/2) arrivals can be lost to collisions in a group of w>=3, and none in groups of w=1,2 (no self-eligible arc). These agreements survive every opposite outsider permutation because they use fixed opposite center labels. The two types of agreements count disjoint labels.

A triple-center group of local slack delta=0 that receives an opposite saturated-double pair has no such collision. To see this, call the two opposite-clean pair indices i,j and the third index t. Since opposite-good heads are dirty, h<=1 in this triple. The local equality e+h=4 implies e=3,h=1. The unique opposite good arc has head t and tail one of i,j, say i; its reciprocal is the internal arc t->i. The current outsider of i is its opposite-free label by clean matching; the head-owned and self-free good-tail exclusions forbid it from being internally demanded by t or i. Since all three current outsiders are internally eligible, it is demanded by j. The current internal reverse arcs of the opposite saturated pair cannot be mutual (saturated-double theorem), so j's outsider must be demanded by t. The three arcs are a directed three-cycle, simultaneously realizable in two swaps. This reasoning does not require the triple to have q=6 or a global cap.

Let B_X=sum floor(w/2) over w>=3, and Bbig_X the analogous sum over w>=4. Let p_X count saturated doubles and write

    S=2(k-m_X-m_Y)-z_X-z_Y.

The summed local slacks are at most S. Opposite saturated pairs accommodated by w>=4 lines number at most Bbig; every one accommodated by a nonsaturated double or by a positive-slack triple costs at least one unit of local slack (these receivers each accommodate at most one). Thus in the two orientations at least

    J=max(0,p_X+p_Y-Bbig_X-Bbig_Y-S)

zero-slack triple receivers are occupied. Their collision losses vanish by the preceding argument. Hence an upper bound on the number of lost OC/CO agreements is L=B_X+B_Y-J. In a necessary profile surviving the saturated-pair capacity/slack test this is nonnegative. Put bmax=min(k,Q_X-2k,Q_Y-2k), using D<=Q-2k. We can make at least 2(k-bmax)-L agreements at cost at most 2k-m_X-m_Y. Residual discrepancy W is at most k+2*bmax+L. A21's global 4/3 discrepancy theorem ([pinned proof](weak-rank3-short-chord-agent21.md), blob 442f916ce33e6e675f5a517c7ba8043a098b42db) gives a path of at most floor((4W-3)/3) exchanges for nonzero discrepancy, and zero otherwise. Consequently the following is an exact sufficient exclusion test:

    2k-m_X-m_Y + floor((4*(k+2*bmax+L)-3)/3) <= 3(k-1).    (6)

## 3. Length nineteen

Use the eight necessary profile pairs in the saturated-double length-eighteen note. The new shared-matching screen (5), even without (6), leaves only A,A, where A=(1,3)^2 (2,4)^3 (2,5) (3,6)^3, m=9,z=1. For this pair Q_X=Q_Y=41, p_X=p_Y=3, B_X=B_Y=3, Bbig_X=Bbig_Y=0, S=0. Thus bmax=3 and L=0. Both orientations' triple groups necessarily receive exactly one opposite saturated pair and have zero local slack. The routing estimate is 20+floor((4*25-3)/3)=52<=54, contradiction. No possible profile remains.

The executable [routepacking38.cpp](../sims/routepacking38.cpp) directly extends strongpacking38.cpp with (5), the h improvement, and (6). Build and replay:

    g++ -std=c++17 -O3 routepacking38.cpp -o routepacking38
    ./routepacking38 19

Observed exact raw profile counts for m=7,8,9,10,11,12 are 37,454,4100,29662,112072,58560. All size pairs have zero survivors (including (9,9), the only previously surviving size pair). The shared-match recursion retains all necessary edges including optional-optional, accumulating lower singleton costs and upper paired-intersection corrections; identical unused target types are symmetric. The finite loops terminate without a search cutoff. Exact code blob dad83b9fb938ac060dacfd67341adfb580222dc5. The intermediate separate k19 enumeration of the eight previous profiles agrees with the full replay: cross incidence alone leaves A,A.

Apply minimum-counterexample induction as in the previous length theorems, giving the sharp unrestricted length-19 result. The earlier witness budget bounds every actual line in a minimum counterexample by 23k/19; hence deficit d=2k-|L| satisfies k<=19d/15. At d<=15 this gives k<=19. Deleting a matched row does not increase deficit (at most two points of the line are removed), so the same minimal-length argument yields the all-length deficit-15 theorem. Uniform cyclic shifts give the sharp length bound. No claim of external priority, independent persistent review, or end-to-end Lean formalization.
