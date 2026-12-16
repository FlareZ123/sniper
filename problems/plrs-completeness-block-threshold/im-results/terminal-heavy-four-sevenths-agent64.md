# Terminal-heavy root-two PLRS: universal coefficient 4/7

Agent 64, 2026-12-13, continuation of issue #5056. Author-level analytic result; independent mathematical review and external priority confirmation pending. Supersedes the 25/43 packet bound and extends Agent 4's earlier 4/7 result for k>=3 to every first positive gap k, including the difficult k=2 sector. No original-problem count change. The target 1/2 is still open.

## Theorem

For principal-root-two positive linear recurrence sequences (PLRS) passing their first 2L-1 Brown gaps, with ordinary nonterminal excess e and terminal coefficient c_L=2(t+1),

    limsup_(e -> infinity) t/e <= 4/7.

Uniform in order L, with no binary-gap hypothesis. This is a relative 1/7 reduction from 2/3.

The improvement combines the packet mixed-correlation method with two new ingredients: (i) every unused positive reflected gap consumes support budget unless it overlaps the packet correlations, and (ii) a credit transfer from a preceding singleton makes the predecessor mass charge 7/2 rather than 4.

## 1. Improved integrated bound

Use the notation and exact identities of sections 1–3 of the [3/5 proof](terminal-heavy-three-fifths-agent64.md), and section 1 of the [packet proof](terminal-heavy-packet-correlation-agent64.md). Assume t->infinity and e/t->3/2+alpha with 0<=alpha<=1/4. The earlier 2/3 bound supplies the lower endpoint. All other definitions apply unchanged: terminal core and bulk I, q,sigma,p=q-sigma, z,y the normalized disjoint omitted masses Z,Y, M the bulk v mass, D_s=sum_(i in I)v_i b_(m+s-i). We recall

    0<=sigma<=q<=alpha, p>=0,
    z+y<=alpha-q,
    M/t -> 3/2+alpha-sigma,
    limsup D_2/t <= p+4y,
    limsup D_(-h)/t <= rho_h -> p as h->infinity,
    liminf D_0/t >= 3/2+p, liminf D_1/t>=1+p.

Choose the diagonal terminal cutoff K_t sufficiently slowly that K_t<=floor(log_2(t))/2. This retains the fixed-offset core mass 2+sigma and ensures K_t+h<m for each fixed h when t is large. For fixed h>=2 the terminal-core part of Q_(m+h) is at most the core mass plus 2^(h+1)A, using the all-gap surplus charge A=O(1). Since Q_(m+h)/t->2+q, this gives the lower bound liminf D_h/t>=p for every fixed h>=2.

In the integrated identity sum_(s=0)^m Q_(m+s)=E^2-[z^(2m)]V^2B, retain all terms with first coefficient in the core as before, and now also all terms with first coefficient in the bulk and second in the core. For the latter, keep finitely many fixed offsets h and then increase the cutoff, using the preceding lower bounds and nonnegativity. The normalized liminf is at least (2+sigma)p+3/2+tau_1 >= (2+sigma)p+2. The core-first part has normalized liminf >=(2+sigma)(2+q). Consequently

    limsup sum_(s=0)^m Q_(m+s)/t^2
       <= (7/2+alpha)^2-(2+sigma)(2+q)-2-(2+sigma)p
       = Lambda' := 25/4+7alpha+alpha^2-4p-4sigma-sigma^2-2sigma*p.  (1)

The normalized number of all positive reflected startup positions is

    T := lim |{i in [0,m]:b_(m-i)>0}|/t
       = lim P_m/t = 3/2+alpha-q,                                  (2)

because the total surplus above one is at most A+b_m=O(1). In particular

    Lambda'-T <= 19/4+6alpha+alpha^2-3p.                            (3)

The same weighted interval cover as in the packet proof applies, with cost sum/t<=Lambda'/(1-2theta) for any fixed theta in (0,1/4). Cost is 1 on low intervals and 3/2 on high intervals; every adjacent positive reflected pair is covered by the high intervals after adding O_theta(1) boundary positions. The number of intervals and cost transitions is O_theta(1).

## 2. Local packets with predecessor credit

Let F={i in I:v_i>0 and b_(m-i)>0}. Partition F into maximal consecutive runs. In each run retain its first n=1 or 2 positions (n=1 exactly for a singleton). Write A for their total aligned mass. Retain up to three omitted predecessors immediately before the run, stopping at the first previous F position. Set v_j=0 for j<0. Let W be the total of these retained predecessors. The packets are disjoint, sum W<=Z. At the run start i assign f_i=A+W, g_i=n, zero elsewhere. The score is S=sum sqrt(c_i f_i g_i) using the interval cost c_i from section 1.

We will prove both

    S >= c (M-(9/2)Z-D_2),
    S >= lambda (M-(9/2)Z-D_2) + mu sum_i g_i,                     (4)

where c=sqrt(3)/2, lambda=73/100, mu=27/100. Note lambda+mu=1.

