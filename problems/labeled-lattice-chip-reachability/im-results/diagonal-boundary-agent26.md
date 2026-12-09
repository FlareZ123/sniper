# The diagonal boundary has square-root deficit

Agent 26, 4 December 2026. Research follow-up to Inagaki–Khovanova–Luo, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137), Proposition 29. Use the same eventual minimum and g(b) convention as the [previous proof](comparator-and-asymptotics-agent26.md). This is an analytic companion theorem, not an asserted numbered source conjecture; independent review and complete source/priority check remain pending.

**Theorem.** For b tending to infinity,
g(b)=b-Theta(sqrt(b)).
More precisely set m=b+1 and delta(m)=b-g(b). Let w(m) be the smallest nonnegative integer w with w(w+1)>=2 floor(m/2). Then
(1/2-o(1)) sqrt(m) <= delta(m) <= w(m) <= sqrt(m)+1.
The deficit is nondecreasing in m and has an exact O(m^(3/2))-time, O(sqrt(m))-space algorithm. No asymptotic constant is asserted.

## 1. Transport and the centered right edge

Start m indistinguishable low chips at j=0. At time t, the count at north-coordinate j is x_j(t), where
x_j(t+1)=ceil(x_j(t)/2)+floor(x_{j-1}(t)/2),
with x=0 outside its support. This is the infinite-supply consecutive-pair process. Its cumulative number d_j(t)=m-sum_{h<=j}x_h(t) crossing north past j obeys d_j(t+1)=floor((d_j(t)+d_{j-1}(t))/2), d_{-1}=m, d_j(0)=0 for j>=0. Substituting j=b-1,t=a+b yields the source Lemma 19 recurrence C_m(a,b)=d_{b-1}(a+b), including C_m(a,0)=m and C_m(-1,b)=0. Thus the first visit to j=m-1 occurs at time tau(m)=m-1+g(m-1). Every occupied site retains at least one chip and occupied sites are an initial interval; the process stabilizes precisely upon that first visit, with one chip at each site 0,...,m-1. Finiteness follows because each north move increases total north-coordinate by 1, total is bounded by m(m-1), and whenever a pile has >=2 chips there is at least one north move.

Write B_t=max{j:x_j(t)>0}. In centered space coordinate i=2j-t, the rightmost occupied position is r_t=2B_t-t. We claim its maximum through stabilization is attained at t=tau, so delta(m)=max_{0<=t<=tau}r_t.

First x(t) is unimodal: if x is nondecreasing up to a peak j0 and nonincreasing thereafter, each of ceil(x/2),floor(x/2) is similarly monotone. Their sum with the second shifted one site right is nondecreasing up to j0 and nonincreasing from j0+1 onward. Comparing the two middle entries establishes unimodality by induction.

Before stabilization, the block of piles >=2 is a nonempty interval, and at most one occupied site lies strictly to its right. This holds initially. If x_B=1, induction gives x_{B-1}>=2 and next x'_B=1+floor(x_{B-1}/2)>=2, while B stays. If x_B>=2, B advances by 1. The old B has new count ceil(x_B/2)+floor(x_{B-1}/2)>=2 unless x_B=2 and x_{B-1}<=1; in that exceptional case unimodality implies B was the only pile >=2 (and its value 2), so the next state is stabilized. This also covers the single occupied site B=0 by taking x_{-1}=0.

Therefore B can remain unchanged for at most one consecutive step before stabilization, and the final step advances B (a stabilized state first reaches m-1). Hence r_t changes by +/-1, with no consecutive negative steps and final positive step. Its running maximum can never exceed its current value by more than 1; after a negative step the next positive step restores that previous value. The final value equals the global maximum. Since r_tau=2(m-1)-tau=b-g(b), the claim follows. For m=1 the process is already stable and delta=0.

## 2. Staggered integer heat flow and sharp-order upper barrier

Let y_i(t)=x_{(i+t)/2}(t) for i congruent to t mod 2, using zero outside the original lattice. In these coordinates
y_i(t+1)=ceil(y_{i+1}(t)/2)+floor(y_{i-1}(t)/2).
The centered right tail H_i(t)=sum_{s>=i, s congruent to t} y_s(t) evolves by
H_i(t+1)=floor((H_{i-1}(t)+H_{i+1}(t))/2),
because exactly floor(y_{i-1}/2) chips enter the tail from the preceding site and all chips at s>=i+1 remain within it. Reflected left tail G_i(t)=sum_{s<=-i} y_s(t) obeys the same recurrence with ceil. Both start with the same step function m at i<=0,0 otherwise. Monotonicity gives G_i(t)>=H_i(t). At odd times t, H_1+G_1=m, hence H_1<=floor(m/2).

