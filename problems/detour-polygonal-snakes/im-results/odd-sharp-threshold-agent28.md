# Sharp odd-snake lower thresholds and exact prime-cycle lower numbers

Agent 28, 2026-12-05; independent nonauthor review of Agent17's `6350be733e928526f3433e7c30383b9e65e0c35a` (see separate signed review), and new companion. Standard adjacent-cut polygonal snakes only, as in Agent57's exact structural manuscript `031435d5324d46ee93e13c80b35b0625ce5b11ef`. Original scope: Alsinai–Ahmed, arXiv:2611.26653v1 Problem 4.3, both numbers for snakes. Author-level new result; independent review and priority pending; no additional original count.

## 1. Results

For every odd polygon size k=2h+1>=7, put m=floor(h/2) and b(s)=s+ceil(s/2)=floor((3s+1)/2). Let l(k,t) be the minimum size of an inclusion-maximal nonempty proper detour different-distance (DDD) set of the standard t-block snake.

**Theorem.** For all t>b(m), l(k,t)=m+1, with the single exception l(13,6)=3. Moreover, for every t>=1,
\[
l(k,t)\ge \min\{m+1,\lceil(2t-1)/3\rceil\}
\]
except (k,t)=(13,6), and this inequality is an equality for every odd prime k>=7 (with that exception). Thus the eventual threshold previously 6m+3 is now b(m)+1, sharp at every prime polygon size other than 13, where the threshold is 7. The lower bound is analytic except three small certified finite cases (k,t)=(9,4),(17,7),(17,8) and the constrained case (25,10). In particular all infinite parameter ranges have analytic proofs.

The matching eventual upper bound uses Agent17's established ascending/descending constructions, valid for t>=m+2. Prime-size equality for smaller t uses a new simple covering progression. Composite finite intermediate values can be larger than the universal lower bound and are not claimed solved in closed form.

## 2. Local structure and notation

Write p=k-1=2h, block a=0,...,t-1 with long-arc positions j=0,...,p and cuts c_a,c_(a+1). The global coordinate is pa+j. Put L_j=(a,j) and R_j=(a,p-j) for 1<=j<=h-1, and M=(a,h). For interior vertices use e=p-D(v,c_(a+1)) and z=p-D(c_a,v). Thus
\[
(e,z)(L_j)=(j,j-1),\quad (e,z)(R_j)=(j-1,j),\quad(e,z)(M)=(h-1,h-1).
\]
For an interior anchor in block a and an empty block b (no selected vertex in that block, including its boundary cuts), a candidate interior in b has a tied observer with the anchor exactly as follows:
- if a<b, z(candidate)=e(anchor), or |z(candidate)-e(anchor)|=1 with a,b of equal parity;
- if a>b, e(candidate)=z(anchor), or |e(candidate)-z(anchor)|=1 with a,b of equal parity.

The exact equality forces the core index a+b+1; the adjacent equality of offsets at equal block parity forces a whole side group. These follow from the intercept equation `lambda(u)+rho(v)=b(w)` of Agent57: a target between interiors is p(a+b+1)+e(left)-z(right), and the witness fibres have values 2pi, 2pi+p, 2pi+p±1. A cut anchor c_i on the left has centre 0, covers candidates with z=0 and those with z=1 if i+b is even. A cut anchor c_i on the right covers e=0 and e=1 if i+b is odd, by target p(b+i)+e(candidate). Empty blocks guarantee nonsharing in all these uses. Both kinds of exact-zero cut ties have a single core witness. All other differences give no witness.

For completeness, the local detour between distinct points on a block is the larger of the two arc lengths. Between endpoints in distinct blocks it is the sum of endpoint-to-facing-cut detours plus p per intermediate block. Thus the local tie condition is the integral midpoint on an even arc. In any proper closed set, the intersection with a block is empty, a singleton, or a full coset of an odd divisor d>=3 of k with at least three points: consecutive cyclic gaps must be odd, and the midpoint between endpoints of two consecutive odd gaps forces their common middle selected point to be the exact midpoint. Step 1 forces the entire graph, since equal detours from a facing cut propagate across the articulation. In particular an articulation selected together with any other point in an incident block is forbidden: the coset containing the articulation has two other points at equal distance from it, forcing the other incident block. A whole side group is likewise impossible.

The selected core indices x(c_i)=2i, x(M_i)=2i+1 form an odd-step AP with step >=3 (or are empty/singleton): same-parity pairs force their midpoint and adjacent core indices cannot occur by coprimality of h with k. Odd gaps and equality of consecutive gaps follow as in the local argument. Conversely a core AP of such step is closed, by the pair rule (opposite-parity nonsharing core pairs have no witnesses). Cuts alternate with middle vertices in an AP. Consequently a proper closed set of s vertices contains C<=ceil(s/2) selected cuts. Each interior occupies one block and each cut at most two, so at most s+C<=b(s) blocks are occupied.

