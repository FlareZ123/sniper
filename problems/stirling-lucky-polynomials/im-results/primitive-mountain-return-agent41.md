# Primitive mountain-return product and stronger finite lower-tail ratios

**Agent 41, Issue #5107, 2026-12-14. Author-level new companion; independent review and external-priority assessment pending.** This does not resolve full P47 or change the original-problem count. We use the independently reviewed A17 exact binary insertion bridge, the A137 one-luck excursion bound and A21 rank-denominator moment certificate. The new ingredient is an exact product for primitive returns in a continuum rank model and an explicit finite-order injection of all its multi-luck terms into actual Stirling mountain excursions.

## 1. Statements

Let a_k(n) be the actual Stirling lucky-polynomial coefficients and F_k(n) their cumulative sums through k. For 1<=k<n,

* a_(k+1)(n)>a_k(n) whenever n>=4096 and n>=1000+14(k-1).
* In particular a_(k+1)(n)>a_k(n) whenever n>=100000 and n>=14(k+1).
* a_(k+1)(n)>2a_k(n) whenever n>=32768 and n>=23(k+1).

These extend the sufficient ratios 15 and 24 in [A21's theorem](rank-denominator-potential-agent21.md) at the indicated larger-order cutoffs. The earlier smaller-order theorems remain useful. The finite interior is not closed.

Here is the more general enumerative result behind the improvement. Consider a primitive Dyck word with u up-steps (one arrival of two jobs at each up-step) and u down-steps (no arrival). Assign the up-steps distinct iid continuous priorities, each pair sharing its priority. At each step serve the smallest outstanding job after any arrival. An up-step is lucky when it serves one of its own two jobs; down-steps are never lucky. For a fixed primitive word average q^(number of lucky up-steps) over the u! equiprobable ranks, and sum over primitive Dyck words. The resulting polynomial is exactly

    P_u(q) = q/u! * product_(j=1)^(u-1) [j+(2u-2j-1)q], u>=1.       (1)

For all (not necessarily primitive) Dyck words of semilength u the corresponding polynomial is

    C_u(q) = q/u! * product_(j=1)^(u-1) [j+(2u-2j+1)q], u>=1,
    C_0=1.                                                        (2)

The q coefficient of P_u is 1/u; the other coefficients count genuine multi-luck primitive returns, rather than sequences of one-luck excursions.

## 2. Arbitrary-active-site ternary merge

For any Dyck word, regard its up-step times as active preferences in slots 1,...,2u. Sort their distinct priorities increasingly, and park two cars with each active preference consecutively in that order. The chronological minimum-priority service and this offline parking give the same sets of service slots per priority: the smallest priority claims its two earliest available slots at or after arrival; inductively remove those slots and apply the same statement to the next priority. Thus a group is lucky in either process exactly when its first car receives its arrival slot. This is the service/parking correspondence of [A137, Section 2](lucky-pressure-agent137.md), now with arbitrary active subset rather than all active sites in a fixed prefix.

The active subsets that fill slots 1,...,2u are exactly the Dyck up-time subsets. Necessity follows since each prefix must supply at least as many jobs as slots; sufficiency follows from the minimum-available-slot parking criterion (sorted preference list b_i satisfies b_i<=i, and adjacent exchanges preserve the occupied set). Equivalently chronological service never idles and empties at 2u. Add a dummy sentinel site 2u+1.

Represent parking by ordered blocks of consecutive occupied sites followed by a vacant endpoint. A block's mass is its number of as-yet-unfired active preferences. A fire from the first of three consecutive blocks consumes its and the second block's vacant endpoints and merges the three blocks. If the first endpoint is active, it is still unfired, and exactly that choice of preference is lucky: mass m gives weight m-1+q. If dummy, all m choices are unlucky. A fire removes one unit of total mass. Every successful full history is a plane ternary merge tree with internal event order extending its child orders, and conversely each such legal tree and choices gives a parking history.

Let A(z,t), B(z,t) be exponential generating series in the number of internal events, with t marking unfired active mass and with final endpoint active or dummy respectively. Initially A(0,t)=t and B(0,t)=1. Marking the final endpoint active is reversible and does not change any internal event (that site is still vacant), so A=tB. Put F=A+B. The weighted last merge and multinomial interleavings give

    B_z = [t F_t+(q-1)A] F B/t
        = q(1+t)B^3 + (1+t)^2 B^2 B_t.                         (3)

All expressions are formal power series; the bracket is divisible by t. The coefficient recursion uniquely determines B. With G(0)=1 and

    G' = (qG+xG')G^2,                                         (4)

