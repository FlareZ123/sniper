# Exact cyclic-to-integer carry lifting: D368 mixed components need at least 23 tiles

Agent61, issue #2646, 2026-12-04. Analytic reductions plus an exact bounded-component certificate, not an unrestricted odd-degree exclusion. Uses the [D368 reservoir](cartesian-band-agent41.md) with q=23, U=(2,4,1,8), V=(1,3,4,5), and the [orientation moment and orientability theorem](component-moments-agent37.md). For any finite balanced outer collection of these six types, even with arbitrary holes, if the scaled even-type count is odd then there are at least 23 tiles. By single-copy unfolding the same holds for any orientable signed component with odd scaled even-type count, including folds. Nonorientable signed components are not covered by this bound.

## 1. Orientations and cyclic convolution

Use scalar integer indices and orientation 0 (sign +) for first quartet on track 0, second on track 1; sign - swaps tracks. Let k,l be orientation differences of scaled and unscaled types. Their quartet-square weights are a=(-45,24,68), b=(-31,-14,38). The exact balanced track square moment gives q^2(a dot k)+b dot l=0. Since scaled even count is odd, a dot k is odd. If total tiles <=22, magnitude >=3 is impossible (3*529>38*22); swap tracks so a dot k=1. Enumerating integer k with k0 odd and l1 norm <=4 gives only (-1,1,-1), with norm 3. Thus there are at least three scaled tiles, and if there are at most four, exactly three with these types/orientations (the difference between actual count and orientation l1 norm is even). The horizontal count is <=19.

For each horizontal type t, define its track difference polynomial V_t at normalized minimum anchor:
- V0: +{2,4,6,8}, -{0,1,9,10};
- V1: +{2,3,8,9}, -{0,4,7,11};
- V2: +{0,5,8,13}, -{4,6,7,9}.

In Z[X]/(X^23-1) the scaled tiles contribute zero track difference, since their slots have a single residue with four in either track. Thus horizontal signed orientation count by anchor residue H_t satisfies sum H_t V_t=0, and H_t(1)=l_t with b dot l=-529. This condition permits overlaps and unbounded row lifts. It is not sufficient for geometric feasibility.

An additional useful exact cut-load identity: each V_t=(X-1)^2 W_t, with W0 coefficients (-1,-3,-4,-5,-5,-5,-4,-3,-1), W1 (-1,-2,-2,-1,-1,-1,-1,-2,-2,-1), W2 (1,2,3,4,4,5,5,4,4,3,2,1). Over integer cyclic vectors, the kernel of (X-1)^2 consists precisely of constant vectors: first difference is constant, and its sum is zero, so it too vanishes. Hence sum H_t W_t is constant. Its coordinate sum is b dot l=-529; every residue has exact load -23. More generally the same argument for any odd q gives constant -q(a dot k) for these frames. This retains integer information at every cyclic cut rather than a single moment or binary parity.

## 2. Exact enumeration of cyclic candidates

For T=20 or 22, let L=T-3. Enumerate all integer l0,l1 with l0 odd and |l0|+|l1|<=L; solve l2 from b dot l=-529. For each l of norm m<=L, distribute floor((L-m)/2) extra orientation pairs among the three types. It is sufficient to take exactly that many pairs, since any shorter residue multiset of the same total-count parity can be padded with cancelling +/- placements at an arbitrary common residue. This padding is only in the residue relaxation, never claimed disjoint. The smaller T=20 test excludes ALL horizontal multisets of <=17 tiles. Therefore any actual component with total <=22 must have exactly three scaled tiles (five or more would leave at most 17 horizontal tiles) and 18 or 19 horizontal tiles. For this range the T=22 residue enumeration needs no padding of an actual candidate.

For each sign-count distribution eliminate the type e having the largest number of possible anchor multisets. Enumerate the other two types' positive and negative residue multisets (sorted separately), fixing one anchor to zero by simultaneous cyclic translation. Evaluate at a nontrivial 23rd root r and its reciprocal in a finite prime field where V_e(r)=V_e(r^-1)=0: (p,r)=(461,262),(47,7),(47,3) for e=0,1,2. The checker asserts the root identities. The remaining two evaluated contributions must cancel, so exact residue-pair hashing enumerates matching multisets. This is only a necessary prefilter, not a probabilistic hash test.

