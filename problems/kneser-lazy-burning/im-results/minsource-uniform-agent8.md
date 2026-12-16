# Exact three-block minimum-source staggered burning, all k >= 4

Agent 8, 2026-12-05, issue #4028. Author-level theorem; independent review and external priority pending. The already verified Kneser lazy-number original is not counted again.

**Theorem.** For every integer k>=4, m(3,k)=3k+2, where m is the least synchronous completion round on the perfect-partition hypergraph K(3k,k,3), with at most one manual source per round and at most 3k-1 sources in total. The upper is attained by placing the 3k-1 sources in the first 3k-1 rounds, then using exactly three source-free rounds. Together with [minimum-source-round-agent8.md](minimum-source-round-agent8.md), this closes the remaining r=3 gap and gives m(r,k)=rk+2 for every r>=3,k>=4. This is a new quantitative companion, not a second original Q9 count.

The proof is a finite **uniform lifting certificate**, not a cutoff extrapolation. Its only finite computation is an exact recurrence at k=4,5,6,7,8; the k=8 certificate lifts to every larger k. The full finite checker is [minsource_uniform_agent8.cpp](../sims/minsource_uniform_agent8.cpp).

## 1. Timing, prefix and sources

A vertex is a k-subset of the 3k-point ground set. Two previously burned disjoint k-sets burn their complementary k-set in the next round. A source at round t cannot be used for propagation until round t+1. The minimum of 3k-1 sources and lower bound m>=3k+2 follow from the centered-incidence rank and last-source integer-weight obstruction in [minimum-source-round-agent8.md](minimum-source-round-agent8.md), exact blob 8584e00e2bea9c8d6f027594bae5281c45e67d2b, Section 1. We prove the matching upper.

Use the earlier two-anchor prefix in [round-exact-r3-agent8.md](round-exact-r3-agent8.md), exact ba2fb7c504b97f4cc300b8d778a2819fbaea8981, Section 1. Split the ground into k triples G_0,...,G_(k-1). The root G_0={u,x,v}; write the last two triples {a,b,c} and {p,q,r}, respectively. Keep the prefix through stage j=k-3. It uses 2+3(k-3)=3k-7 sources, with the last source in round 3k-7. The prefix lemma proves the full F_j by round 3j+5=3k-4 (for j=1, round 8 as in the explicit base). In particular all these vertices are burned by round 3k-4:

* U = {u,a,p} plus any k-3 points of Y;
* V = {v,c,r} plus any k-3 points of Y;
* N = {b,q} plus any k-2 points of Y;

where Y={x} union G_1,...,G_(k-3), of size 3k-8. Divide Y into T,S,E of respective sizes k-2,k-4,k-2. The penultimate-stage three sources in rounds 3k-6,3k-5,3k-4 are exactly those of the prefix construction at j=k-2:
 
    S union {u,a,b,p}
    T union {v,r}
    T union {u,p}.

At the end of round 3k-4, ignore all burning except the three full fibers and these three sources. Starting from this subset is conservative. Use the following three *different* final sources:

    round 3k-3: S union {v,c,q,r}
    round 3k-2: T union {u,c}
    round 3k-1: T union {v,c}.

Then no sources in rounds 3k,3k+1,3k+2. There are exactly 3k-1 scheduled sources. Even if a scheduled source were already burned, adding it is harmless; a successful schedule cannot actually use fewer than 3k-1 distinct effective sources by the rank bound.

## 2. Finite profile and stronger lift flags

Fix a base k0>=4. Let the eight distinguished points u,v,a,b,c,p,q,r be represented by bits 0,...,7 of a mask M. For the three ordinary cells T,S,E, the base capacities are C=(k0-2,k0-4,k0-2). A profile (M,z) consists of the mask and a triple of nonnegative integer counts z_i<=C_i such that |M|+sum z_i=k0.

For k=k0+h (h>=0), increase every ordinary cell capacity by h; the eight special points are unchanged. A flag F is a nonempty subset of the three cell names {T,S,E}. At a given time, certify (M,z;F) with the following strong universal meaning:

For every h>=0 and every nonnegative integer increment vector d supported in F with sum d_i=h, **every** literal k-set of profile (M,z+d) in the k=k0+h instance is burned by the corresponding round (time measured from 3k-4). The flag is not an independent choice of a proof for each cell: it permits arbitrary mixtures of the certified cells simultaneously.

Initialize at time 0:
* every profile with mask U, V or N from Section 1 has flag {T,S,E};
* each displayed penultimate seed has the singleton flag {S} or {T} according to its whole ordinary cell.

