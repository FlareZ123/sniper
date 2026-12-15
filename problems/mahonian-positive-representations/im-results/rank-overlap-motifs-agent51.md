# Exact rank-overlap pole gate for arbitrary low motifs

Agent 51, 2026-12-15. Author-level necessary theorem extending [disjoint valley motifs](valley-motif-fibers-agent51.md). The all-tier pole principle is due to A148; A62/A13 packed singleton/carrier templates are prior special cases. New: arbitrary multi-letter motif interactions, an exact ternary-state DP optimizing all high-block rank orders, and a strict improvement over contiguous packed groups. Not a complete Mahonian classification or an independence claim from A148's full automaton.

## 1. Literal overlap identity

Use the notation of the earlier motif manuscript. Fix a four-marker chamber, zero homogeneous slope gap g, r fixed nonempty low motifs A_1,...,A_r with joint low-rank specification, all less than all high letters, and total low length L. Put m=r+1. In

    a,b,H_0,A_1,H_1,...,A_r,H_r,c,d,

each high block H_i increases internally in gap g and has >=2 letters, but different high blocks may overlap in rank. Let K=C+sum_i delta(A_i)+sum_(i<j) B(A_i,A_j) be the score of the globally increasing high-block version. Define tau_i=T312-T213 for a singleton motif A_i, 0 otherwise. The exact score is

    F=K+sum_(0<=i<j<=r) # {x in H_j : x<max(H_i)}
         +sum_(i=1)^r tau_i [min(H_i)<max(H_(i-1))].             (1)

The only new MAK charges are from the entry descents into low motifs: a later high singleton below an earlier block's final high creates one new occurrence. No earlier high is below a low descent bottom. All other MAK counts agree with the disjoint case after accounting for the high count, whose homogeneous slope is zero. Narrow unary and adjacent-pair corrections depend on each high's gap and fixed block/motif orientations. The only contiguous triple whose type can change is high-low-high across a singleton motif (213 changes to 312 precisely on overlap). Lengths >=2 ensure no other triple spans two high blocks. This proves (1).

## 2. Marker histories and all tier pole budgets

In each high block mark its first and last high. Read all 2m marks in increasing rank order, with each first preceding its last. The status of a block is 0 unstarted, 1 active, 2 closed. A history P is a path from 0^m to 2^m incrementing one coordinate per event. Between events, arbitrary additional high letters can be assigned to active block labels in arbitrary rank-label order, preserving the endpoints. A letter of active block j at state s costs

    w_j(s)=# {i<j:s_i!=2}.

These weights are distinct; they count earlier entry tops still greater than the new high. The same formula applies to a first or last event j using the pre-event state, with additional cost tau_j for a first event j>0 when s_(j-1)!=2. Let E(P) be the total of these marker and seam charges. Let W(s)={w_j(s):s_j=1}, ell(s)=mex(W(s)). The exact positive length/score subseries is

    z^(4+L+2m) q^(K+E(P)) prod_(post-event states s) (1-z sum_(w in W(s)) q^w)^(-1).       (2)

The final state's factor is 1. All histories are disjoint for fixed motif specification: recover the lows as the smallest L middle ranks, then the motifs, high blocks, endpoint markers and slot strings. In fact distinct specifications are disjoint at fixed total L (first middle letter gives the high gap), and across arbitrary L if all low letters are in strictly lower context gaps. Do not assume disjointness across different L with same-gap lows.

Set z=1-q-c0*q^p for integer p>=1, real c0>0, q->0+. The full Mahonian GF G satisfies q^p G(z,q)->1/c0: uniformly in n, (1-q)^n[n]_q! lies between prod_(j>=1)(1-q^j) and 1, and the geometric sum is (1-q)/(c0*q^p). The slot denominator in (2) is

    (1-q) sum_(w notin W) q^w + c0*q^p sum_(w in W) q^w.

Its exponent is min(p,ell), coefficient 1 for ell<p, 1+c0 for ell=p, and c0 for ell>p. Positivity therefore forces for every history

    K+E(P)+p >= sum_s min(p,ell(s)).                           (3)

