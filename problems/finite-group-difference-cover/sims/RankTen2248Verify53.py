#!/usr/bin/env python3
"""Integer-only complete proof checker for the order-1024 (22,48) obstruction."""
import collections, itertools, json, math, sys, hashlib
from functools import lru_cache
A,B,N,E=22,48,1024,32
IMAGES=((0,1),(0,3),(0,1,2,3))

def profiles():
    # Independent exhaustive enumeration by multiplicities, not partition recursion.
    P=[]
    def visit(j,left,p):
        if j==0:
            if left:return
            q=sum(x*x for x in p)
            if (q+E)%4:return
            high=[x for x in p if x>1]; low=p.count(1)
            h=sum(x>=3 for x in high)
            def c(x,y):return min((x+1)//2,(y+1)//2,max(1,h//2))
            for k in range(1,len(high)+1):
                lhs=sum(x*(x+1)//2 for x in high[:k])
                rhs=low+2*sum(c(x,y) for x,y in itertools.combinations(high[:k],2))+sum(c(x,y) for x in high[:k] for y in high[k:])
                if lhs>rhs:return
            P.append(tuple(p));return
        for n in range(left//j,-1,-1):visit(j-1,left-j*n,p+[j]*n)
    visit(6,E,[])
    assert len(P)==318 and max(sum(x*x for x in p) for p in P)==152
    return P

def cases():
    out=[(p,im) for p in profiles() if sum(x*x for x in p)>=88 for im in IMAGES]
    assert len(out)==489
    return out

def model(p):
    k=max(p)+1; t=sum(x&1 for x in p);lev=sorted(set(p));counts=collections.Counter(p)
    ds=(k-1,A-k,B-k)+tuple(counts[j]-(j==k-1) for j in lev)
    return k,t,lev,ds,E+t-k*k+k%2

@lru_cache(None)
def K(n,j,w):
    # Literal signed subset count; terms outside valid ranges omitted.
    return sum((-1)**i*math.comb(w,i)*math.comb(n-w,j-i) for i in range(j+1) if i<=w and j-i<=n-w)

def values(x,p,im,model,principal=False):
    k,t,lev,ds,R=model
    u=A-2*(x[0]+x[1]);v=B-2*(x[0]+x[2]);c=k-2*x[0]
    z=E-2*sum(j*w for j,w in zip(lev,x[3:]));tau=t-2*sum(w for j,w in zip(lev,x[3:]) if j&1)
    cell=(x[0]+x[1])%2+2*((x[0]+x[2])%2)
    g=z+tau-c*c+k%2
    return u,v,c,z,tau,cell,g

def columns(p,im,m):
    k,t,lev,ds,R=m
    if R<0:return
    # Enumerate independently in the E-side-first order. No floating point.
    ab=collections.defaultdict(list)
    for x in itertools.product(*(range(s+1) for s in ds[:3])):
        u=A-2*(x[0]+x[1]);v=B-2*(x[0]+x[2]);cell=(x[0]+x[1])%2+2*((x[0]+x[2])%2)
        if abs(u)==A or abs(v)==B or cell not in im:continue
        ab[u*v].append(x)
    for y in itertools.product(*(range(s+1) for s in ds[3:])):
        neg=sum(w for j,w in zip(lev,y) if j&1)
        if neg%2:continue
        z=E-2*sum(j*w for j,w in zip(lev,y))
        for x in ab[z]:
            w=x+y
            u,v,c,z,tau,cell,g=values(w,p,im,m)
            if abs(g)<=R:yield w

def row_kind_target(name,p,im,m,degree,weighted):
    k,t,lev,ds,R=m; kind=name[0]
    if kind=='count': assert len(name)==1;return True,N
    if kind=='cell': assert len(name)==2 and name[1] in im;return True,N//len(im)
    if kind=='G0': assert len(name)==1;return True,0
    if kind=='R0': assert len(name)==1;return True,N*k
    if kind=='PD':
        assert len(name)==2 and name[1] in lev;j=name[1];return True,N*(j+1)*ds[lev.index(j)+3]
    if kind=='AO_B': assert len(name)==1;return True,N*sum(j+1 for j in p if j&1)
    assert kind in ('K','G','AO','BO','sub')
    if kind=='sub':
        bit=name[1];assert bit in (1,2,3) and any((bit&i).bit_count()%2 for i in im);s=name[2:]
    else:s=name[1:]
    assert len(s)==len(ds) and all(0<=j<=n for j,n in zip(s,ds))
    d=sum(s); assert 1<=d<=(degree if kind=='K' else min(degree,weighted))
    if kind in ('AO','BO'):assert t>0
    if kind!='K':return False,0
    ids=[i for i,j in enumerate(s) if j]
    return d==1 or (d==2 and (len(ids)==1 or max(ids)<3 or min(ids)>=3)),0

def row_value(name,x,p,im,m,v):
    u,b,c,z,tau,cell,g=v; k,t,lev,ds,R=m;kind=name[0]
    if kind=='count':return 1
    if kind=='cell':return int(cell==name[1])
    if kind=='G0':return g
    if kind=='R0':return u*b
    if kind=='PD':
        i=lev.index(name[1])+3;return u*b*(ds[i]-2*x[i])
    if kind=='AO_B':return u*b*tau
    q=name[2:] if kind=='sub' else name[1:]
    prod=math.prod(K(n,j,w) for n,j,w in zip(ds,q,x) if j)
    if kind=='K':return prod
    if kind=='G':return prod*g
    if kind=='AO':return prod*u*tau
    if kind=='BO':return prod*b*tau
    if kind=='sub':return prod*int((name[1]&cell).bit_count()%2==0)
    raise AssertionError(name)

def verify_one(record,p,im):
    assert tuple(record['p'])==p and tuple(record['img'])==im
    m=model(p);x0=(0,)*len(m[3]);v0=values(x0,p,im,m)
    if record['status']=='empty':assert not any(columns(p,im,m));return 0,0
    assert record['status']=='closed'
    degree=record['degree'];weighted=record['weighted_degree'];assert 1<=weighted<=degree<=4
    w={tuple(name):int(a) for name,a in record['cert']['weights']};assert len(w)==len(record['cert']['weights'])
    gap=0
    for name,a in w.items():
        eq,target=row_kind_target(name,p,im,m,degree,weighted)
        assert eq or a>=0
        gap+=a*(target-row_value(name,x0,p,im,m,v0))
    assert gap==record['cert']['gap'] and gap>0
    count=0
    for x in columns(p,im,m):
        v=values(x,p,im,m)
        assert sum(a*row_value(name,x,p,im,m,v) for name,a in w.items())<=0,(record['idx'],x)
        count+=1
    assert count==record['columns']
    return count,gap

def main(path,first=0,last=489):
    data=[json.loads(line) for line in open(path) if line.startswith('{')]
    C=cases(); assert len(data)==489 and [r['idx'] for r in data]==list(range(489))
    cols=0;gaps=[]
    for idx in range(first,last):
        n,g=verify_one(data[idx],*C[idx]);cols+=n
        if g:gaps.append(g)
    print('PASS',first,last,'columns',cols,'minimum positive gap',min(gaps,default=0))
    if first==0 and last==489: print('SHA256',hashlib.sha256(open(path,'rb').read()).hexdigest())
if __name__=='__main__':main(sys.argv[1],*map(int,sys.argv[2:]))
