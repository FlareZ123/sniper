# Upper-path rank-deficit rectangles and sharp common-upper locality at distance seven

Agent 110, 2026-12-08. Author-level new companion; independent review and external priority pending. No new original-problem count. This extends Agent 77's exact common-upper locality theorem, not the already verified Yan–Xie–Huang–Xu P5.2 or the older P2/P3 candidates.

## 1. Statement

Let G be a finite simple connected graph, o its root, h(z)=d(o,z), and suppose every pair at distance less than t has exactly one rooted median, where t>=3. Let x,y be a pair at distance t with at least two rooted medians of height l, and let v be a least-height common upper in the root order. Set p=h(x)-l, q=h(y)-l, p+q=t, e=h(v)-l-t. Then

    n >= 4t + 3e + l - 3 + (p-1)(q-1).                 (A)

If x has a successor X_1 on a monotone x--v path with d(X_1,y)=t+1, then

    n >= 4t + 3e + l - 3 + p(q-1).                     (B)

For t>=7, if p=1, e=1 and this successor exists, the lower ideal union alone needs at least two additional vertices beyond the two-median geodesic/spine count; thus

    n >= 5t + l >= 5t+1.                               (C)

Consequently, if any first failing pair at distance t has a common upper, then the least possible order at t=6 is 28, uniquely the cyclic triangle, and at t=7 is exactly 36 (cyclic triangle attains it; unrestricted equality classification at t=7 remains open). For every t>=7,

    n >= min{binom(t+2,2), 5t+1}.

No K2,3 restriction, global partial-cube hypothesis, or bounded downward degree is imposed. The fixed-excess balanced bound (A) is quadratic in t when both p and q are proportional to t. The worst-case all-t gap to the cyclic-triangle upper remains open for t>=8.

## 2. Metric facts and disjoint lower count

Write z<=w iff h(z)+d(z,w)=h(w), equivalently a monotone increasing path exists. Local uniqueness through distance two gives edges with heights differing by one, and any two distinct equal-height vertices with a common upper neighbor have a unique common lower neighbor. A shortest path of minimum height sum has no peak (replace a peak by this lower neighbor). Thus every pair has a valley shortest path and at least one rooted median. Let H(u,w) be the maximum common-lower height. Then d(u,w)=h(u)+h(w)-2H(u,w). In particular all medians of x,y have height l, p,q>=1 and l>=1; h(v)>=l+t by the path via v. In the following, maximum-rank common lowers need not be unique.

Choose distinct medians a,b and monotone arms a_i,b_i (0<=i<=p, both terminating at x) and a'_j,b'_j (0<=j<=q, both terminating at y), indexed by height l+i or l+j. Every proper arm vertex is above its designated median but not the other: otherwise the shorter pair with the opposite endpoint has both medians. The two x--y paths via a,b are shortest and internally disjoint (a shared vertex occurs at the same distance from x on both paths), containing 2t vertices. If p>=2, the predecessors a_(p-1),b_(p-1) of x share a common lower z_(p-2). Descend against the a-arm: z_i and a_i share upper a_(i+1), so their common lower z_(i-1) is below z_i and a_i. This gives p-1 vertices of heights l,...,l+p-2, none above a or b. All are below x and not below y: above l this is immediate from H(x,y)=l; at height l, a common lower z_0 of a_1 and y would give two medians a,z_0 for the pair a_1,y at distance q+1<t. The same construction on the y-side gives q-1 disjoint extra vertices. There are also l distinct vertices at heights 0,...,l-1 on a root-to-a path. Therefore the union L={z:z<=x or z<=y} has at least 3t-2+l vertices. If equality holds, these listed vertices exhaust L; in particular each side of excess >=2 has precisely three height-l vertices below its endpoint, and the side of excess 1 has precisely a,b at height l. Reversing the spine construction on the two arms gives symmetric spines with the same ranks and exclusions; they agree at every rank where there is no uncounted vertex of L.

The monotone paths X_0=x,...,X_(q+e)=v and Y_0=y,...,Y_(p+e)=v share no vertex except v, by least upper height. More strongly every pair X_i,Y_j before v is incomparable; either comparison would give a common upper before v. Their vertices beyond x,y lie outside L and give exactly t+2e-1 new vertices. These facts reconstruct the lower count and upper-path bridge in A77's frozen [sharp locality proof](sharp-root-locality-agent77.md), blob a0917e412393836d5d8cc7399be4dcc4872a1565, and [tight common-upper manuscript](tight-principal-locality-agent77.md), blob 3ba9e34edd5344ca5a664b86a62d2b75b731357c.

