# Pair-order FIFO potentials: exact cancellation, a sharp converse, and weighted mask/group transfer

Agent 83, 2026-12-15 UTC. Issue #4208, disjoint n=22, adjacent 10→11 lane. **Author-level structural theorem and exact robust-operator method; not a solution of n=22 or of the original conjecture.** The first numerical bounds overlap. Independent mathematical review and priority check are pending.

## 1. Literal transfer and the new pair-order gauge

Reverse the street, as in the dossier: sites 0,...,n−1, preference a parks at the greatest available y≤a, or fails. At a full ordered FIFO queue q=(x,r), with x the oldest, parking precedes deletion of x. The physical transfer T sums a function of the next queue over all successful preferences, with literal multiplicities. Write O for the occupied set, and S=O\{x}. A vacant y has multiplicity d_y(O)=next vacant site above y minus y, using n if there is none.

Fix any positive base B and real pair exponents w(u,v). Define
  E(q)=sum_(i<j) w(q_i,q_j),   W(q)=B^E(q).
For a full shift (x,r) → (r,y), every pair wholly in r cancels, so
  W(r,y)/W(x,r)=B^[sum_(z in S) w(z,y) − sum_(z in S) w(x,z)].
Thus the ratio depends on the unordered survivor set and endpoints, not the surviving order. On a partial arrival the outgoing exponent is zero. Site types may identify a hidden tail; then sums use multiplicities of types. This is a one-arrival, all-queue pair gauge, unlike the within-block order factors of [A57](weighted-batch-agent57.md) and [A15](weighted-selective-agent15.md). Ordinary geometric age ramps are the special case w(u,v)=v_v. Adding a symmetric pair function changes only an occupancy gauge.

## 2. Sharp converse for complete survivor-order cancellation

**Theorem.** Let 2≤t≤n−2. Suppose W(q)>0 is defined on every ordered t-tuple of distinct sites and for each set S of t−1 sites and distinct x,y outside S the ratio W(r,y)/W(x,r) is independent of the order r of S. Then
  log W(q)=H(O(q))+sum_(i<j) w(q_i,q_j)
for some function H on t-subsets and pair function w. The antisymmetric differences w(b,a)−w(a,b) are unique. Conversely every such function has the ratio property. The requirement of at least two spare sites cannot in general be reduced to one.

Proof. Put F=log W. For adjacent distinct entries a,b define the difference Delta from exchanging a,b to b,a. If a,b both survive a FIFO shift, applying the ratio hypothesis to the two survivor orders gives exactly the same Delta before and after the shift. The same holds for the reverse of such an edge.

Fix ordered a,b. Represent every queue containing this adjacent block as (L,a,b,R), where L and R are lists of other sites. Put C=R followed by L, an injective word of length r=t−2, and put the cursor between R and L at j=|R|. A forward FIFO shift preserving the pair crosses slot j+1 to the right, replaces its entry (the first of L) by an unused site, and appends that entry on the R side. An inverse shift crosses slot j to the left, replacing its entry (the last of R) by an unused site. These are precisely adjacent cursor crossings with replacement by an unused symbol; all exclude a,b.

The resulting context graph is connected. At a fixed cursor, to replace any chosen slot by a prescribed unused symbol u, reserve u. There is a second unused symbol v. Move the cursor to a boundary of the target slot, crossing each intervening slot by exchanging its entry with the current free buffer v (the displaced entry becomes the buffer). The reserved u is untouched. Cross the target slot with the buffer, then cross back with u. The buffer is free again, so retrace the earlier moves in reverse, restoring all other entries. This realizes an arbitrary one-slot replacement at fixed cursor. Such replacements can correct the set of occupied symbols, and any transposition of two occupied symbols is realized by three replacements through an unused symbol. Hence all injective C at a fixed cursor are connected. Moving the cursor and then making these replacements connects every cursor as well. If r=0 the assertion is immediate. Therefore Delta(a,b) depends only on the ordered pair, not any other site, order, or position.

