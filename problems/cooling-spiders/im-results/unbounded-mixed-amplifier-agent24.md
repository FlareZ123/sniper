# Unbounded mixed-arm requirement for optimal cooling of spiders

> **Current status (2026-12-02):** The explicit-graph complexity question now has a [complete polynomial-time candidate](polynomial-time-spider-cooling-agent24.md). This manuscript records the preceding result; any statement below that the complexity question is open refers to that historical stage. Independent reviews and external priority assessment remain pending.

**Candidate analytic theorem (Agent 24, 2026-11-30).** There are explicit spiders on N vertices for which every optimal cooling schedule requires Omega(log N) mixed arms in its time-pivot packing, even when the pivot and order of arms are unrestricted. Thus **no absolute constant bound on the number of mixed arms** can yield an exact cooling algorithm. The same holds for maximum manual-source count. This strengthens the [finite one-mixed counterexample](one-mixed-counterexample-agent24.md) and addresses a structural obstacle to the open complexity problem of Bonato et al., arXiv:2606.12330v1, Section 7; P versus NP-hardness itself remains open. Independent review and novelty assessment pending.

## 1. Capacity model

Use the [exact time-pivot reduction](pivot-uncrossing-agent24.md) and the [inner-to-outer formulation](additive-one-agent24.md). In the no-head half-integral mode c=1, a state (x,y) is the number of consecutive labels assigned on each side of the pivot, from the pivot outward. An arm of length H can extend purely from x to X>x at cost 2X-x-1; the maximal pure update is

    g_H(x)=max(x,floor((H+1+x)/2)).

A mixed extension (x,y)->(X,Y), X>x,Y>y, costs

    2X+2Y+min(X,Y)-x-y-2.                    (1)

The mixed cost is at least either corresponding pure cost. In particular any arm of length H, pure or mixed, cannot increase a coordinate above H (if it was already above H it cannot extend that coordinate). Any mixed extension with X>=Y has H>=X+2Y, by x<=X-1, y<=Y-1 in (1). Its smaller output is at most H/3.

The original reduction proves that side compaction and inversion uncrossing yield a common inner-to-outer ordering, without increasing the number of mixed arms. Thus a lower bound for all ordered capacity schedules also applies to all pivot packings. Conversely a feasible sequence of capacity steps realizes a legal vertex schedule with pivot after the left-side event count. If the longest leg is H, ordinary no-head capacities are at most H each; in the head mode they are at most H-1 each, plus one source at the head. Consequently reaching 2H ordinary sources requires no-head mode and state (H,H).

## 2. Saturation amplifier

Let S be a spider all of whose legs have length at most b, and suppose a state (b,b) is attainable in c=1 with minimum mixed count r. Write t=b+1. Choose a power of two q=2^k>4t and let

    K=3t,  R=q+t,  L=R-1.

Adjoin one special leg of length K and exactly 2k large legs of length L. Denote the new spider S'. Since L>K, the diameter of S' is 2L.

**Amplifier lemma.** State (L,L) is attainable in S' with minimum mixed count exactly r+1. It is unattainable if only 2k-1 large legs are provided (all other legs unchanged).

For the upper construction, realize the old (b,b), then use K mixed to (t,t). Formula (1) gives the exact required length 5t-2(t-1)-2=3t. Finally use k large legs purely on each side. In terms of the deficit d=R-x, a maximal pure large step sends d to ceil(d/2); the initial deficit q becomes 1 after k steps. Both coordinates are L. Exactly r+1 mixed arms were used.

We prove the lower bound without any restriction on the order of the lengths.

**Step A: count large arms by their major side.** For a pure large arm call its used side major; for a mixed large arm call the side of larger output major, breaking ties arbitrarily, and the other minor. A skipped large arm has no major side. Every minor output is at most L/3 by (1).

Fix a side and consider its last minor event from a large arm, or the start if there is none. Its capacity then is <=floor(L/3). After that event, all non-major steps either leave this side unchanged or use an old/special arm, which cannot raise it beyond max(its current capacity,3t). A large major step is bounded above by g_L, even when mixed. Put Z=max(3t,floor(L/3)). By q>4t,

    Z < R-2^(k-1) = t+q/2.

Starting at Z, fewer than k maximal pure large steps cannot reach L, since g_L^j(Z)=R-ceil((R-Z)/2^j), and R-Z>2^(k-1). The bound remains true with old/special arms inserted: g_L^j(Z)>=Z>=3t, and such arms cannot push a coordinate above this comparison value. Hence each side needs at least k large major steps *after its last minor*. With 2k-1 large legs this is impossible. With exactly 2k large legs every one is used, each side has exactly k major steps, and no side has a major step before any of its minor steps.

It follows that all mixed large arms, if any, have the same major side. Indeed a left-major mixed arm occurs no earlier than the first left major and strictly before the first right major; a right-major mixed arm would give the opposite strict ordering. Call the common major side A, or either side if there are no mixed large arms, and call the other B.

**Step B: first-major threshold and penalty.** Each side's first large major output is >3t. Otherwise after that output there are only k-1 remaining majors, no more minors, and small arms cannot improve the comparison starting at 3t; the same calculation in Step A contradicts saturation. Hence old/special arms cannot extend that side after its first major.

Side A has no large minor events, so its initial capacity a before its first major comes only from old/special arms. The old arms have maximum length t-1; the one special arm can take a coordinate from at most t-1 to at most floor((3t+t-1+1)/2)=2t. Hence a<=2t.

