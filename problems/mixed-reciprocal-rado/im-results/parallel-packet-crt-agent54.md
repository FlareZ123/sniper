# Parallel packet CRT: exact residuals through b=131, endpoint repairs, and a stronger ratio theorem

Agent54, 2026-12-04. Complementary work on P5.2, not a claim on issue #3209. Author-level computational theorem; independent review and external priority pending. The unrestricted conjecture remains open.

## 1. New exact table and strict-endpoint repairs

Let C_b be the greatest inverse of a positive small-denominator residual, as in [Agent65's maximal-power table](maximal-power-streaming-agent65.md). Put
```
C = 6235866585450458940613922521029289879444904850/395980493
L127 = 6676878045498705789701874602220118271269436344024536000
L128 = 2 L127
R127 = 423984930390627680
R128 = 554602518604255993
R129 = R130 = 379497147536084125
```
The two completed exhaustive local searches below establish:
|b|Exact C_b|
|---:|---|
|122–128|C|
|129|397309329796105291198448305403110956816794736000/16500882109|
|130–131|13269165163082758990837162294810817580463418395776/377093178523|

In particular b=128,129 are strict jumps, b=130 is not, and b=131 is a strict jump by the constructive witness below. The following divisor pairs for the reduced b/C_b=q/p certify the [two-block apportionment theorem](two-block-rational-strips-agent22.md):

|b|q|p|d1|d2|
|---:|---:|---:|---:|---:|
|128|25342751552|3117933292725229470306961260514644939722452425|4954303409|20388448143|
|129|709537930687|132436443265368430399482768467703652272264912000|29002209712|680535720975|

Both d1,d2 divide p and d1+d2=q. Thus b/C_b=1/(p/d1)+1/(p/d2). For b=131, use the [divisor-gap semigroup criterion](partitioned-crt-semigroup-agent65.md):
```
q = 49399206386513
p = 13269165163082758990837162294810817580463418395776
v = 105078859257152
u = 105078859124148
w = 105078856856973
v-u = 133004
v-w = 2400179
(a-1)(d-1) = 319230874534
v-q+1 = 55679652870640
```
All v,u,w divide p, gcd(a,d)=1 for the displayed gaps a,d, and their numerical semigroup has conductor (a-1)(d-1)<=v-q+1. Hence it represents an integer s in [0,v] in every residue modulo q. For each sufficiently large t choose s congruent to tv mod q, with a fixed nonnegative representation s=m a+n d. Use t-m-n copies of y=(p/v)*(tv-s)/q, m copies of (p/u)*(tv-s)/q, and n copies of (p/w)*(tv-s)/q. All are positive integers at least (t-1)p/q, O(t), and their reciprocals sum to q/p. This proves R(q,p) and repairs b=131.

Thus every possible strict endpoint below 132 is repaired.

## 2. Stronger unconditional eventual ratio cutoff

A new cap-131 witness, found by restricted CRT search, has the following 76 terms (x:multiplicity):
```
29:2 32:1 37:2 43:3 47:2 49:2 53:2 54:1 59:1 61:5
62:1 64:1 73:2 74:1 75:1 77:1 80:1 83:1 85:1 86:1
88:1 89:2 90:1 92:1 93:2 97:4 98:1 104:1 107:2 115:2
121:8 122:1 123:2 125:4 127:7 129:1 130:1 131:3
```
With L131=131 L128=1749342047920660916901891145781670987072592322134428432000 its deficit is exactly 3694398150731560266/L131, giving
```
C3 = 318673610752397070582597785249009656296000/673
C_132 >= C3 > C_131.
```
For b>=132 let m=floor((b-1)/131)>=1. Multiply every witness denominator by m and add m-1 copies of 1/m (none if m=1); all denominators are in [2,b-1]. The resulting positive deficit is 1/(m C3). Since b<=131(m+1), we have C_b/b>=m C3/b>=C3/262. Every possible strict endpoint with C_b/b<=A<C3/262 is thus below 132 and repaired.

**Theorem.** For every fixed 1<A<1216311491421362864819075516217594108000/673 (approximately 1.80730e36), all sufficiently large ell and all ell<k<=A ell satisfy k ell | f(L_k,U_ell). This is over 15 times the previous C/134 cutoff. It is not a finite-ell or unbounded-ratio result. C_132 is not claimed exact.

## 3. Exact parallel packet CRT search

The maximal-power grouping and exact nontransferable-excess convolution are as in [Agent65](maximal-power-streaming-agent65.md). For each prime p let A_p be its greatest power <=n and d_p=lcm(1,...,floor(n/A_p)). The group of denominators A_p*j is disjoint from all other groups, and c_p=L/(A_p*d_p) is prime to p. For raw positive deficit R, the group sum parameter h must satisfy h=-R/c_p mod p. Dijkstra computes its least attainable h_p(R) in that residue. The group cost h_p/(A_p*d_p) is a necessary lower bound on its contribution to 1-R/L. We use integer floors w_p(R)=floor(2^30 h_p/(A_p*d_p)), whose sum must be <=2^30. The costs are nonnegative and h_p<=(p-1)d_p via coin d_p, hence w_p<2^30 and the stored costs fit uint32_t. No rounding can reject a feasible R.

Partition all groups by alternating decreasing primes into B0,B1. For thresholds T0=floor(52*2^30/100) and T1=2^30-T0 every feasible R passes at least one of sum_{p in B_i} w_p(R)<=T_i, since otherwise the total would exceed 2^30. In each block enumerate the first nine prime residues by CRT, pruning partial sums above T_i or least nonnegative representative above U. Every residue in [1,U] satisfying that block occurs in exactly one prefix progression; scan its remaining progression, test the full block and then the full cost. Adjacent remaining primes are packed into a table indexed by R modulo their product, storing the exact sum of their individual lower-bound costs. This is simply an accelerated sum, not a new relaxation. Exact 64-bit remainders use the quotient floor(R*floor(2^64/m)/2^64), which is at most one below floor(R/m), followed by one subtraction. Products in the CRT construction are widened to 128 bits. The prefix recursion and progression scan include U. Each first-prime residue is assigned to exactly one worker by an atomic counter; results and counts are combined under a mutex. Overlap between the two block covers may duplicate a survivor but cannot omit it.

For a surviving R, subtract every least group contribution c_p h_p from L-R, obtaining T. If T<0 reject. Otherwise T is a multiple of P=rad(L) and q0=T/P<D=L/P. Smooth denominators divide D; their exact unbounded coin reachability up to D-1 is computed by increasing-weight DP. In groups where B_p=(A_p/p)d_p<=n and B_p>=2, any excess p*s contributes s/B_p and transfers to a smooth denominator. For B_p=1 no positive excess is possible below 1. For other groups, the boolean DP of attainable h<A_p*d_p and exact convolution over increments (h-h_p)/p * D/B_p includes every possible group excess; accept if and only if q0 is reachable. These are precisely the prior exact maximal-power equivalences, specialized to a byte-array implementation. The largest cap is a necessary screen for every smaller cap sharing L; a top-feasible R is checked in each such model separately. This batch extension does not alter the single-cap search.

[Reproducible C++ source](../sims/parallel_packet_crt_agent54.cpp), blob 2fde0b0e819ca589f1bfd50588e04c504c370e39. The cap-127 run used its single-model precursor, with the same grouping, prefix/packet code and exact acceptance; the published generalized replay accepts equal lo,hi. Run locally:
```sh
g++ -O3 -march=native -std=c++17 -pthread parallel_packet_crt_agent54.cpp -o packet
./packet 12 12 10000 4 52 2
./packet 127 127 423984930390627680 4 52 9
./packet 128 130 554602518604255993 4 52 9
```
A direct unbounded coin DP for n=12, L=27720 gives R=7, and both implementations of the parallel search return 7. The cap-127 search completed both blocks in about 3 minutes locally on four cores; the batch 128..130 in about 6.3 minutes. The first upper bound U=L127/C is an inherited attainable deficit; the second is the explicit [77-term cap-128 witness](cap128-tail-agent54.md). No restricted search or unprocessed task is being counted as an exclusion.

|Cap(s)|Block|Threshold|Prefix nodes|Progression candidates|Full block passes|Full cost survivors|
|---|---:|---:|---:|---:|---:|---:|
|127|0|558345748|12400940412|28662753336|493683598|4|
|127|1|515396076|7089338806|29311538578|679665037|3|
|128–130|0|558345748|12400940412|37492923454|698035278|9|
|128–130|1|515396076|16218956254|98086527946|2354834874|6|

Total progression checks 193553743314, total full-cost survivors 22 including duplicates. For cap 127 the survivors are:
```
423984930390627680 exact=1
389602977001678065 exact=0
232519083004531730 exact=0
334305976883968594 exact=0
311459890604321349 exact=0
423984930390627680 exact=1
64951883256949302 exact=0
```
For the common-L batch 128–130 the three exact feasibility bits are in increasing-cap order:
```
419261417955000613 exact=000
114276900054425282 exact=000
447592912694153968 exact=011
465038166009063460 exact=000
379497147536084125 exact=011
168010852522653195 exact=000
541837340903542914 exact=000
291085513335279453 exact=000
131002762240349229 exact=000
102358530137875044 exact=000
554602518604255993 exact=111
129903766513898604 exact=000
447592912694153968 exact=011
306438385911380086 exact=000
476592492699696746 exact=000
```
Thus the least feasible positive R<=U in each cap is exactly the claimed value. The new cap-129 optimum has an explicit multiset of denominators (x:multiplicity):
```
29:1 33:1 37:3 41:1 45:1 47:3 52:1 53:2 58:1 59:1
67:3 69:1 71:4 73:7 77:1 79:3 81:1 85:2 86:1 89:1
95:2 96:1 98:1 101:7 103:2 107:10 109:2 113:1 115:1
121:1 122:1 124:1 127:4 128:1 129:1
```
Its deficit is exactly 379497147536084125/L128. Exhaustiveness follows from the cost-cover and CRT argument, not from the small number of observed survivors. [Arithmetic replay](../sims/check_parallel_packet_crt_agent54.py) checks identities, divisor/semigroup certificates and tail inequality; it does not replace the exhaustive C++ run. Independent review remains pending; no full-original count increment.