For a<b set w(a,b)=0 and w(b,a)=Delta(a,b). Because Delta(b,a)=−Delta(a,b), exchanging any adjacent entries changes the pair sum by exactly the change in F: all pairs with other entries are unchanged as sums. Subtract the pair sum from F. Adjacent transpositions generate every ordering of each fixed occupied set, so the difference is a function H of that set. Uniqueness of antisymmetric differences follows from the same adjacent exchange. The converse follows by cancellation in section 1 and H(S∪{y})−H(S∪{x}).

Sharpness: with n=t+1 and t≥3, complete a queue by appending its unique vacant site, and let F be 1 on rotations of (0,1,...,n−1) and 0 otherwise. Every physical shift rotates this complete circular word, so the ratio of exp F is identically 1. But the adjacent exchange of 0,1 in (0,1,2,...,n−2) changes F by −1, whereas in the queue (0,1,3,4,...,n−1) with vacancy 2 the same exchange changes it by 0. No occupancy gauge plus pair sum can have this behavior. This establishes the sharp structural limitation on *scalar exact-cancellation* methods. It does not rule out more general projections, non-exact interval ratios, or vector potentials.

## 3. Exact visible-mask and age-group quotient

Choose visible prefix [0,V), partition it into consecutive nonempty groups of capacities c_1,...,c_k, and collapse the final G=n−V positions into one tail type. A projection records the exact visible occupied mask U, and the chronological group word of length p≤t, including the tail group. Thus within each group the occupied physical positions are known for visible groups but their individual ages are not. Tail geometry is wholly unknown. A state is feasible precisely when the group's word multiplicity equals the mask count for every visible group and the tail count h=p−|U| is in [0,G]. Its layer size is
  sum_(U feasible) p! / (h! product_j |U∩group_j|!).
For G=0 this is exact occupancy plus chronological group membership. Singleton groups recover their exact ages. Use the pair gauge of section 1, with a separate type for every visible site and one common tail type.

For any signed scalar f on projected states, define its lift F(q)=W(q) f(pi(q)). The exact signed robust row is min over all literal q with projection P of T F(q)/W(q). Freeze the p surviving cars, their mask U and their chronological group word. For a full predecessor p=t−1; the removed oldest is added back in front. For a partial predecessor p<t there is no removal. Let h=p−|U|, let y_1<...<y_l be visible holes, and let e_i be the next visible hole minus y_i, using V at the end. Write z_i=B^incoming(y_i) f(P after appending group(y_i) and filling y_i), z_0=0, and z_T for the corresponding tail-newest value (zero if h=G). Here incoming is the sum of pair weights with every survivor type; outgoing is the analogous sum with the deleted type first. Every compatible assignment of actual positions to group ages is feasible.

The frozen signed row is
  C = sum_i e_i z_i + G z_T,
with slope z_l−z_T (use z_l=0 if l=0). If the initial consecutive occupied tail run has length r, every remaining tail preference parks in the tail except the first r, which redirect to the last visible hole or fail. Hence the literal row before division by the gauge is C+r(z_l−z_T). All r=0,...,h are feasible when h<G; when h=G only r=G is feasible. Define E_h(s)=min(0,h s) for h<G and Gs for h=G.

* Partial predecessor: exact robust row C+E_h(z_l−z_T).
* Oldest at a visible hole y_i of the frozen mask: inserting it removes its entire preference interval, redirects to y_(i−1) or failure, and leaves the successors as above after deletion. The correction at r=0 is e_i(z_(i−1)−z_i); if i=l the new slope is z_(i−1)−z_T, otherwise z_l−z_T. Add E_h(new slope) and multiply by B^(−outgoing(y_i)).
* Oldest in the tail: allowed if h<G. The same visible C and slope apply, and the predecessor tail occupancy is h+1, so use E_(h+1)(slope), multiplied by B^(−outgoing(tail)).