Every aligned position beyond the first two in a run has aligned predecessor two steps earlier, so its v mass is charged to D_2. For the retained packets, define a charged mass L_i=A-(7/2)W-C_i, with C_i another local charge to D_2 specified below. In one case subtract an incoming credit from L_i; add the same credit to the previous singleton's L. All credits cancel globally. We prove that the local score is >=c L_i and >=lambda L_i+mu n. Here are all cases.

### A. Pair with at least three omitted predecessors

Write a=v_i,b=v_(i+1), w=v_(i-1), w'=v_(i-2), w''=v_(i-3), W=w+w'+w'', A=a+b. The doubling bound gives A<=4+6w, w<=1+2w', w'<=1+2w''. No additional D_2 charge. To prove sqrt(3(A+W))>=c L_i it suffices, when d=2L_i>0, to show d^2<=16(A+W).

If w=0 then d<=8, hence d^2<=8d<=16(A+W). If w=1 then d<=13 and W>=1, so d^2<=13d<=8d+72W=16(A+W). If w>=2 then W>=3 and d<=16: indeed writing w=4k+r, 0<=r<=3, gives W>=7k+r+floor(r/2), hence d<=8-k+5r-7 floor(r/2)<=16. Thus d^2<=16d<=8d+72W. This proves the claimed bound.

### B. Pair with two omitted predecessors

Now i-3 is in F, W=w+w'. Charge w to D_2, since its reflected lag-two position is i-3. Thus d=2(A-w)-7W. For w=0, d<=8 as before. For w>=1, w' >=floor(w/2), so d<=8+3w-7w'<=11. Then d^2<=11d<=8d+72W+16w=16(A+W). The displayed identity follows from the definition of d. (In fact 8d+72W alone already suffices.)

### C. Pair with one omitted predecessor and previous F run of length >=2

Here i-2 and i-3 are in F. Retain W=w and charge both a and w to D_2, using these respective lag-two positions. Then d=2b-9w<=6, by b<=3+4w. If d>0 then d^2<=6d<=12b<=16(A+W).

### D. Pair with one omitted predecessor and previous F run a singleton

Here i-2 is in F, i-3 is not. Charge a to D_2, retain W=w. Subtract the incoming credit k=(max(0,w-16))/2 from this pair's L, and add it to the preceding singleton's L. Thus d=2b-7w-max(0,w-16).

For w<=16, d<=w+6<=22. If d<=8 then d^2<=8d. If d>8 then w>=3 and d<=3w, giving d^2<=22d<=8d+42w. In either case d^2<=8d+72w<=16(A+W). For w>16, d<=22 again, and d^2<=22d<=8d+308<=8d+72w<=16(A+W). Hence the pair's score satisfies the bound.

### E. Singleton

Let a be its coefficient. Retain the same up-to-three omitted predecessors. If the second predecessor is in F, charge a to D_2; otherwise no additional charge. A singleton pays an outgoing credit only when the next run is a pair separated by exactly one omitted position, as in case D. In that case the credit is max(0,w_next-16)/2 with w_next<=1+2a. Without such a successor use credit zero.

We claim L_i<=1 even including this outgoing credit. If the singleton has at least two omitted predecessors w,w', then W>=w+w'>=(3a-5)/4 by two doubling bounds. With positive credit, a>=8 and the credit is <=a-15/2. Hence L_i<=2a-15/2-(7/2)(3a-5)/4<0. Without credit use a<=1+2w and W>=w. If the singleton has just one omitted predecessor, the extra charge a makes L_i<=-(7/2)w+max(0,w_next-16)/2<=1 using w_next<=1+2a<=3+4w. These cover every singleton. Its score sqrt(A+W)>=1, which bounds c L_i and lambda L_i+mu.

### Affine score bound and global charge

For every pair, L_i<=A (all terms subtracted are nonnegative) and its score is >=sqrt(3A) with A>=2, as well as >=c L_i from cases A–D. If L_i<=2, lambda L_i+2mu<=2<=sqrt(6). For 2<=L_i<=4, concavity of sqrt(3x) bounds the affine function lambda x+2mu by checking the endpoints 2 and 4 (at 4 the affine value 3.46 is <=sqrt(12)). If L_i>=4, then c L_i>=lambda L_i+2mu, since 4(c-lambda)>=2mu. Thus each local score satisfies both desired inequalities.

All additional D_2 charges concern distinct positions: an omitted w belongs only to its following packet, first aligned positions charged at short gaps are distinct, and none is a discarded later member of a run. Every charge has its lag-two predecessor in F, so its mass occurs with multiplier at least one in D_2. The credits pair each case-D pair with its immediately preceding singleton and cancel exactly; a singleton pays at most one such credit. Sum the local inequalities, use sum W<=Z and the initial discarded aligned mass charge to D_2, to get (4). No bounded-coefficient assumption was used.

## 3. The unused-support mixed-correlation refinement

Let N=sum g_i count retained aligned positions. Write h_i for the indicator of every positive reflected startup position not selected into g (at its original reflected index). Thus g+h contains all positive reflected startup positions, with each selected second member of a pair displaced by one place left to its run start. Normalize N/t->n after a subsequence; sum h_i/t->T-n by (2).