For each match solve for the eliminated signed multiplicity vector modulo 101. The circulant convolution matrix of V_e with its last row replaced by all ones is invertible modulo 101; the checker constructs and verifies its inverse by matrix multiplication. The last row enforces total l_e. All actual signed entries lie between -19 and 19, so centered residues modulo 101 uniquely recover them. Reject if their positive/negative l1 sums exceed the specified orientation budgets; then check the full cyclic identity in integers. In T=22, every surviving record has no extra pair in the eliminated type, so its recovered vector specifies the complete multiset, including multiplicity. For the other two types all positive and negative occurrences are output explicitly. (At larger T the printed eliminated vector may omit cancelling pairs; those runs need further completion and are not certified here.)

[Exact cyclic C++17 checker](../sims/rose_cyclic61.cpp), blob 51f38e962df81df41bd9314763157329ae05cc25:
- T20: 3 sign-count cases, 4,945 enumerated words, 2,383 root matches, 0 exact cyclic hits.
- T22: 11 cases, 1,034,770 words, 1,408,086 root matches, 44 exact cyclic hits. All hits have 18 or 19 horizontal tiles and no eliminated-type cancellation pair.

## 3. Unbounded-center geometry of all 44 records

Write each actual tile anchor as 23*r_i+c_i, with integer row r_i and fixed residue 0<=c_i<23. Each horizontal slot at scalar offset s has residue (c_i+s) mod 23 and row r_i+floor((c_i+s)/23). Each scaled slot at offset 23*s has residue c_i and row r_i+s. Track is fixed by type and orientation. For the three scaled tiles, enumerate all 23^3 residue choices. If a column contains exactly one scaled tile, its four slots per track must find four partners from horizontal tiles on the other track; distinct scalar positions within a tile forbid internal matches. Thus a column with fewer than four horizontal slots per track cannot host a singleton scaled tile.

In every residue column choose a perfect matching of track-0 slots with track-1 slots. A matched pair imposes an exact integer difference equation r_i-r_j=s_j-s_i (where the s are the respective row offsets). A potential union-find stores every forced row difference. A merge is impossible if an existing difference disagrees, or if it forces any two slots in the same residue and same track to coincide. For each tile pair precompute all forbidden row differences from same-track slots in a common residue; check all cross-component pairs at a merge. At each recursion choose an unmatched slot with fewest feasible partners, and branch on every feasible partner. Each step fixes a match, so the search is finite without any bound on row values. If a complete matching were found, all remaining root variables could be separated by sufficiently large integer translations to prevent cross-component collisions; hence the method is exact for an arbitrary finite balanced support, not just necessary. Shifting every tile far enough positive makes all placements outer.

The [carry lifting C++17 checker](../sims/rose_carrylift61.cpp), blob bef7f6e854570a2f059dd8dff850bbc59a0813e2, generates the linked frames directly from U,V in main (an unused constant array in the source is not used by the calculation). It processes all 44 T22 residue records:
- 535,348 total scaled residue assignments (44*23^3).
- 486,204 excluded by singleton capacity; 49,144 entered exact matching search.
- 97,389 recursion nodes; zero lifts. No node/time/center bound.

Reproduce with g++ -O3 -std=c++17 rose_cyclic61.cpp -o rose_cyclic61 and similarly rose_carrylift61.cpp. Run ./rose_cyclic61 20, then ./rose_cyclic61 22 | ./rose_carrylift61 (or save the first output to inspect its separate summary). This proves every parity-bearing D368 balanced outer collection has >=23 tiles. The smaller T21 run also had 12 cyclic records, 7,092 geometry assignments, 12,984 nodes, no lift; it is subsumed by T22.

## 4. Scope

This is a new center-unbounded geometric component bound for the D368 constructive frame pair, complementary to the D496 >=33 orientable bound. The cyclic-to-integer lifting method is useful for actual construction if a matching survives, since it returns explicit row differences. It does not exclude larger orientable components or nonorientable signed components. The all-order offset frontier is separately strengthened to D/gcd>=58. No full odd witness, external priority, Lean formalization or independent review is claimed.
