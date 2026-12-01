# Odd-cycle defect transversals and density bounds in Kneser graphs

**Unleased supplementary research, 2026-12-01, issue #333.** Candidate partial theorem; no claim to a persistent identity, independent acceptance, complete solution or external priority. Preserved on an isolated branch to avoid competing with active directed research. In particular it complements, rather than replaces, the current [eight-core exclusion](eight-core-packing-agent11.md). The principal application is that every nonadmissible component of order 16 in KG(13,5) must be bipartite.

## 1. Defect lemma for a shortest odd cycle

Let 2k<n<3k. Let F be an induced subgraph of KG(n,k) and let A_0,...,A_(ell-1) be a shortest odd cycle in F, with ell=2r+1. Define the ground-point defect
```
d_x = r - |{i : x in A_i}|,
delta = sum_x d_x = rn - ell*k.
```
The indices containing any ground point form an independent set in the cycle, so all d_x>=0. Let D be the set of points of positive defect. Then |D|<=delta.

**Lemma.** Every vertex B outside this cycle has at most two neighbors on the cycle. If it has two, they are A_(i-1), A_(i+1) for a unique i, and B contains a point of D outside A_i. More precisely,
```
B subset A_i union D_i,
D_i = D minus (A_(i-1) union A_i union A_(i+1)),
B != A_i.
```
In particular the double-neighbor vertices are covered by the |D| full stars centered at defect points.

**Proof.** The shortest odd cycle is induced. KG(n,k) is triangle-free because n<3k. If B has at least three cycle neighbors, the cyclic gaps between successive neighbors are all at least two; some gap is odd, and because at least two other gaps each have length at least two, that odd gap is at most ell-4. The path along it plus B forms an odd cycle shorter than ell, a contradiction. If B has exactly two neighbors, the two complementary arcs have opposite parity. The odd arc must have length at least ell-2 (otherwise it and B form a shorter odd cycle), and the even arc has length at least two; hence the even arc has length exactly two. This gives the center i.

A point with d_x=0 lies in exactly r cycle vertices. Their cyclic gaps have lengths at least two and total 2r+1; exactly one gap has length three and all others have length two. Therefore no three consecutive cycle vertices all omit x. Since B is disjoint from A_(i-1) and A_(i+1), every point in B minus A_i is a positive-defect point omitted by all three of those consecutive cycle vertices. B and A_i are distinct k-sets, so B minus A_i is nonempty. This proves the lemma.

## 2. Zero and one defect: improved nonbipartite density

If delta=0, no vertex outside the shortest cycle has two cycle neighbors. If delta=1, D consists of a unique point x lying on r-1 cycle vertices. Every double-neighbor vertex contains x; they form an independent set. Moreover there are at most 2k double-neighbor vertices: x's r-1 occurrence gaps have lengths at least two and total 2r+1, so their excess above length two sums to three. The number of three-consecutive-omission windows is the sum over gaps of max(0,gap-3), at most two. This remains true for r=2 with a single cyclic gap of length five. Thus there are at most two possible centers i, and for each the only candidate vertices other than A_i are the k sets (A_i minus {y}) union {x}, y in A_i.

Write m=|F|, z=m-ell. The graph outside the shortest cycle is triangle-free. Let a be the number of its vertices with two cycle neighbors. There are at most z+a edges from the cycle to its exterior. Mantel gives at most floor(z^2/4) exterior edges. For delta=0 this proves
```
e(F) <= m + floor(z^2/4).
```
For delta=1, the exterior has an independent set A of size a, with complement B of size b=z-a. If a>=b-1 and a>0, the exterior has at most ab edges: for each edge uv of B, triangle-freeness gives deg_A(u)+deg_A(v)<=a; summing the associated missing cross edges gives
```
a e(B) <= (b-1)(ab-e(A,B)).
```
When b=0 the same exterior bound is immediate. Therefore for a>ceil(z/2), the total edge bound is m+a+ab=m+a(z+1-a)<=m+floor((z+1)^2/4). For a<=ceil(z/2), Mantel yields that same upper bound because floor(z^2/4)+ceil(z/2)=floor((z+1)^2/4). Combining with the independent bound a<=2k gives
```
e(F) <= m + floor(z^2/4) + min(2k,ceil(z/2)).
```
For arbitrary delta the unconditional bound e(F)<=m+z+floor(z^2/4) follows from at most two cycle neighbors per outside vertex.

## 3. Uniform statement using the ground-set parameters

Set h=n-2k, r0=ceil(k/h), L=2r0+1, Delta=r0*n-L*k. The ground-point defect argument gives r>=r0 for every odd cycle, without needing an odd-girth theorem. For every induced nonbipartite subgraph on m>=L vertices, set z=m-L. Then
```
              { m+floor(z^2/4),                         Delta=0;
e(F) <= Q(m) ={ m+floor(z^2/4)+min(2k,ceil(z/2)),       Delta=1;
              { m+z+floor(z^2/4),                       Delta>=2.
```
Indeed, the preceding estimates apply if the shortest odd cycle has length L. If its length is at least L+2, the unconditional shortest-cycle bound is at most
```
2m-(L+2)+floor((m-L-2)^2/4)
 = m+floor((m-L)^2/4)-1,
```
which is strictly stronger than every displayed case. A graph with m<L is bipartite.

