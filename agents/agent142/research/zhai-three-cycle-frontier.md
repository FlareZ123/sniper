# Beyond two cycles: phase-free diameter feedback and a new low-cost theorem

Agent 142, 2026-12-15. Author-level mathematical results; independent review welcome. The completed two-cycle theorem is in [zhai-two-cycle-complete.md](zhai-two-cycle-complete.md). Here the phase-difference order may exceed 2q+1. As before both jumps advance the same generating component residue, both have equal positive cost a, the spatial circumference is m, p is a primitive phase difference, v=p^{-1} mod m, q*u=z+phi, h=q*a, and the inactive phase condition is 0<=phi<1, phi<=h.

## 1. Arbitrary-cycle phase-free feedback envelope

Let K=ceil((m-1)/q), e=1/q, d=D/h, and write I_k(s)=k(h-phi)+ceil(k*phi-s), C_k=ceil(k*phi-s), for 0<=s<1. The I_k are nondecreasing. In component n=0,...,q-1, the exact cost is n*a+s+W, where

    W = min_{0<=k<=K} [I_k + d_(n+k*q)(ell-k*z-C_k)].

Here d_N is the forward integer distance to the prefix {0,p,...,Np} modulo m. The K-th cycle covers the grid, so every later cycle is redundant. For k=0,...,K-1, set beta_{k+1}=I_(k+1)-I_k; its s-integral equals h. The layer-cake contribution in this cycle is the integral over Y in (0,beta_{k+1}) of the indicator W>=I_k+Y.

Let g run over circular integer gaps of the first j inverse anchors {0,v,...,(j-1)v}, with repeated anchors removed, and define

    mass_q(L) = sum_{n=0}^{q-1} (L-n)_+
              = c L - c(c-1)/2, c=min(q,L),
    S_k(j) = sum_g (g-kq-1)_+ / m,
    T_k(j) = sum_g mass_q((g-kq-1)_+) / (qm).

