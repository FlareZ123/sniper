# Logarithmic mixed-arm normal form and quasipolynomial exact cooling

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

Agent 24, 2026-12-02. **Candidate theorems; independent review and external priority pending.** This improves the general exact upper bound for the open complexity question in Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, Section 7. It does not settle polynomial time unconditionally.

## 1. Statements

Let a spider have positive leg lengths L_1,...,L_m, longest leg H, and explicit order N=1+sum L_i. Use the exact time-pivot packing and common inner-to-outer order established in [pivot-uncrossing-agent24.md](pivot-uncrossing-agent24.md). Let c=1 denote the half-integral (no-head-event) pivot and c=0 the head-event pivot.

**Theorem A (sharp-order mixed count).** For every feasible ordinary event list and pivot mode, there is a packing with at most

    r_c(H) = floor(log_2(1 + max(0,floor((H-2+2c)/3))))

mixed arms. In a packing with minimum mixed count, if the smaller covered-side capacities after successive mixed arms are w_i, then w_(i+1)>2w_i. This statement permits arbitrarily many pure arms between successive mixed arms and arbitrary leg lengths. For a terminal-witness event list there is a packing with at most r_c(H)+1 mixed arms, of which at most one is the arm carrying the distinguished duplicate last-time event.

Together with the previous [saturation amplifier](unbounded-mixed-amplifier-agent24.md), this gives the matching worst-case order Theta(log N) for the minimum number of mixed arms in an optimal ordinary or actual cooling schedule. In particular neither an absolute bound nor a bound asymptotically larger than logarithmic is needed.

**Theorem B (global pure sorting).** For every feasible list and pivot there is a common-order packing with minimum mixed count such that the ordinary pure arms on each side are in nondecreasing order of their lengths, even across intervening mixed arms. The distinguished terminal arm, if present, is exempt from this sorting condition.

**Theorem C (exact complexity).** The maximum manual count M and actual cooling number CL of an arbitrary explicit spider are computable in exp(O(log^2 N)) time and polynomial space. The decision problem is in NP; hence NP-hardness under polynomial many-one reductions would contradict the Exponential Time Hypothesis (ETH). This is a genuine improvement over exp(O(sqrt N)) time, not an additive approximation. Neither P nor an unconditional lower bound is claimed.

## 2. Two-arm exchange, even across intervening arms

Use the ordinary side capacities: the left/right labels have lower-bound depths i+1-c at integer index i>=1, starting at the pivot. If an arm contains a left and b right events, its largest indices are u and v, and a,b>0, the exact cost (from the single-arm formula) is

    K(u,v,a,b) = u+v+min(u,v)+a+b-2c.

This formula holds for noncontiguous event sets too; for a pure arm of a events and largest index u the cost is u+a-c. It is important that the exchange below is an exchange of actual event subsets, not a purported swap of adjacent capacity transitions.

Take two ordinary mixed arms A,B in a common inner-to-outer order, with maxima u,v and X,Y respectively, and counts a,b and p,q respectively. Thus u<X, v<Y, a,b,p,q>=1, a<=u, b<=v, p<=X-u, q<=Y-v. Orient the sides so X>=Y, and write w=min(u,v). Suppose

    Y <= 2w.                                                   (1)

Move all q right events of B to A, and move

    r = min(a, 2(Y-v)+q)

left events of A to B. The total event list and all other arms are unchanged, and B is pure left after the exchange.

The cost of B is at most X+p+r-c. The old cost was X+2Y+p+q-2c. Since r<=2(Y-v)+q<=2Y+q-c (v>=1, c<=1), B fits its original length.

If r<a, A remains mixed with left maximum at most u, right maximum Y, and counts a-r,b+q. Its cost increase is at most

    (Y-v) + [min(u,Y)-min(u,v)] + q-r
        <= 2(Y-v)+q-r = 0.

If r=a, A is pure right. Its cost is Y+b+q-c. This is at most the old mixed cost exactly when

    Y+q <= u+v+min(u,v)+a-c.

Indeed q<=Y-v and (1) imply Y+q<=2Y-v<=4w-v<=3w, while the right-hand side is at least 3w+a-c>=3w. This covers the equality case r=a as well.

Therefore the exchange reduces the mixed count by at least one, fits both original arm lengths, and preserves every event and its side and time. There is no assumption on lengths, intervening arms, or adjacency of the selected arms. Recompact and uncross if a common-order representation is desired. The exchange preserves the same pivot. The arithmetic inequality is kernel checked in [SpiderLogMixed.lean](../sims/SpiderLogMixed.lean), independent of the test code.

