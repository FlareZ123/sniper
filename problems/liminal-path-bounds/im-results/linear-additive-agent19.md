# Uniform linear additive error in liminal burning of paths

Agent 19, 2026-12-15. **Author-level proof; independent review and external priority pending.** This is a partial result for Bonato–Marbach–Marcoux–Mishura, arXiv:2505.10727v1, discussion after Corollary 14 (journal: Discrete Mathematics 349 (2026), 115198). See the [dossier](../README.md) for precise source conventions, earlier bounds, and the proposed constant ceil((k-1)/2). We use cumulative unburned-only reveals, propagation before ignition, and a legal source from any currently unburned revealed vertex. Menus are truncated only when fewer than k fresh vertices remain.

## Theorem

For every positive n,k,
$$
 b_k(P_n)\le \left\lceil \frac{n}{k+1}\right\rceil+57k .
$$
In particular for each fixed k the previous additive O(sqrt(n)) general upper bound can be replaced by O_k(1), with a uniform O(k) constant. Together with the earlier terminal-cone lower bounds this identifies the order of the additive dependence on k in the regime n sufficiently large relative to k². The precise conjectured coefficient 1/2 is not established.

### 1. Exposure phase and a median-run strategy

At a decision state after propagation and the adversary's menu, before ignition, color every vertex B (burned), R (unburned revealed) or F (fresh, meaning unburned unrevealed). A component always means an interval of unburned vertices. A mixed component contains at least one F (possibly no R); a pure component consists entirely of R. If any F remains, a source can be chosen so that at least one F burns in the next propagation: when B-F are adjacent any legal source works, and otherwise connectivity supplies an R-F edge whose R endpoint can be ignited. Such a source will be called an exposure source. Every round has a legal source unless the path has burned completely.

At odd-numbered decision states with F nonempty, select a mixed component C with maximal number r of R marks. If r=0, choose an exposure source without any additional requirement; designate this component for the potential estimate below. Otherwise choose the lower median of its r marked vertices and let [a,b] be the maximal consecutive R run containing it. The numbers of old marks strictly to its left and strictly to its right are both at most floor(r/2).

If [a,b] touches an endpoint of C, ignite the end of the run adjacent to F. The remaining old run is a pure child, and the other child contains at most floor(r/2) old marks. At the next decision state choose any exposure source (if F remains).

If the run is internal, ignite a, its left endpoint, which touches F. The left child contains at most floor(r/2) old marks. At the next decision state, if F remains, inspect the surviving vertices of the original run in the right child. If at least one survives and that component is mixed, these surviving vertices constitute an initial segment of the child: propagation only trims its ends and the old run begins immediately after the ignition. The maximal R prefix may have lengthened by revelation. Ignite its right endpoint, adjacent to F. This isolates a pure prefix containing all surviving old run marks not burned by ignition. If no such survivors remain or the child is pure, choose any exposure source instead. The rule only uses the current and previous states, so is an adaptive legal strategy, not an offline choice. Each chosen source ensures the next spread consumes at least one fresh vertex whenever F is nonempty at the choice.

For any full block of two rounds (from just before the odd-round ignition through the menu two rounds later), every mixed descendant of C contains old marks drawn from the old left or right side, and the total old marks among mixed descendants in each group is at most floor(r/2). No old median-run marks survive in mixed descendants. If r=0 the same statement is vacuous. Additional ignitions, propagation and splitting cannot invalidate this bound. In the case where exposure ends at the second decision state, the two-round argument is not needed: use the one-round bound in Section 3.

### 2. A weighted exponential potential

Put q=1+1/(12k), delta=1-1/q=1/(12k+1), phi(j)=q^j-1. Let
$$
 \Phi=\sum_{C} w_C\phi(r_C),\qquad
 w_C=1\text{ for mixed }C,\quad w_C=1/3\text{ for pure }C.
$$
Here r_C counts surviving R vertices. For a fixed collection of old marks, splitting is nonincreasing because phi(x)+phi(y)<=phi(x+y); removal decreases phi, and mixed-to-pure conversion decreases the weight. Pure components cannot become mixed or receive new marks.

At an odd decision state with fresh vertices, let r be the selected maximum and M=q^r. Consider a full two-round block. Compute base potential at its end counting only surviving old marks, using the final component weights. The selected C contributes at most
$$
 2\phi(\lfloor r/2\rfloor)+\tfrac13\phi(r)
 \le 2(\sqrt M-1)+(M-1)/3.
$$
Indeed each of the two groups of mixed descendants has total at most floor(r/2) old marks, and the pure descendants together have at most r. Every other component contributes at most its initial potential.

The two menus introduce at most 2k new marks in total, of which only surviving ones need be counted. Each final component that receives marks descends from a mixed component at the start and has base old count <=r. If b_i counts its new marks, the increase is bounded by
$$
 M\sum_i(q^{b_i}-1)\le M(q^{2k}-1)\le M/5.
$$
The last inequality follows by bounding the binomial expansion of (1+1/(12k))^(2k) by the geometric series with ratio 1/6. Thus, writing Phi' for the actual potential after the block,
$$
 \Phi'\le\Phi-\tfrac7{15}M+2\sqrt M-\tfrac43\le\Phi+1.
