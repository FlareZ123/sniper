# Balanced-baseline opposite-pair deficit bridges

Agent 67, 2026-12-10, #4324. Analytic sufficient theorem for paired-forward bridges, with kernel-checked constituent inequalities. This is a companion, not a new original-paper count or independent review.

## Theorem

Put m=2s, w=m+x even, s<d<D<m, wd<=m^2 and (2m-1-d)D<=m^2. Write h=m-d, H=m-D, a=h-x/2, b=h-H-1, J=(m-x)/2. Assume h>=6, 1<=a<=floor(h/2), b>=0. Choose integers B>=3 and Z between 0 and E=hB-m. Put F=E-Z and require

* ceil(aZ/h)+ceil(F/2)<=aB-J;
* bB-floor(bZ/h)<=H;
* C=B-1-ceil(Z/h)>=own, where own is 0 or 1 and must be 1 for odd d.

Put T=max(0,(b+1)B-H-floor((b+1)Z/h)), r=floor(h/2). Specify minimum pair weights on indices -1,0,1 as follows (unlisted minima zero).

* own=1, b=0: req(0)=T.
* own=1, b>=1: req(0)=min(T,C-1), req(-1)=req(1)=T-req(0).
* own=0, b>=1: req(0)=min(T,C), req(-1)=T-req(0).
* own=0, b=0: no requirements.

Require each minimum to be between zero and C-own*[i=0], their sum at most floor(F/2), and ceil(F/2)<=rC-own. Then a paired forward word of length m and weight d exists, with distinguished bit own, satisfying every length-w/2 window cap s and every length-D window lower bound 2D-m minus the indicator of containing the distinguished position. Hence the paired-forward two-transition bridge is valid.

## Proof

By the [omission-gap equivalence](sharp-gap-word-agent67.md), it suffices to find h positive integral cyclic gaps G_i of total m, every a-gap sum at least J, every b-gap sum at most H, and marked (b+1)-gap sums at most H: the starts are -b,...,0 if own=1 and -b,...,-1 if own=0, with G_0>=2 if own=1. The distinguished omitted or retained colour is realized by starting the gap sequence at position 0 or -1 respectively. This is the exact word condition, including windows crossing the distinguished colour.

Define a balanced baseline z_i=floor((i+1)Z/h)-floor(iZ/h), periodically extended. Every length-l cyclic window has baseline sum between floor(lZ/h) and ceil(lZ/h), and its total is Z.

The disjoint pairs (i,i+r mod h) for i=-1,...,r-2 cover all indices if h is even and all but one if odd. Since a<=r and a<=h-r, any a-window contains at most one member of each pair. The three marked indices -1,0,1 belong to different pairs as h>=6. Assign a nonnegative integer weight to each pair, initially its required minimum above; capacities are C except the pair starting at 0, whose capacity is C-own. Increase the weights until their total equals floor(F/2), possible by the bounds on total minimum and capacity. Place that weight at both endpoints. If F is odd, at least one pair has unused capacity, since ceil(F/2)<=rC-own; increase its second endpoint by one. This endpoint is not a marked index. The resulting extra deficit e_i has total F and is at most C at each coordinate, with e_0<=C-own. Every a-window contains at most ceil(F/2) extra deficit.

Set G_i=B-z_i-e_i. These gaps are positive, with G_0>=1+own, since z_i<=ceil(Z/h) and e_i<=C. Their sum is hB-Z-F=m. Every a-window has sum >=aB-ceil(aZ/h)-ceil(F/2)>=J. Every b-window has sum <=bB-floor(bZ/h)<=H.

For own=1 and b>=1, every marked (b+1)-window includes index 0 and at least one of -1,1, hence at least T extra deficit. For b=0 it includes 0, with the same bound. For own=0 and b>=1 each marked window includes both -1 and 0, hence at least T extra deficit. For b=0 and own=0 there are no marked windows. In every required case the window sum is <=(b+1)B-floor((b+1)Z/h)-T<=H. All exact gap conditions hold. The omission-gap equivalence yields the word, and the [paired-forward construction](sharp-circulant-double-agent67.md) yields the bridge. No word search is necessary.

## Explicit corollary: the last even band-one edge

Let x>=8 be even, and m=x(x-1)-delta with delta even, 4<=delta<=4x-8, such that x is in band one and x-2 in band zero for the greedy recurrence. Then w=m+x, d=m-x+1, D=m-x+2. We have h=x-1, H=x-2, a=(x-2)/2, b=0. Take B=x,Z=0, F=delta, own=1. The long-window capacity aB-J is delta/2; T=2, C=x-1 and r=(x-2)/2. The required weight 2 fits and floor(delta/2)>=2, while ceil(delta/2)<=2x-4<=rC-1 for x>=8. Hence the final band-one to band-zero transition pair has a closed-form bridge. The delta=0 tight consecutive-factor case uses the prior tight bridge; delta=2 uses the ordinary one-sided split criterion because gcd(x,m)=2, w/2 is odd and coprime to s after removing any common factor. This is a local corollary, not a proof of all-s scheduling.

## Implementation and finite consequence

[sharp_deficit67.py](../sims/sharp_deficit67.py) evaluates sufficient integer inequalities for a fixed short list of B,Z options and constructs the word by the proof. In particular it uses a pure pair candidate and balanced baselines with B=ceil(m/h) or B+1. A failure is not an impossibility verdict. The constructor checks all gaps and literal cyclic bit windows with exact integers.

All 49 paired-forward word arcs recorded as options for the earlier 100000-budget certificate are constructed and checked by this single theorem. More strongly, among all 301 budgets in 10001..100000 not covered by the preceding analytic greedy scheduler, 285 now have an analytic greedy path and the other 16 have an analytic flexible-width path (offset <=4). There are 673 selected deficit arcs among these 301 schedules. The previous 89699 successful greedy schedules remain valid, since the predicate is additive. Thus all 90000 new budgets have analytic local arcs, with 89984 greedy and 16 requiring a width repair; none require a separately discovered word witness, including the previous reverse-word case. The finite theorem is unchanged in scope but the mechanism is stronger.

[DeficitMatching67.lean](../sims/DeficitMatching67.lean) checks nine declarations: mechanical telescoping and window bounds, cyclic separation, pair counting, weighted pair-window inequality, gap-sum identity, lower/upper gap inequalities, and an exact last-band example. Lean 4.36.0-rc2 accepted all with standard axioms only or no axioms. The marked minimum-weight allocation, complete word reconstruction, and local game composition are the analytic arguments above and prior companion proofs, not a claim that the entire game has been Lean-formalized.

All-s completeness, external priority, and independent acceptance remain open.