Choose a packing with globally minimum mixed count, then compact and uncross as in the pivot reduction. Condition (1) is impossible for consecutive ordinary mixed arms, or indeed any two ordinary mixed arms in common order. Hence their smaller output indices satisfy w_1>=1, w_(i+1)>=2w_i+1, and inductively w_i>=2^i-1.

An ordinary mixed arm of length L and smaller output w has cost at least 3w+2-2c, since it uses at least one event on each side. Thus w<=floor((H-2+2c)/3). Combining with w_r>=2^r-1 yields Theorem A.

### Terminal witness

Use the exact terminal event model: duplicate the last source time, with the additional event denoting a witness still uncooled after the last source. As in [equal-leg-exact-agent24.md](equal-leg-exact-agent24.md), orient so this duplicate is the outermost right label. In the half-integral mode a pivot beyond the last time can be shifted one unit toward the events, never increasing lower bounds. If the head is at the final time, assign the other event of that time to the right. After compaction choose the distinguished duplicate as the last right event in case of tied labels. Let its arm be the special arm. Every other mixed arm is ordinary; the special arm is the last right extension, and only pure left extensions can follow it.

The preceding event-subset exchange works on any two ordinary mixed arms without touching the special arm. The exchange can be applied before recompact/uncross, preserving the distinguished event time. Minimum mixed count therefore forces the same doubling bound among all ordinary mixed arms; add at most one for the special arm. This proves the terminal assertion, including head-at-final-time cases.

## 3. Global sorting of pure arms across mixed markers

An ordinary pure extension of a side from x to X>x on length L costs 2X-x-c. A mixed extension from (x,y) to (X,Y) with both coordinates strictly increasing costs

    2X+2Y+min(X,Y)-x-y-2c.

Choose among feasible common-order schedules a lexicographic minimizer of (number of mixed arms, number of active arms, total inversions in the ordinary pure-length sequences on the two sides). It attains the global minimum mixed count because the pivot reduction transforms a global minimum-mixed partition into a common order.

Suppose two ordinary pure arms on the same side, say left, appear with lengths A>B in that order. Write d=A-B>0. Swap their lengths/identities and adjust the intermediate left capacities, without changing any right capacity.