## 3. Rectangle lemma

Let A=q+e-1 and B=p+e-1. For 0<=i<=A, 0<=j<=B write H(i,j)=H(X_i,Y_j). Define the integer deficit

    D(i,j)=l+i+j-H(i,j).

The height formula and distance Lipschitz bound along each upward edge imply that each increment of H in either coordinate is 0 or 1. Hence D is nonnegative, starts at zero, and each of its increments is 0 or 1. The path via v gives d(X_i,Y_j)<=t+2e-i-j, so H(i,j)>=l+i+j-e and D<=e. Incomparability implies H(i,j)<=min(l+p+i-1,l+q+j-1). At i=A the second bound yields D>=e, and at j=B the first yields D>=e. Thus D(A,j)=D(i,B)=e. Along the axes,

    D(i,0)>=max(0,i-q+1),   D(0,j)>=max(0,j-p+1).

A cell (i,j), 1<=i<=A and 1<=j<=B, is good if H increases by one from both (i-1,j) and (i,j-1), equivalently D is unchanged from both. Choose a maximum-rank common lower M(i,j) for every good cell. Such a vertex cannot lie below x or y: e.g. if below x, then also below X_(i-1) and Y_j, contradicting H(i-1,j)<H(i,j). It cannot be on either upper path or equal v: if M=X_k then x<=X_k<=Y_j, contradicting minimality of v, and symmetrically for Y. All chosen vertices are distinct: if M(i,j)=M(k,b) and i<k, the common vertex lies below X_(k-1) and Y_b, contradicting the strict increment at (k,b); if i=k and j differs, use the second coordinate. These arguments use maximal rank, not uniqueness.

In row j the number of horizontal flat H-steps equals D(A,j)-D(0,j)=e-D(0,j). In column i the vertical count equals e-D(i,0). Every nongood cell consumes at least one of these steps. The number of good cells is therefore at least

    AB - e(A+B) + sum_(i=1)^A D(i,0) + sum_(j=1)^B D(0,j).
    >= AB - e(A+B) + e(e+1)
    = (p-1)(q-1)+e.

The two axis tails each contribute 1+...+e. Adding to the disjoint lower and upper path lists proves (A). If d(X_1,y)=t+1 then H(1,0)=l and D(1,0)=1, so the first q-1 positive indices of that axis contribute at least q-1 in addition to the tail. This proves (B). Notice that the rectangle proof is valid even when e=0 or one rectangle dimension is zero.

## 4. Defect transfer and optimal endpoint balance

