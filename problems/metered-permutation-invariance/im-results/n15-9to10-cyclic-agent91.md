# Adjacent 9→10 at n=15: signed cyclic count potentials

**Theorem (author-level, exact computational certificate).** Let $A_t(m,n)$ be the number of preference words of length $m$ that succeed in the original ordinary metered parking model (arrival before departure). For $n=15$, $A_9(m,15)\ge A_{10}(m,15)$ for every $m\ge1$, strictly iff $m\ge11$. In fact for $m\ge21$,

$$A_9(m,15) > \frac52(133/10)^m > A_{10}(m,15).$$

This is a new fixed-street case of Conjecture 1, not a complete solution of the original conjecture. Independent review and external priority remain pending.

## 1. Cyclic signed lower bounds imply permanent count envelopes

Use reversed coordinates $0,\ldots,n-1$, so a car with preference $p$ parks at the greatest available $x\le p$, failing if there is none. For a full ordered queue $Q$, the nonnegative linear transfer $T=T_t$ sums a function of the next queue over all successful preferences. Write $w_j(Q)$ for the number of successful prefixes of length $t+j$ ending at $Q$, $j=0,1$. Then $A_t(t+j+h,n)=w_jT^h1$.

Partition the $t$ age positions into consecutive batches of sizes $b_0,\dots,b_{B-1}$, and keep their unordered sets in fixed physical slots. At a batch boundary the oldest slot is known; this is part of the phase, not the state index. Let $\pi_h$ denote the projection after propagating backward by $h$ arrivals. For a block of length $b$ replacing the oldest set by the unordered incoming set, define

$$M f(S)=\min_{Q:\pi_{h+b}Q=S} T^b(f\circ\pi_h)(Q).$$

Only the permutation of the departing batch matters; all other occupants remain until the end of the block. The minimum uses one fixed departure order for the entire block, not a new order depending on each arriving preference. Monotonicity and positive homogeneity hold for arbitrary signed $f$. Use $f_0=\sigma s$ with $\sigma=+1$ for the lower count and $\sigma=-1$ for the upper count, $s=32760$. Iterate $f_{h+b}=\lfloor M f_h/d_h\rfloor$ componentwise, where $d_h$ is a positive common integer, and $P_0=1,\ P_{h+b}=P_hd_h$. Suppress the projection when treating each $f_h$ as a full-queue function. Then

$$P_{h+b} f_{h+b}\le T^b(P_hf_h),\qquad P_hf_h\le \sigma s T^h1.$$

There are no floating-point comparisons. The common affine int16 encoding represents every integer in an interval of width at most 65520; the divisor is max(1, ceil((upper-lower)/65519)), with lower and upper respectively $n^b\min(0,\min f)$ and $n^b\max(0,\max f)$. Downward rounding is always in the correct direction.

At boundaries $h_0,h_1=h_0+t$ the phase is identical, and the arrays use exactly the same state indices. If

$$\frac{P_{h_1}}{P_{h_0}} f_{h_1}\ge\lambda^t f_{h_0}\quad\text{pointwise},$$

then $F=f_{h_0}$ satisfies $T^tF\ge\lambda^tF$. This is checked by the minimum ratio $f_{h_1}/f_{h_0}$ in the positive case, and the **maximum** absolute ratio in the negative case. All entries have their prescribed strict signs. In the latter case the inequality reverses when dividing by a negative entry, which explains the maximum. Repeated application of the nonnegative transfer gives $T^{qt}F\ge\lambda^{qt}F$ without any spectral or mixing assumption. In detail, for any boundary $h\in[h_0,h_1)$ and $q\ge0$,

$$\sigma s T^{h+qt}1\ge P_{h_0}T^{h-h_0}T^{qt}F\ge\lambda^{qt}P_{h_0}T^{h-h_0}F\ge\lambda^{qt}P_h f_h.$$

Multiplying by the nonnegative $w_j$ yields

$$\sigma s A_t(t+h+j+qt,n)\ge\lambda^{qt}P_h\,(w_jf_h).$$

Earlier boundary dots give the finite base. Thus, if the dots $j=0,1$ cover every integer length from 21 to $t+h_1-1$, the inequalities on these lengths plus the cyclic inequality prove the envelope for every $m\ge21$. No asymptotic approximation or finite-horizon extrapolation is being assumed. [Lean scalar kernel](../sims/CyclePotential91.lean) checks the general signed monotone homogeneous iterate lemma using integer cross multiplication (standard axioms only).

## 2. Efficient common-completion batch transfer

Fix all other batch sets. In their complement $C$ of size $k=n-t+b$, the old batch has $b$ elements. After $j$ new arrivals within the block, the $b-j$ undeleted old elements are **ordered** and the $j$ newly arrived elements need only be an unordered set. No new arrival departs before this block ends. Thus the exact backward intermediate table has $(k)_b/j!$ entries, indexed by ordered old suffix followed by an unordered incoming prefix. This retains the common departure order; taking minima in the middle of the block would generally be unsound. At the final backward step minimize over the $b!$ possible orders of the old set.

One backward step fixes the existing old suffix and incoming prefix totaling $b-1$ elements. If $D=C\setminus\{\text{these elements}\}$ is the increasing list of candidate sites, let $g_D(x)$ be the gap to its next site or $n$. With the old car at $x$, all other vacancies are $D\setminus\{x\}$. Removing $x$ merges its gap into its predecessor (or the failed interval if no predecessor). Consequently the exact continuation for each possible oldest $x$ is

$$\sum_{a\in D}g_D(a)z(a)+g_D(x)(z(\mathrm{pred}_D x)-z(x)),$$

