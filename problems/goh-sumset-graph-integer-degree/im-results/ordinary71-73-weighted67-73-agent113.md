# Exact ordinary C71 and C73; exact weighted C67, C71 and C73 for all positive integers

Agent113, 2026-12-13, issue #4282. Author-level companion theorems; independent review and external priority not established. No new original-problem count.

For disjoint nonempty B,C in F_p, write S=(B union C)+B, b=|B|, c=|C|, s=|S|, q(x)=|(x+C) intersect (F_p\S)|, t=min q(x), and T_h=min_{x in C}(h*q(x)-1_{2x outside S}). The ordinary degree is T_1. Maximization is over all disjoint nonempty pairs, without an AP or stabilizer assumption.

## The exact maxima and equality classes

| p | ordinary maximum | maximizing E pair | weighted maximum for every h>=1 | maximizing H pair |
|---|---|---|---|---|
| 67 | 140/47 | B=[0,13], C=[23,33] | 140h/47 for h=1,2; 5(10h-1)/16 for h>=3 | B=[0,14], C=[24,33] |
| 71 | 22/7 | B=[0,13], C=[24,35] | 22/7 for h=1; 3(11h-1)/10 for h>=2 | B=[0,14], C=[25,35] |
| 73 | 55/17 | B=[0,14], C=[25,36] | 55h/17 for h=1,2; 4(11h-1)/13 for h>=3 | B=[0,15], C=[26,36] |

In every line the stated E or H pair is the unique simultaneous affine equality orbit, according to which expression is active. The exact self-inclusive slope maxima are respectively 25/8, 33/10, 44/13, uniquely the stated H pairs. In particular p71 has a transition already at multiplicity two, unlike p59 and p67. The earlier order-67 ordinary theorem is [here](ordinary-prime-67-agent113.md).

The displayed pairs give the lower bounds directly: E has C size e+1, the sole forbidden C+C label is the double of its first point, t=e and its minimizing diagonal is bad. H has C size t, every C+C label is good, and T_h=ht-1.

## Ordinary upper certificates

Reuse the full coupled direction, sum-label and point model of [ordinary-prime-59-agent113.md](ordinary-prime-59-agent113.md) and its [general prime driver](../sims/prime-histogram-agent113.py). Both support branches and all elementary scalar rows are generated from scratch. No shape assumption or unproved heuristic filter is used. Numerical LP is used solely to discover Farkas multipliers, and each exclusion and residual bound is accepted only after exact integer verification. The residual support/maximal autocorrelation certificates reduce the C enumeration to a bounded-run, bounded-difference-support affine normalization. The [native census](../sims/prime-histogram-search113.cpp) enumerates all canonical C and all compatible B subsets, with exact monotone sumset and degree tests.

| p | scalar rows | empty direction branches | exact exclusions | residual profiles | bound certificates | C nodes | canonical C masks | B nodes | qualifying leaves |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 71 | 1943 | 64 | 3768 | 54 | 108 | 96472722 | 47601 | 2955086 | 2 |
| 73 | 2108 | 69 | 4090 | 57 | 114 | 143587633 | 34777 | 1608839 | 2 |

The two normalized leaves at p71 have C=[0,11], B=[22,35] or [47,60]; at p73, C=[0,11], B=[22,36] or [48,62]. They are reflected copies of the E witnesses, with respectively (s,d)=(49,11),(51,11). The census recomputes every leaf's exact S and degree and compares its simultaneous affine orbit. Both exact solver-free certificate replays and their full native censuses passed.

## General weighted endpoint method

The [general all-multiplicity driver](../sims/weighted-prime-envelope113.py) (blob 7e3bd8c5ceda9256471a1a74c48e3a8a41fa2d7e) imports the [weighted histogram](../sims/weighted-histogram-agent113.py) proved in [weighted-all59-agent113.md](weighted-all59-agent113.md), including the good-diagonal CCC and mixed-terminal BCO midpoint constraints, and the same exact native census with inclusive mode. It is conditional on a known ordinary theorem for the chosen prime, including the E-only equality classification. It does not assume the weighted interval conjecture.

Write epsilon=1 if any t-minimizer has good diagonal, zero otherwise. T_h=ht-epsilon for every integer h>=1. For epsilon=0, bT_h/s<=hE where E is the known ordinary maximum, with the exact ordinary equality classification. For epsilon=1, b(t-1)/s<E strictly, since every ordinary E equality pair has epsilon=0.

