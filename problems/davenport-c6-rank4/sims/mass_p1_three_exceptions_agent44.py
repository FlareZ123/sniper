"""Exact all-prime three-exception obstruction, #5778. Requires numpy.
Every accepted certificate is checked using exact integer/modular arithmetic.
"""
import itertools as I
import numpy as np
from functools import lru_cache
from math import comb,gcd,lcm
from fractions import Fraction as F
from collections import Counter
ES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
def dot(w,x): return (w&x).bit_count()%2
@lru_cache(None)
def K(n,a,b):
    return sum((-1)**h*comb(b,h)*comb(n-b,a-h) for h in range(max(0,a+b-n),min(a,b)+1))
def profiles(E):
    U=sorted(set(range(4,16))-set(E))
    return [(Q,gs) for Q in I.combinations(U,2)
            if min(gs:=tuple(sum(dot(w,t)*(1-2*(t in Q)) for t in U) for w in range(16)))>=0]
def matrices(E,ns,ts,X):
    J=[j for j in I.product(*(range(n+1) for n in ns)) if sum(j)%2]
    dis=np.array([[sum((n-b if dot(w,t) else b) for n,t,b in zip(ns,ts,j))
                   for w in range(16)] for j in J])
    ans=[]
    for Q,gs in profiles(E):
        js=[j for j,ok in zip(J,np.min(dis+np.array(gs),axis=1)>3) if ok]
        if js:
            A=np.ones((len(js),len(X)),dtype=np.int64)
            for h,n in enumerate(ns):
                A*=np.array([[K(n,x[h],j[h]) for x in X] for j in js],dtype=np.int64)
            ans.append((Q,A))
    return ans
