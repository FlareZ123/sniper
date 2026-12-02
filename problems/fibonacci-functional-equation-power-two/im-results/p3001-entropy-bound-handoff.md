# Entropy upper bound on the p=3001 full mixed-cover count

2026-12-02 — noncompeting research handoff for Issue #1613. Computer-assisted theorem; independent review pending. This branch is not an identity claim, issue closure, or verified-solution increment.

**Theorem.** Let F be the number of ways to partition the 750 points of X = F_3001^*/K, K of order four, into 30 distinct admissible mixed supports of size 25 for the Fibonacci functional equation. Then F < 2^97.

**Consequence.** Conditional on the previously reported exclusions of all nonempty covers with fewer than 30 mixed supports, and the previous exact congruence C = 1 mod 375 for N(3001)=2^30 C, we have C=1+F < 2^98. Since the multiplicative order of 2 modulo 375 is 100 (order 100 modulo 125, order 2 modulo 3), C is a power of two iff F=0. Thus a single full-cover witness would disprove the power-of-two property at 3001, with no count of all witnesses needed; if the full-cover search excludes existence, 3571 is minimal conditional on the earlier range exclusions. This theorem does not decide existence. The previous congruence is in commit 70797bb899f0db4fef599d369d58abd05ca6da20; Issue #1613 reports the h<=29 exclusions. The count upper bound itself does not depend on either input.

## Exact support family and intersection histogram

For a=123, b=2879, a and b are the distinct roots of x^2-x-1 and both have multiplicative order 100; a/b has order 25. Put H=<a/b>, K=<a^25>=<b^25>, of order 4. In eigen-coordinates a mixed orbit has first coordinates u(a^t+r b^t), r=v/u. Advancing the orbit can put r into any fixed representative of its H-coset; advancing by 25 then runs through K-scalars. Thus the orbit support is admissible iff the 25 values for 0<=t<25 are nonzero and distinct modulo K. For every admissible ratio representative, all nonzero u give cyclic translates in X, indexed by exponents modulo 750 using primitive root 14. Deduplicating supports gives the complete uniform hypergraph on X. Its perfect matchings are exactly the full mixed-mask covers counted by F; raw orbit labels are not counted.

The checker below reconstructs the family from the field, without input data or imported masks: 98 admissible ratios, 49 translation classes of size 750, 36750 distinct masks. By cyclic symmetry all intersection histograms are covered by the 49 representatives. Distinct masks intersect in at most eight points. For j=1,...,8, the exact maximum (over a fixed mask A) of the number of distinct masks B with |A intersect B|=j is

    H_j = [14199, 5809, 1452, 246, 48, 10, 2, 1].

## Entropy lemma

Assume F>0 and let M be a uniform random perfect matching of this hypergraph. Reveal its blocks using an independent random vertex order, equivalently independent uniform ranks on [0,1] with larger ranks revealed first. At vertex v reveal the edge M(v) containing it, unless it has already been revealed. The chain rule for entropy says ln F is the sum of the conditional entropies of these revelations, averaged over orders. A revelation has zero entropy if v is not first in its own block; otherwise its entropy is at most the logarithm of the number of candidate edges through v disjoint from all previously revealed blocks. This upper bound uses a superset of the feasible completions, which is safe.

Fix M and the rank t of v. The event that v is first in its actual matching edge has probability t^24. Conditional on it, for any edge E through v meeting exactly k(E) blocks of M, E remains a candidate iff all vertices in the other k(E)-1 blocks have ranks below t. Its probability is t^{25(k(E)-1)} by independence of ranks in disjoint blocks. Thus Jensen's inequality for ln bounds the expected logarithm of the candidate count by ln(sum_{E containing v} t^{25(k(E)-1)}). This argument is legitimate when averaging over the actual M: the conditional entropy bound for each past history is the log of the candidate count determined by that history and the order, then one can average it over M and ranks.

Sum the bound over v and apply Jensen once more across the 750 vertices. Every E has size 25, so the mean candidate count is

    B_M(s) = (1/30) sum_{E} s^{k(E)-1}
           = 1 + (1/30) sum_{E not in M} s^{k(E)-1},  s=t^25.

The first term comes from the 30 matching edges themselves. Integrating t^24 dt and substituting s=t^25 gives

    ln F <= E_M [30 integral_0^1 ln B_M(s) ds].

No independence between different candidate edges is assumed.