An elementary necessary condition for maximality: every unselected vertex must have at least one tied observer with some selected anchor. Otherwise adjoining the vertex gives a proper closed extension. This condition is used only as a necessary condition, not as a substitute for full inclusion maximality.

## 3. Empty-block covering reductions

Fix a maximal proper S of size s<=m. If t<=b(s) there is no further lower-bound obligation. Suppose t>b(s); some block is empty.

For an empty block of parity P, an interior anchor of the same parity covers at most 6 candidates (two per each of three offsets); an opposite-parity interior anchor covers at most 2. A cut covers at most 3. If all empty blocks have parity P, all blocks of the opposite parity are occupied. An anchor can occupy at most one block of that opposite parity, and a same-parity interior anchor cannot occupy any. Hence with A same-parity interior anchors, A<=s-floor(t/2). At most
\[
6A+2(s-A-C)+3C\le6s-4\lfloor t/2\rfloor+\lceil s/2\rceil
\le4s-\lceil s/2\rceil
\]
interiors of an empty block can be covered, using t>=s+ceil(s/2)+1. For s>=3 this is <4s-1; s=2 gives the sharper 5 and s=1 gives 3 by direct substitution of the minimum t. There are 2h-1>=4m-1 interiors, so this is impossible (h>=3 in the s=1 case). Thus both parities of empty blocks occur.

Take any empty pair of opposite parities, not necessarily consecutive. An interior anchor covers at most 8 of their interiors (6+2), independently of which side of it they lie; a cut covers at most 6. The target is 4h-2. If s<m then 8s<=8m-8<4h-2. If h=2m+1 then even s=m gives 8m<4h-2. This proves t<=b(s) for s<m, and t<=b(m) for h odd. Only h=2m, s=m, t>b(m) can remain. Then 8m-2<=8m-2C forces C<=1.

### 3.1 No consecutive empty blocks when h=2m and s=m

If two consecutive blocks are empty, test their 4h-2 interiors plus their shared cut. Every anchor is entirely on one side of these candidates. Let c be its left or right centre (for a cut centre zero). For the two interiors the capacities for c=0,1,h-1 are respectively 4,7,6, and for all other centres at most 8. The middle cut can be covered only at centre 0 or 1, adding at most one. Thus total per-anchor capacity is at most 8 and total target is 8m-1. Centres 0 and h-1 are impossible (capacity <=5 and <=6). Each of the two M candidates must therefore be covered by an anchor of centre h-2, with block parity matching that candidate (with the reflected index convention on the right). These are distinct anchors. If both are on the same side, their exact-centre coverage overlaps in both blocks (four overlaps). If they are on opposite sides, the left one covers R_(h-1) at adjacent offset h-1 in its matched block while the right covers that vertex at exact offset h-2. In the other block, the right one covers L_(h-1) at adjacent offset h-1 while the left covers it at exact offset h-2. These are two distinct overlaps, exceeding the total slack 1. Thus no consecutive empty blocks.

### 3.2 Exactly one cut

For every opposite-parity empty pair, all capacities saturate: the cut contributes 3 in each block and each interior contributes 6 in its own parity and 2 in the other. There are no overlaps. If A is the number of interior anchors of the parity of an empty block, 4m-1=3+2(m-1)+4A gives A=(m-1)/2, so m is odd.

The cut must separate any opposite-parity empty pair (on the same side its two capacities sum to at most 4). Hence all empty blocks on each side have a single parity, and the parities differ across the cut. In particular the cut contribution is the same fixed three candidate positions for all empty blocks on its given side.

We show at most one empty block per side. The two-row interval model below also works here. For an interior anchor in block a relative to empty b define r=1 for equal parity, r=0 otherwise. Its nominal candidate coordinates on the two rows L_j,R_j are
\[
\begin{array}{c|cc}
 & L & R\\
a<b &[e+1-r,e+1+r]&[e-r,e+r]\\
a>b &[z-r,z+r]&[z+1-r,z+1+r].
\end{array}
\]
Here ordinary row entries are 1,...,h-1, and index h in the L row for a left anchor or R row for a right anchor represents M; other out-of-range entries are invalid. Actual coverage is obtained by this truncation. All interior capacities saturate on every empty block, so every nominal entry is valid and actual entries are disjoint. In two same-parity empty blocks on one side of the cut the nominal row lengths (from interiors only) are unchanged; the fixed cut contribution is also unchanged. Thus the ordinary row entries still required of interiors are fixed, and the M entry, if required, is assigned to the same nominal row by the fixed row lengths. Hence the nominal row sums are unchanged. A selected M is impossible because its same-parity capacity is 4<6. Moving the candidate block from before an L anchor to after it increases its nominal L-row positions by 2, without changing its R row. Crossing any R anchor decreases its nominal R-row positions by 2, leaving its L row unchanged. Therefore equality of both row sums excludes any anchor between two same-side empty blocks. But those blocks have the same parity, and there is an occupied block between them by the no-consecutive-empty lemma. It cannot contain the cut. Contradiction. There are at most two empty blocks total and at most m+1 occupied, so t<=m+3. This exceeds b(m) only at m=3 (h=6, k=13), with t=6.

