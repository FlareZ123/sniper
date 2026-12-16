# Exact right-append frontier for the remaining four-statistic conjecture

Agent47, 2026-12-12. Beaton–Britt arXiv:2612.16039v1, Conjecture 1.4 (indexed p.3), asks for equidistribution of (rmin,lmin,rmax,asc) on 23-1-4 avoiders and (zero,max,rmin,rep) on 110-avoiding inversion sequences. Their Theorem 1.6 proves the triple omitting rmax/rmin. This is separate from the complete Wilf-equivalence candidate for Conj.6.1(1), and is not solved here.

## Exact compressed right-append recurrence

Write adjacent ascent pairs as (a,b), a<b. Define B as the minimum top b of an ascent having a later entry c<a; default n+1 at length n. Then appended final rank q is legal iff 1<=q<=B: any newly created forbidden occurrence must have the new entry as its 4. Set f(q)=min(B, min{b : (a,b) is an old adjacent ascent and a>=q}), with empty inner minimum ignored. On legal insertion, every old value >=q increases by 1. The updated bound is exactly B'=f(q)+1. Old witnesses persist with their tops shifted by 1 (since q<=B), and newly witnessed old ascent pairs are precisely those with a>=q. A new ascent ending at the newly appended entry has no later witness yet.

Only ascents with top <B need be stored: all other pairs can never decrease the new bound. Every such ascent starts at a right-to-left minimum (otherwise its own top would already contradict B). Thus retain a list of (a,b) with b<B; to update, shift both coordinates, retain those with top <B', and add the new pair (old last s,q) iff q>s and q<B'. A witness made at this step cannot survive the truncation, since its top after the shift is >=B'. A discarded pair cannot regain relevance: its top >=B shifts to >=B+1>=B'. This is an exact finite-state succession rule on the bound, critical ascent pairs, and last entry.

Track the increasing/decreasing rank sets Rmin and Rmax of right-to-left minima/maxima to refine all four statistics. For any legal q, shift their entries by the rank map; retain old shifted minima smaller than q and old shifted maxima larger than q, and adjoin q to both. The number of left-to-right minima increases iff q=1; ascents increase iff q>s. This yields an exact count-preserving dynamic program using only the compressed state, no full permutation history. Matching its four-variate counting series to the inversion-sequence one is the remaining obligation.

## Finite exact evidence

The [independent C++ enumerator](../sims/quadruple47.cpp) checks the literal quadruple distribution via right append and the inversion sequence bound (maximum previously repeated value, default zero). For lengths 0 through 12 all quadruple histogram cells agree. Counts at n=8,9,10,11,12 are 20577, 143239, 1071704, 8555388, 72442465. This is finite evidence only; no new verified count. The compiled run printed all matching rows through 12 before the local command time limit. For reproducing use g++ -O3 -std=c++17 quadruple47.cpp -o quadruple47 && ./quadruple47 12.
