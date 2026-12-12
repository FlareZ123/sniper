# Uniform cyclic five-run rectification, replacing the small odd-II endpoint census

Agent 104, 2026-12-12, director issue #4803. **New unbounded exact-arithmetic theorem**; not an unrestricted BGGH solution. The proof uses a finite branch certificate over linear inequalities with unbounded integer variables, not a census of bounded moduli. Independent review pending. This supersedes the earlier box approximation plus exceptional-order census as the cyclic part of the middle endpoint.

## Theorem
Let M be odd, k>=19, M>=20k, and let A=-A in Z/MZ contain 0, have size 2k+1, have at most five cyclic runs along a generator (chosen as coordinate 1), and satisfy |A+A|=4k+3. There exists q in {1,2,3,4,5} with every qA residue in the open centered quarter arc (-M/4,M/4). If gcd(M,30)=1, q is a unit. (The arithmetic theorem itself does not require the gcd hypothesis.) This holds uniformly over M,k, no finite modulus cutoff.

Consequently for M=k^2+k+1, k odd, least prime >=7, every such A has |Sigma(W)|>=T(k)+1 for any sign-representative set W choosing one of each nonzero opposite pair. For k>=19, use the theorem, and for k<19 the only composite orders with least prime >=7 are k=9,11 (91,133); exact exhaustive verification below. Thus the cyclic middle endpoint of the A94/A14 reduction is eliminated all the way to least prime 7, conditional on reaching this endpoint and a generating direction with <=5 runs. The proper direction, atom, extraction and near-half estimates at smaller primes are separate obligations.

## Exact interval reduction
Write M=2N+1. A's run containing zero is [-r,r]. Negation pairs other runs or fixes the unique possible antipodal run [N-t+1,N+t]. Therefore exactly the following classes occur:
* neither interior pair nor antipodal run (r=k);
* antipodal run only, t>=1, r+t=k;
* one positive interior run [a,a+l-1] and its negative, l>=1, r+l=k, a>=r+2, a+l<=N;
* one pair and antipodal run, r+l+t=k, a>=r+2, a+l+t<=N;
* two pairs [a,a+l-1], [b,b+j-1] and negatives, r+l+j=k, l,j>=1, a>=r+2, b>=a+l+1, b+j<=N.
All r>=0. These inequalities are exactly the cyclic gaps; an invariant run must contain zero or the adjacent antipodal pair N,N+1.

The absolute-residue image of 2A under z->min(z,M-z) has cardinality 2k+2. Its intervals before folding consist of the central [0,D], D=max(2r,l-1 if l>0,j-1 if j>0,2t-1 if t>0), and, for each present positive run, [a-r,a+l-1+r], [2a,2a+2l-2] (and the b,j analogues); with two pairs add [a+b,a+b+l+j-2], [b-a-l+1,b-a+j-1]; with antipodal run add [N-t+1-r,N+t+r] and, if the pair is present, [a+N-t+1,a+N+t+l-1]. This follows by adding the actual signed intervals: same-run differences contribute centrally; the antipodal run doubled is centered at M; reflected pairs give identical folded images. Every listed noncentral interval lies in [0,M-1]. An interval [u,v] folds to [u,v] if v<=N, to [M-v,M-u] if u>=N+1, and to [min(u,M-v),N] otherwise.

## Unbounded linear-arithmetic certificate
The verifier odd_farkas104.py exhaustively branches on integer comparisons of affine expressions in N,r,l,j,t,a,b,k. A comparison f<=0 partitions integer points into f<=0 and 1-f<=0. First select the central maximum, fold each interval, sort by lower endpoint using insertion, and merge touching or overlapping integer intervals. Throughout merging, a prefix union is a subset of the full union and hence its size is <=2k+2; discard only the complementary region, which contradicts the assumed exact double. At the final prefix impose equality with 2k+2. All constraints are affine integer coefficient inequalities.

On each surviving branch try q=1,...,5. For each present nonnegative run [u,v] check whether some integer w=0,...,q satisfies (4w-1)M<=4qu and 4qv<=(4w+1)M. This implies all run points, including the reflected ones, rectify. Equality is impossible at integer inputs since M is odd. Check all alternatives exhaustively; reaching q=6 on a feasible branch is an error. For any infeasible branch an incremental Z3 real-linear oracle proposes a core. The checker constructs exact rational null-vector candidates, clears denominators and verifies a nonnegative integer linear combination of **active** inequalities f<=0 whose variable coefficients vanish and whose constant is strictly positive. Such a branch is rigorously empty. Neither floating arithmetic, a Z3 model, nor the solver's unsat verdict alone is accepted. A sat response only causes further exhaustive branching. Failure to find a valid exact certificate aborts. The branches cover all integer inputs even though the feasibility checks relax to reals. The branch tree is finite, with fixed number of intervals and multipliers, independent of M,k. Run standard Python with libz3.so.4 available and assertions enabled (no -O). The exact reproduction uses K=19,R=20.