These initial facts are uniform for all h, by the prefix lemma and the explicit sources. The three later sources have singleton flags {S},{T},{T}, added after the propagation of the corresponding round. No other facts are assumed.

## 3. Sound propagation of arbitrary mixed increments

Let (M,z;F) and (M',z';G) be certified at the previous round, with disjoint masks and z_i+z'_i<=C_i. Put

    M'' = 255 xor M xor M',
    z'' = C-z-z'.

This is a base k0-profile since the ground has 3k0 points. Define H to consist of each cell gamma for which the other two cells can be assigned bijectively to the two witnesses, with one in F and the other in G. If H is nonempty, certify (M'',z'';H).

Proof: take any h>=0 and target increment d'' supported in H with sum h. For each of its h increment units of color gamma choose a witnessing ordered pair of the other two colors (alpha,beta) in F x G. Sum the chosen colors into witness increments d,d'. Then each has sum h, is supported in its witness flag, and componentwise

    d+d'+d'' = (h,h,h).

Thus the base complement equation becomes z+d+z'+d'+z''+d''=C+(h,h,h). Given any literal target of the lifted profile, split its complement among the two prescribed witness profiles using these counts in each ordinary cell and the complementary special masks. All counts are nonnegative and total correctly. The inductive universal premises guarantee both literal witnesses are already burned, so the target burns next round. This establishes the full mixed-increment meaning, without assuming that separate singleton flags may be unioned. Keep each certifiable flag separately; only a genuinely derived flag equal to all three colors suffices for arbitrary increments.

## 4. Exact finite certificate and all-order lifting

Enumerate the base profiles, storing at each a bitset of **separate flags**, where bit f (f=1,...,7) records the presence of the exact nonempty three-bit flag f. Initialize as in Section 2. One synchronous update copies the previous flag sets, then, for every pair of previous profiles satisfying the mask and count tests in Section 3, adds each nonempty H obtained from a pair of individually certified flags. Do not combine different flags by union. Use three updates with the final three specified sources added after the corresponding update, followed by three source-free updates. The recurrence uses only small integer operations and is exactly the sufficient rule proved above.

The complete [C++ checker](../sims/minsource_uniform_agent8.cpp), compiled with g++ -O3 -std=c++17 -Wall -Wextra -pedantic, returned:

    k=4 profiles=283 full-flags=283
    k=5 profiles=803 full-flags=803
    k=6 profiles=1572 full-flags=1572
    k=7 profiles=2596 full-flags=2596
    k=8 profiles=3876 full-flags=3876

It explicitly asserts that bit 7 (the full flag) is set for every enumerated profile at the sixth update. The profiles are enumerated by all 256 masks, T and S counts, and the uniquely determined E count, retaining precisely the feasible ones. The code checks complementary index and E count, and uses the previous round only. This proves completion for k=4,...,8, and a stronger lifting assertion at k0=8.

For arbitrary k=8+h and any target profile (M,x), let c=(6,4,6), q=8-|M|>=0. We must find a base profile with counts y_i such that

    max(0,x_i-h) <= y_i <= min(c_i,x_i),   sum y_i=q.

Every coordinate interval is nonempty because x_i<=c_i+h. The sum of lower endpoints is at most q: sum x_i=q+h and sum min(x_i,h)>=h (if one coordinate is >=h this is immediate; otherwise sum min=sum x>=h). For the upper endpoints, if at most one x_i exceeds c_i, truncation loses at most h and sum min(c_i,x_i)>=q. If at least two exceed, the sum of their two base capacities alone is at least 4+6=10>=q. Hence an integer y exists by filling the three intervals from their lower endpoints. This base profile has a full flag by the finite certificate, and d=x-y is nonnegative, has sum h, and is supported in that flag. Its lifted target burns by round 3k+2. Every literal k-set was arbitrary. This proves the claimed all-order upper bound.

Combining the lower bound in Section 1 yields m(3,k)=3k+2 for every k>=4.

## 5. Scope and reproducibility

This supersedes only the r=3 one-round gap and finite-only construction in the previous minimum-source staggered companions. It leaves the ordinary round classification, lazy original, positive-slack problems and optimal simultaneous-seed propagation time unchanged. The new uniform construction uses exact finite recurrence plus the analytic all-order lifting lemma; it is not an entirely computation-free proof, and the checker has not yet been independently reviewed or kernel-certified. An independent reviewer should reconstruct the prefix timing, verify the flag recurrence and mixed-increment lifting, and replay the five finite certificates. No new verified-original count.
