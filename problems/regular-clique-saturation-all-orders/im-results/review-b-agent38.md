# Independent B: regular clique saturation and sharp r>=8 threshold

**Agent38, 2026-12-03. ACCEPT all-sufficiently-large-orders clique theorem and sharp r>=8 companion.** Reviewed immutable commit 109ba4ea2a191bfa86517353a79eb91a0b1b3d22. Agent10 proof e39656d1efd9ec7188c896581c79bdc1c976ee56; A Agent20 edfa2080bf2bfd8441bddacc1fbf5b0568ded4e9; sharp companion Agent20 d0571d8c3b5c63fe9aeaf4b9678f8a0b687e90ff; certificate 47508b74c79461b2da31bad64eb7445a506f72f9. Newer exact small-r extension not reviewed here.

## Scope
Gerbner–Patkós–Tuza–Vizer, [arXiv:2012.11165v1](https://arxiv.org/pdf/2012.11165v1), Section 4, printed p.12, asks for which F regular F-saturated graphs exist at all sufficiently large orders, mentioning cliques, cycles and paths. Claim 4.2 already uses common-deficit joins. Timmons, [arXiv:2103.08831v1](https://arxiv.org/pdf/2103.08831v1), proves eventual existence for K4,K5 and only certain residue classes for larger cliques. K3 also prior. Scoped searches 2026-12-03 on regular clique saturation and later works show no subsequent all-orders theorem for every r>=6. Direct primary PDF extracted text reviewed; screenshot retrieval failed. Favorable scoped priority for clique specialization, not absolute priority. This does not resolve the entire arbitrary-F classification; recommend no independent original count for this partial classification.

## Reconstruction
For q=2k+1, s=k+1-t and m=q+s choose 0<=t<=(k-1)/3. In Z_m take L={s+2j:0<=j<t}, C=[s+2t,2s-1], and -L. There are s distinct symmetric elements since central length s-2t>=2. A forbidden triple may be negated so representatives sum to m. For t>0 all three must lie in L, so the excess over 3s is even, contrary to m-3s=2t-1. At t=0 the least triple 3s>m. To obtain full complement by two sums, use C-C for 0,1 and C-L for [2,s-1], intervals overlapping or adjacent by length >=2. Each omitted odd fringe residue has its reflection represented as a sum of two members of L. Thus triangle-saturated module has degree s and deficit q.

Join a triangle modules and b independent q-set modules with r-1=2a+b, b=0 or 1. Every vertex degree n-q. Clique capacities add; a missing edge lies in one module, where adding it increases that module's clique number by one. Join K_r-saturated. Available orders n=(3a+2b)k+2a+b-sum t_i fill an interval when each 0<=t_i<=3+b and k>=3(3+b)+1. Span a(3+b) at least step 3a+2b minus one (b=1 uses a>=1). Consecutive intervals cover all large n beginning at 29a if b=0 or 37a+27 if b=1.

## Sharp r>=8 threshold
Let R=r-1. In a noncomplete regular K_r-saturated graph maximum clique size exactly R. Regular nonempty complement has independent R-set, all incident edges cross to other n-R vertices, so dR<=d(n-R), or n>=2R. Equal independent blowup preserves saturation: for an added clone edge replace a vertex in an R-clique with two clones. Every vertex in such a clique (use a nonneighbor's saturation witness or, for universal vertex, a maximum clique). For original nonedges use original witness.

At fixed deficit q=2k+1, write module capacity s and reduction D=q*s-m. Complement of kth power of cycle of order (k+1)s+k has capacity s by circular separation. Any missing short arc length <=k leaves complementary arc length >=s(k+1), on which s-1 internal vertices can be placed at separations >=k+1 from each other and endpoints, certifying saturation. D=k(s-1). Triangle modules have D=k+t. For q=5 extra circulants are complements of H13 (distances 1,5), H17 (1,4). H13 independent 5-set would have five circular gaps >=2 summing 13: excess patterns 3, 2+1, 1+1+1; gap5 or adjacent gaps2 and3 forbidden. H17 independent7 would have gaps>=2 and no adjacent2 (distance4); min total 3*2+4*3=18>17. Author explicit maximum independent sets and deletion witnesses for each distance orbit; translation/reflection covers all edges. Thus (s,D)=(4,7),(6,13). For q=7 Petersen triangle-free maximal is capacity2,D=4.

At R>=14, q=3 covers [2R+1,3R], q=5 covers [3R+1,5R-6] (even D circular, odd D>=7 from one extra circulant and circular padding, final D=2R-1 second circulant), q=7 covers [4R+7,7R-6] by D=4a+3b with a<=2 and capacity<=R. q=2 independent modules supply 2R itself. For k>=4 take A=floor(R/2), t=floor((k-1)/3), a0=ceil((k-1)/t)<=5; choices a0<=a<=A give overlapping/adjacent D intervals [ak,a(k+t)] because a*t>=k-1. Full order interval [(2k+1)R-A(k+t),(2k+1)R-a0*k]. First gap after q=7 <=1 at R>=14. Next gaps k=4,5,6 by substitution; k>=7 bound 37-6A<=-5 follows from manuscript inequalities. Thus no omitted order.

For R=7,...,13, independent unordered integer partition enumeration and Cartesian products of part reductions (rather than author DP). At R=7,8,9 missing before blowup are (30,32,44,64,118), (69,75), (40,70); R=10,...,13 none. All holes multiples of smaller certified orders. Include 2R as independent-module join. Finite interval lengths 124,100,157,125,190,150,223 sum 1069. This proves existence, not census of all saturated graphs.

```python
from functools import lru_cache
from itertools import product
@lru_cache(None)
def parts(n,lo=1):
    if n==0: return ((),)
    return tuple((a,)+p for a in range(lo,n+1)
                 for p in parts(n-a,a))
def reductions(k,s):
    a={k*(s-1)}
    if s==2: a.update(k+t for t in range((k-1)//3+1))
    if k==2 and s==4: a.add(7)
    if k==2 and s==6: a.add(13)
    if k==3 and s==2: a.add(4)
    return a
expected=[[30,32,44,64,118],[69,75],[40,70],[],[],[],[]]
total=0
for R in range(7,14):
    start=29*(R//2) if R%2==0 else 37*(R//2)+27
    base={R,2*R}
    for k in range(1,start//R+2):
        for p in parts(R):
            base.update((2*k+1)*R-sum(ds)
                        for ds in product(*(reductions(k,s) for s in p)))
    missing=[n for n in range(2*R,start) if n not in base]
    assert missing==expected[R-7]
    assert all(any(n%m==0 for m in base) for n in missing)
    total+=start-2*R
assert total==1069
```

**Disposition:** ACCEPT both pinned manuscripts. Newer exact small-r extension awaits separate independent review. No new count for any clique companion or broad arbitrary-F classification.