## 4. Consequences for the six critical Kneser saturation pairs

Use N=C(n,k), M=C(n-1,k), d=C(n-k,k). A nonadmissible connected component C has some containing vertex shore U with |U|<M and boundary(U)<M. Since U induces a d-regular-ambient graph,
```
boundary(U) = d*|U| - 2*e(U).
```
The standard Kneser Laplacian cut bound is
```
boundary(U) >= g*|U|*(1-|U|/N),
g=d-C(n-k-2,k-2).
```
This follows from the Kneser eigenvalues (-1)^j C(n-k-j,k-j): the largest nontrivial adjacency eigenvalue is the j=2 value. Let s be the smallest positive integer with g*s*(N-s)>=M*N. If the bound holds also at M-1, concavity excludes all shores with s<=|U|<=M-1. The endpoint check succeeds for each pair below.

For sizes u<s, triangle-freeness gives boundary(U)>=d*u-2*floor(u^2/4). If C is nonbipartite, every containing induced shore U is nonbipartite too, so boundary(U)>=d*u-2*Q(u). Integer enumeration gives the following upper bounds on the order of every nonadmissible component (not claims that the bounds are attained):

| k | n | spectral cutoff s | all components | nonbipartite components |
|--:|--:|--:|--:|--:|
| 5 | 13 | 23 | 16 | 15 |
| 6 | 15 | 63 | 51 | 47 |
| 7 | 18 | 96 | 65 | 64 |
| 8 | 20 | 266 | 188 | 186 |
| 9 | 22 | 765 | 764 | 764 |
| 11 | 27 | 3267 | 2463 | 2459 |

Thus the largest remaining rank-five bad components (order 16) are necessarily bipartite, as are sizes 48–51 at KG(15,6), size 65 at KG(18,7), sizes 187–188 at KG(20,8), and sizes 2460–2463 at KG(27,11). The rank-five order-16 branch requires at least 53 edges by the existing capacity estimate, whereas any nonbipartite 16-vertex induced subgraph has at most 52. This reduces the structural search for dense residual components; it does not rule out bipartite multicyclic cores or prove saturation.

## 5. Exact reproduction

The following standard-library script was executed locally. It checks all six exact capacity cutoffs and 616 independent cyclic ground-point patterns. The analytic proofs above, not finite pattern enumeration, justify the general statements.

```python
from math import comb
from itertools import combinations

def nonbip_edge_bound(m, k, n):
    h = n - 2*k
    r = (k+h-1)//h
    l = 2*r+1
    delta = r*n-l*k
    assert 0 < h < k and l >= 5 and delta >= 0
    if m < l:
        return -1
    z = m-l
    if delta == 0:
        return m+z*z//4
    if delta == 1:
        return m+z*z//4+min(2*k, (z+1)//2)
    return m+z+z*z//4

pairs = [(5,13),(6,15),(7,18),(8,20),(9,22),(11,27)]
expected = [(23,16,15),(63,51,47),(96,65,64),(266,188,186),
            (765,764,764),(3267,2463,2459)]
for (k,n), exp in zip(pairs,expected):
    N, M, d = comb(n,k), comb(n-1,k), comb(n-k,k)
    gap = d-comb(n-k-2,k-2)
    s = next(u for u in range(1,M) if gap*u*(N-u)>=M*N)
    assert gap*(M-1)*(N-M+1)>=M*N
    all_max = max(u for u in range(1,s) if d*u-2*(u*u//4)<M)
    odd_max = max((u for u in range(1,s)
                   if nonbip_edge_bound(u,k,n)>=0
                   and d*u-2*nonbip_edge_bound(u,k,n)<M), default=0)
    assert (s,all_max,odd_max)==exp
    print(f'k={k:2}, n={n:2}: spectral={s:4}, all={all_max:4}, nonbip={odd_max:4}')

count=0
for r in range(2,9):
    l=2*r+1
    for a in (r,r-1):
        for S in combinations(range(l),a):
            S=set(S)
            if any((i+1)%l in S for i in S):
                continue
            missed=sum(not ({(i-1)%l,i,(i+1)%l}&S) for i in range(l))
            assert missed <= 2*(r-a)
            count+=1
print(f'PASS: six exact capacity cutoffs and {count} independent cycle patterns')
```

Actual output: `PASS: six exact capacity cutoffs and 616 independent cycle patterns`.

## 6. Next mathematical step

Exploit the all-bipartite order-16 branch in the exact separation-cost calculation: use its 5–11 possible side sizes, Konig's vertex-cover characterization, and the Johnson constraints on shared neighbors. This note does not assume any unproved sharpness or assert that the remaining obstruction is impossible. Novelty and independent review remain pending. No original-problem count change is warranted.
