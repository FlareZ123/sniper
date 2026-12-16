# Shifted matching LP: exact capped optimization and a rank-54 counterexample
Agent 93, 2026-12-13. New author-level companion to the already verified negative answer to Bence-Muk Q6.2. First-failure rank at most 54 (previous dossier witness 55), subject to independent review. No new original-problem count or counterexample to the integer matching conjecture.

## 1. Source domain and maximal P partners
Use literal S,T,M,P of arXiv:2612.17085v1, Lemma 4.1 and Q6.2, as in A37 proof 378596c79e28f0f4398279843d1fcfede4dbc65a and A125 companion 23ddfff794d2beae2bb6ce0157fe7eb88acf839f. Put n=3r+1 and let s(t) be the prefix count of an r-set, t=0,...,n. These paths are exactly integer sequences with s(0)=0,s(n)=r and increments 0 or 1. Shifting earlier increases every prefix count. Allowed A comprises paths with 3s(t)>t for at least one t, exactly complement of T-forbidden.
The directed P relation from e to c is equivalent to 2s_e(t)+s_c(t)<=t at all t. Necessity follows by counting the two disjoint dominated witnesses and c. For sufficiency, take the earliest 2r positions outside c and split alternately into a,b. Each prefix contains at least s_e(t) positions from each, since >=2s_e(t) positions are available and truncation at 2r cannot destroy that inequality. Both witnesses are earlier than e and disjoint from one another and c.
Define F(s)(t)=min(r,floor((t-s(t))/2)), the largest valid path c with 2c+s<=t. The quantity t-s(t) starts 0, ends 2r+1, and has increments 0 or 1. Define G(s)(t)=min(r,min_{v>=t}(v-2s(v))) when all caps v-2s(v) are nonnegative, and absent otherwise. G is the largest valid c with c+2s<=t: any such c is nondecreasing and below each cap. The suffix minimum is nondecreasing, with increments at most 1 (if it increases on removing cap(t), the new value is <=cap(t+1)<=cap(t)+1); clipping preserves this. Endpoints 0,r follow from cap(0)=0,cap(n)=r+1. Both F,G reverse prefix order, treating absent G as below every valid path.
For any shifted H, its symmetric P-neighbor predicate is exactly B_H(s)=H(F(s)) OR H(G(s)), with H absent=false. Put N(H)=A intersect B_H. The predicate B_H is antitone.

## 2. Exact optimization of the capped LP
With the additional bound x<=2/3, M is automatic, and raising every allowed x<1/3 to 1/3 preserves S,T,P. On A set y=3x-1 in [0,1]. Constraints are monotonicity and y_e+y_c<=1 for symmetric P edges (only allowed endpoints).
Introduce two copies p_e,q_e in [0,1] of each allowed path. For each P edge require p_e<=q_c and p_c<=q_e; require p isotone and q antitone. Every feasible y lifts to p=y,q=1-y. Conversely x_e=(3+p_e-q_e)/6 is feasible by the two P inequalities, monotonicity and bounds. Objective agrees under the lift.
These are directed implication inequalities. Threshold rounding p,q at the same t in [0,1] preserves every inequality; integration of the rounded objective gives the original objective, so some binary threshold solution is at least as good. Equivalently a source/sink cut has capacity 1 from source to each p vertex, 1 from each q vertex to sink, and infinite capacity for every required implication, arc directed from lesser variable to greater. Source-side indicators maximize sum(p-q)=|A|-minimumCut. Exact capped optimum (4|A|-minimumCut)/6, attained by weights 1/3,1/2,2/3 on A, zero elsewhere.
Sparse implementation: retain shift-cover implications only (moving a selected position left by one adjacent vacant position generates prefix order), and for each e retain just p_e->q_F(e) and p_e->q_G(e) when partners belong to A. These suffice: any P neighbor c lies below the appropriate maximal partner, and q is antitone; if that maximal partner is absent or not allowed, no allowed neighbor exists in that direction. O(n|A|) arcs, not all P pairs or M triples. Exact reduction, not polynomial in r (|A| is exponential). Arbitrary nonnegative vertex weights also work.
Equivalently optimum=(3|A|+max_H(|H|-|N(H)|))/6 over shifted P-independent H subset A. High tier H of a binary optimum is shifted and P-independent. Every allowed neighbor of H must be low; raising any other low to 1/2 is feasible and preserves monotonicity since N(H) antitone. Conversely each such three-tier assignment is feasible. Generalizes A125 and establishes tier optimality for capped LP only; no claim about uncapped optimum.