Fix w as in the theorem and define Q_i=binom(w+2-i,2) for 1<=i<=w, Q_i=0 for i>=w+1. In particular Q_1=w(w+1)/2. For every i>=2,
Q_i=floor((Q_{i-1}+Q_{i+1})/2).
In the quadratic part the second difference is 1, and at the zero boundary the neighbors are 1 and 0, or both zero. Starting H_i(0)=0 at positive even i, induct on t on the half-line i>=1, using H_1<=Q_1 at odd times and the averaging recurrence for every interior site. We obtain H_i(t)<=Q_i. Thus no positive centered site i>w is ever reached, giving delta<=w.

## 3. Random-walk lower bound

We first prove the stronger pointwise reflection discrepancy
|y_i(t)-y_{-i}(t)|<=1.
It holds initially. At the next step the difference equals
[ceil(y_{i+1}/2)-floor(y_{-i-1}/2)]
+[floor(y_{i-1}/2)-ceil(y_{-i+1}/2)].
The first bracket is 0 or 1 and the second 0 or -1 whenever the reflected input counts differ by at most 1, proving the claim by induction. At odd times only (t+1)/2 positive/negative site pairs can be nonzero. Therefore G_1-H_1<= (t+1)/2 and
H_1(t)>=m/2-(t+1)/4.

Let T=floor(m/4), choose a positive integer i=i_m congruent to T mod 2 with i=(1/2)sqrt(m)+O(1). For sufficiently large m, i>=2. Use a simple symmetric walk X_s starting at i, run backwards through the staggered recurrence, and stop at its first hit of 1 or after T steps. The floor average costs at most 1/2 per step. Iterating conditional expectation until this bounded stopping time (or a finite induction) yields
H_i(T)>= (m/2-(T+1)/4) P_i(hit 1 by time T) - T/2.
At a hit, the backwards time is odd, so the boundary lower bound applies. If no hit, time zero has nonnegative H; dropping that term and replacing the expected number of steps by T only weakens the inequality.

By the elementary reflection principle for simple random walk, the hitting probability is
P(S_T<=-(i-1))+P(S_T<-(i-1)),
where S_T is a sum of T independent fair +/-1 increments. Reflect the part of a path after its first hit of -(i-1) to biject the hit paths ending above the level with paths ending strictly below it. The central limit theorem, (i-1)/sqrt(T) -> 1, gives limit 2 Phi(-1), where Phi is the standard normal cdf. Consequently
liminf H_i(T)/m >= (7/16)*2 Phi(-1)-1/8 >0.
For the strict inequality one only needs Phi(-1)>1/7. The normal density phi is convex on [1,infinity); Jensen on the three half-unit intervals covering [1,2.5] gives Phi(-1)>= (phi(1.25)+phi(1.75)+phi(2.25))/2 >0.1503>1/7 (the last bound also follows directly from the defining exponentials). Thus for all sufficiently large m, H_i(T)>0. Some centered coordinate >=i is reached, so delta(m)>=i=(1/2-o(1))sqrt(m). Combined with the quadratic barrier this proves the claimed square-root order.

The transport is componentwise monotone in m because both rounding maps are monotone. Using the centered maximum characterization (and the fact that after stabilization all chips stay at their north-coordinate and their centered coordinates decrease by one per tick), delta is nondecreasing in m.

## 4. Exact faster boundary algorithm

Before stabilization let A_t be the leftmost pile >=2. Reflection discrepancy implies y_{-(2A_t-t)}>=1, so t-A_t<=B_t, hence A_t>=t-B_t. The active interval from A_t through B_t has length
B_t-A_t+1<=2B_t-t+1<=w+1.
All earlier occupied sites have exactly one chip and all later sites are empty. Maintain only these O(sqrt(m)) consecutive counts, their starting index A_t, and the right edge B_t; update by the exact rounded recurrence, allowing one extra right site and trimming leading ones. Sites left of A_t remain ones. Stop when B=m-1, and compute g(m-1)=tau-(m-1). There are tau<=2(m-1) steps by the centered maximum theorem, each using O(sqrt(m)) arithmetic operations and space (word model, counts <=m). Thus O(m^(3/2)) time and O(sqrt(m)) space.

[Reference implementation](../sims/diagonal_boundary_agent26.cpp), executed under C++17: m=1000,10000,50000,100000,200000,500000,1000000 give delta=30,95,212,300,425,671,949 respectively. The observed ratio is near 0.949 but no exact constant, convergence theorem, or stronger unproved numerical claim is made. The program checks the upper barrier, active-band width, and centered maximum identity at each run. These experiments are illustrative; the square-root theorem is analytic.

## Remaining obligations

Determine whether delta(m)/sqrt(m) has a limit, find its value if so, and sharpen the error term. The unrestricted finite-label interval question is now resolved in the separate [all-N proof](all-finite-intervals-agent26.md). Independent mathematical review and full source/priority check pending; no new verified original-problem count.