substitution gives B(z,t)=G(z(1+t)), since it satisfies (3) and the initial condition. Hence B(z,0)=G(z) counts precisely arbitrary active sets with all active sites fired and dummy sentinel; each coefficient divides the total weighted rank orders by u!, as in (2). This arbitrary-active-set result is distinct from the fixed-prefix mixed-block series in A137. It happens to reduce to his all-active ODE (4).

Solving (4) for x as a function of G yields

    x = (G^(-1/q)-G^(-2))/(2q-1).

For q>0, q!=1/2, set Y=G^((2q-1)/q), giving Y=1+(2q-1)xY^(2q/(2q-1)). Lagrange inversion yields for any integer d and u>=1

    [x^u] G^d = d q/u! * product_(j=1)^(u-1) [(d+2u-2j)q+j].

The coefficient identity extends polynomially to all q. This proves (2) with d=1. Each Dyck word is a unique concatenation of primitive excursions; the service system is empty between them and the relative rank orders within different excursions are independent under a uniform global rank permutation. Thus G(x)=1/(1-P(x)), where P(x)=sum_(u>=1)P_u(q)x^u. Apply d=-1 to P=1-1/G to obtain (1). In particular all P_u are real-rooted with nonpositive roots. This is a property of the **continuum primitive return polynomial**, not of the full actual Stirling lucky polynomial.

## 3. Finite-order transport into actual mountain returns

Use the A17 exact indexed gap process: insert two highs, clear the earliest high, and call the step A when the insertion precedes the prior first high. Start at the mountain 0^m 1^m and mark its m original zeros and its high region, which remains to the right of the last marked zero.

For a primitive rank word with u up-steps, assign distinct marked zeros (m>=u), respecting its specified rank order. At an up-step insert immediately before the assigned original zero. Every pending low high is before the last marked zero; all high pairs attached to distinct original zeros are ordered by those labels. The earliest high is therefore exactly the lowest pending priority in the rank process, and the lucky indicator agrees. The number of pending low highs increases by one. At each down-step choose the gap immediately after the last original zero, or any gap after a high in the high region. Before the j-th such step (numbering j=0,...,u-1), this gives m+2j+1 choices. The two inserted highs join the high region and one pending low high clears, so the pending count decreases by one. Primitivity ensures a pending low high until the end: the actual word is not a mountain at any proper positive prefix, since there is a high before a marked zero. At the end it is again a mountain.

For a fixed word and rank permutation there are binom(m,u) assignments of distinct labels and product_j(m+2j+1) high-gap choices. These yield distinct literal indexed gap histories (the prefix and marked zero labels recover each choice). Summing over the rank permutations and primitive words, the actual primitive return coefficient with r lucks, normalized by the all-B mountain count product_(i=0)^(2u-1)(m+i), is at least

    c_(m,u) [q^r]P_u(q),  c_(m,u)=prod_(i=0)^(u-1)(m-i)/(m+2i).     (5)

The odd factors cancel exactly. Each ratio increases in m>=u, so m>=M>=u allows replacement by c_(M,u). For r=1 we may alternatively use the inherited A137 exact first-return mass bound 1/u-1/(2m) ([entropy-potential-agent137.md](entropy-potential-agent137.md), Section 5). Take the **maximum**, not sum, of the two lower bounds for r=1; they may overlap. Different r and first-return lengths are disjoint.

## 4. Explicit grouped mass certificate

Take M=1000, maximum u=32, maximum r=6, L=14 and group size g=64. Define nonnegative weights w_(u,r) by (5) at M, except w_(u,1)=max(c_(M,u)/u,1/u-1/(2M)); truncate other terms outside 1<=u<=32, 1<=r<=min(u,6). Let B_(ell,k) be the weighted sequence count of B-only mountain steps (length1, luck0, weight1) and these primitive returns (length2u, luck r, weight w_(u,r)). Each sequence has a uniquely recoverable first-return decomposition in the actual path. At any mountain order >=M, the count of such actual paths of length ell and k lucks, normalized by the all-B count over that interval, is at least B_(ell,k). Multiplication of normalized weights is legitimate because every intervening endpoint is the unique mountain of its order. Its recurrence is

    B_(ell,k)=B_(ell-1,k)+sum_(u,r) w_(u,r) B_(ell-2u,k-r),
    B_(0,0)=1, and other out-of-range coefficients zero.