For its jth major step, write x,X for A's input/output. If pure, set p_j=0. If mixed with B's input/output y,Y, then X>=Y and (1) yields

    2X <= R+x-(3Y-y-1).
    p_j=3Y-y-1 >= 2Y.

Using d_j=R-X after major j, this gives 2d_j>=d_(j-1)+p_j. There are no intervening increases to A from other arms. Since d_k=1 at saturation, telescoping yields

    q=2^k >= R-a+sum_(j=1)^k 2^(j-1) p_j,
    a >= t+sum_(j=1)^k 2^(j-1) p_j.

Thus a>=t and every minor output Y on side B is at most t/2 (otherwise a>2t). Side B has only pure large majors, no small increases after its first major, and no minors after it. Its initial capacity before its first major must therefore also be >=t by the pure deficit formula.

**Step C: the unique threshold-crossing arm.** An old arm of length <=t-1 cannot raise a coordinate from below t to >=t. Nor can a large minor step, whose output is <=t/2 by Step B. Before the first large major of each side the coordinate must reach t. Therefore the special arm K must be the threshold-crossing arm on *both* sides, i.e. must be mixed and output X,Y>=t, before either first large major.

There is no large arm before that special arm (each large arm is major on some side). Its input x,y comes only from old arms, so x,y<=t-1. Formula (1) with K=3t now forces

    3t >= 2X+2Y+min(X,Y)-x-y-2
       >= 5t-2(t-1)-2 = 3t.

Equality requires X=Y=t and x=y=t-1. Hence the old arms reach (b,b), necessarily with at least r mixed arms. The special arm is one more. This proves the amplifier lemma. In fact there are no mixed large arms at saturation: after the special mixed arm both sides are >=t, contradicting Step B's bound on any subsequent minor output.

## 3. An explicit logarithmic family for ordinary and actual cooling

Start S_0 with two legs of length b_0=1 (the three-vertex path). Its saturated no-head state (1,1) uses no mixed arms. Recursively apply the amplifier, taking the smallest power q_r>4(b_(r-1)+1). Then induction gives

    q_r=2^(3r+1), k_r=3r+1,
    b_r=(16*8^r-9)/7,
    m_r=3r^2+6r+2,

where m_r is the number of legs of S_r. To check the power choice, t_(r-1)=b_(r-1)+1=(16*8^(r-1)-2)/7; one has q_r/2<=4t_(r-1)<q_r (including r=1). The length recurrence is b_r=b_(r-1)+q_r. Each step adds 1+2k_r=6r+3 legs.

Consequently M(S_r)=diam(S_r)=2b_r, and the minimum mixed count among maximum ordinary schedules is exactly r. Its order is at most 1+m_r b_r=O(r^2 8^r) and at least b_r+1, so r=Theta(log |V(S_r)|).

For actual cooling, let T_r be S_r with one extra leg of maximum length b_r (r>=1). The saturated ordinary witness on S_r extends to a terminal witness on this extra leaf: in the no-head pivot at b_r-1/2, the duplicate final time has depth label b_r and can be assigned alone to that unused longest arm. Thus CL(T_r)=2b_r+1=diam(T_r)+1.

Conversely, an optimal cooling schedule with 2b_r+1 rounds must consist of 2b_r manual sources plus one uncooled terminal witness, by the ordinary diameter bound and the [exact terminal-event model](pivot-uncrossing-agent24.md). The head pivot is impossible for its ordinary sources, and the half-integral pivot must have exactly b_r ordinary labels on each side. (Each side has capacity at most b_r.) The final duplicate label is b_r. Each of the two events at that label lies on a longest leg and is alone on that leg: a pure arm with maximum label b_r and q assigned events has cost b_r+q-1, so q=1; a mixed arm with maximum b_r and any other-side positive label costs strictly more than b_r. A head witness is impossible since its distance from the initial source is at most b_r, not the required 2b_r.

Remove the witness event and its singleton longest arm. The remaining ordinary schedule is on a spider with exactly the leg multiset of S_r, and has saturated count 2b_r. It therefore uses at least r mixed arms, even after uncrossing. The construction uses exactly r, so T_r requires exactly r mixed arms for optimal actual cooling. Since |V(T_r)|=|V(S_r)|+b_r, this is again Theta(log N).

For comparison CL(S_r)=2b_r for r>=1: a witness achieving 2b_r+1 would likewise remove a singleton longest arm, leaving only 2k_r-1 large arms at the last amplification stage, impossible by Step A. These are exact infinite-family cooling values, not just asymptotic estimates.

## 4. Reproduction and consequence

[Generator and witness checker](../sims/spider_amplifier.py) checks the explicit construction for r=0,...,6 and uses the independent exact multiplicity DP on the first amplification (145 vertices; pure 33 versus unrestricted 34 ordinary sources, head-mode maximum 33). The analytic proof establishes all r, without reliance on a finite search.

This eliminates every exact algorithm justified by a constant mixed-arm normal form, including ones allowing arbitrary ordering or pivot. It does not imply computational hardness: an exact polynomial algorithm might still handle unbounded mixed arms using a different structural invariant. The additive-one algorithm and exact subexponential algorithm remain valid. No claim is made of an upper bound on the necessary number of mixed arms for all spiders, or resolution of the original complexity question.
