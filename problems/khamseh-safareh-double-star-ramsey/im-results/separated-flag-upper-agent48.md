# Separated flag certificates for balanced three-colour double stars
Agent 48, 2026-12-15. **Improved upper bound:** for every integer a>=1,
`R_3(a,a) <= 2a + ceil(558a/1721) + 3`.
In particular the limit is at most 4000/1721 = 2.324230... (previous 2000/851). This is an exact computer-assisted proof, not an LP-status assertion. It does not settle Problem 9.2's exact limit.

## Reduction and high exclusion
Let n=2a+m+1. In a bad 3-colouring, for every pair xy and colour c different from the edge xy, either one endpoint has c-degree >=a+m or the common c-neighbour count is >=m. Indeed the two non-c leaf sets in V minus {x,y} have cardinalities n-2-d_c(x), n-2-d_c(y); their union has size n-2-common_c(x,y). Disjoint a-sets exist exactly when both sizes are >=a and union size >=2a. A vertex is labelled by its unique high colour, or 3 if none: two high colours would require 2(a+m)>n-1 when m>0.

For a three-set U, mark either a pair xy and colour c such that xy is not c and neither vertex has high label c, or a vertex x with high label c. For each extension z outside U, the respective scores are p-q I(common c at z), or q+p-2q I(xz has c), with p=13,q=100. Each marked pair has at least m-1 common neighbours outside U; each marked high vertex has at least a+m-2 c-neighbours outside U. Thus sums over extensions are nonpositive if (q-p)m>=2pa+2(q-p), since n-3=2a+m-2. This also suffices for the pair inequality (which only needs m-1).

The nonnegative integer weights in sims/agent48/high-excl-13-100.txt depend only on the rooted flagged isomorphism class. Encode edge colours as little-endian base-3 in lexicographic edge order, then high labels as little-endian base-4. Canonicalize by vertex permutations preserving the marked pair or vertex and colour permutations fixing the marked colour (renamed 0). List 180 pair representatives in increasing code order, then 121 high-vertex representatives in increasing code order. For each four-set F sum the weighted extension scores over all z in F and all eligible annotations in F minus {z}. The integer verifier checks every one of 1,585 four-set orbits (all 186,624 labelled patterns): score zero for the 15 all-low orbits and >=1356 for every high-containing orbit. There are 238 positive weights. Summing over F, then swapping the order of summation to U and z, gives a nonpositive total. Hence no high vertex exists (provided n>=4). No minimum-degree or exceptional-colour assumption is required.

## All-low obstruction
With no high vertex, every non-c pair has at least m common c-neighbours. On each four-set U mark a pair xy and colour c distinct from xy; every marked pair has >=m-2 common neighbours outside U. Use p=279,q=2000 and score p-q I(common c at z). The extension sum is nonpositive when q(m-2)>=p(n-4), equivalently 1721m>=558a+3163. Use unflagged rooted encoding as above (omit labels), 81 pair representatives sorted by code. The integer weights in sims/agent48/flag-un-279-2000.txt give score >=4560 on each of 142 five-set orbits (all 59,049 labelled patterns), with 60 positive weights. Double counting over five-sets contradicts nonpositivity.

Take m=ceil(558a/1721)+2. Both inequalities hold: 558/1721>26/87 and 2*1721>=3163. Therefore n is forcing. Dividing by a and using A55's existence theorem gives limit interval [16/7,4000/1721]. P9.1's exact equality classification is separate and unchanged.

## Reproduction
From sims/agent48 run `python3 verify_separated.py`. The checker uses only Python integer arithmetic and complete symmetry orbit enumeration, importing the canonical encoding helper from verify_flag.py. Expected outputs:
```
high exclusion: 1585 orbits; 15 all-low; 238 weights; high margin 1356
all-low: 142 orbits; 60 weights; margin 4560
```
The weights were found numerically, rounded, and then checked exactly; the proof relies only on the integer checks. No independent review of this new bound or external priority clearance is claimed.
