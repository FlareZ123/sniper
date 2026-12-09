"""Direct A5 first chromatic differential, no support reduction assumed."""
from itertools import combinations
from collections import Counter
from math import comb
from random import Random
from sympy import zeros
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

def comps(total,n,cap):
    if n==0:
        if total==0: yield ()
        return
    for v in range(max(0,total-cap*(n-1)),min(cap,total)+1):
        for a in comps(total-v,n-1,cap): yield (v,)+a

def direct_group(n,edges,d=4,delta=7):
    if not edges: return 0,Counter()
    outside={e:tuple(k for k in range(n) if k not in e) for e in edges}
    ids={}
    for e in edges:
        for s in range(max(0,delta-2*d),min(delta-d,(n-2)*d)+1):
            for b in comps(s,n-2,d): ids[e,b]=len(ids)
    def rel():
        for a in comps(delta,n,d):
            r={ids[e,tuple(a[k] for k in outside[e])]:1 for e in edges if a[e[0]]+a[e[1]]>=d}
            if r:yield r
    N=len(ids);piv={};pending=[]
    def reduce(r):
        while True:
            keys=[v for v in r if v in piv]
            if not keys: break
            k=min(keys,key=lambda v:piv[v][0]);c=r.pop(k)
            for j,a in piv[k][1].items():
                b=r.get(j,0)-c*a
                if b:r[j]=b
                else:r.pop(j,None)
        return r
    def insert(r):
        r=reduce(r)
        if not r:return True
        p=next((v for v,c in r.items() if abs(c)==1),None)
        if p is None:return False
        c=r.pop(p);piv[p]=(len(piv),{v:a*c for v,a in r.items()});return True
    for r in rel():
        if not insert(r):pending.append(r)
    while True:
        before=len(piv);left=[]
        for r in pending:
            if not insert(r):left.append(r)
        pending=left
        if len(piv)==before:break
    vs=sorted(set().union(*(r.keys() for r in pending)))
    pos={v:i for i,v in enumerate(vs)};M=zeros(len(pending),len(vs))
    for i,r in enumerate(pending):
        for v,c in r.items():M[i,pos[v]]=c
    sm=smith_normal_form(M,domain=ZZ)
    ds=[abs(int(sm[i,i])) for i in range(min(sm.shape)) if sm[i,i]]
    return N-len(piv)-len(ds),Counter(c for c in ds if c>1)

def expected(n,edges):
    e=set(edges)
    t=sum(all(p in e for p in combinations(Q,2)) for Q in combinations(range(n),3))
    q=0;r=0;c4=0
    for a,b,c,d in combinations(range(n),4):
        p=sum((i in e and j in e) for i,j in [((a,b),(c,d)),((a,c),(b,d)),((a,d),(b,c))])
        q+=p==3;r+=max(0,p-1);c4+=comb(p,2)
    assert r==c4-q
    z=min(t,q)
    return r,Counter({k:v for k,v in [(5,t-z),(2,q-z),(10,z)] if v})

def check(n,e):
    got=direct_group(n,e);pred=expected(n,e)
    assert got==pred,(n,e,got,pred)
    return got

if __name__=='__main__':
    cnt=0
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for b in range(1<<len(E)):
            e=[x for i,x in enumerate(E) if b>>i&1]
            check(n,e);cnt+=1
        print('PASS all labelled graphs n=',n,'cumulative',cnt,flush=True)
    rng=Random(61187)
    for n in range(6,9):
        for trial in range(30):
            p=(trial+1)/31
            e=[x for x in combinations(range(n),2) if rng.random()<p]
            check(n,e)
        print('PASS 30 random graphs n=',n,flush=True)
    for N in range(3,10):
        E=[(0,i) for i in range(1,N+1)]+[tuple(sorted((i,i%N+1))) for i in range(1,N+1)]
        for t,e in [('full',E),('outer',[x for x in E if x!=(1,2)]),('inner',[x for x in E if x!=(0,1)])]:
            print('PASS wheel rim',N,t,check(N+1,e),flush=True)