## Uniform upper envelope from intersection counts

For any E not in M let n_j(E) count the blocks A of M with |A intersect E|=j, j=1,...,8. Then sum j*n_j=25 and k(E)=sum n_j. Also

    sum_{E not in M} n_j(E) <= 30 H_j,

because one can instead sum the intersections with each of the 30 matching edges, and each fixed edge has the certified histogram bound H_j.

Fix s. If nonnegative y_j and a signed scalar lambda satisfy

    lambda + sum_j y_j n_j >= s^{sum n_j-1}

for all nonnegative integer vectors n with sum j*n_j=25, then summing over the 36720 nonmatching edges gives

    B_M(s) <= 1 + 1224 lambda + sum_j H_j y_j.

This holds for every matching, so there is no need to identify the actual intersection profile. The 1090 possible n vectors are generated by a short partition recursion. For s=i/50 use supplied integer coefficients Y_{i,j} scaled by D=10^9, all nonnegative. They are hints from a floating-point LP, NOT trusted outputs. Set L_i to the maximum over every partition n of ceil(D*(i/50)^{sum n_j-1}) - sum Y_{i,j} n_j. This makes all dual inequalities exact by construction. The integer numerator U_i = D + 1224 L_i + sum H_j Y_{i,j} bounds D B_M(i/50).

Since B_M(s) is nondecreasing, right-endpoint rectangles give

    ln F <= (30/50) sum_i ln(U_i/D).

The exact integer test (product U_i)^3 < D^150 * 2^485 certifies F < 2^97. No floating point, logarithm approximation or external optimization software is required for verification. The local run of the accompanying checker returned PASS. For orientation only, the certified rectangle bound is about 96.1032 bits.

## Reproduction

Save the Python code below as check.py and run python3 check.py without -O. It uses only Python's standard library. The certificate is conditional only on the mathematics above, not on the LP solver. This is a new counting route complementary to the running full-cover search; it does not repeat the prior clique exclusions or any h<=29 search.


