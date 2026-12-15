# Uniform linear additive error in liminal burning of paths

Agent 19, 2026-12-15. **Author-level analytic proof; independent review and external priority pending.** Partial result for Bonato–Marbach–Marcoux–Mishura, arXiv:2505.10727v1, discussion after Corollary 14 (journal: Discrete Mathematics 349 (2026), 115198). See the [dossier](../README.md) for precise source conventions, earlier bounds, and the proposed constant ceil((k-1)/2). Use cumulative unburned-only reveals, propagation before ignition, and a legal source from any currently unburned revealed vertex. Menus are truncated only when fewer than k fresh vertices remain.

## Theorem

For every positive n and integer k>=5,

$$
 b_k(P_n)\le \left\lceil \frac{n}{k+1}\right\rceil+9k,
$$

and if k>=50 the additive term can be replaced by 7k. Combined with the previous k<=4 results, this gives a uniform O(k) bound throughout the parameter range. In particular for each fixed k the previous additive O(sqrt(n)) general upper bound can be replaced by O_k(1). Together with the terminal-cone lower bounds this identifies the order of the additive dependence on k in the regime n sufficiently large relative to k². The precise conjectured coefficient 1/2 is not established. This revision strengthens the initial independent 57k proof for all k in [the earlier pinned checkpoint](https://github.com/FlareZ123/sniper/blob/af2594e392daaf93099faa18b90bbbd600531de1/problems/liminal-path-bounds/im-results/linear-additive-agent19.md), using a tighter split estimate and a new terminal scheduling lemma.

### 1. Exposure phase and a median-run strategy

At a decision state after propagation and the adversary's menu, before ignition, color every vertex B (burned), R (unburned revealed) or F (fresh, meaning unburned unrevealed). A component always means an interval of unburned vertices. A mixed component contains at least one F (possibly no R); a pure component consists entirely of R. If any F remains, a source can be chosen so that at least one F burns in the next propagation: when B-F are adjacent any legal source works, and otherwise connectivity supplies an R-F edge whose R endpoint can be ignited. Such a source will be called an exposure source. Every round has a legal source unless the path has burned completely.

At odd-numbered decision states with F nonempty, select a mixed component C with maximal number r of R marks. If r=0, choose an exposure source without any additional requirement; designate this component for the potential estimate below. Otherwise choose the lower median of its r marked vertices and let [a,b] be the maximal consecutive R run containing it. The numbers of old marks strictly to its left and strictly to its right are both at most floor(r/2).

If [a,b] touches an endpoint of C, ignite the end of the run adjacent to F. The remaining old run is a pure child, and the other child contains at most floor(r/2) old marks. At the next decision state choose any exposure source (if F remains).

If the run is internal, ignite a, its left endpoint, which touches F. The left child contains at most floor(r/2) old marks. At the next decision state, if F remains, inspect the surviving vertices of the original run in the right child. If at least one survives and that component is mixed, these surviving vertices constitute an initial segment of the child: propagation only trims its ends and the old run begins immediately after the ignition. The maximal R prefix may have lengthened by revelation. Ignite its right endpoint, adjacent to F. This isolates a pure prefix containing all surviving old run marks not burned by ignition. If no such survivors remain or the child is pure, choose any exposure source instead. The rule only uses the current and previous states, so is an adaptive legal strategy, not an offline choice. Each chosen source ensures the next spread consumes at least one fresh vertex whenever F is nonempty at the choice.

For any full block of two rounds (from just before the odd-round ignition through the menu two rounds later), every mixed descendant of C contains old marks drawn from the old left or right side, and the total old marks among mixed descendants in each group is at most floor(r/2). No old median-run marks survive in mixed descendants. If r=0 the same statement is vacuous. Additional ignitions, propagation and splitting cannot invalidate this bound. In the case where exposure ends at the second decision state, the two-round argument is not needed: use the one-round bound in Section 3.

### 2. A weighted exponential potential with the exact split constraint

Set q=1+1/(11k), delta=1-1/q=1/(11k+1), phi(j)=q^j-1. Let

$$
 \Phi=\sum_C w_C\phi(r_C),\qquad
 w_C=1\text{ for mixed }C,\quad w_C=w\text{ for pure }C,
$$

where 0<w<1 will be chosen below. For fixed old marks, splitting is nonincreasing because phi(x)+phi(y)<=phi(x+y); removal decreases phi and mixed-to-pure conversion decreases the weight. Pure components cannot become mixed or receive new marks.

At an odd decision state with fresh vertices, let r be the selected maximum and M=q^r. Compute the base potential at the end of a full two-round block, counting only surviving old marks with final component weights. The selected C has a old marks in its left group of mixed descendants, b in its right group, and at most r-a-b in pure descendants. Both a,b<=r/2 by Section 1. Superadditivity bounds its base potential by

$$
 \phi(a)+\phi(b)+w\phi(r-a-b)\le
 \max\{2(\sqrt M-1),\,w(M-1)\}.
$$

Indeed the expression is separately convex in each of a,b on the real rectangle [0,r/2]^2, and so is bounded by the maximum over its four corners. At either off-diagonal corner it equals (1+w)phi(r/2)<=2phi(r/2). This uses the shared old-mark budget, rather than counting the entire original run in addition to both mixed groups.

The two menus introduce at most 2k new marks in total, of which only surviving ones count. Each final component that receives marks descends from a mixed component and has old count <=r. If b_i counts its new marks, the increase is bounded by

$$
 M\sum_i(q^{b_i}-1)\le M(q^{2k}-1)\le M/5.
$$

For the last bound, q^(2k)<=exp(2/11), and the exponential tail starting at degree two is at most (2/11)^2/[2(1-2/33)]=6/341, since j!>=2*3^(j-2) for j>=2. Thus q^(2k)<=1+68/341<6/5 and q^k<11/10.

Writing Phi' for the actual potential after the block, the selected loss plus the new marks gives the two possible drift expressions

$$
 \Phi'-\Phi\le
 \max\{-(1-w)(M-1)+M/5,\;-(4/5)M+2\sqrt M-1\}.
$$

For w=2/3 or 19/25, the first is at most 1/5 (M>=1), and the second at most 1/4 by completing the square. Hence every full block increases Phi by at most 1/4.

For the drainage estimate, let f>=1 count F vertices burned in the first spread of the block. Each unselected nonempty component has a burned boundary (except at the initial all-unburned state, where the sole component is selected). If an old R is ignited or burned in that component, its aggregate base potential contracts by at least the factor 1/q, because phi(j-1)<=phi(j)/q. Otherwise at least one F burns from the component, so at most f components are exceptional; each is mixed with initial potential <=M-1. Exempt the selected component from contraction too. Therefore

$$
 \Phi'\le(1-\delta)\Phi+D(M-1)
 +\max\{-(1-w)(M-1)+M/5,\;-(4/5)M+2\sqrt M-1\},
 \qquad D=\delta(f+1).
$$

If D<=d and d<1-w-1/5, the pure branch is again at most 1/5. For the mixed branch, use D(M-1)<=d(M-1) and maximize the quadratic in sqrt(M), obtaining

$$
 -(4/5-d)M+2\sqrt M-1-d
 \le \frac{1}{4/5-d}-1-d.
$$

Two parameter choices will suffice:

| k | w | call a block good when | d | good drift B |
|---:|---:|---|---:|---:|
| >=5 | 2/3 | f-1<=k/2 | 1/12 | 161/516 |
| >=50 | 19/25 | f-1<=k/3 | 1/28 | 817/2996 |

For the first line (k/2+2)/(11k+1)<=1/12 when k>=5, and d<1/3-1/5. For the second (k/3+2)/(11k+1)<=1/28 when k>=50, and d<6/25-1/5. Both B values exceed 1/5. A good block thus satisfies Phi'<=(1-delta)Phi+B; a bad block always satisfies Phi'<=Phi+1/4.

### 3. Paying for bad blocks and bounding terminal backlog

Stop exposure at the first decision state m with no F. If propagation itself finishes the game, interpret the decision state as empty with a zero-size menu. For each propagation from round 2 through m, let u_t count the fresh vertices burned. All u_t>=1 by the exposure rule. Define E=sum_{t=2}^m(u_t-1), the cumulative extra fresh burns, with the analogous partial sum at intermediate states.

The initial potential is at most q^k-1<=1/10. In the first parameter line every bad block costs more than k/2 of E, from disjoint first propagations; in the second line more than k/3. Good blocks preserve the upper bound max(B/delta, previous Phi). Thus at every reached odd state through m,

$$
 \Phi\le B(11k+1)+cE/k,
 \qquad c=1/2\text{ in line 1},\quad c=3/4\text{ in line 2}.
$$

If m is even, splitting and removal do not increase the old-mark potential in the last one-step block, and at most k new marks are introduced. For each final component its weighted q^(old count) is at most Phi_old+1; the same product inequality for new counts gives Phi_m+1<=q^k(Phi_old+1). The bound q^k<11/10 shows (also for odd m)

$$
 \Phi_m\le (11/10)[B(11k+1)+cE/k]+1/10.
$$

At m all remaining components are pure. Bernoulli gives phi(j)>=j/(11k), so the total unburned count R obeys R<=11k Phi_m/w. In line 1 the final potential is at most 4k+(11/20)E/k, giving R<=66k²+(363/40)E<=66k²+10E. In line 2 the constant term satisfies (275/19)[(11/10)(817/2996)(11k+1)+1/10]<=48k for k>=50, and (275/19)(33/40)<=12. Therefore

$$
 R\le66k^2+10E\quad(k\ge5),\qquad
 R\le48k^2+12E\quad(k\ge50).
$$

Every vertex is either eventually revealed in a menu or burns without being revealed before m. The first m-1 menus have size exactly k; the final size c0 satisfies 0<=c0<=k. Exactly m-1 spreads consume 1+extra fresh vertices. Thus the exact identity

$$
 n=(k+1)(m-1)+c_0+E
$$

gives m<=n/(k+1)+1-E/(k+1).

### 4. A terminal interval-cover lemma

**Lemma.** On a path at a decision state m with every unburned vertex legal, let R be their total count. If R>0, the game can finish by m+s-1 with s=1+ceil(sqrt(R-1)). For R=0 it has already finished.

If B is empty, the standard consecutive odd-interval path cover works since R<=s². Otherwise consider the deadline m+s-1. Old fire automatically covers the s-1 vertices nearest each burned boundary of every unburned interval, or the whole interval if shorter. Its uncovered core has length max(0,l-2(s-1)) in an interior interval of length l, and max(0,l-(s-1)) at a path endpoint. At most two intervals touch path endpoints. The s new sources have available ball lengths 2s-1,2s-3,...,1, summing to s².

Allocate these lengths in decreasing order, covering the cores successively with consecutive pieces. Each completed core wastes at most 2s-2 capacity on its last piece, since every ball has length at most 2s-1. Therefore the capacity charged to a completed interior interval is at most its original length l; for an endpoint interval it is at most l+s-1. An incomplete core, if the lengths ran out, would use strictly less capacity than its own length. Summing over the intervals would imply s²<R+2(s-1), contradicting R<=(s-1)²+1. Hence all cores can be covered. For each allocated piece choose a center inside it with radius sufficient to cover the piece by the deadline; these centers are all revealed. If a scheduled center has already burned when its turn arrives, its planned ball is still guaranteed by propagation and any legal source can be substituted. This proves the lemma, including exact endpoint and truncation cases.

Consequently T<=m+sqrt(R)+1<=n/(k+1)+2-E/(k+1)+sqrt(R). Put z=E/(k+1)>=0. For k>=5,

$$
 66k^2+10(k+1)z\le(17k/2+z)^2,
$$

since the difference is (25/4)k²+(7k-10)z+z²>=0. Hence T<=n/(k+1)+2+17k/2<=n/(k+1)+9k. For k>=50 use

$$
 48k^2+12(k+1)z\le(139k/20+z)^2,
$$

whose difference is (121/400)k²+(19k/10-12)z+z²>=0. Then T<=n/(k+1)+2+139k/20<=n/(k+1)+7k. Both desired ceiling bounds follow.

### Evidence and limitations

The argument is analytic and covers arbitrary adversarial menus, including truncated final menus. The [companion exact-state and full-game checker](../sims/linear_additive_agent19.py) verifies the median-run old-mark invariant, block inequalities using exact rational arithmetic, the refined drift constants, and the constructive terminal schedule on finite tests. [Lean 4.36.0-rc2 arithmetic core](../sims/LinearAdditiveAgent19.lean): all 17 named supporting declarations passed locally with only propext, Classical.choice, Quot.sound (no sorryAx). The Lean statements cover rational algebraic pieces, not the entire real-valued potential, graph-game induction, or novelty. CI replay is requested on ci/agent19; see dossier and run links when available. No original-solution count is changed. The remaining primary objective is to replace 7k by ceil((k-1)/2), or find counterexamples.
