#!/usr/bin/env python3
"""Deterministic symbolic replay for maximum alphabet six; standard library only."""
import itertools, math, functools
@functools.lru_cache(None)
def power(p,x):
    r=p
    while r<x:r*=p
    return r
@functools.lru_cache(None)
def prime(n):
    return n>=2 and all(n%d for d in range(2,math.isqrt(n)+1))
def alph(x):return [i+2 for i,n in enumerate(x) for _ in range(n)]
def quotient(a,D):
    m,A=len(a),a[-1]
    return any(prime(l) and all((l-m+i+1)*l*v<=1+2**(l-m+i-1)*D for i,v in enumerate(a,1)) for l in range(max(A,m),D//2+1))
def systematic(a,D):
    A,Q=a[-1],D+1
    for q,p in [(2,2),(3,3),(4,2),(5,5)]:
        if not a[-2]<=q<=A:continue
        b=a[:-1].count(2)
        for z in range(b//2+1 if q>=4 else 1):
            groups=sorted([2]*(b-2*z)+[4]*z+[v for v in a[:-1] if v!=2])
            g=len(groups);B=power(p,max(q,g))
            while B<=Q:
                if all(B*v<=1+2**(B-g+i-1)*D for i,v in enumerate(groups,1)):return True
                B*=p
    return False
def larger(a,D,M):
    m,A,Q=len(a),a[-1],D+1
    for p in (2,3,5,7,11,13,17,19,23,29,31):
        C=power(p,A); B=power(p,max(C,m))
        if B<=2*D and M*min(Q,B)>C*B:return True
    return False
def syndrome(a,D):
    m,A,Q=len(a),a[-1],D+1
    for p in (2,3,5):
        M=power(p,A)
        while M<=2*D:
            E=power(p,max(m,M));L=(M-1)//(p-1)
            if E<=2*D and larger(a,D,M):
                if sum(v%p==0 for v in a)>=L and (E<=Q or sum(v>M//p for v in a)<=E//M):return True
                if p==2 and M in (8,16) and E<=Q:
                    b=sum(v%2==0 and v%4!=0 for v in a);d=sum(v%4==0 for v in a)
                    if M==16 and b+3*min(d,5)>=15:return True
                    if M==8 and (d>=3 or (d>=2 and b>=2) or (d>=1 and b>=4) or b>=7):return True
            M*=p
    return False
def constraints(a):
    m,A=len(a),a[-1];out=[]
    for k,target in [(2,A),(3,2*A)]:
        for idx in itertools.combinations(range(m),k):
            for ds in itertools.product(*(range(1,a[i]) for i in idx)):
                if sum(ds)==target:out.append((idx,ds))
    return out
def region():
    for b in range(15):
        for d in range(15-b):
            for f in range(1,15-b-d):
                for c in range(max(0,13-f)):
                    for e in range(31):
                        x=(b,c,d,e,f);m=sum(x)
                        if m<5 or sum(z>0 for z in x)==1:continue
                        a=alph(x); D=sum(v-1 for v in a)
                        if D>=4*max(6,m+4):continue
                        if syndrome(a,D) or systematic(a,D) or quotient(a,D):continue
                        yield x
def palette(a,D,l):
    m=len(a)
    return all((l-m+i+1)*l*v<=1+2**(l-m+i)*D for i,v in enumerate(a,1))
def find(a,D,cs):
    m=len(a)
    for l in reversed(range(max(7,m),D+1)):
        if not prime(l) or not palette(a,D,l):continue
        order=list(reversed(range(m)));step={i:k for k,i in enumerate(order)}
        by=[[] for _ in a]
        for idx,ds in cs:
            last=max(idx,key=step.get);k=idx.index(last)
            by[last].append((pow(ds[k],-1,l),[(i,d) for i,d in zip(idx,ds) if i!=last]))
        u=[-1]*m;nodes=0
        def dfs(k,used):
            nonlocal nodes
            nodes+=1
            if nodes>5000:return False
            if k==m:return True
            i=order[k];bad=used.copy()
            for inv,terms in by[i]:bad.add(-inv*sum(u[j]*d for j,d in terms)%l)
            for v in sorted(set(range(l))-bad):
                u[i]=v
                if dfs(k+1,used|{v}):return True
            return False
        if dfs(0,set()):return l,u
    raise AssertionError(("missing certificate",a))
def main():
    R=list(region());assert len(R)==len(set(R))==227
    count=0
    for x in R:
        a=alph(x);D=sum(v-1 for v in a);m=len(a);cs=constraints(a)
        l,u=find(a,D,cs)
        assert prime(l) and max(7,m)<=l<=D and palette(a,D,l)
        assert len(u)==m and len(set(u))==m and all(0<=v<l for v in u)
        for idx,ds in cs:
            assert sum(u[i]*d for i,d in zip(idx,ds))%l
            count+=1
    assert count==12154 and max(map(sum,R))==19
    assert max(sum(i*v for i,v in enumerate(x,1)) for x in R)==41
    print("PASS",len(R),count,"max m",19,"max D",41)
if __name__=="__main__":main()