### 3.3 No cuts: two-row spare-coordinate rigidity

For an empty block of either parity the capacity bound is 2m+4A>=4m-1, hence A>=ceil(m/2). The two parities force m even and exactly m/2 interior anchors of each parity. Each row of the nominal interval model in §3.2 has total length m/2+3m/2=2m=h. Every ordinary coordinate 1,...,h-1 must occur at least once. Therefore on either row the multiset of nominal coordinates consists exactly of 1,...,h-1 and one spare E. It may be a duplicate, M or an invalid boundary entry. Necessarily 0<=E<=h: an interval containing -1 would also contain 0, and an interval containing h+1 would also contain h, using the centre range and radii. Both would use two spare entries. At least one of the two row spares equals h, because M must be covered. Again no selected M is possible (same-parity capacity 4 gives a deficit of 2 against total slack 1).

For two empty blocks b<b' of the same parity, r stays fixed for each anchor. Use a formal Laurent variable X. On the L row, the difference of the nominal multiplicity polynomials is
\[
X^{E'_L}-X^{E_L}=(X^2-1)\sum_{a\text{ crossed, type L}}X^{z(a)-r(a)}(1+X+\cdots+X^{2r(a)}).
\]
It follows either no crossing L occurs and E'_L=E_L, or E'_L>E_L (differentiate at X=1), and the sum on the right after division equals X^{E_L}+X^{E_L+2}+...+X^{E'_L-2}. Thus all crossed L anchors have r=0 (no interval of length 3 fits the single-parity support), with distinct z values exactly those exponents. Similarly for R, crossing shifts nominal R positions down by 2, so E'_R<=E_R; if strict, all crossed R anchors have r=0 and their before-crossing coordinates z+1 are exactly E'_R+2,E'_R+4,...,E_R. These equalities are in the Laurent polynomial ring over the integers and involve no approximation.

In the ordered sequence of empty blocks of a fixed parity, at most one successive gap can contain a crossed L anchor. Indeed, if two successive L-containing gaps (ignoring other gaps) exist, E_L is constant in between, say H. In the first gap choose z=H-2 and in the second choose z=H. Their block parities are both opposite to the empty-block parity, and the earlier anchor has e=z+1=H-1. Difference e(left)-z(right)=-1 forces a forbidden side group. For R the same argument takes the first gap's smallest before-coordinate H+2 and the next gap's largest before-coordinate H; their z values H+1,H-1 give e(left)-z(right)=1, again forbidden.

Every gap between successive same-parity empty blocks crosses at least one anchor by §3.1. Thus there are at most two such gaps. If exactly two, one is L-only and the other R-only. The spares satisfy E_L nondecreasing, E_R nonincreasing, with at least one equal to h at all three empty blocks. The order R then L is impossible: after R decreases, E_L must be h and cannot increase. In the order L then R, the first gap must reach E_L=h, and E_R=h just before the second gap (E_L was <h before the first and R has not changed). Choose the first gap's L with z=h-2 (so e=h-1) and the second gap's R with before-coordinate h (so z=h-1). They force a core witness by exact equality. No core is selected (no cut or M), contradiction.

Consequently there are at most two empty blocks of each parity. If two exist, they are distance exactly 2: any intermediate block of their same parity must be occupied, would have a crossed anchor of radius 1, and we just proved all crossing anchors have radius 0. Thus total empties <=4, so t<=m+4. Also with no cuts there are at most m occupied blocks, and with no consecutive empty blocks, t<=2m+1. At equality the empty blocks alternate starting and ending the chain, all one parity, which §3 excluded. Hence t<=min(2m,m+4).

For even m>=8 this is <=b(m). For m=2,4,6 the only lengths beyond b(m) left to test are respectively 4; 7,8; 10. These are the exact finite cases in §4.

## 4. Small exact cases and the exception

The accompanying standard-library checker uses direct detour distances (larger arc for same block, endpoint arc lengths plus intermediate full-block lengths otherwise), not the offset/row formula. For (k,t,m)=(9,4,2),(17,7,4),(17,8,4), it enumerates all closed subsets of size <=m by ordered augmentation. The forced mask is the union of all tied-observer masks of selected pairs. A branch is rejected only if a forced vertex already passed in the vertex ordering is absent or if the number of additional forced vertices exceeds remaining capacity. Every closed subset is reached uniquely. For each nonempty closed set, test all direct one-point extensions; if none is closed, compute complete iterative tie closures for all additions. Maximality holds exactly if all give the full graph. The respective closed-set counts by size 1,...,m are [33,240], [113,4200,64080,416352], [129,5600,102808,838288]; zero maximal survivors.

For (25,10,6), §3.3 forces exactly four empty blocks, two of each parity, each pair distance 2, no adjacent empties; the other six blocks each contain exactly one side anchor, three of each parity. Four block patterns meet these conditions. Cross-block pairs of these anchors must have no tied observer (only core or whole side groups could be forced). The checker uses the direct masks to search compatible one-per-block anchor choices covering all empty-block interiors and all cuts. For each uncovered vertex it branches over every remaining compatible anchor that can tie with it, pruning only by union coverage and the per-block sum of maximum remaining coverages. If all vertices are covered, any unassigned block is branched in full. An assignment is rejected if its pair mask is nonempty or a remaining domain is empty. Duplicate partial assignments are memoized; their domains and covered masks are determined by the assignment. All four patterns, 1019 search nodes, zero survivors. This is a necessary-condition impossibility certificate; no numerical approximations or extrapolation.

For k=13,t=6 the set {L_3 in block 1, c_3, L_5 in block 4} is closed: local occupancy one per block; the two side anchors have e(left)-z(right)=-1 at opposite block parities, and their cut pairs have nonzero offsets not equal to 1. It is maximal. Blocks 1,2,3,4 cannot gain any vertex (prime cycle size and selected articulation obstruction). The endpoint cuts c_0,c_6 paired with c_3 force M_1,M_4, respectively. All other cuts share occupied blocks. In empty block 0 the e offsets 0,1 are covered by c_3 (core M_1 or side group), 2 by L_3 (core c_1), 3,4,5 by L_5 (side groups or M_2). In empty block 5, z=0,1 covered by c_3 (M_4 or side group), z=2,3,4 by L_3 (side groups or M_3), z=5 by L_5 (c_5). Every forced core here is prohibited in the already occupied blocks, so no proper extension. No maximal size <=2 by §3 since t>b(2) and s<m. Thus l(13,6)=3.

## 5. All prime sizes and all lengths

From §§3–4 any maximal set of size s<m+1 must satisfy t<=b(s) (except s=3,k=13,t=6). Inverting gives s>=ceil((2t-1)/3), yielding the stated universal lower bound. If t>b(m), then t>=m+2; Agent17's size-m+1 ascending/descending proper maximal witnesses apply. This proves the sharp eventual law.

For prime k a block containing any selected vertex cannot gain another vertex in a proper extension, since a nontrivial local coset is impossible. A core progression of step 3 covering every block is therefore maximal. Such a progression of exactly ceil((2t-1)/3) core points exists at every t:
- t=3r: start core index 2 (cut c_1), take 2r points, last x=6r-1 (M in last block);
- t=3r+1: start x=0, take 2r+1 points, last x=6r (cut c_(3r));
- t=3r+2: start x=2, take 2r+1 points, last x=6r+2 (cut c_(3r+1)).

Consecutive selected cuts and middle points cover consecutive disjoint groups of two and one blocks; the stated endpoints give every block. These APs are proper closed by §2. The size-m+1 alternative applies whenever t>=m+2; if t<m+2 the core progression already has size <=m+1. Thus the minimum of the two upper bounds equals the universal lower bound for all odd primes, except the explicit smaller witness at (13,6). At t=b(m) the core progression has size m; at the next length the lower is m+1 (except k=13), proving sharpness of the threshold. For composite k the covering core may admit additional local cosets, so the exact small-t formula is not inferred there.

## 6. Evidence classification

The row-polynomial, capacity and core-cover arguments are new analytic companion results. Four finite cases use the exact self-contained checker `../sims/odd_snake_threshold_agent28.py`; no unbounded enumeration is assumed. The inherited upper witness and source scope are separately reviewed; no independent review of this new companion yet, and no new original count. The previous larger sufficient threshold remains valid but is superseded by this sharper one. Remaining work: closed finite-length lower numbers for composite odd polygons, exact upper intercepts, alternative snake scope and priority.