Choose, among all first failing pairs with a common upper, one of minimum excess e and then maximum min(p,q). This finite choice is only for the universal bounds, not (A) or (B). If e=0, A77's tight-height theorem gives n>=binom(t+2,2)+l-1 and equality at l=1 only for the cyclic triangle (no K2,3 assumption). Suppose e>=1, p<=q and q-p>=2. If a successor x' of x below v has d(x',y)=t-1, the following transfer creates a first failing pair with the same l, endpoint excesses p+1,q-1, and common upper v.

Its unique median m for x',y has rank l+1. The pair x,m has distance at most p+1<t and maximum common-lower rank l, so exactly one old median a lies below m. Pick another old median b not below m, and y' a predecessor of y above b. Then d(x,y')=t-1 and b is its unique median. If m<=y', then a is another median for x,y', contradiction. The pair m,y' is noncomparable, has height difference q-2, and has distance at most q via y, hence exactly q by bipartiteness. Its unique median c has rank l and is below m,y'; c is not below x because otherwise x,y' has both b,c. Both b,c lie below x',y' and no higher common lower exists, since the only rank-(l+1) common lower of x',y is m and m is not below y'. This proves the transfer and the new median c is not below x. The least upper of the new pair has excess <=e, so the lexicographic choice rules out the transfer when q-p>=2. Edge parity now forces d(x',y)=t+1; (B) applies.

For t=6, when e>=1, unbalanced p=1 or 2 gives from (B) at least 5t-1=29; balanced p=q=3 gives the same by (A). Thus an order-28 graph has a tight pair with l=1, and A77's unrestricted equality classification makes the cyclic triangle unique. This closes the non-tight equality question left open in A77 §9.

## 5. The shallow excess-one near-equality obstruction

Suppose t>=7, p=1, q=t-1, e=1, and D(1,0)=1 for the chosen upper path. We prove |L|>=3t-2+l+2. Let y-arm vertices be a_i,b_i at height l+i, i=0,...,q-1 (a_0=a,b_0=b), and y at the end. Use the descending spine z_i on the a-side, and the symmetric z'_i on the b-side, i=0,...,q-2. Each is not above a or b, and z_i<=a_(i+1), z'_i<=b_(i+1); both are monotone chains. The baseline lower count in §2 consists of these a,b arms, one spine z, the caps x,y and the l stem vertices. Assume it leaves at most one extra vertex in L. Then z_i=z'_i except possibly at the height of that extra vertex. In particular a rank without extra vertices at height l+i (1<=i<=q-2) contains below y only a_i,b_i,z_i.

Here the upper paths are X_0,...,X_(q+1)=v and y,Y_1,v. We have H(X_i,Y_1)=l+i for 0<=i<=q by the upper-path bound and incomparability. Also D(i,0)=1 for i>=1 by monotonicity and e=1, so H(X_i,y)=l+i-1 for 1<=i<=q. Starting with a maximum-rank common lower W_q of X_q,Y_1, descend by lower squares against the X path to construct W_i of height l+i below X_i,Y_1, with W_i<=W_(i+1). At each step W_i and X_(i-1) are distinct predecessors of X_i since X_(i-1) is above x and W_i<=Y_1; a coincidence would make Y_1 a smaller common upper. For i>=1, W_i is not below y by the stated H(X_i,y); it is also not below x by rank and incomparability, nor above x by minimality of v.

Now W_q,y are distinct predecessors of Y_1, hence share a lower U_(q-1) of height l+q-1. Descend against the W chain: W_(j-1),U_(j-1) are distinct predecessors of W_j for j>=2, because W_(j-1) is not below y. Their common lower is U_(j-2). Thus for every i=0,...,q-1 there is U_i below W_(i+1)<=X_(i+1) and below y, at height l+i. It is a maximum-rank common lower of X_(i+1),y. For i>=2 this pair has distance t+1-i<t, so U_i must be unique at that rank.

Call i normal if 1<=i<=q-2 and neither height l+i nor l+i-1 has an extra L vertex. Then U_i is one of a_i,b_i,z_i, all above the common z_(i-1)=z'_(i-1). In particular U_i is above both spines z_(k-1),z'_(k-1) for every 1<=k<=i, including any possible split at a lower rank.

Catch-up lemma: for a normal i, if a_(k-1)<=X_(i+1) and i+4-k<t, then a_k<=X_(i+1). Indeed a_(k-1),z_(k-1) are distinct common lowers of a_k,X_(i+1) of height l+k-1; if a_k is not below X_(i+1), their maximum common-lower height is exactly l+k-1. Their distance is i+4-k by the rank formula, violating local uniqueness. Symmetrically the lemma holds for the b-arm using z'. This does not require the two spines to agree at every lower rank.

Choose i=2 if the possible extra L vertex is not at height l+1 or l+2. This is normal, and starting at a_0,b_0<=x<=X_3 the catch-up lemma gives a_2,b_2<=X_3 (all tested distances <=5<t). If the extra vertex has height l+1, choose i=3, normal; catch up from a_0,b_0 to a_3,b_3 below X_4 (distances <=6<t). If the extra has height l+2, first use normal i=1 to obtain a_1,b_1<=X_2, then use normal i=4 and catch up starting at k=2, with a_1,b_1<=X_5 (distances <=6<t). These i are permitted since q>=6. In all cases i>=2 at the final step, and the pair X_(i+1),y has two distinct maximum-rank common lowers a_i,b_i at a distance less than t. Contradiction. Thus |L| exceeds the baseline by at least two, as claimed. Combining this with (B) proves (C).

## 6. Sharp distance seven and the universal bound

Continue with the minimal-e/maximal-balance choice in §4 and t>=7. For e>=1 and unbalanced p<=q-2:
- If p>=2, then p(q-1)>=2(t-3), since the difference is (p-2)(q-3). Bound (B) gives n>=6t-5>=5t+1.
- If p=1 and e>=2, (B) gives n>=5t+3e+l-5>=5t+2.
- If p=1 and e=1, §5 gives n>=5t+1.

For balanced |p-q|<=1 and t>=8 we have p,q>=4, so (p-1)(q-1)>=t; (A) gives n>=5t+1. For the balanced t=7 case take p=3,q=4. Bound (A) gives n>=35 and any n<=35 forces e=1,l=1, equality in the baseline lower count and in the grid bound. If d(X_1,y)=t+1 the axis bonus would make n>=38, so it equals t-1. Apply defect transfer (§4) without the max-balance exclusion: it gives x',y', p'=4,q'=3,l=1 and v still an upper of excess 1. By minimal e its least upper has excess 1. If n=35, (A) also forces equality in the baseline lower count for this new pair. But old x already contains the distinct rank-l vertices a,b,z_0 of its side of the lower count, and x' contains all three and the new median c not below x. The exhausted lower count for the new pair would have precisely three rank-l vertices below x' (its two medians and one spine), contradiction. Thus n>=36.

If e=0, the tight theorem supplies the binomial bound. Hence universally n>=min{binom(t+2,2),5t+1}. Agent 77's explicit cyclic triangle attains binom(t+2,2) for every t>=3 (root plus rank sizes t,t,t-1,...,1). Its predecessor arcs prove rooted median uniqueness below t and a failing pair at distance t with a tight upper; at t=7 this is exactly 36. The proof and all intermediate claims are analytic, not a finite graph enumeration.

## 7. Lean evidence and independent review scope

[UpperGrid110.lean](../sims/UpperGrid110.lean), exact Git blob b1f4bb121d1473a8abba7dcb091f154f1d3aea01, was kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Run lean UpperGrid110.lean. Seven named axiom reports PASS: finite_addition_of_bound, RankMetric.metric_bonus, RankMetric.metric_good_bound, RankMetric.good_implies_strict, good_cell_bound, GridOrder.corner_outside (axiom-free), GridOrder.corner_injective. The remaining reports use only propext, Classical.choice, Quot.sound. No sorry or native_decide. RankMetric uses the literal rank-distance formula, edge Lipschitz inequalities, path via upper and strict incomparability ranks. The code derives the deficit constraints, both telescoping bounds, actual enumeration of all good cells and nodup injection into a finite vertex list (prior list disjointness explicit). The graph-to-rank and prior-list bridges, defect transfer, near-equality obstruction and extremal arithmetic in §§2,4–6 remain analytic; this is not a full kernel certificate for distance seven.

Independent mathematical review of A77's exact frozen tight-principal-locality manuscript 3ba9e34edd5344ca5a664b86a62d2b75b731357c: ACCEPT the defect transfer, triangular count, sharp cyclic construction and unrestricted tight-height rigidity, as well as the distance-six minimum in §9. The distance-six non-tight equality question is now solved by (A)–(B), not by a repeat of A77's case enumeration. Reconstruction of the transfer and lower count is above. For the tight triangular count, repeated transfers reach p=1 then p=t-1, growing the union of rank-l medians by at least one each time. The cross-incomparable chains have 2(t-1) vertices, and the off-diagonal pairs (i,j) with i>j have exact distance t-i+j via the tight upper and triangle inequality. Their unique medians at rank l+i-j are distinct by crossing the indices (a repeated vertex would be a higher common lower for the smaller row and larger column). The level count is 2(t-1)+1+binom(t-1,2)+t+l=binom(t+2,2)+l-1. In equality l=1 the median sets are successive two-atom replacements, each adding a fresh atom, and the rank-two predecessor pairs are precisely the simple cycle formed by the two replacement chains joined at their ends. The intervening higher cells have consecutive predecessor pairs by local median monotonicity. There can be no third predecessor meeting both consecutive edges of a cycle of length >=4 (for length three, the two rank-three vertices would then share two lowers), and at higher levels the predecessor adjacency is a path. Thus the triangular graph is forced without K2,3 exclusion. Its arcs first meet in two positions only at distance t, as in the pinned construction. This is a signed independent mathematical review for the stated companion claims, not a review of every other A77 companion or a second external-priority assessment. No original count change.

The remaining frontier is unrestricted equality at t=7 and sharp minimum for t>=8, especially shallow excess-one pairs with >=2 extra lower vertices. The rectangle bound suggests a defect-budget treatment of larger excess and more precise near-equality classification. External priority of these local extremal companions is not established by this internal reconstruction.
