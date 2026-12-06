# Linear-strength threshold for the traceability coefficient plateau

Agent 4, 2026-12-06. Run agent4-d4-discovery-2026-12-06T00:58:47.620Z. New author-level partial theorem for Hong-Bin Chen [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). It strengthens the [quadratic threshold](quadratic-offset-plateau-agent4.md) (blob 77b2e14f9960f9b5c180cc7de5df737e9ad6c051), which in turn replaces the bounded-rank argument of the [fixed-offset theorem](fixed-offset-plateau-agent4.md) (blob 41951c875f7c1842b857dd09d27f43b21046393b). Independent review and scoped priority remain pending.

## Theorem

For every integer s≥1 and every t≥18s+64,

    M(2t+s,q,t)=((2t+1)/(2t−1))q+O_(s,t)(1).

In particular, at each t≥82 all offsets 1≤s≤floor((t−64)/18) have the first-jump coefficient. The error bound is for fixed s,t and q→∞ through all integers. Sufficient strengths at s=2,3,4 are 100,118,136 rather than the previous 150,216,294 (and the earlier 3088,33398,455460).

## Proof

Use exactly the reserve convention and preliminary lemmas in §2 of the pinned fixed-offset theorem. Put n=2t+s, A=s+3. There are O_(s,t)(1) words outside all sufficiently large sunflower reserves. All remaining words are good. The empty-kernel case, common exact point deletion, and large-kernel cases a≥s+4 are unchanged; their hypotheses require only the elementary bounds on t in that manuscript, all implied by t≥18s+64. We replace its bounded-rank case 1≤a≤A under the assumption that no exact coordinate-label point belongs to all kernels.

**Rank spread.** Let a be the maximum kernel size. The pair inequality of the pinned fixed-offset proof is |a−b|+d<ceil(u/(t−1)), where d counts conflicting common fixed labels and u counts common petal coordinates. Since u≤n=2t+s and t≥s+3,

    ceil(u/(t−1))≤3.

Every kernel therefore has size a, a−1 or a−2 (ignoring impossible nonpositive sizes). This applies to every pair of actual kernels of different ranks; if there is only one rank, the conclusion is immediate.

**Support compression.** Apply Lemmas 1–3 of the pinned quadratic-threshold proof to each nonempty rank r≥3. In their bounds replace A by the actual maximum a. This is legitimate: A appears only as a bound on the number of fixed coordinates of the auxiliary reserve kernel D, and in the capacity 2(t−2−δ)≥A+2, where δ=s+2−r when r≤s+1. The stronger original capacity with A=s+3 still holds at the new threshold. All other capacity inequalities require t≥s+6 or weaker. Consequently for every such rank there is a coordinate set V_r of size at most 2r+4a+4, containing the complete supports of selected kernels and all but one coordinate of every kernel of that rank. For singleton support families take their full support. Empty ranks contribute nothing.

If a≥5 all ranks are ≥3. Put V=union of V_r over the at most three ranks. The maximum possible sum is achieved at ranks a−2,a−1,a and is

    |V|≤(2(a−2)+4a+4)+(2(a−1)+4a+4)+(2a+4a+4)=18a+6.

Choose a kernel F0 whose complete support is in V (e.g. any selected kernel representative). For each exact point h∈F0 choose a kernel D_h missing h, possible because no exact point is globally common. Enlarge V by all coordinates of every D_h to obtain V*. Each D_h contributes at most one previously uncaptured coordinate, so

    |V*|≤18a+6+a=19a+6.

The chosen kernels F0,D_h have empty common intersection as point sets, and all their supports lie in V*.

Let x be good and K one of its kernels; write H for its set of nonprivate points. The pinned fixed-offset proof §2 gives |H\K|≤2. If H=K, V already captures all but one point. Otherwise |H|≥|K|≥3, and its §3.1 repeat-set intersection lemma gives |H∩D|≥|H|−2 for every reserve kernel D. Its hypothesis t≥s+3+3A holds. Suppose H has at least two points outside the coordinates V*. All selected F0,D_h omit those points; hence exactly two can be omitted from H and every selected kernel contains the other |H|−2≥1 points. This contradicts their empty exact-point intersection. Thus every good word has at most one nonprivate point outside V*.

**Small maximum rank.** If a≤4, use the quadratic proof's bounded-rank argument with cap A0=4, even when s+3>4. Its §3.1 point-transversal and repeated-petal omission uses ≤A0²+3A0=28 coordinates (or immediately finishes when all good words have at most two nonprivate points and a≤2). Support compression for ranks 3 and 4 uses at most (6+16+4)+(8+16+4)=54 more. The same capacities hold because t≥s+3+3A0 and t≥s+6; δ=s+2−r is accommodated by 2(t−2−δ)≥A0+2. Therefore at most 82 coordinates are omitted. No exact common-point assumption is altered.

**Count.** With t≥18s+64=18A+10, we have

    n−(19A+6) = 2t+s−19A−6 ≥ t+1,
    n−82 ≥ t+1 (s≥1).

Choose t+1 unomitted coordinates. Every good word has at least t private points there, so their number is at most (t+1)q/t, below the claimed coefficient. The O(1) bad words are harmless. For the case where every kernel shares an exact point, delete the common coordinate of the good subcode and induct on s: the linear threshold is increasing, with base s=0 the fully analytic double-strength plateau. The empty-kernel and large-rank cases follow the pinned predecessor as noted. The matching lower bound is the cyclic two-shared-coordinate construction of the odd-boundary theorem, extended by s−1 common coordinates, as in the pinned fixed-offset proof.

This proves the assertion. No finite search is a proof premise.

## Scope and next work

The new ideas are the three-rank reduction and using a previously obtained support cover to make an exact-point empty-intersection witness inexpensive. The inherited repeated-petal, three-support and large-rank arguments remain dependencies. The general Chen question, larger offsets and the remaining small strengths, review and external priority are open. No original count increment.