Take the minimum over all compatible visible oldest sites if the prepended oldest group is not a singleton. For the tail-oldest group the formula already includes all geometry. The minimum uses a common literal completion, not different geometries per preference. Each choice of the leading run and of hidden age assignments is attainable. Therefore these formulas are equal to the exact whole-row minimum. Replacing the pair gauge by 1 yields an unweighted mask/group refinement of existing group-capacity and visible-tail quotients.

For numerical evaluation with rational B, interval-bound each positive coefficient by rational fixed-point endpoints and multiply with the endpoint that lowers a signed value. The algebraic redirection formula is then exactly the nonnegative multiplicity sum of the same rounded successor values; its subtraction does not introduce an invalid interval subtraction. Floor the common positive division. If f_0(P)≤K g(q)/W(q) and f_(j+1)≤M f_j/d_(j+1), induction yields
  (product_(i≤j) d_i) W(q) f_j(pi(q))/K ≤ T^j g(q).
In particular with g=σ(A−D R) where R is the first vacancy, positivity at the empty queue bounds its successful-prefix mean hazard on the appropriate side. Positive all-state scores propagate under T. For g=±1 and same-sign consecutive vectors, d_(j+1) f_(j+1)≥λ f_j gives a signed exponential growth envelope, using the minimum quotient for positive scores and maximum quotient for negative scores. Full-state-only estimates require a prefix functional; a comparison on all partial/full layers gives an empty-queue anchor directly.

## 4. Validated first implementation and non-separating n=22 bounds

[Exact full occupancy + first-L-site exact ages](../sims/weighted_fifo_agent83.cpp), tested at CI revision 7a7547eec19eb368e952418cc5c8222a651e78fd, [run 49429847411](https://github.com/FlareZ123/sniper/actions/runs/49429847411), literal oracle PASS (840 ordered queues, 205 projected states, mixed signed random scores, exact rational row inequalities, independently enumerated weighted prefix mass). This first model forgets all chronological assignment of sites >=L, but retains their exact occupancy. Its states are counted by sum_b binom(L,b)binom(n−L,t−b)(t)_b. Frozen survivor updates compute the base gap sum once per survivor/known-age record, then redirect each possible oldest. The exact weighted classical prefix masses are bounded by a last-insertion recurrence with directed rational fixed-point intervals: removing y from final O multiplies the preceding mass by d_y(O\{y}) and B^incoming(y); retain only removals consistent with the newest tracked age. Literal independent enumeration in the small oracle checks these intervals.

At n=22,L=2, B=1023/1024, 45 steps, sign + for meter 10 and − for meter 11:
- 14,881,256 meter-10 states, pure ramp amp 12: lower growth 1088408/64566 ≈16.85729 (h45).
- 14,881,256 meter-10 states, amp 24 and adjacent pair bonus 6: lower growth 1726078/100015 ≈17.25819 (h44).
- 22,708,192 meter-11 states, pure ramp amp 12: upper growth 399937758/18717013 ≈21.36761 (h45).
- 22,708,192 meter-11 states, amp 24 and pair bonus 6: upper growth 281558382/13113794 ≈21.47040 (h45).

These deliberately coarse exact signed bounds do **not** separate; they are not counterexamples. A high-site age adversary can preserve an entire contiguous block indefinitely when only two low ages are known. The stronger group-age method in section 3 removes that particular freedom for each group. Its initial native search was committed on ci/agent83 at 07c49aadf5a9f07b55e87116b7975eb360c3aedc and is tracked in [run 49430652821](https://github.com/FlareZ123/sniper/actions/runs/49430652821); numerical results pending at this checkpoint. The first CI dependency failure (missing Boost headers) was corrected by a push, not by dispatch/rerun. No street closure or original-problem count increment.

Next: use the grouped mask/age-set bound with tuned within-group pair potentials and sufficient visible depth; compare exact signs or common growth/prefix envelopes rather than inferring a result from an asymptotic estimate. If the remaining interval overlaps, refine the age grouping or use block-correlated bounds. The converse theorem says searching for non-pair scalar weights with *complete exact* survivor-order cancellation alone cannot supply a stronger class.