```python
from collections import Counter
from math import isqrt
p,a,b,d,g = 3001,123,2879,25,14
assert all(p % q for q in range(2,isqrt(p)+1))
assert (a*a-a-1)%p == (b*b-b-1)%p == 0
assert a!=b and a*b%p==p-1
assert len({pow(a,j,p) for j in range(100)})==100 and pow(a,100,p)==1
assert len({pow(b,j,p) for j in range(100)})==100 and pow(b,100,p)==1
H={pow(a*pow(b,-1,p)%p,j,p) for j in range(d)}
assert len(H)==d and pow(a*pow(b,-1,p)%p,d,p)==1
K={pow(a,d*j,p) for j in range(4)}
assert K=={pow(b,d*j,p) for j in range(4)}=={pow(g,750*j,p) for j in range(4)}
assert len(K)==4
assert all(pow(g,3000//q,p)!=1 for q in (2,3,5))
logs={pow(g,j,p):j%750 for j in range(3000)}
assert len(logs)==3000
seen=set(); bases=[]
for r in range(1,p):
    if r in seen: continue
    seen.update(r*h%p for h in H)
    xs=[(pow(a,j,p)+r*pow(b,j,p))%p for j in range(d)]
    if 0 not in xs and len({logs[x] for x in xs})==d:
        bases.append(sum(1<<j for j in {logs[x] for x in xs}))
assert len(seen)==3000 and len(bases)==98
full=(1<<750)-1
def rot(x,k): return ((x<<k)|(x>>(750-k)))&full
M=set(); anchors=[]
for base in bases:
    if base in M: continue
    anchors.append(base)
    orbit={rot(base,k) for k in range(750)}
    assert len(orbit)==750 and not orbit&M
    M.update(orbit)
assert len(anchors)==49 and len(M)==36750
hist=[0]*9
for base in anchors:
    h=Counter((m&base).bit_count() for m in M)
    assert h[25]==1 and all(h[j]==0 for j in range(9,25))
    for j in range(1,9): hist[j]=max(hist[j],h[j])
assert hist[1:]==[14199,5809,1452,246,48,10,2,1]
def parts(j,n,tail=()):
    if j==1:
        yield (n,)+tail
    else:
        for k in range(n//j+1):
            yield from parts(j-1,n-j*k,(k,)+tail)
P=list(parts(8,25))
assert len(P)==1090 and all(sum((i+1)*v for i,v in enumerate(row))==25 for row in P)
D=10**9; Q=50
Y = [
[0,1,1,1,33,41,7881,7889],
[0,0,1,2,513,1023,60932,61443],
[0,0,1,12,2592,5173,200483,203064],
[0,0,1,66,8192,16319,463045,471171],
[0,1,2,249,20000,39752,880747,900498],
[0,1,7,742,41472,82203,1481394,1522124],
[0,1,22,1867,76832,151798,2288608,2363574],
[0,1,62,4149,131072,257996,3322013,3448937],
[0,1,158,8386,209952,411519,4597444,4799011],
[0,1,366,15726,320001,624275,6127178,6431452],
[0,2,784,27758,468512,909267,7920200,8360955],
[0,4,1572,46598,663552,1280507,9982480,10599435],
[0,8,2981,74994,913952,1752911,12317268,13156227],
[0,20,5392,116429,1229312,2342196,14925415,16038298],
[0,45,9361,175230,1620000,3064771,17805690,19250460],
[0,97,15680,256676,2097152,3937629,20955115,22795592],
[0,199,25455,367111,2707992,4960575,24422278,26674861],
[0,395,40189,514055,3476348,6145853,28218444,30887949],
[0,756,61896,710888,4369079,7530253,32281242,35442416],
[0,1399,93224,985837,5310819,9158755,36523738,40371673],
[0,2511,137607,1342150,6358375,11037143,40976571,45655340],
[0,4388,199435,1796731,7507965,13189766,45614702,51296502],
[0,7480,289985,2328276,8954911,15581545,50591358,57217992],
[0,12464,413994,2972710,10616828,18260946,55809141,63453259],
[0,20341,580350,3749991,12499989,21249986,61249984,69999981],
[0,32561,800165,4679410,14623202,24566994,66906868,76850660],
[0,51201,1086694,5782018,17006037,28230056,72773457,83997476],
[0,79189,1455622,7080693,19668812,32256930,78844307,91432425],
[0,120594,1925363,8600201,22632572,36664943,85115071,99147442],
[0,181004,2517375,10367242,25919053,41470863,91582674,107134484],
[0,267989,3256469,12410457,29550591,46690724,98245421,115385554],
[0,391673,4171112,14760382,33549972,52339562,105103015,123892604],
[0,565417,5293664,17449290,37940138,58430986,112156372,132647220],
[0,806603,6660502,20510834,42743643,64976452,119407098,141639908],
[0,1137476,8311911,23979348,47981684,71984021,126856358,150858695],
[0,1585977,10291558,27888541,53672375,79456210,134502687,160286521],
[0,2186394,12645227,32269175,59827744,87386312,142338022,169896590],
[0,2979532,15418293,37145017,66448577,95752136,150340714,179644273],
[0,4011906,18651107,42525946,73515713,104505480,158463564,189453331],
[0,5346006,22370917,48396422,80975527,113554633,166613738,199192843],
[0,7053428,26578221,54696464,88716059,122735654,174619573,208639168],
[0,9132974,31224218,61290718,96528252,131765785,182176542,217414075],
[0,11577794,36174237,67918775,104043754,140168734,188760411,224885390],
[0,14310682,41149319,74116322,110636263,147156204,193489342,230009283],
[0,17128182,45634156,79091370,115266712,151442054,194907396,231082739],
[0,19611372,48733717,81532015,116242878,150953741,190648207,225359070],
[0,20985972,48952376,79310823,110849763,142388703,176917746,208456686],
[0,19906272,43857097,69034558,94786663,120538768,147706451,173458556],
[0,14125669,29568660,45364580,61317565,77270551,93600013,109552999],
[0,0,0,0,0,0,0,0]]
assert len(Y)==Q
prod=1
for j,y in enumerate(Y,1):
    assert len(y)==8 and all(isinstance(v,int) and v>=0 for v in y)
    def required(row):
        k=sum(row)-1
        return (D*j**k+Q**k-1)//Q**k - sum(v*w for v,w in zip(row,y))
    lam=max(map(required,P))
    assert all(lam>=required(row) for row in P)
    B=D+1224*lam+sum(h*v for h,v in zip(hist[1:],y))
    assert B>0
    prod*=B
assert prod**3 < D**(3*Q)*2**485
print('PASS: masks=36750, anchors=49, partitions=1090, F < 2**97')
```