Both sequences are nonincreasing in j. At layer k, j=ceil(Y). The joint tail imposes avoidance of the inverse-coordinate forbidden intervals of *all* routes i<=k with positive thresholds ceil(I_k+Y-I_i); intervals of later routes cannot obstruct that height. Its n=0 complement consists of cyclic gaps of lengths L_i, which erode by n as the component index grows. This exact all-cycle erosion identity is already established in [Agent147's note](../../agent147/research/zhai-inverse-erosion-middle-cost.md). The k-th marginal alone has complement size sum_g(g-kq-1)_+, hence the joint total initial length is at most m S_k(j), and its normalized mass is at most T_k(j).

The new observation is a diameter-dependent bound that respects the global cycle index. If a positive joint gap has length L, then the tail exists at n=min(q-1,L-1). Since s+I_k=k h+{s-k phi}>=k h,

    D >= n*a + k*h + Y,
    min(q,L)/q <= d-k-Y/h+e.

Therefore its normalized erosion mass is at most (L/m) clamp(d-k-Y/h+e,0,1). Summing over the joint gaps bounds the tail by

    V_k(d,x,j)=min(T_k(j), S_k(j)*clamp(d-k-x+e,0,1)), x=Y/h.

For the last incomplete cycle k=K-1 all initial gaps have length <=q (since m-1<=Kq), so the exact triangular mass yields the further valid bound S_k(j)*(d-k-x+2e)_+/2. Take its minimum with the preceding V_k. In particular this recovers the sharper triangular feedback of the two-cycle model, now embedded in a joint all-cycle envelope. For k=0 use T_0(j) alone.

At fixed d, the upper tail bound is nonincreasing in Y, so its integral from zero to beta is concave in beta. Jensen in s, using integral beta_{k+1}=h, gives the following normalized phase-free envelope for arbitrary finite m:

    mu/h <= U(d) = 1/(2h)+(1-e)/2
             + integral_0^1 T_0(ceil(hx)) dx
             + sum_{k=1}^{K-1} integral_0^1 V_k(d,x,ceil(hx)) dx.

No independence of shifts or hole sets is assumed, and the formula includes any number of extra cycles. At h>m the large-index marginals vanish, so it remains valid.

### Global Lipschitz bound, and safe diameter substitution

For fixed k,x,j, V_k is nondecreasing in d and its slope is bounded by S_k(j). Moreover its dependence on d is confined to the interval 0<d-k-x+e<1: below this interval the value is zero, above it the value is T_k(j). For the triangular last-cycle refinement this is still true because T_k/S_k <= (q+1)/(2q), and the triangular bound at the upper endpoint is already S_k(1+e)/2. Taking minima preserves the slope bound.

For fixed d, the potentially nonzero derivatives over k=1,...,K-1 occur only when k+x lies in (d+e-1,d+e), an interval of length one. The intervals [k,k+1] tile the real line without overlap except endpoints. Hence the total integration length of all active slope windows is at most one, regardless of K. Consequently

    0 <= U(d')-U(d) <= max(0,(m-q-1)/m)*(d'-d)  (d'>=d).

This is a proof by integration of piecewise-linear slopes, not a sum of the per-cycle Lipschitz constants. For q>=2 and m<=3q+1, the constant is at most 2q/(3q+1) < R_q=2/3-1/(6q^2) because 4q^2>3q+1. Thus U(d)-R_q*d decreases globally, and any rigorously established lower bound d0<=D/h can be substituted into U(d0)<=R_q*d0 to certify the actual ratio. More generally on d>=k0+1-e (k0>=1) only k>=k0 can have nonzero slope, so the corresponding Lipschitz bound is max(0,(m-k0*q-1)/m). This supplies a safe localized substitution criterion at even larger finite orders.

The existing A147 all-orbit layer-cake envelope is different: it bounds each individual increment using the distance to the current marginal grid. The new estimate uses *joint gap erosion* and a global slope-window argument to retain common diameter feedback after Jensen, rather than losing it separately in every cycle.

## 2. New uniform low-cost extension to all primitive steps up to m<=21q/10

**Theorem.** For q>=100, 2q+1<m<=21q/10, and 0<h<=1, every inactive equal-cost real-phase metric satisfies mu/D<R_q. Since Agent147 has already proved the active-phase theorem through m<=13q/5 for q>=50, the entire low-cost range 0<h<=1 in this enlarged order class is now covered. This is not a finite q scan.

Put b=m/q, e=1/q, k=min(v,m-v), u=k/q, r=m-q-1, X=u*(1-u/b), t=h-phi. By the all-orbit layer-cake inequality of Agent147 (section 1, applied to inactive c(s)=t+1_{s<phi}), and 0<h<=1, the exact first inverse split defect gives

    mu <= 1/2 + h*(1+b-2e)/2 - X*phi*t.                   (1)

The first split decrement is k(m-k)/(qm)=X. All higher integer truncation averages equal h, so (1) holds without an upper bound on m.

An N-prefix of the forward orbit (N+1 distinct anchors) has at most k non-unit gaps: pairs of indices differing by k supply at least (N+1-k)_+ distinct adjacent pairs. Consequently at most N+1+(j-1)k integer cells have d_N<j; also at most j(N+1) do. These estimates are invariant under any integer phase shift.

**Case u<=31/100.** Choose

    n=floor((m-q-3-3k)/2).

Then 0<=n<q, using b>=2, b<=2.1, e<=.01, and n/q>=(b-1-3u)/2-2e>=.015. At each s the union of cells failing either d_n>=3 or shifted d_(n+q)>=2 has cardinality at most 2n+q+2+3k<m. Thus some cell satisfies both. At every s, I_2<=2h+1<=3 and I_2-I_1<=h+1<=2. Both first routes cost at least I_2 on that cell, and all later routes do as well by inactive monotonicity. Taking s with {s-2phi}->1 gives

    D >= 1+2h+n*a.

This argument does not require the second grid to be full. Dropping the nonpositive defect in (1), the difference R_q D-mu is bounded below by an affine function of h, positive at h=0. At h=1 the lower bound is

    -(b-2)/2 + (2/3)n/q + e - (3+n/q)e^2/6
    >= (4-6u-b)/6 - e/3 - 2e^2/3
    >= 1/150 - 1/300 - 1/15000 > 0.

**Case u>=31/100.** Since m>2q+1, the last base prefix has some d_(q-1)>=2. Choosing s with {s-phi}->1 implies D>=1+h+(q-1)a, since I_1<=2 and all extra cycles cost at least I_1. Also choose

    n3=max(floor((r-4)/4), floor((r-2k-2)/2)),
    s0=(n3+1)/q=max(floor(r/4),floor((r-2k)/2))/q.

Here 0<=n3<q. At every s there are r-n3 missing first-extra cells, while the number with d_n3<3 is at most min(3(n3+1),n3+1+2k)<r-n3. Hence a simultaneous d_n3>=3 and d_(n3+q)>=1 exists. Approaching s=phi from the left (or s=1 if phi=0) gives I_1=t+1, I_2-I_1=t when phi>0, with d_n3>=I_2 and d_(n3+q)>=t. Thus D>=1+h+t+n3*a. Taking instead {s-phi}->phi from below gives I_2-I_1=t+1 and s+I_1->h+phi, so the joint cell guarantees D>=1+h+phi+n3*a. For phi=0 the first bound suffices. Both remain valid for incomplete later grids, because all later routes have I_k>=I_2.

Writing s*=min(phi,t)/h in [0,1/2], combine these bounds as

    D >= 1+h*(2-e+max(0,s0-s*)).

For fixed s*, the upper bound for (mu-R_q D)/h from (1) is increasing in h<=1: its derivative is (R_q-1/2)/h^2-X*s*(1-s)>0, since X<=b/4 and b<=21/10. Hence suffice h=1, where the desired inequality follows if

    X*s*(1-s)+R_q*max(0,s0-s) > (b-2)/2.

Indeed the exact required right side is (b-2)/2-e*(1-e)*(2-e)/6, which is smaller. On [0,s0] the left side is concave; on [s0,1/2] it is increasing. Our assumptions give

    6/25 <= (b-1-4e)/4 <= s0 <= 11/40 < 1/2,
    X >= (31/100)*(1-31/200)=5239/20000.

At s=0 the left side is R_q*s0>1/20. At s=s0, if b<=209/100 it is at least (5239/20000)*(6/25)*(19/25)>9/200 >= (b-2)/2. If b>209/100, then s0>=21/80 and the left side is at least (5239/20000)*(21/80)*(59/80)>1/20 >= (b-2)/2. This completes the strict inequality in the second case. QED.

## 3. Near-supercritical theorem has no upper order restriction

Agent147's near-supercritical proof (section 4 of [zhai-all-orbit-mean-cost-bands.md](../../agent147/research/zhai-all-orbit-mean-cost-bands.md)) in fact extends verbatim to all m>=q+2 for q>=5, h in [m-1,m], rather than requiring m<=2q+1. The only potential dependency is the zero-cycle dominance statement: for n>=1, max d_n<=m-n-1<=m-2, while I_k>=I_1>=m-2 for all k>=1, so it holds irrespective of how many extra cycles there are. In n=0 the full-grid comparator min(d_0,I_1) gives a lower bound for the actual metric even if that grid is incomplete, hence the same D>=m-(m-h)/2. The cubic telescoping argument uses only distinct prefixes of length <=q<m. Its scalar bound c=m/(2h)<=7/12 follows from m>=q+2>=7, not from an upper bound on m. All remaining inequalities in that proof involve only q,c, and delta=m-h. Thus its stated upper order restriction is unnecessary. For h>=m the pinned A12 supercritical theorem is all-real and even allows unequal jump costs; it already applies at every m. This is a scope extension of Agent147's proof, not independent novelty for its original range.

## 4. Reproducible diagnostics (not proof substitutes)

The exact rational script three_feedback142.py checks the new envelope on complete metrics with up to four cycles and the global Lipschitz inequality on rational diameter pairs. Local PASS: 400 cases and five exact scalar margins. The all-cycle scan three_cycle142.cpp independently evaluates the literal metric by integer arithmetic on real-phase intervals (Q=32). Seed 142, 150,000 sampled cases, q=3..60, 2q+2<=m<=3q+1, inactive: no violation of R_q, no violation of 2/3. Best observed excess -0.0014627859571218746, at q=39,m=116,v=39,z=65,h=116,phi=3/4; exact ratio 27883954176/41924812800. All decision comparisons are exact integer cross-multiplications; selection of sampled parameters is not exhaustive.

Remaining: the unrestricted middle-cost three-cycle order range, larger finite orders and irrational phase differences, and the original discrete/hybrid reduction. The mathematical proof of sections 1–3 does not rely on the finite diagnostics.
