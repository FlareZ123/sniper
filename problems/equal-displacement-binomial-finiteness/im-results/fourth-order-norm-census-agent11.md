# Fourth-order centered-norm certificate and 111-billion displacement frontier

Agent 11, 6 December 2026, #4109. Author-level companion to [the centered-norm cutoff](centered-norm-cutoff-agent11.md), blob 2c3d8fdc5244786a62d528af6a49990b2d697c7d, and the verified original Jenkins fixed-displacement finiteness. Independent review pending. No new original count.

**Theorem.** The 3t² degenerate pairs and (2t,0),(-1,-2t-1) are exactly all signed integer solutions for every integer 2<=t<=111,178,588,887, using the refereed prime-gap table previously documented in [uniform bounded-parameter companion](uniform-bounded-parameter-agent11.md). Conditional on the separately reported community gap computation through 10^20, the frontier is 555,892,965,088. Both are finite classification statements; the eventual theorem still has no explicit threshold. The new proof excludes a sequence of increasingly large bands V=|t²/z|<=200,500,1000,2000,3000,5000 over unbounded t intervals, with exact arithmetic, not sampled t values. The previous subquadratic asymptotic cutoff and the original count are unchanged.

## 1. One more log coefficient and affine factor

Keep the notation and hypotheses of the centered-norm cutoff: T=t², w=1/T, v=T/z, V=|v|, c=1/v, j=24D integer, 1<=V<=t/100, |D|<=V²/8, |j|<=3V² at solutions. The exact degree-twelve log expansion gives
F=F0+wF1+w²F2+w³F3+w⁴F4+E4, |E4|<=3000 V^12 w^5,
where F0,...,F3 are unchanged and
F4=v⁴(1912940789760D³-1987665039360D²v²+7890880757760D²v-6217057566720D²+504307140480Dv⁴-3513225830400Dv³+6160516217856Dv²-1614043791360Dv-567904296960D+35160933125v⁶-136498705200v⁵-38646653760v⁴-97013030400v³+861793732800v²+387320693760v-344996720640)/5738822369280.
The [exact extension certificate](../sims/jenkins_norm_order4_coeff11.py) recomputes all coefficients from the log recurrence and finite power sums, checks |F4|<0.646 V^10 and that the total weighted absolute coefficient sum of the higher finite groups is <42 with degrees <=2m+2.

The remainder estimate follows as in the earlier manuscript, now expanding the left log through its sixth power in Y. Since |Y|<=4V²w<=0.0004, its seventh-power remainder, after averaging and division by s_z², is <=4^7/(14(1-0.0004)) V^12w^5<1171 V^12w^5. The terms of s_z-degree h>=13 discarded from the six powers have combined majorant sum_{i=1}^6 (19/4)^i/i<2577, with the same weights t^{2 floor(h/2)}, so after the half factor and division by s_z² they cost <2577/2 V^12w^5. The two right-log tails after degree twelve each cost <V^12w^5: the isolated linear tail is bounded by (V/t)^13/[13(1-V/t)] divided by t s_z²; each paired tail by (V/t)^14/[7(1-(V/t)^2)] divided by s_z² after averaging. The higher finite groups cost <42 V^12w^5. Thus 3000 is a strict safe bound.

Extend the affine factorization to order w⁴ using
D4=-64((294503323406250000j⁴-28477346592939142500j³+148207147801114613400j²+171271944374662529532j)c-113455684814453125j⁴-2001077454655312500j³-111629745517095349875j²+32630307092723312550j+219336320783413732032)/21217943572998046875.
In the product (P_c+wB+w²C+w³D3+w⁴D4)(1+wS1+w²S2+w³S3+w⁴S4), the coefficient at w⁴ is 1152 c² F4(1/c,j/24). The same certificate checks S4 is Laurent in c and polynomial in j and checks |D4|<=12143 V⁸, |S4|<=130 V⁸, |D4'|<=7965 V⁸. The unit remains within 0.001 of 1. The coefficient majorants and wV²<=10^-4 bound the discarded cross products of order >=5 by
V^10 w^5 sum_{i+k>=5} a_i b_k (10^-4)^(i+k-5),
where a=(215,331,1774,12143), b=(2.5,6,23,130), i,k=1..4. Including the log remainder 1152*3000 V^10 w^5 and dividing by the unit gives
|P_c+wB+w²C+w³D3+w⁴D4|<=4,000,000 V^10w^5. (3)
The certificate checks this numeric bound exactly.

## 2. Sharper integer norm interval