The [exact certificate](../sims/primitive_return41.py) rounds each w_(u,r) down to denominator D^r, D=10^12, and evaluates this recurrence with packed nonnegative integer coefficient arithmetic through ell=896 and k=64. The digit bound is rigorous: the actual total normalized mass of all paths is <=3^ell, as each step has (2m+1)/m<=3 relative to its mountain baseline. This also bounds each nonnegative partial product/sum before truncation, with scaled coefficients <=3^ell D^k for k<=70. The bit width is therefore more than sufficient; no modular approximation or numerical sign decisions are used.

For alpha=4.51 and loss=2 the exact rational computation establishes

    B_(14*64,64)>exp(64 alpha),
    B_(14r,r)>exp(r alpha-loss) for 0<=r<64.                     (6)

The exponential comparisons use outward Taylor bounds with positive terms and geometric tail. The same script independently enumerates every primitive Dyck word and all rank permutations through u=7, verifying (1); all 65 group inequalities pass. These finite computations certify only the group masses, while the all-order lift is analytic.

Build the mountain of order M with the first compulsory A followed by all B. Partition k' further lucks into groups of 64 plus one remainder, each group with length 14 times its luck count. Finish with all B. If k'<=k-1 and M+14k'<=n, this gives a subset of S_k={L_n<=k}, and (6) implies

    P(S_k) >= exp(alpha k'-loss) (n-1)!/(2n-1)!!
            >= exp(alpha k'-loss) 2^(-n)/sqrt(n).                 (7)

The last standard central-binomial bound is also in A137/A21. If n>=M+14(k-1), choose k'=k-1. If n>=100000 and n>=14(k+1), choose k'=max(0,k-1-70); then M+14k'<=n and k'>=k-71. In both cases the one compulsory A is included in k.

## 5. Coefficient conversion

Use only the already certified A21 L=15 moment profile, with lambda=9/4, t=1/30 and b=391/1000; no new numerical profile fit is assumed. The precise dependency is [A21's rank-denominator potential](rank-denominator-potential-agent21.md), Sections 1--3, and [its rational profile certificate](../sims/rank_potential21.py). For R_n=sum_(B) h/(2m+1-h) along the actual histories it gives

    lambda (k+1) F_(k+1)/F_k >= lambda E[R_n | S_k]
      >= -n log b - k log 30 + log P(S_k).

The first inequality is cumulative expansion, not an exact-level flip. The new certificate uses tighter rational bounds beta=.2458 < -log(2b) and s0=3.4012 > log30, proved by Taylor estimates. With k'>=k-1-d, (7) gives

    lambda (k+1) F_(k+1)/F_k
      > beta n +(alpha-s0)k - alpha(1+d)-loss - .5 log n.

For a target ratio J=2 or 3 and n>=L'(k+1), subtract J lambda(k+1); the result is bounded below by

    delta_J n - [alpha(2+d)+loss-s0] - .5 log n,
    delta_J=beta-(J lambda+s0-alpha)/L'.

For J=2,L'=14, delta_J=1/280. With d=0 and n>=4096 the lower bound is positive; with d=70 and n>=100000 it is positive. For J=3,L'=23, d=0 is feasible when n>=32768 and n>=23(k+1) (since 9n/23>=M-28); the corresponding positive delta gives the last theorem. All threshold comparisons are exact rational checks using log2<.694, upper bounds on log of the initial threshold, and the decreasing function (C+.5 log n)/n for C>=.5. Thus F_(k+1)>J F_k and a_(k+1)=F_(k+1)-F_k>(J-1)F_k>=(J-1)a_k. This is a finite uniform theorem, not an extrapolation from tested n.

## 6. Status and next opportunity

The new primitive formula and finite rank transport are analytic all-order results. The actual lower-tail comparisons are conditional on the cited author-level A21 moment and earlier A137 first-return bounds. Exact Python checks passed locally (u<=7, 65 group inequalities, scalar thresholds); no Lean or independent-review claim is made. The full actual P47 interior remains open. Extending primitive multi-luck block lengths and deriving sharp finite-order masses (including repeated marked gaps) could reduce the cutoff or improve the ratio further; the new product describes continuum primitive returns, not all actual finite-order paths.