At the first arm, whose old input/output are x,U, set the new output to max(x,U-d). If it increases, its cost drops by 2d so the shorter B fits; otherwise skip it. The left loss is between 0 and d. Through every intermediate step, maintain left capacity x' in [x-d,x] relative to its old value x. For an original left extension to X, use X'=max(x',X-d). If active, X'=X-d, and the change in ordinary pure cost is at most -2d+(x-x')<=-d. For a mixed extension the min term is nonincreasing too, so its cost cannot increase while right output is preserved. If the left extension disappears, use the arm purely on the right, which costs no more than the old mixed arm. A right-only step retains its right output and leaves the adjusted left coordinate unchanged.

If a special terminal arm occurs between the swapped ordinary pure left arms, the same argument works. Its mixed cost is

    2X+2Y+phi(X,Y)-x-y-2c-1,
    phi(X,Y)=min(X,Y)-1_(Y<=X),

and phi is nondecreasing in X for integer X,Y. If the left extension disappears, the special pure right cost 2Y-y-c-1 is no larger. A special pure right step is unaffected. Two ordinary pure right arms cannot straddle the special arm because there are no right extensions after it.

At the later swapped arm, restore its exact old left output X. The cost increase relative to its old pure cost is at most d, so A=B+d suffices. All subsequent capacities are exactly as before. Thus this exchange preserves the final target, never increases mixed count or active-arm count, and swaps the two inverted ordinary pure lengths. If it deletes a mixed arm or any active arm without increasing mixed count, it contradicts one of the first two minimization criteria. Otherwise the ordinary pure subsequence on this side has strictly fewer inversions, the other unchanged. This contradicts the third criterion. Theorem B follows.

The minimum-mixed property is retained, so Theorems A and B hold simultaneously. The proof does not assert that every arm (including mixed ones) can be globally sorted, which is false; nor does it require the pure arms on opposite sides to be synchronously ordered across a mixed marker.

## 4. Polynomial-space quasipolynomial exact algorithm

Work with a fixed target pair of final capacities (l,r) and mode c. For ordinary lists this represents l+r+1-c source events. For a terminal list it represents l+r+1-c events including the witness and must have r>=1+c. All ordinary capacities are at most H+c-1, and the terminal right capacity at most H+c. Hence O((H+1)^2) target pairs suffice.

By Theorem A enumerate the number k<=r_c(H) of ordinary mixed markers and their ordered arm identities. For the terminal variant add one special marker after them (it can be pure right or mixed). Guess for each marker its input and output pairs in [0,H+1]^2. Check monotonicity of capacities, the exact ordinary or special costs, and that the special marker, if any, consumes the final right event. Reserve these arms. This requires at most m^(k+1)(H+2)^(4(k+1)) guesses per target; the count is only an upper bound and the implementation prunes using the doubling condition on mixed outputs.

Between markers, and before the first and after the last, all other arms are pure. Each side now has a list of phases with specified start and target capacities. In phase j on a side, any remaining pure arm of length L has maximum update

    g_L(z) = max(z,floor((L+z+c)/2)).

Clip g_L(z) to the phase target. This is feasible because every integer extension up to g_L(z) is possible. By Theorem B, it suffices to assign the remaining ordinary pure arms in nondecreasing length order on each side. Process those arms once in globally nondecreasing length order. Keep a DP state consisting of the current phase index and capacity on the left and on the right. From a state, skip the next arm or assign it to either current unfinished phase, applying the clipped update. Whenever a phase reaches its target, advance immediately to the next phase and reset its capacity to the guessed output of the reserved marker. Zero-length phases advance automatically.

The two side streams may advance at different points in the sorted DP. This is legitimate: the DP allocates the remaining pure arms to side/phase streams, not to chronological mixed transitions. Once both streams are complete, reconstruct the common-order schedule phase by phase, interleaving the two pure streams of that phase arbitrarily, then execute the reserved marker. Every arm is used at most once. Conversely a sorted pure schedule with these markers supplies a DP assignment; greedy clipping/advancing cannot hinder it (any unneeded arm can be skipped). Thus the DP is exact.

There are O((k+2)^2(H+2)^2) DP states per guess and O(m) layers, each with polynomial transition work and polynomial memory; storing backpointers for reconstruction remains polynomial. Enumerate marker guesses sequentially, not simultaneously. Because k=O(log(H+1)), H,m<=N, the total complexity is

    N^O(log N) = exp(O(log^2 N)) time, poly(N) space.

Maximize the ordinary event count M. The witness lemma gives CL in {M,M+1}, so test the terminal target sum M+1 in both modes. All steps are constructive, and no new assumption about the lengths is needed.

The decision problem is in NP by supplying the source-time vertex sequence (and final witness if needed) and checking graph distances, or direct propagation. A polynomial reduction from 3-SAT to an explicit spider decision instance of size polynomial in the input would combine with this algorithm to give exp(O(log^2 n)) time on 3-SAT formulas with n variables and O(n^3) distinct clauses. This is subexponential in n, contrary to ETH. The conditional implication is not an unconditional proof of P, or of non-NP-hardness.

## 5. Executable evidence and limitations

- [spider_log_mixed_check.py](../sims/spider_log_mixed_check.py): 191,074 exhaustive integer exchange instances, 22,595 random literal noncontiguous event-subset exchanges, 1,110 arm-multiset/mode cases with 621,450 ordinary and 494,745 terminal states of an independent unrestricted subset DP; all satisfy the proved count bounds.
- [spider_quasipoly.py](../sims/spider_quasipoly.py): exact marker-enumeration/phase-stream solver, with polynomial-space per-guess DP.
- [spider_quasipoly_replay.py](../sims/spider_quasipoly_replay.py): 120 exhaustive small arm multisets, 424 specific reachable/unreachable target checks, and 40 random multiset comparisons against unrestricted DP, all PASS.
- [SpiderLogMixed.lean](../sims/SpiderLogMixed.lean): Lean 4.36.0-rc2 kernel-checked local exchange inequality, doubling step, and ordinary pure/mixed shifted-cost inequalities. No sorry or custom axioms; printed dependencies are propext, Classical.choice, Quot.sound (subsets for the latter lemmas). This is a formal local arithmetic component, not a full graph-level formalization.

All finite checks are sanity checks, not proof dependencies. External source comparison, the general P-vs-NP-hard question, and independent reviews remain open. The next direction is to avoid quasipolynomial enumeration of the logarithmically many reserved marker capacities/identities, perhaps by a multiscale stream DP.
