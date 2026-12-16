"""Direct high-degree chromatic presentation (unit elimination + exact Smith)."""
from itertools import combinations
from collections import Counter
from math import comb
from sympy import zeros
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

def comps(total,n,cap):
    if n==0:
        if total==0: yield ()
        return
    for v in range(max(0,total-cap*(n-1)),min(cap,total)+1):
        for a in comps(total-v,n-1,cap): yield (v,)+a

def matrix(n,edges,d,delta):
    outside={e:tuple(k for k in range(n) if k not in e) for e in edges}
    ids={}
    for e in edges:
        for s in range(max(0,delta-2*d),min(delta-d,(n-2)*d)+1):
            for b in comps(s,n-2,d): ids[e,b]=len(ids)
    def rel():
        for a in comps(delta,n,d):
            r={ids[e,tuple(a[k] for k in outside[e])]:1 for e in edges if a[e[0]]+a[e[1]]>=d}
            if r:yield r
    return len(ids),rel()

def group(n,edges,d,delta):
    N,rels=matrix(n,edges,d,delta)
    piv={};pending=[]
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
        if p is None: return False
        c=r.pop(p)
        piv[p]=(len(piv),{v:a*c for v,a in r.items()});return True
    for r in rels:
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

def expected_smith(m,a,b):
    if m%2==0:return Counter({k:v for k,v in [(m,a),(2,b)] if v})
    c=min(a,b)
    return Counter({k:v for k,v in [(m,a-c),(2,b-c),(2*m,c)] if v})

if __name__=="__main__":
    for m in range(4,22):
        r,t=group(4,list(combinations(range(4),2)),m-1,2*m-3)
        assert r==2 and t==expected_smith(m,4,1),(m,r,t)
        print("PASS K4",m,r,t)
    for n in range(3,9):
        r,t=group(n,list(combinations(range(n),2)),4,7)
        assert r==2*comb(n,4) and t==expected_smith(5,comb(n,3),comb(n,4)),(n,r,t)
        print("PASS K_n A5",n,r,t)
