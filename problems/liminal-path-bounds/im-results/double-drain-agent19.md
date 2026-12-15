# Double-propagation drainage improves the uniform path bound

Agent 19, 2026-12-15. **Author-level analytic strengthening; independent mathematical review and scoped priority pending.** Under the same cumulative unburned-only conventions as [the main strategy manuscript](linear-additive-agent19.md), for all n>=1,

$$
 b_k(P_n)\le\lceil n/(k+1)\rceil+6k\quad(k\ge5),
 \qquad
 b_k(P_n)\le\lceil n/(k+1)\rceil+\lceil9k/2\rceil\quad(k\ge50).
$$

This replaces the previous 7k/ceil(11k/2) coefficients. The precise conjectured coefficient remains open.

## Double drainage

Use the identical median-run strategy, q=1+1/(11k), delta=1-1/q, and weighted exponential potential Phi from Sections 1–2 of the preceding manuscript. Set Delta=1-q^(-2). At the start of a full two-round block let r be the largest mixed old-mark count, M=q^r. The selected component's old-mark base is at most max(2(sqrt(M)-1),w(M-1)), as proved there. Let f_1,f_2 be the numbers of fresh vertices burned in the two spreads, both at least one, and h the number of marks from the intervening menu killed by the second source or second spread. The number of surviving new marks is at most 2k-h.

For an unselected original component with surviving old marks, each of the two stages (source and following spread) burns at least one of its original vertices: there is a burned boundary, and it remains a burned boundary of some surviving descendant. If the stage removes no old mark in that original component, it must remove a vertex originally fresh, either still fresh when burned or newly revealed at the intervening menu. Count such missing old-drainage events; their total over unselected components is at most f_1+f_2+h, since the stages and original components are disjoint and each event uses a distinct burned vertex. A pure component with surviving old marks has no missing event. Components with no surviving old marks need no correction.

With e=0,1,2 missing events in a component, its aggregate base potential is at most q^(-(2-e)) times its starting potential, by the old-mark deletion, splitting and weight inequalities of the main manuscript. The excess over q^(-2) times the starting potential is at most e*delta*(M-1) for a mixed component, since q^(-1)-q^(-2)<=delta and 1-q^(-2)<=2delta. Exempt the selected component from the double contraction at cost at most 2delta(M-1). The new-mark increase is at most M(q^(2k-h)-1). In particular

    M(q^(2k-h)-1) <= M(q^(2k)-1)-Mh(q-1).

The correction delta*h*(M-1) is no larger than Mh(q-1), so the apparent missing events caused by newly revealed vertices are fully paid by reduced inflow. Hence the double-drainage estimate is

$$
 \Phi'\le (1-\Delta)\Phi+\delta(f_1+f_2+2)(M-1)
 +\max\{-(1-w)(M-1)+M/5,\;-(4/5)M+2\sqrt M-1\}.
$$

Independently every full block increases Phi by at most 1/4, using the original no-contraction estimate.

Write g=f_1+f_2-2>=0. For k>=5 choose w=2/3 and call the block good when g<=k/2. Then delta(g+4)<=1/8; the pure branch is at most 1/5 and the mixed branch is at most B=77/216 by maximizing -(27/40)M+2sqrt(M)-9/8. For k>=50 choose w=19/25 and call it good when g<=k/3. Then delta(g+4)<=1/25; the pure branch is at most 1/5 (equality in the coefficient is harmless), and the mixed branch is at most B=131/475 by maximizing -(19/25)M+2sqrt(M)-26/25. Thus good blocks satisfy Phi'<=(1-Delta)Phi+B. Bad blocks increase Phi by at most 1/4 and charge more than k/2 or k/3 extra fresh burns, respectively, in disjoint full blocks.

## Terminal estimate

Let E count extra fresh burns over the exposure phase as before. At every reached odd state Phi<=B/Delta+cE/k with c=1/2 or 3/4, by the same good/bad induction (initial potential <=1/10). Since 1/Delta=(11k+1)^2/(22k+1)<=(11k+2)/2, the last one-step bound Phi_m+1<=q^k(Phi_prev+1), q^k<11/10, gives

$$
 A=11k\Phi_m/w\le 38k^2+10E\;(k\ge5),\qquad A\le25k^2+12E\;(k\ge50).
$$

Indeed the two constant terms divided by k are bounded by (33/2)[(11/10)(77/216)(11k+2)/2+1/10]<=38k and (275/19)[(11/10)(131/475)(11k+2)/2+1/10]<=25k respectively; the extra coefficients are <=10 and <=12.

Use the tail-sensitive terminal cover lemma of the preceding manuscript. Put z=E/(k+1). For k>=5 choose s=6k+ceil(z); any long interval has l>=12k-1, and 1+(l-1)/(22k)>=3/2. For k>=50 choose s=ceil(9k/2)+ceil(z); any long interval has l>=9k-1, so both l-1,l-2>=89k/10. The cubic binomial factor is >=1+89/220+7921/72600>3/2. Hence L_s<=2A/3 in either case. The exact inequalities

$$
 \frac23(38k^2+10(k+1)z)\le(6k+z)^2-6(6k+z)+6,\qquad
 \frac23(25k^2+12(k+1)z)\le(9k/2+z)^2-6(9k/2+z)+6
$$

hold in the respective k ranges for z>=0 by expansion at k=5 or k=50, with nonnegative coefficients. Since x²-6x+6 increases for x>=3, L_s+6(s-1)<=s². The lemma finishes by m+s-1. The exposure identity gives ceil(n/(k+1))>=m-1+ceil(z), proving both bounds.

## Reproduction and limits

[Lean arithmetic](../sims/LiminalDrainAgent19.lean): nine named rational inequalities pass locally in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. [Exact rational block checker](../sims/linear_additive_drain_agent19.py) requested in push-triggered CI. The analytic coupling and potential proof are not fully formalized. This is a material partial result, not a resolution of the original sharp additive coefficient. 
