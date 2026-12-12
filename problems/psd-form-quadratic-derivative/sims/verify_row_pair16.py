#!/usr/bin/env python3
"""Exact rational orbit-moment replay of the rank-17 row-centroid pair lift."""
from fractions import Fraction as F
from itertools import permutations, product
from functools import lru_cache
from math import factorial, prod, comb
from pathlib import Path
import gzip, json, sys

def comps(n,k):
    if n==1:yield (k,)
    else:
        for i in range(k+1):
            for e in comps(n-1,k-i):yield (i,)+e

def canon(e):
    if len({a%2 for a in e[2:]})!=1:return None
    return e[:2]+tuple(sorted(e[2:],reverse=True))
E=sorted({canon(e) for e in comps(5,6)}-{None},reverse=True)
assert len(E)==27
SWAP=[E.index((e[1],e[0])+e[2:]) for e in E]
def multin(e):return factorial(sum(e))//prod(factorial(i) for i in e)
@lru_cache(None)
def permavg(v,e):return F(sum(prod(a**b for a,b in zip(w,e)) for w in permutations(v)),6)
def moment(seed):
    a,b,u,p=seed
    return [a**e[0]*b**e[1]*(p if e[2]%2 else 1)*permavg(u,e[2:]) for e in E]
def seedparse(s):
    a,b,u,p=s; a,b=F(a),F(b);u=tuple(map(F,u))
    assert len(u)==3 and p in (-1,1) and min(u)>=0 and (a or b or any(u))
    return a,b,u,p

def qpoly(r,r2,i):
    q={e:F(0) for e in comps(5,4)}
    signs=[v for v in product((-1,1),repeat=3) if prod(v)==1]
    for e in q:
        if e[1-i]:continue
        k=e[i]
        if k==4:q[e]=F(1);continue
        v=sum(F(multin(e),4)*prod(w[j]**e[j+2] for j in range(3)) for w in signs)
        if k==3:assert not v;continue
        q[e]=v*(1,r,r2)[k]
    return q

def target(r,r2,s,s2):
    q1=qpoly(r,r2,0);q2=qpoly(s,s2,1);y=[]
    for e in E:
        z=F(0)
        for i,j in enumerate(e):
            if j>=2:
                f=list(e);f[i]-=2;f=tuple(f)
                z+=q1[f]*(F(1,3),F(1),F(4,3),F(4,3),F(4,3))[i]+q2[f]*(F(1),F(1,3),F(4,3),F(4,3),F(4,3))[i]
        y.append(z/multin(e))
    return y

def bp(e,j,lo,hi,N):
    return sum(F(comb(e,l)*comb(j,l),comb(N,l))*lo**(e-l)*(hi-lo)**l for l in range(min(e,j)+1))
def tvb(j,k,l,h,L,H,N=6,M=6):
    return target(bp(1,j,l,h,N),bp(2,j,l,h,N),bp(1,k,L,H,M),bp(2,k,L,H,M))

def reduce(a,n):
    # Eliminate n independent leading columns, leaving all other columns.
    a=[list(row) for row in a];m=len(a)
    assert 0<=n<=m
    for k in range(n):
        p=next(i for i in range(k,m) if a[i][k]);a[k],a[p]=a[p],a[k]
        v=a[k][k];a[k]=[x/v for x in a[k]]
        for i in range(m):
            if i==k or not a[i][k]:continue
            v=a[i][k];a[i]=[x-v*z for x,z in zip(a[i],a[k])]
    return [row[n:] for row in a]

def solve(cols,y):
    n=len(cols);m=len(y)
    a=reduce([list(row)+[rhs] for row,rhs in zip(zip(*cols),y)],n) if n else [[rhs] for rhs in y]
    assert all(not x for row in a[n:] for x in row)
    w=[row[0] for row in a[:n]];assert all(x>=0 for x in w)
    assert all(sum(wi*vi for wi,vi in zip(w,row))==rhs for row,rhs in zip(zip(*cols),y))
    return w