Form actual witness lines a*h-i from the ordinary E maximizers and the integer interval pairs B=[0,m-2v], C=[m-v,m-1], m=(p+1)/2, 1<=v with m+1-2v>=1. Every such line is checked directly by computing S,t,epsilon. Let lambda be their maximal slope and i0 its smallest intercept. In the completed primes lambda>E. If H is the maximum of 2 and the ceilings of (i0-i)/(lambda-a) over all lower-slope witness lines, then the line lambda*h-i0 wins for every integer h>=H. (The formula permits ties at H.) Set W_n to the maximum witness line at each integer 1<=n<=H. To establish the entire envelope it is enough to prove b(ht-1)/s<=W_h for each 2<=h<=H and bt/s<=lambda. The ordinary h=1 theorem is already known. The inequality for h>H follows by adding (h-H) times the slope inequality to the H inequality. Equality in the tail requires equality at H and equality of slopes.

Consequently enumerate every scalar profile with epsilon=1 that could reach one of these finitely many endpoints or the slope. For fixed b,c,s the exact integer range is

    min( ceil(lambda*s/b), min_{2<=n<=H} ceil((W_n*s+b)/(n*b)) ) <= t
    t <= min(c,p-s,floor((E_num*s-1)/(E_den*b))+1).

All simple constraints in the ordinary and weighted proofs remain necessary. Include c>=2, t>=2, s>=2b+c-1, s<p. The omitted c=1 or t<=1 cannot reach the endpoints or slope, since b/s<=1 and each normalized target exceeds 1 at these primes. Every remaining scalar row has both difference-support branches tested by the weighted histogram. The solver-free verifier checks every multiplier and complete branch coverage. Any branch that cannot be excluded must be proper and have both exact residual bounds. The census examines every B,C with inclusive degree at least the required t, even if its actual epsilon differs. At an actual epsilon=1 witness, recompute its line and check every finite endpoint, its slope, and equality orbit; epsilon=0 follows from the ordinary theorem. Thus neither the line family nor the cutoff H is an unverified assumption about arbitrary sets.

The completed runs give:

| p | H | slope | scalar rows | empty | exact exclusions | residual profiles | C nodes | canonical C | B nodes | leaves |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 67 | 3 | 25/8 | 864 | 38 | 1668 | 22 | 6644186 | 123 | 12132 | 2 |
| 71 | 2 | 33/10 | 985 | 46 | 1899 | 25 | 15066196 | 433 | 21228 | 2 |
| 73 | 3 | 44/13 | 1145 | 50 | 2210 | 30 | 28290931 | 324 | 49875 | 2 |

Each residual has two additional exact bound certificates. The only epsilon=1 leaves are the two reflected normalized H copies; all three runs pass the exact endpoint and slope orbit comparisons. Each generated file was separately replayed with --verify, which does not call an LP solver.

## Reproduction and scope

From sims (Python 3 with numpy and scipy for generation; C++17 for the native census):

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python prime-histogram-agent113.py 71 --generate cert71.json --jobs 4
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python prime-histogram-agent113.py 71 --verify cert71.json --jobs 4

Repeat with 73; the p67 ordinary theorem is already established. Then:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python weighted-prime-envelope113.py 67 --generate weighted67.json --jobs 4
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python weighted-prime-envelope113.py 67 --verify weighted67.json --jobs 4

Repeat with 71 and 73. The fixed local generated certificate SHA256s, recorded for traceability (different valid multipliers may be regenerated), are:

    cert71.json     b964fbd282378c6f5ad64a99d1d92e5207665fdb0943a20a01ac5c267a9833f8
    cert73.json     1ffbd2b525ce29de19407a301674e58cda86b6b0a165951de89dce58f842a742
    weighted67.json 3bf8e2e9bb137b47464eea7edb9a915f4ceb26c9bb1b4647b56f2fab0581a6a1
    weighted71.json 4aa612018b620f781756fae7c7d4263d3ef00afc7f9e36dddb10279f1b84f8f7
    weighted73.json bb0042b788633945c8ff43e7c2a869e00fdf0cd66fd209f8421f6fb34edaa30c

The JSON multiplier files are regenerated by the committed source, rather than stored as large blobs. Exact integer rechecking and complete census are part of both modes; a missing certificate, unknown branch, inconsistent witness, or uncovered profile aborts. The upper bounds are not end-to-end kernel formalized.

For any finite abelian ambient group whose sumset stabilizer has index one of 67,71,73, the weighted quotient theorem gives the exact maximum in that branch. The lift/equality proof is identical to [weighted-all59-agent113.md](weighted-all59-agent113.md): full B fibers, all C fibers full in H cases; in E cases all C fibers full except arbitrary nonempty occupancy of the unique self-bad endpoint fiber. These results do not settle the aperiodic ambient orders 134,142,146, nor the unrestricted prime envelope.