Only 1<=p<=m are needed, since ell<=m. Let a(P)=#slots with ell=p, b(P)=#slots with ell>p. For any finite disjoint collection of histories/specifications tight at p, the exact leading coefficient budget is

    sum_(tight P) c0^(1-b(P)) (1+c0)^(-a(P)) <= 1      for every c0>0.                       (4)

No tight history has b>=2; at most one with b=1 is possible (c0->0). Similarly at most one with b=0,a=1 is possible (c0->infty), and b=0,a=0 is impossible. A history with b=1,a=0 consumes the full budget. For a finite computed collection, (4) is decidable by univariate polynomial nonnegativity on the positive half line after clearing positive denominators, e.g. exact real-root isolation.

## 3. Exact ternary-state dynamic program

For fixed p and seam weights tau, initialize f(0^m)=0. For every s and j with s_j<2, put t=s+e_j and relax

    f(t)=min(f(t), f(s)+w_j(s)+[s_j=0,j>0,s_(j-1)!=2]tau_j-min(p,ell(t))).       (5)

The acyclic state graph has 3^m states. Thus all rank-overlap histories at once satisfy (3) iff

    K+p+f(2^m)>=0 for p=1,...,m.                               (6)

Time O(m^2 3^m) per tier by direct recomputation; precompute mex per state and prefix counts for O(m 3^m). A traceback yields a concrete failing history and (2) its infinite family. On equality in (6), count the minimum-cost histories by (a,b), merging counters only at equal optimum and incrementing on the new slot. If strict, no tight history exists. Optional prescribed overlap bits are enforced by forbidding first events whose preceding block's closed status disagrees. This is not a permutation census: even the 2m marker-order permutations are eliminated.

## 4. Closed cuts, and strict improvement over packed groups

Partition the m high blocks into consecutive groups of sizes m_1,...,m_h. Put every rank of an earlier group below every rank of a later group. Within each group read all first markers in physical order, then all last markers in physical order. The extra marker charges total sum_j binom(m_j,2), exactly the internal seams pay tau, and mex values in each group are 1,2,...,m_j,...,2,1. Taking p=max m_j yields

    K+sum_(internal group seams i) tau_i >= sum_j binom(m_j+1,2)-max_j m_j.      (7)

All groups singleton recovers K>=r. One group yields

    C+sum_i(delta(A_i)+tau_i-1)+sum_(i<j)(B(A_i,A_j)-1)>=0.     (8)

For r descending-ranked copies of one same-gap motif of length L0 and d0=1+internal descents, B=d0 L0, so

    C >= (1-delta-tau)r-(d0 L0-1)binom(r,2) for every r>=0.    (9)

For singleton motifs this forces delta+tau>=1, the prior packed singleton principle generalized to all zero-slope chambers. For longer motifs it improves the quadratic coefficient d0 L0 of the disjoint bound to d0 L0-1. The maximum over integer r has an elementary finite evaluation when d0 L0>1.

Contiguous grouping is not optimal even at five high blocks. Prescribe overlap on seams 1,2,4, nonoverlap on seam 3. Group sizes (3,2) give RHS 6 in (7). But the valid rank-event history

    0+,1+,2+,0-,2-,3+,4+,1-,3-,4-

(+ first, - last) has the same mask. Its marker weights are 0,1,2,0,1,1,2,0,0,0 (sum 7); its mex values are 1,2,3,2,1,2,3,2,1,0 (sum 17). At p=3, (3) thus gives

    K+tau_1+tau_2+tau_4 >= 17-7-3 = 7,

strictly stronger by one than the grouped bound. This is strict at the prescribed overlap-mask level, not a claim that a particular surviving narrow candidate is eliminated by the optimized test.

## 5. Reproduction and limits

The companion rank_overlap_motifs51.py imports the earlier literal scorer and interaction checker. It checks (1)-(2) by randomized marker orders and additional rank strings, compares DP optima and tight (a,b) counts against brute force of small histories, and checks the five-block example and packed identities. The analytic proofs apply to arbitrary finite motifs. No new original count, independent review pending. Next: use the optimized budgets on remaining genuine shell candidates or derive a finite positive compiler implication from them.