def patch(data,kind):
    d=F(data['delta']);lo=F(data.get('lo','0'));hi=F(data.get('hi',str(d)))
    assert 0<d<=1 and 0<=lo<hi<=1
    N=6;M=6 if kind=='corner' else 2
    controls=[(j,k) for j in range(N+1) for k in range(M+1) if kind!='corner' or j<=k]
    fixed=[[] for _ in controls];moving=[]
    for h,*s in data['terms']:
        seed=seedparse(s)
        if h==-1:moving.append(seed)
        else:assert 0<=h<len(controls);fixed[h].append(seed)
    m=len(moving);eq=[];blocks=[]
    for h,(j,k) in enumerate(controls):
        y=tvb(j,k,F(0),d,lo,hi,N,M)
        fs=[moment(s) for s in fixed[h]];ms=[]
        for a,b,u,p in moving:
            v=moment((a,b,u,p))
            if kind=='corner':
                v=[(x+y)/2 for x,y in zip(v,moment((a,-b,u,p)))]
                col=[v[i]*bp(e[0],j,F(0),d,N)+v[SWAP[i]]*bp(e[1],k,F(0),d,M) for i,e in enumerate(E)]
            else:col=[v[i]*bp(e[0],j,F(0),d,N) for i,e in enumerate(E)]
            ms.append(col)
        A=[list(row)+[rhs] for row,rhs in zip(zip(*(fs+ms)),y)];n=len(fs)
        assert len(A)==27
        R=reduce(A,n);eq+=R[n:];blocks.append((R[:n],fs,ms,y))
    mw=solve(list(zip(*eq))[:-1],[r[-1] for r in eq]);assert len(mw)==m
    cnt=sum(w>0 for w in mw);zeros=m-cnt
    for R,fs,ms,y in blocks:
        w=[row[-1]-sum(a*b for a,b in zip(row[:-1],mw)) for row in R]
        assert all(x>=0 for x in w);cnt+=sum(x>0 for x in w);zeros+=sum(x==0 for x in w)
        assert all(sum(wi*vi for wi,vi in zip(w+mw,row))==rhs for row,rhs in zip(zip(*(fs+ms)),y))
    print('PASS',kind,d,lo,hi,'controls',len(controls),'strict weights',cnt,'zero',zeros,'identities',27*len(controls))
    return cnt,27*len(controls)

def main():
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('row_pair16_data.json.gz')
    d=json.loads(gzip.decompress(p.read_bytes()));seeds=d['seeds']
    assert len({str(s) for s in seeds})==len(seeds)
    for s in seeds:seedparse(s)
    def lookup(i):
        assert type(i)==int and 0<=i<len(seeds)
        return seeds[i]
    total=0;identities=0
    corner=d['corner'];assert F(corner['delta'])==F(1,2)
    corner['terms']=[[h,*lookup(i)] for h,i in corner['terms']]
    n,k=patch(corner,'corner');total+=n;identities+=k
    end=F(1,2)
    for st in sorted(d['strips'],key=lambda x:F(x['lo'])):
        assert F(st['delta'])==F(1,2) and F(st['lo'])==end
        end=F(st['hi']);st['terms']=[[h,*lookup(i)] for h,i in st['terms']]
        n,k=patch(st,'strip');total+=n;identities+=k
    assert end==1
    di=d['interior'];mesh=list(map(F,di['mesh']))
    assert mesh==sorted(set(mesh)) and mesh[0]==F(1,2) and mesh[-1]==1
    ctl=sorted({(r,r*r) for r in mesh}|{((r+s)/2,r*s) for r,s in zip(mesh,mesh[1:])})
    need={(a,b) for i,a in enumerate(ctl) for b in ctl[i:]};count=0
    for p,q,ls in di['entries']:
        p=tuple(map(F,p));q=tuple(map(F,q));assert (p,q) in need;need.remove((p,q))
        assert len(ls)==len(set(ls));w=solve([moment(seedparse(lookup(x))) for x in ls],target(*p,*q))
        assert all(x>0 for x in w);count+=len(w)
    assert not need
    print('PASS interior',len(di['entries']),'controls',count,'strict weights',27*len(di['entries']),'identities')
    total+=count;identities+=27*len(di['entries'])
    print('PASS full square;',len(seeds),'seeds;',total,'strict rational orbit coefficients;',identities,'exact moment identities')
if __name__=='__main__':main()