def data(E,r,g):
    q=sum(k//2 for k in r);s=3-q
    ns=[];ts=[];sc=[];at=0
    for i,(t,k) in enumerate(zip(E,r)):
        n=1-k%2+2*s*(i==g)
        if n: ns.append(n);ts.append(t);sc.append(-1)
        for _ in range(k):
            ns.append(1);ts.append(t);sc.append(at);at+=1
    assert sum(ns)==10 and at==3
    X=[x for x in I.product(*(range(n+1) for n in ns))
       if sum(v for v,c in zip(x,sc) if c>=0)<=1]
    assert len(X)*2==np.prod([n+1 for n in ns])
    maps={}
    for i,x in enumerate(X):
        a=sum(v for v,c in zip(x,sc) if c==-1)
        ex=[c for v,c in zip(x,sc) if v and c>=0]
        if not ex:
            if a==2: maps.setdefault((-1,0),[]).append(i)
        else: maps.setdefault((ex[0],2-a),[]).append(i)
    return maps,matrices(E,ns,ts,X)
def modbad(A,p=65537):
    assert p<2**31
    M=np.column_stack((A,np.ones(len(A),dtype=np.int64)))%p
    r=0
    for c in range(A.shape[1]):
        ids=np.flatnonzero(M[r:,c])
        if not len(ids): continue
        k=r+ids[0];M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        M[r+1:]=(M[r+1:]-M[r+1:,c,None]*M[r])%p
        r+=1
        if r==len(M):return False
    return bool(np.any(M[r:,-1]))
def dual(A,p=None):
    rows=A.tolist();d=A.shape[1];piv={}
    for i,row in enumerate(rows):
        v=[F(x) for x in row]+[F(1)] if p is None else [x%p for x in row]+[1]
        cert={i:F(1) if p is None else 1}
        for j in range(d):
            a=v[j]
            if not a:continue
            if j not in piv:
                inv=1/a if p is None else pow(a,-1,p)
                if p is None:piv[j]=([x*inv for x in v],{k:x*inv for k,x in cert.items()})
                else:piv[j]=([x*inv%p for x in v],{k:x*inv%p for k,x in cert.items()})
                break
            w,c=piv[j]
            if p is None:
                v=[x-a*y for x,y in zip(v,w)]
                for k,b in c.items():cert[k]=cert.get(k,0)-a*b
            else:
                v=[(x-a*y)%p for x,y in zip(v,w)]
                for k,b in c.items():cert[k]=(cert.get(k,0)-a*b)%p
        else:
            if not v[-1]:continue
            if p is None:
                D=lcm(*(x.denominator for x in cert.values()))
                c={k:int(x*D) for k,x in cert.items() if x}
                G=gcd(*c.values());c={k:x//G for k,x in c.items()}
                assert all(sum(x*rows[k][j] for k,x in c.items())==0 for j in range(d))
                rhs=sum(c.values());assert rhs
            else:
                c=cert
                assert all(sum(x*rows[k][j] for k,x in c.items())%p==0 for j in range(d))
                rhs=sum(c.values())%p;assert rhs
            return abs(rhs),len(c)
    return None
def primes(n):
    a=[];d=2
    while d*d<=n:
        if n%d==0:
            a.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:a.append(n)
    return a
def exact(As,inds):
    for Q,A in As:
        M=A[:,inds]
        if np.any(np.all(M==0,axis=1)):return 1,1,()
        if not modbad(M):continue
        dc=dual(M)
        if dc is None:continue
        rhs,n=dc
        exc=tuple(p for p in primes(rhs) if p>=11)
        if all(any(dual(B[:,inds],p) for _,B in As if p>=2**31 or modbad(B[:,inds],p)) for p in exc):
            return rhs,n,exc
    return None
def relevant_values():
    K=tuple(x for x in range(-5,3) if x!=1)
    for vs in I.product(K+(None,),repeat=3):
        if None not in vs and sum(vs)!=-3 and abs(sum(vs)+3) not in (11,13):continue
        yield vs
def allowed(r,g,vs):
    if any(v==-1 for v in vs[sum(r[:g]):sum(r[:g+1])]):return False
    pos=0
    for ri in r:
        if any(a is not None and b is not None and a+b==0
               for a,b in I.combinations(vs[pos:pos+ri],2)):return False
        pos+=ri
    return True
def main():
    total=solved=0;hist=Counter();ex=Counter();fails=[]
    for E in ES:
        for r in I.product(range(4),repeat=4):
            if sum(r)!=3:continue
            for g in range(4):
                maps,As=data(E,r,g);cache={}
                for vs in relevant_values():
                    if not allowed(r,g,vs):continue
                    inds=tuple(sorted(maps.get((-1,0),[])+[i for j,v in enumerate(vs)
                                if v is not None for i in maps.get((j,v),[])]))
                    if inds not in cache:cache[inds]=exact(As,inds)
                    dc=cache[inds];total+=1
                    if dc is None:
                        fails.append((E,r,g,vs));continue
                    solved+=1;rhs,n,exc=dc;hist[rhs]+=1;ex.update(exc)
        print(E,solved,total,"residual",len(fails),flush=True)
    assert total==57072 and solved==57036 and len(fails)==36
    assert all(max(r)==3 and r[g]==0 and vs==(-1,-1,-1) for E,r,g,vs in fails)
    print("first-stage",total,solved,"rhs",hist,"exceptional fields",ex,flush=True)
    sh=Counter()
    for E in ES:
        for h in range(4):
            for g,k in I.permutations([i for i in range(4) if i!=h],2):
                ok=None
                for C in (2,3,4):
                    ns=[3 if i==h else 1+2*((C-1)*(i==g)+(i==k)) for i in range(4)]
                    sc=[-1 if i==h else 1 for i in range(4)]
                    X=[x for x in I.product(*(range(v+1) for v in ns))
                       if x[h]<=1 and sum(a*b for a,b in zip(x,sc)) in range(2,2*C,2)]
                    As=matrices(E,ns,E,X)
                    dc=exact(As,tuple(range(len(X))))
                    if dc:ok=(C,dc);break
                assert ok is not None,(E,h,g,k)
                C,(rhs,n,exc)=ok
                assert not exc
                sh[C,rhs]+=1
    assert sum(sh.values())==96
    print("split-stage",sh,flush=True)
    print("PASS: all three-exception profiles excluded for all primes >=11",flush=True)
if __name__=="__main__":main()
