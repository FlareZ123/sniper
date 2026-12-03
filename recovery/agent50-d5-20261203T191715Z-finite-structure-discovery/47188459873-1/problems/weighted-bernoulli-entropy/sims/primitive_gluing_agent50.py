from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import lcm


def construct(m, edges, blocks=None):
    edges = tuple(sorted(edges))
    g = 2*len(edges)+2*m
    blocks = [tuple(b) for b in (blocks or [(1,)]*g)]
    assert len(blocks)==g and all(blocks[2*len(edges)+2*i]==(1,) for i in range(m))
    assert all(b and min(b)>0 for b in blocks)
    D=lcm(*(sum(b) for b in blocks)); B=3*D+2
    totals=[B**j for j in range(2*len(edges))]
    rows=[[0]*g for _ in range(m)]
    for e,(i,j) in enumerate(edges):
        assert 0<=i<j<m
        rows[i][2*e:2*e+2]=[1,1]
        rows[j][2*e:2*e+2]=[1,-1]
    for i in range(m):
        a=2*len(edges)+2*i; b=a+1
        A=B**(2*len(edges)+i)
        rows[i][a]=1; rows[i][b]=-1
        C=A+sum(rows[i][k]*totals[k] for k in range(2*len(edges)))
        assert C>0
        totals += [A,C]
    weights=[]; masks=[]
    for t,b in zip(totals,blocks):
        masks.append(((1<<len(b))-1)<<len(weights))
        weights.extend(t*(D//sum(b))*x for x in b)
    rel=[]
    for row in rows:
        plus=sum(mask for mask,v in zip(masks,row) if v==1)
        minus=sum(mask for mask,v in zip(masks,row) if v==-1)
        def wt(mask): return sum(w for k,w in enumerate(weights) if mask>>k&1)
        assert wt(plus)==wt(minus) and plus and minus
        rel.append((plus,minus))
    return weights,masks,rel,rows


def exact_check(m,edges,blocks=None):
    w,masks,rel,rows=construct(m,edges,blocks)
    n=len(w); assert n<=18
    sums=[0]*(1<<n); fibres=defaultdict(list)
    for a in range(1<<n):
        if a:
            l=a&-a; sums[a]=sums[a^l]+w[l.bit_length()-1]
        fibres[sums[a]].append(a)
    internal=[]
    for mask in masks:
        sub=mask; f=defaultdict(list)
        while True:
            f[sums[sub]].append(sub)
            if not sub: break
            sub=(sub-1)&mask
        internal.append(f)
    H=D=X=Z=0; types=defaultdict(int)
    for members in fibres.values():
        F=set(members)
        a=members[0]
        active=[]; used=0
        for u,v in rel:
            s=u|v
            if a&s in (u,v):
                assert not (used&s); used|=s; active.append(s)
        factors=[]
        ext=0
        for mask,f in zip(masks,internal):
            if a&mask in (0,mask): ext|=mask
            if used&mask:
                assert used&mask==mask and a&mask in (0,mask)
            else: factors.append(f[sums[a&mask]])
        predicted={a&used}
        for s in active: predicted|={x^s for x in predicted}
        for factor in factors: predicted={x|y for x in predicted for y in factor}
        assert predicted==F
        for a1 in members:
            act1=[u|v for u,v in rel if a1&(u|v) in (u,v)]
            assert set(act1)==set(active)
            assert sum(mask for mask in masks if a1&mask in (0,mask))==ext
        hf=sum(s.bit_count() for s in active)
        df=sum((u.bit_count()-v.bit_count())**2 for u,v in rel if (u|v) in active)
        H+=len(F)*hf; D+=len(F)*df
        mm=[2*(x&ext).bit_count()-ext.bit_count() for x in members]
        assert Fraction(sum(x*x for x in mm),len(F))-Fraction(sum(mm)**2,len(F)**2)==df
        X+=len(F)*sum(mask.bit_count() for mask in masks if ext&mask)
        Z+=len(F)*sum(mask.bit_count()**2 for mask in masks if ext&mask)
        types[len(F)]+=1
    assert H<X and D<=Z
    assert H==sum((u|v).bit_count()*(1<<(n+1-(u|v).bit_count())) for u,v in rel)
    assert D==sum((u.bit_count()-v.bit_count())**2*(1<<(n+1-(u|v).bit_count())) for u,v in rel)
    return n,len(fibres),max(types)


def coefficient_check(m,edges):
    _,_,_,rows=construct(m,edges)
    for a in product((-1,0,1),repeat=m):
        v=[sum(x*r[k] for x,r in zip(a,rows)) for k in range(len(rows[0]))]
        feasible=all(abs(x)<=1 for x in v)
        assert feasible==all(not(a[i] and a[j]) for i,j in edges)
    alpha=max(sum(a) for a in product((0,1),repeat=m) if all(not(a[i] and a[j]) for i,j in edges))
    return alpha

if __name__=='__main__':
    count=0; total=0
    for m in range(1,4):
        pairs=list(combinations(range(m),2))
        for bits in product((0,1),repeat=len(pairs)):
            edges=[e for e,b in zip(pairs,bits) if b]
            n,f,mx=exact_check(m,edges)
            assert mx==2**coefficient_check(m,edges)
            count+=1; total+=1<<n
    for edges in [[(0,1),(1,2),(2,3)],[(0,1),(0,2),(0,3)],[(0,1),(1,2),(2,3),(0,3)]]:
        n,f,mx=exact_check(4,edges)
        assert mx==2**coefficient_check(4,edges)
        count+=1; total+=1<<n
    # Nontrivial internal blocks: equal weights, unequal weights, 3-bit collision.
    for b in [(1,1),(1,2),(1,1,2),(1,2,3)]:
        edges=[(0,1),(1,2)]; m=3; k=2*len(edges)+2*m
        blocks=[(1,)]*k; blocks[0]=b; blocks[2]=b; blocks[-1]=(1,2)
        n,f,mx=exact_check(m,edges,blocks)
        count+=1; total+=1<<n
    for m in range(5,10):
        edges=[(i,i+1) for i in range(m-1)]
        assert coefficient_check(m,edges)==(m+1)//2
    print('PASS',count,'complete graph/block instances;',total,'subsets; path coefficient checks m=5..9')