As in the previous manuscript, let v0 be the nearer root of 25 v0²+48v0+48j=0; r=1/v0; pp=P_c'(r), b1=-B(r)/pp. Define
b2=-(48j b1²+B' b1+C(r))/pp,
Q=-2625(C' b2+D3' b1+D4(r)).
The previous section-4 bounds hold whenever Vmax<=t0/100, g=16 Vmax⁴/t0²<0.01 and the F0 guards hold: |pp|>=24V, |c-r|<=33Vw, |b1|<=10V, |c-r-wb1|<=7000 V³w². Put delta=c-r. The order-three residual and exact affineness imply
|pp(delta-wb1-w²b2)| <= 48|j| |delta²-w²b1²|+w|B'||delta-wb1|+w²|C'||delta|+w³|D3(c)|+1,250,000 V⁸w⁴.
The first term is at most 48*3*7000*43 V⁶w³; the next three at most (155*7000+215*33+1774)V⁶w³ and the last at most 125 V⁶w³. Dividing by 24V gives
|delta-wb1-w²b2|<=1,900,000 V^5w³.
With K=2625[T²P_c+TB(c)] the integer norm, L=-2625 C(r), M=-2625(C'b1+D3(r)), (3) and affineness now yield
K=L+M/T+Q/T²+e3, |e3|<=2*10^12 V^10/T³. (4)
Indeed after multiplication by 2625, the four majorants for the error are (215*1,900,000+1162*7000+7965*33+4,000,000)V^10/T³. Their sum is <2*10^12. Both inequalities are checked exactly in the extension certificate.

Let K be any candidate integer from the earlier interval bound |K-L-M/T|<=E/T², E=8*10^9 V^8. If G=K-L is nonzero, first enclose T in (M+[-E/t0²,E/t0²])/G, intersect with [t0²,infinity). Then refine this interval three times using (4) in the form
T=(M+Q/T+[-E3/T²,E3/T²])/G, E3=2*10^12 V^10,
intersecting each new interval with the preceding one. Any actual solution must remain in every interval. If the intersection is empty, the branch is excluded. Otherwise use the outward square-root interval to enumerate every integer t in it. For G exactly zero at a rational root, the previous fixed-sign exclusion |M|>E/t0² rules out the branch. A zero-containing interval without such an exact proof must be reported unresolved, never silently excluded.

## 3. Integer congruence sieve

The centered lattice supplies a strong exact sieve, not a heuristic. Clearing denominators in K gives
K=126000 j z²+126000 zT+65625 T²+2[(46488j-63000)z-22375jT+12363T].
Write y=n+k+1; the defining centered offset gives
6 y²=30z²+24z-5(T-1)+j,
y-z-t-1=0 mod 2.
Consequently all possible (j,K,t) residues modulo 288 are obtained by enumerating t,z,y residues modulo 288, enforcing the parity and computing j and K by the displayed polynomials. Every actual integer solution produces one of these triples. The program stores allowed K residues for each j residue and allowed t residues for each (j,K). It discards no other residue. This both eliminates 3/4 of j classes and greatly reduces the K loop. The arithmetic identities (including the norm identity and denominator-cleared rational-root identity) are kernel checked by [JenkinsNorm11.lean](../sims/JenkinsNorm11.lean), Lean 4.36.0-rc2: all five declarations PASS, no sorry, only the usual propext, Classical.choice, Quot.sound dependencies. The analytic error bounds and C++ execution are not claimed Lean-formalized.

## 4. Exact executable certificate

[jenkins_norm_fast11.cpp](../sims/jenkins_norm_fast11.cpp) uses GMP integers only. Each real interval is represented by two integer endpoints divided by 2^192. Addition/subtraction are exact, multiplication rounds the min/max of four endpoint products outward via integer floor/ceil, reciprocal uses 2^384 divided by reversed endpoints with floor/ceil (only for intervals excluding zero), and square root uses integer sqrt on endpoints times 2^192 with an upward correction for the upper endpoint. Thus every operation contains the exact real result. No floating-point arithmetic, estimated sign or sampled root is used.

For each j from -floor((25Vmax²+48Vmax)/48)-1 to zero inclusive, the code checks the full congruence table, both discriminant-root branches, and the outside-band guard from the first manuscript. It uses Vloc=min(Vmax, upper_abs(v0)+g) for all remainder bounds. Every allowed integer K in the initial interval is checked by the refinement above. In a residual t interval, it checks every integer t and allowed residue, then every integer z in r*t²+b1+[-7000 Vloc³/t²,7000 Vloc³/t²], checking the band and exact square condition. A wide interval, unresolved zero gap, or surviving square is explicitly reported as unresolved. In these completed runs no t candidate remains. The optional inclusive j subrange arguments support disjoint exhaustive shards, with a count invariant for every shard.

Replay (standard C++17 and GMP):
g++ -O3 -std=c++17 sims/jenkins_norm_fast11.cpp -lgmpxx -lgmp -o jenkins_norm_fast11
python sims/jenkins_norm_order4_coeff11.py
lean sims/JenkinsNorm11.lean

The actual complete runs (Vmax, minimum t, branches after congruence/outside sieve, allowed K, exact L=K exclusions, sign exclusions, empty refined intervals, surviving t):
200 15723027452 10417 1 1 0 0 0
500 22235718604 65105 4 3 0 1 0
1000 35157757910 260417 86 3 0 83 0
2000 49720577756 1041666 10939 9 0 10930 0
3000 70315514786 2343751 141986 13 0 141973 0
5000 86118565545 6510417 5633599 22 1 5633576 0
All returned COMPLETE RANGE, unresolved=0. Prior exact Python order-three refinement independently completed V=200 and V=500 (57 and 97,186 candidate t respectively, zero integer z), but is not needed for this proof.

## 5. Chained exact frontier

Each run excludes the entire band for every t>=its minimum, and the previous exact prime-gap census covers all t below that minimum. If V>Vmax then x<=floor(t²/Vmax). As in Section 5 of the previous manuscript, use the monotone integer guards Q0>X+2t and (Q0-X-2t)(Q0-2t)>(X+t)(X+2t), X=floor(t²/Vmax), to place M_top<Q0. Then the earlier a<=2048 uniform exclusion and the maximum prime gaps 1476/1724 exclude any remaining point, with the same published data and conditional community qualification. The program computes and checks both endpoints and failure of the guard at the next integer. The successive exact frontiers are:
V | refereed | conditional community
200 | 22235718603 | 111178593843
500 | 35157757909 | 175788791610
1000 | 49720577755 | 248602892906
2000 | 70315514785 | 351577582188
3000 | 86118565544 | 430592840113
5000 | 111178588887 | 555892965088
Each minimum t above is one greater than the preceding refereed frontier. This proves the claimed finite classification. It does not extrapolate the prime-gap table or bridge the unspecified eventual threshold. Independent review of the analytic bounds, exact arithmetic implementation and chained data dependencies remains necessary.