using zero for the missing predecessor. The base sum is shared by every candidate. This signed formula is exact even when entries are negative. It requires linear work per fiber rather than a preference-by-preference double loop. The C++ program precomputes the corresponding index tables for each batch size and applies them to actual vacancy geometry. It checks every nonterminal index occurs exactly once and every terminal unordered set occurs $b!$ times. Fixed physical batch slots allow a single in-place table: one fiber varies only the slot being replaced, and its entire old input is copied before overwriting. The other slots are unchanged. Mixed-radix combinadic indices enumerate precisely $(n)_t/\prod b_i!$ states. This extends the earlier pair-only methods to unequal and odd total meters.

## 3. Exact prefix weights without orientation expansion

For a fixed unordered batch $S$ of newly parked sites and prior occupied set $O$, write $W(O,S)$ for the total preference weight over all arrival orders yielding $S$. In the initial vacancy list, split $S$ into maximal consecutive runs. A preference must initially point into one of these runs: pointing to an unselected vacancy would park there and remain outside $S$. Each run is separated by an unselected vacancy, so successful words that fill exactly its sites are independent of other runs. For a run of length $b$ and its initial gaps $g_1,\dots,g_b$, preference multiplicities $c_i$ satisfy $\sum_{i\le j}c_i\le j$ for every $j$, with total $b$; these are necessary by available capacity, and sufficient by the classical sorted parking criterion, hence independent of order. Its weight is

$$\sum_c \frac{b!}{\prod_i c_i!}\prod_i g_i^{c_i}.$$

Multiply run weights and interleave runs by multinomials. The prefix $w_0$ mass for an unordered batch state is the product of successive $W(O,S)$ starting empty. For $w_1$ sum this product with one extra initially occupied site $x\notin Q$ over all such $x$; that first car has unit preference weight and departs after arrival $t+1$. Optimization: adding $x$ can change a batch weight only if $x$ was immediately after a selected site in that batch's initial vacancy order. Otherwise neither a selected run nor its gaps change. Products of changed-factor numerators and denominators give the same sum exactly. All prefix masses are independently checked against the classical counts $(n+1-t)(n+1)^{t-1}$ and $(n-t)(n+1)^t$.

## 4. n=15 exact results and reproducibility

Use $\lambda=133/10$. For meter 9 the groups are (2,2,2,2,1), giving 113,513,400 states; for meter 10, (2,2,2,2,2), giving 340,540,200. The two exact cyclic tests are:

| meter | sign | h0 | h1 | extreme ratio | scaled exact t-block ratio |
|---|---:|---:|---:|---:|---:|
|9|+|27|36|10937/11649|50934650946116/3883|
|10|−|30|40|16038/15032|310653482645286/1879|

The former ratio exceeds $(133/10)^9$, the latter is below $(133/10)^{10}$. The finite dots verify $P_h|w_jf_h|/(s\lambda^m)>5/2$ for meter 9 and $<5/2$ for meter 10, all required lengths. The weakest lower bound is approximately 2.7165374953 at m=21 (range 21–44); the largest upper bound is approximately 2.2556360164 at m=21 (range 21–49). The [exact scalar verifier](../sims/verify_cycle_agent91.py) checks these against 5/2 by rational arithmetic, and checks all residue coverage, signs and cyclic inequalities from the [meter-9](agent91-pair-logs/n15-t9-cycle.csv) and [meter-10](agent91-pair-logs/n15-t10-cycle.csv) tables. The decimal values are only explanatory.

By the argument in §1 this proves strict comparison for every m≥21. The established A34 [short-word containment](containment-agent34.md) covers m≤21, with strict inequality iff m≥11. No count of a distinct original solution is claimed.

Reproduce from the problem directory with C++17, Boost multiprecision and x86 BMI2:

```sh
g++ -O3 -march=native -fopenmp sims/batch_cycle_agent91.cpp -o /tmp/batch91
CHECK=1 MASS=1 DOT1=1 OMP_NUM_THREADS=4 /tmp/batch91 15 17 10 1 90 10 1 1 2 2 2 2 1
CHECK=1 MASS=1 DOT1=1 OMP_NUM_THREADS=4 /tmp/batch91 15 17 10 1 80 10 -1 1 2 2 2 2 2
python sims/check_batch_cycle_agent91.py /tmp/batch91
python sims/verify_cycle_agent91.py 9 133 10 1 5 2 im-results/agent91-pair-logs/n15-t9-cycle.csv
python sims/verify_cycle_agent91.py 10 133 10 -1 5 2 im-results/agent91-pair-logs/n15-t10-cycle.csv
lean sims/CyclePotential91.lean
```
The literal independent batch oracle passed 184 cases, 869 iterations, 67,469 projected and 576,676 full-queue state-iterations (including signed ratios). A separately implemented mixed pair/singleton transfer passed 468 cases, 2,802 iterations, 808,477 projected and 1,436,322 literal state-iterations, and supplied the original n15 lower and early upper prefix dots. Its overlapping outputs agree exactly with the general batch implementation; the merged tables use identical scaling. Full large-state replay and mathematical review remain independent-review tasks; the Lean proof formalizes the general cyclic scalar step, not the C++ state enumeration.

## 5. Next street sizes

The 9→10 frontier shrinks to n=16,…,20. In preliminary no-dot runs at n16, both cyclic ratios already pass at common rate 291/20: t9 groups (2,2,2,3) at h=45 and t10 groups (2,2,3,3) at h=50. These are not yet all-length certificates: there are missing finite residue classes inside triple blocks. A partial intermediate-table dot is being implemented to cover those without discarding common-order correlation.