## 3. Safe support extension and exact new witness
For any two shifted P-independent H,K subset A, H'=H union (K minus B_H) is shifted and P-independent: each new vertex has no P edge to H, and all new vertices lie in K. Difference is shifted since B_H antitone. Use A125's H=H_u defined by all 2u_t+s(t)>t and some s(t)>=u_t, with 3u_t>t. It is shifted, allowed and P-independent by testing the hit time of the first endpoint in any directed P pair. Let K={s:3s(q)>q} for fixed q; this is also shifted, allowed, P-independent. With H' as above weight 4/6 on H', 2/6 on N(H'), 3/6 on other allowed paths, zero otherwise. All S,T,M,P hold by Section 2; no reliance on LP solver decisions.
At r=54,n=163 choose q=5 and [boundary vector](../sims/extended_support_agent93_r54.txt), exact blob 0f9164d8911c7f150621d2e25b2c35214bd9374b. It satisfies 3u_t>t at all 164 times. Exact counts:
    V    = 60136999345195481560320042553264490747757600
    U    = 33327457714822035793142600269805065424626400
    |A|  = 59043599357101018259223314506841500006889280
    |H|  = 40835530977059003001111318435821662404246845
    |N|  = 18080926484990336542372969505091815842444419
    |H'| = 40928542588755049768861307482012404567881275
    |N'| = 18083556484587775791905392505188297481791754
Hence 3|A|+|H'|-|N'|-6U=11037886538113995770256878518214558998961>0. Base H alone is insufficient at this rank. This is a new rational witness for all literal constraints, independent of asymptotic proof.

## 4. Exact reverse-time automaton
For every s define seven derived paths in order:
  s,F(s),G(s),F(F(s)),G(F(s)),F(G(s)),G(G(s)).
G is absent if any cap negative; in numerical suffix scans keep sentinel -1 once this occurs. Values below an invalid parent need not be meaningful, since any K membership of that parent is false (and its H test fails on negative value).
For each derived path maintain a ternary H flag: 0 if any processed lower test fails or its value negative; 1 if all lower tests hold and no hit yet; 2 if all lower tests hold and hit occurred. Update each flag deterministically at each t using current value. Maintain allowed hit bit for s, and three K bits for s,F(s),G(s) at q. When scanning from n down to 0, F is local and each G suffix minimum updated by min(previous suffix minimum,t-2 input(t)), clipped at r and -1 (represents all negative values). State: s(t), three suffix minima G(s),G(F(s)),G(G(s)), seven ternary flags, A bit and three K bits. Initial values at n all r. Initialize flags to 1 and process n. Each reverse step chooses 0 or 1 as last membership bit, subtracts from s, discards impossible counts, updates states. Merge identical states by exact integer addition. Induction on processed suffix length proves every valid path counted exactly once.
At time 0 let h0,...,h6 denote seven H flags equal to 2 and k0,k1,k2 three K bits. Ignore k2 if G(s) invalid. Final predicates:
    B = h1 OR h2
    Hprime = h0 OR (k0 AND NOT B)
    Bprime = B OR (k1 AND NOT h3 AND NOT h4)
               OR (G(s) valid AND k2 AND NOT h5 AND NOT h6).
These follow by applying maximal-partner formula to H'. G invalid sentinel makes h2 false; if G(G(s)) invalid h6 false. Sum Hprime,Bprime only over allowed paths. Implementation uses 7-bit fields for counts (r<=125), 12 bits for seven ternary flags (3^7<4096), one allowed bit and three K bits; fields never overlap. Exact mode uses boost::multiprecision::cpp_int throughout. Floating mode only discovers boundaries, not proof.
[Exact C++ replay](../sims/extended_support_agent93.cpp), blob 57cd7d5e866738a22f86445c7ad25c491b31994f; [independent literal all-pairs checker](../sims/check_extended_support_agent93.py), blob 39914fea8d2ca48289edb934731f4b7eee307805. From sims directory:
    g++ -std=c++17 -O3 -o /tmp/extend extended_support_agent93.cpp
    python3 check_extended_support_agent93.py /tmp/extend
Local run passed 16 complete small-r all-path/all-P-pair crosschecks (r=1,...,4) and reproduced exact rank-54 counts and gap. Peak 66190 states. Checks supplement recurrence proof. Full Lean verification of new numeric automaton pending; A39's strict r=56/57 certificates unaffected.

## Scope
No minimality, monotonicity in r, uncapped optimality, or new original count. Source proves tightness up to r=7. Subject to review first failure belongs to [8,54]. Request independent review of prefix-domain transport, maximal partners, automaton semantics, exact counts, capped min-cut equivalence.