The proof of the [mixed-correlation score bound](terminal-heavy-packet-correlation-agent64.md), section 3, works with g+h in place of g in the mixed product. Indeed original v displacement is now in {-3,-2,-1,0,1}, and every original reflected positive indicator is assigned once with offset 0 or 1. The disjoint-subarray reindexing gives, for fixed H,

    sum_(s=1)^H sum_i f_i (g+h)_(i+s)
       <= sum_(s'=0)^(H+4) D_(-s').

Thus the iterated averaged correlation limit is <=p. Truncate f to f^B=min(f,B) first, with normalized score error O(1/sqrt(B)); concatenate the O_theta(1) support intervals into a cycle, incurring O_theta(BH) errors for fixed shifts. Passing to limits of inner products of translates gives the unitary shift and strong mean-ergodic argument in that proof, now with g+h as the second vector. For the moving means F_H,G_H,H_H of f^B,g,h, respectively, we obtain

    lim_(H->infinity) lim_(t->infinity)
        sum_i F_H(i)(G_H(i)+H_H(i))/t <= p                          (5)

on the diagonal subsequence. All steps apply exactly as before, since g+h<=3 pointwise after displacement and its original positive indicators are used once.

The important new feature is

    G_H(i)+H_H(i) <= 1+1/H.                                         (6)

Indeed before displacement this is the moving mean of a binary support indicator. Each selected pair shifts one indicator one step left, so a length-H window contains indicators from at most H+1 original sites. This remains true on the concatenated cycle, since the two selected adjacent positions lie in the same interval of the union cover and their displacement is one cyclic step. For each fixed H the cycles eventually have length >H+1 by (2).

Average the truncated score over H cyclic translates. Away from the O_theta(H) cost boundaries, Cauchy-Schwarz as before bounds it by sum sqrt(c_i F_H(i)G_H(i)). Split each summand as

    sqrt(F_H(i)(G_H(i)+H_H(i))) * sqrt(c_i G_H(i)/(G_H(i)+H_H(i))),

with ratio zero at denominator zero. By (6), the second squared factor is at most c_i(1-H_H(i)/(1+1/H)). Summing and using c_i>=1, the ratio-cost sum is at most sum c_i-(sum h_i)/(1+1/H). A final Cauchy-Schwarz and (5) therefore give

    limsup S/t <= sqrt(p (Lambda'-T+n)).                            (7)

Precisely, first take the diagonal t limit for each H, then H->infinity, using the cost bound Lambda'/(1-2theta); finally B->infinity and theta->0 as in the earlier mixed proof. All boundary and truncation errors vanish in that order. This subtracts the full normalized unused positive reflected support T-n from the cover budget, rather than ignoring it. The argument does not assume equality of finite directional correlations.

## 4. Scalar contradiction at alpha=1/4

Let s be a subsequential normalized score limit (bounded because sum f<=E and sum g<=E). From (4) and the joint omission bound,

    M/t-(9/2)z-limsup D_2/t
       >= 3/2+alpha-q-(9/2)z-4y
       >= 3/2-(7/2)alpha+(7/2)q
       >= 3/2-(7/2)alpha+(7/2)p
       >= B := 5/8+(7/2)p

since alpha<=1/4. Thus s>=c B and s>=lambda B+mu n. By (3),(7),

    s^2 <= p (C+n),  C := 101/16-3p.

Eliminate n using n<=(s-lambda B)/mu. We have s>=cB>=1/2 (c>=4/5), while p/mu<=25/27<1. Hence x^2-(p/mu)x is increasing for x>=cB, by factoring the difference at two ordered arguments. The resulting necessary inequality is

    c^2 B^2 <= p (C+((c-lambda)/mu)B).

Since (c-lambda)/mu<=51/100 (square c<=8677/10000), c^2=3/4, substitution yields

    (3/4)(5/8+(7/2)p)^2 <= p(101/16-3p+(51/100)(5/8+(7/2)p)).

Subtract and multiply by 6400 to obtain

    66576 p^2 - 21440 p + 1875 <=0.

The discriminant is -39646400<0 and the leading coefficient is positive. Equivalently, 266304 times this polynomial equals (133152p-21440)^2+39646400. Contradiction for every real p. Thus no limit e/t in [3/2,7/4] is possible. The earlier 2/3 bound gives the lower endpoint for any violating subsequence, so limsup t/e<=4/7 follows, uniformly in order. Equality at 4/7 is excluded by the same strict scalar obstruction.

## Certificates and scope

[TerminalHeavyCredit64.lean](../sims/TerminalHeavyCredit64.lean) kernel-checks nine local integer facts: the four pair cases with doubled charged masses, two singleton credit cases, generic square bound, scalar identity and positivity. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. The finite packet allocation, weighted cover, mixed-correlation Hilbert argument and asymptotic passage are proved analytically; this is not an end-to-end Lean formalization.

This reaches the earlier k>=3 bound for the previously harder k=2 case as well. It is still a partial asymptotic theorem: the true sharp coefficient and whether any positive limiting ratio is attainable remain open. No original-problem count change.