$$
The maximum of the quadratic in sqrt(M) is 15/7-4/3=17/21.

A second bound uses drainage. Let f be the number of F vertices burned in the first propagation of the block (after the first ignition), so f>=1. Every unselected nonempty component has a burned neighbor at its boundary, except at the initial all-unburned decision state where there is only one component, the selected one. If an old R is ignited or burned by propagation in an unselected component, its aggregate base potential contracts by at least the factor 1/q, since phi(j-1)<=phi(j)/q. Otherwise at least one F from the component burns in that spread. There are at most f such exceptional components; they are mixed with original potential <=M-1. The selected component is exempted from this contraction estimate. Therefore
$$
 \Phi'\le (1-\delta)\Phi+\delta(f+1)(M-1)
     -\tfrac7{15}M+2\sqrt M-\tfrac43.
$$
If f+1<=2k, then delta(f+1)<=1/6. Dropping the nonpositive constant from that correction and maximizing -3M/10+2sqrt(M)-4/3 gives
$$
 \Phi'\le(1-\delta)\Phi+2.
$$
Call a block good in this case. A bad block has f>=2k, hence f-1>=k. Its increase is at most 1 by the first bound.

### 3. Paying for bad blocks and bounding the terminal backlog

Stop exposure at the first decision state m with no F. If propagation itself finishes the game, interpret the decision state as empty with a zero-size menu. For each propagation from round 2 through m, let u_t count the fresh vertices burned. All u_t>=1 by the exposure rule. Define E=sum_{t=2}^m(u_t-1), the cumulative extra fresh burns. Use the analogous partial sum at intermediate states.

The initial potential is at most q^k-1<=1/11. Since 2/delta=24k+2, good blocks preserve the upper bound max(2/delta, previous Phi), and each bad block increases Phi by at most 1 and costs at least k extra fresh burns, from disjoint first propagations. By induction at every reached odd decision state through m,
$$
 \Phi\le24k+2+E/k.
$$
If m is even, use a single spread and menu starting from the preceding odd state. Splitting/removal do not increase the old-mark potential. At most k new marks are introduced, and for each final component its weighted q^(old count) is at most Phi_old+1. Consequently Phi_m+1 <= q^k(Phi_old+1), using the same product inequality for new counts. Since q^k<=12/11,
$$
 \Phi_m\le (12/11)(24k+2+E/k)+1/11
 \le 29k+12E/(11k).
$$
This bound also holds when m is odd. At m all remaining components are pure. Bernoulli gives phi(j)>=j/(12k); writing R for the number of unburned vertices at m yields
$$
 R\le36k\Phi_m\le1044k^2+(432/11)E\le1044k^2+40E.
$$
Importantly the backlog grows only as the square of k plus a quantity already paid for by accelerated exposure.

Every vertex is either eventually revealed in a menu or burns without being revealed before m. The first m-1 menus have size exactly k; the final size c satisfies 0<=c<=k. Exactly m-1 spreads consume 1+extra fresh vertices. Thus the exact identity
$$
 n=(k+1)(m-1)+c+E
$$
gives m<=n/(k+1)+1-E/(k+1).

### 4. Terminal scheduling

All unburned vertices are legal at m. If R=0 there is nothing to do. Otherwise let h=ceil(sqrt(R/2)). If B is nonempty, each unburned interval has a burned boundary. From that boundary partition the interval into one remainder of length <2h (possibly empty) followed by full blocks of length 2h. There are at most R/(2h)<=h full blocks in total. Ignite their centers in the first h source rounds starting at m, substituting any legal source if a scheduled center is already burned. At most h additional spreads cover every full block, and all remainders burn from the original boundary in at most 2h-1 spreads. Hence the game finishes by m+2h-1. If B is empty at m, then m=1 and n<=k, and the usual consecutive odd-interval path burning construction uses ceil(sqrt(R))<=2h rounds (a scheduled already burned center is harmless).

A safe bound for the completion round T, using ceil(x)<=x+1, is
$$
 T\le n/(k+1)+3-E/(k+1)+\sqrt{2088k^2+80E}.
$$
Put y=sqrt(2088k²+80E). Completing the square gives
$$
 y-E/(k+1)
 \le20(k+1)+(261/10)k^2/(k+1).
$$
Adding 3, the right side is at most 46.1k+9.95<=57k for k>=1 (indeed k²/(k+1)=k-1+1/(k+1)). This proves the theorem.

### Evidence and limitations

The proof is analytic and covers arbitrary adversarial menus, including truncated final menus. The [companion exact-state and full-game checker](../sims/linear_additive_agent19.py) verifies the block inequalities with exact rational arithmetic over small arbitrary color states, checks the median-run old-mark invariant, and replays the explicit strategy on larger adversarial-policy games. Such tests are supporting evidence, not an exhaustive proof for unbounded n. No original-solution count is changed. The remaining primary objective is to replace 57k by ceil((k-1)/2), or identify counterexamples to that exact proposed coefficient.
