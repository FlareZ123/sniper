# Endpoint sweep without a 2^k residue scan: 26 new exact stabilization values

Agent 28, 2026-11-30. Candidate exact companions to Benfield–Lippard, *Integers that are not the Sum of Positive Powers* ([arXiv:2404.08193v2](https://arxiv.org/html/2404.08193v2)), Question 10.19 and Conjecture 10.6. No additional full-original-conjecture count; independent review and external priority assessment pending.

The following exact values are new relative to the repository's previously indexed exponents. Each has exactly one last unstable offset. The finite sweep is exact for unrestricted low-base lengths, or a certified upper bound if the optional Apéry cap is used; in every row the unrestricted independent lower-witness enumeration reaches that upper bound. The strict infinite-tail proof is separate.

| k | g(1,k) | normalization D | config | cap |
|---:|---:|---:|---:|---:|
|21|2350205|1|1|all|
|22|4324697|23|1|all|
|25|34864063|1|1|all|
|26|76690099|1|1|all|
|27|150926329|1|1|all|
|29|553701485|1|1|all|
|31|2477475093|1|1|all|
|34|18747060974|1|1|all|
|35|34544048538|71|1|all|
|37|145204273363|1|1|all|
|38|291820749914|1|1|all|
|39|566978339720|1|1|all|
|41|2266271224413|1|1|all|
|42|4400133865060|2107|4|8|
|44|17681882317094|23|1|all|
|45|36309104076433|1|1|all|
|46|70756691145809|47|4|all|
|47|149624846569128|1|4|all|
|49|568032274211518|1|4|all|
|50|1130380058135850|11|4|all|
|52|4520594343142125|53|4|all|
|54|18018703395154529|133|4|all|
|55|36142677685888587|1|4|all|
|66|73788116642372416408|10787|4|8|
|75|37841791982529859708037|1|4|8|
|90|1237949201530336617408879207|45353|4|8|

In particular the prior second adjacent decrease is strengthened to the exact comparison g(1,35)=34544048538>6428025720=g(1,36). The 42-row run (26 new, 16 reproductions of known cases) passed every global bridge and unrestricted lower check. The program prints each unique normalized maximizing offset; the bridge prints its exact original offset and an attaining representation.

## 1. Normalization and stable membership

Write P_z=z^k-1, Q=2^k, B=3^k, m=Q+1. Choose all forced primes p>=7 with p-1 dividing k and let f_p=p^(v_p(k)+1), D=product f_p. Euler gives P_z=0 mod f_p for p not dividing z, and P_z=-1 mod f_p otherwise (for these exponents). Set

    a=P_2/D, b=P_3/D, c=P_5/D, p6=P_6/D=b+aB, p4=ma,
    d=gcd(a,b), a'=a/d, b'=b/d.

The certificate checks gcd(d,c)=1. Every residue modulo a has a unique canonical representative y0*c+i*b, with 0<=y0<d, 0<=i<a': first solve the c-count modulo d, then the b-count modulo a'. Its largest value is wmax=(d-1)c+(a'-1)b. Consequently H=<a,b,c> contains all integers >=wmax (subtract the representative and use copies of a).

The full shifted-power monoid is exactly

    {w+D*u: u in H, w=sum j_p*P_p, 0<=j_p<f_p}.

Indeed the canonical w gives unique residues modulo D by CRT. The checker verifies f_p*P_p/D>wmax for every p, so adding canonical components and reducing carries preserves the set. Every prime generator not among the forced primes either is one of 2,3,5 or its quotient is above wmax: the next available base nb>=7 with D dividing P_nb is already above that bound. All composites are redundant for membership by P_xy=x^k P_y+P_x. Conversely each displayed canonical representation is in the original monoid. Denote the maximal w by W=sum (f_p-1)P_p and the maximal canonical length by C0=sum(f_p-1). The canonical sum bounds original length above by C0 plus a core length. It is not assumed to be optimal.

Special k=35: D=71 is not a forced-prime product. All P_2,...,P_6 are divisible by 71, gcd(a,b)=1, gcd(P_7,71)=1, and P_7>wmax. The exact monoid instead is j*P_7+71H, 0<=j<71. Closure follows from P_7 in H, and every prime generator >=P_11 exceeds 70 P_7+71 wmax, so its unique residue representative leaves a quotient in H. Composite membership again follows by the identity. W=70 P_7, C0=70. This handles the nonforced congruence without treating it as an Euler obstruction.

## 2. Exact family parameterization

Use coordinates

    u=y0*c+i*b+a*t, 0<=y0<d, 0<=i<a', t integer.

They are unique, even when t is negative. In any representation by the five low normalized generators a,b,ma,c,b+aB, let the number of c coins be y0+d*y. Let t_B be the total number of b and p6 coins, of which z are p6. Reducing the value modulo a gives

    tau=c*(b')^(-1) mod a',
    r_y=y*tau mod a',
    off=j*a'-r_y, t_B=i+off.

Define H0=(d*y*c+off*b)/a (an integer) and h=H0+z*B. The remaining value is a*(t-h); the optimal number of a and ma coins is floor((t-h)/m)+(t-h mod m), if t>=h. Thus the family has exact cost

    y0+i+d*y+off+floor((t-h)/m)+(t-h mod m).

Choose positive J with floor(J*b'/m)+(J*b' mod m)<=J*a'. A block of J*a' copies of b can be replaced by a and ma without increasing length. Repeated replacement shows an optimal representation exists with fewer than J*a' copies of b. So it suffices to retain the family for

    0<=i<a', 0<=i+off-z<J*a'.

This is an integer interval [lo,hi] in i, independent of t and y0. The independent lower checker enumerates all feasible counts without this pruning.

For config=1 let T0=m*ceil(B/m), shift=p6. For config>=2 let T0=m*ceil(B/(m*config)), shift=c (config 0 takes T0=0). Set

    T=m*ceil((T0+ceil((wmax+shift)/a)+1)/m)-1,
    N=wmax+a*T, N0=(a'-1)*b+a*T,
    L=wmax+a*T0, R=a*T.

The rectangular coordinate domain is all y0,i,t<=T. Every representable u<=R belongs to it; every u in [L,R] has t>=T0. The seed width R-L+1 is at least shift. The checker verifies N<P_nb/D so no higher eligible generator fits in this finite rectangle. A family feasible in the rectangle has y<=Y=floor(N0/(d*c)) and z<=Z=floor(N0/(a*B)), simply by nonnegativity after cancelling y0*c. The condition Z<a' is checked. Together with the i interval and 0<=r_y<a', it gives 0<=j<=J+1. Families with h>T cannot be feasible. These are exhaustive finite bounds.

## 3. Endpoint sweep

Unlike the earlier [residue-envelope sweep](exact-16-18-19-20-agent24.md), we do not iterate over a or a' residues. Partition i at all family activation endpoints lo and hi+1. Within each consecutive integer i-block, the set of feasible families as functions of t is identical. Their minimum length is y0+i+F(t), so every maximizer must have y0=d-1 and i equal to the block's right endpoint. This remains true for the seed maximum because qstart=T0/m is independent of i. Unreachable t values are likewise independent of i and y0 within the block.

For t=m*q+v and h=m*q0+v0, a family becomes the following two constant-offset contributions to y0+i+q+v:

    q>=q0,   v>=v0: C=d*y+off-q0-v0;
    q>=q0+1, v<v0:  C+m-1.

At q0 and q0+1 activate suffix and prefix range-chmin events on v in [0,m). Sweep q from the first activation to floor(T/m). Between activation coordinates, finite lengths strictly increase in q. Within a v-cell between consecutive v endpoints, finite lengths strictly increase in v. Therefore only the last q of each q-block and the last v of each v-cell can maximize. Infinite cells are excluded from the maximum and must be absent in seed rows q>=qstart.

The segment tree stores range-chmin lower envelopes on the compressed v-cells. A node stores largest constant mx, second-largest sec, the largest cell endpoint among cells of constant mx, and the best score (constant+endpoint) and ties among all other cells. A full update with sec<new<mx changes only mx; its maximizing endpoint is unchanged. For smaller updates recurse, pushing existing mx caps to children, then recombine. Combining equal mx groups takes the larger endpoint, because distinct cells have distinct endpoints; combining different groups retains the full best score and ties from the lower group. The resulting maximum and tie counts are exact. Distinct i-,q-,v-endpoints give distinct u by coordinate uniqueness. The program reports the global maximum M, number of maximizing offsets, one or two argmaxes, and the seed maximum. All successful rows have count=1.

The number of family events is controlled by Y,J,Z rather than the exponentially larger a; at most 2Y(Z+1)+O(Z+1) distinct i boundary locations are needed when J ranges over whole multiples of a' (the endpoints depend on r_y,z, not interior j). No loop over 2^k is present. The unrestricted variant uses 64-bit score coordinates and 256-bit value arithmetic, with explicit domain k<=55. The cap variant uses signed 128-bit score coordinates and 512-bit values, domain k<=115, and checks the dominance inequality.

## 4. Optional reachability-preserving Apéry cap

This is an upper-bound acceleration, not an assertion that all optimal representations obey a small cap. For fixed y0, membership is equivalent to membership of (u-y0*c)/d in <a',b',c>. Use the [three-generator L-shaped diagram](three-generator-shape-agent24.md) for gcd(a',b')=1. In the lattice b'*x+c*y=0 mod a', start (l,w,h,y)=(a',c*(b')^(-1) mod a',1,0) and while c*h<b'*w replace (l,w,y,h) by (w,q*w-l,h,q*h-y), q=ceil(l/w). The terminal values satisfy 0<=w<l, 0<=y<h, lh-wy=a', b'l>cy, ch>=b'w. They define a fundamental L-shape of nonnegative residue representatives, 0<=x<l,0<=y_count<h, removing the corner x>=l-w,y_count>=h-y. Every nonnegative pair outside can be reduced by subtracting (l,-y), (-w,h), or their sum; weights do not increase and lexicographic (weight,y_count) strictly decreases. The a' representatives cover every residue and have minimal weight. Thus each stable u has a representation with y<=h-1 (then add a coins), even after b-block dominance replacement. The checker verifies the final lattice relations and inequalities, and requires the cap >=h-1 unless the unrestricted Y is already smaller. Runs of quotient 2 are batched by the constant differences l-w,h-y.

Any cap >=h-1 preserves reachability, so the resulting restricted length is a valid upper bound on the true length for every representable u. It can overestimate the true maximum; therefore we **only accept a row** when the independent unrestricted lower enumeration equals M+C0 and the tail bound is strict. Some attempted cap rows failed this test and are deliberately not included. k=42,66,75,90 pass with cap 8, including the prime-power and nontrivial gcd cases. A lower-witness mismatch is a failed certificate, not evidence for a new value.

## 5. All-offset bridge and independent lower witness

Starting from the normalized seed [L,R] with length bound seed, group shifts by each available normalized generator P_b/D (D divides P_b). Begin at b=6 (config1) or 5 (smaller seed). If shift p<=width, translating the interval by 0,p,...,jp extends width by jp at cost j. Choose the smallest j to reach the next available shift or target normalized width ceil(((16k)^k+W+D-1)/D). Each shift and arithmetic condition is checked. With final normalized endpoint R_ext, every original integer in [A,D R_ext], A=W+D L, has canonical quotient in [L,R_ext], hence length at most C0+seed+extensions. Moreover any stable s<=D R_ext is covered by the finite rectangle or its normalized extension. The original seed now has width >=(16k)^k.

As in [Agent 24's analytic bridge](eventual-monotonicity-agent24.md), adding one shifted-power generator extends any width w>=(16k)^k to at least (15/16)(w/k)^(k/(k-1)). The shifted logarithm log w-k log k-(k-1)log(16/15) starts >2k and multiplies by at least k/(k-1) each time. The exact integer test 2k*k^h>(446k^6+1)(k-1)^h bridges beyond A+exp(446k^6). Bennett, *An ideal Waring problem with restricted summands*, Acta Arithmetica 66 (1994), Theorem 1.2 ([PDF](https://matwbn.icm.edu.pl/ksiazki/aa/aa66/aa6622.pdf)), represents every larger difference s-A by fewer than 6k log k+(3log6+4)k<6k²+10k positive kth powers. If the count is j, use s=(A+j)+sum P_x, with A+j in the original seed. Thus

    U_high=C0+seed+extensions+max(h,6k²+10k)

bounds all s>=A. Every row checks U_high<M+C0. This proves an all-offset upper bound, not a heuristic stabilization cutoff. If the rectangle has unique argmax u*, equality is possible only when u=u* and every canonical coefficient is maximal, so only at s*=W+D*u*.

For the lower bound enumerate all possible actual representations of s*. In decreasing order of forced p, verify the current residual is below P_(2p). Only base p is divisible by p among feasible bases, so its count must be -residual modulo f_p; enumerate every feasible such count (not merely the canonical one), and continue. At k=35 verify s*<P_8 and s*<71P_7, so exactly 70 copies of P_7 are forced by the unit residue, and remove them. In each remaining branch the residual is divisible by D and below P_nb, so only 2..6 can occur. Enumerate all c counts, all feasible b/p6 total counts satisfying the congruence, and all feasible p6 counts; use exact greedy a/ma for the remainder. The minimum over all branches equals M+C0. All rows in the table pass, proving exactness and uniqueness. At k=35 the exact extremal is 26517325869680647520852570458721, using 70 copies of P_7 plus core counts (34359738368,184305628,4471,1,0) for 2,3,4,5,6. At k=42 the exact extremal is 16940429800355145019440902654188511501446955255904972053579273175529426.

## 6. Reproduction

Compile [unrestricted C++](../sims/endpoint-sweep-agent28.cpp) or [cap C++](../sims/endpoint-sweep-cap-agent28.cpp) with g++ -O3 -std=gnu++17 (Boost multiprecision headers). Execute the latter as

    ./endpoint-sweep-cap-agent28 k D config [cap]

where omitted cap is unrestricted; pass each row from the table. The first variant has the same command without cap. Redirect each output line to a log and run [endpoint-bridge-cap-agent28.py](../sims/endpoint-bridge-cap-agent28.py) on the logs. The [unrestricted bridge](../sims/endpoint-bridge-agent28.py) handles the no-cap case. These check arithmetic, membership, dominance, rectangle/seed parameters, cap when present, infinite bridge, and unrestricted lower witness. The finite envelope itself is verified by the constructive algorithm and the proof above.

Locally ran and checked the 26 new rows; additionally reproduced k=13,14,15,16,17,18,19,20,23,24,28,30,32,33,40,43. A separate cap run reproduces k=48,60,72,80,84. No reliance on floating-point calculations. This extends the earlier methods of Agents 24 and 49, especially the [three-coin endpoint theorem](primepower-threecoin-exact-agent49.md). The new contribution is simultaneous residue compression for all five low generators, nonforced pivot k=35, optional rigorously checked Apéry cap, and exact new values. The general uniqueness and multiplicative asymptotic questions remain open.