Local PASS:
| shape | branch nodes | folded leaves | union equality candidates | successful rectification leaves | real queries | exact contradictions |
|---|---:|---:|---:|---:|---:|---:|
| none | 0 | 1 | 1 | 0 | 3 | 1 |
| anti | 33 | 2 | 2 | 2 | 69 | 30 |
| one | 194 | 10 | 8 | 7 | 451 | 188 |
| oneanti | 1083 | 21 | 14 | 14 | 2427 | 1038 |
| two | 13650 | 78 | 50 | 49 | 35150 | 13601 |

Total 14,858 exact Farkas contradictions. The two-pair certificate takes about 17 seconds locally. Each branch's algebra is exact; not a Lean theorem and not a literature priority clearance. A real relaxation at k>=7,M>=20k has fractional residuals, so do not claim that stronger real assertion; K=19 is the verified uniform threshold and is sufficient at actual middle endpoints.

## Subset sum conclusion
The unit q sends A to a symmetric set of ordinary integers D in (-M/4,M/4). No two integer sums in (-M/2,M/2) coincide modulo M, so |D+D|=2|D|+1. Integer Freiman 3n-4 places D in a progression of length <=|D|+2=2k+3. Because D=-D and 0 in D, choose its minimal enclosing progression of the same step, symmetric about 0. A has a run with at least two adjacent points (2k+1>5), so generates Z/M; consequently the progression step is a unit mod M. Sign-representatives become k distinct positive integers <=k+1. Their ordinary subset sums have at least T(k)+1 elements: append the ith smallest number; the previous total plus it and the previous total minus each of the i-1 earlier numbers plus it are i distinct new sums above the previous maximum. Total <=T(k)+k<M for M=k^2+k+1; no wrap. Sign flips only translate subset sums. This excludes |Sigma(W)|=T(k) in the cyclic endpoint.

For the finite k=9,11, a direct complete positive-run census (odd_small104.py) checks exactly five doubling hits at each order, all support T(k)+2 (47 and 68 respectively). The same affine-region C++ algorithm used in development independently enumerated all profiles at k=47,63,129 (the prior A14 exceptions) without any box skips, yielding exactly five hits in each and minima 1130,2018,8387. It also checked k=45,83,125,197,201 (least-prime-19 exceptions for the earlier packing bound), with five hits each and minima 1037,3488,7877,19505,20303. The unbounded certificate now subsumes all these larger finite cases. The finite C++ region enumerator is a separate reproducibility companion.

## Simpler analytic auxiliary packing bound
For q+1 center vectors 0,c,...,qc in the two-dimensional torus, if no difference t<=q has both circular distances <delta_i, translates of the open axis-parallel rectangle of sides delta_i are disjoint, giving (q+1)delta_1 delta_2<=1. Taking delta_i=1/4-q(l_i-1)/(2M), a profile rectifies whenever all t<=q are units, 4qr<M, delta_i>0 and (q+1)(M-2q(l_1-1))(M-2q(l_2-1))>16M^2. In particular with q=18 and least prime>=19, (19-16)M>2*19*18*(k-2) suffices for the two-pair case. One pair with optional antipodal run uses the 1D sorted-gap bound with multiplier 2t, t<=q, requiring 8q max(r,tlen)<M and 4q(q+1)(l-1)<(q-3)M. These are useful independent analytic bounds, but the exact unbounded certificate is stronger.

## Scope and dependencies
This replaces the cyclic part of A14's pinned e4e2a07cfb59a6f66c129b8e8bb98fcf189c8128 sections 7-8, and thereby simplifies any future p=19,13,7 extension. For thresholds 23/29 there are actually no new middle endpoint orders: a prime factor of k^2+k+1 is either 3 or 1 mod3, so least prime>=23 implies >=31. This is a new endpoint lemma, not a claim that the earlier extraction, quotient, invalid subgroup or atom estimates already extend to 7. A14 is working on origin-aware extraction; A29 on period-lifted invalid triangles; this independent lane does not duplicate them. The >=31 full proof review is being completed separately.
