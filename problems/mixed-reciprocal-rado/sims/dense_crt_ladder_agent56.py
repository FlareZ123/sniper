"""Exact diagnostics for the count-optimized CRT identities and prime ladders.
The asymptotic theorem uses PNT, not extrapolation from these finite tests.
"""
from collections import Counter
from fractions import Fraction as F
from math import lcm,prod,isqrt
from itertools import combinations
from random import Random

def primes(n):
    a=bytearray(b'\x01')*(n+1);a[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if a[p]:a[p*p::p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

def prime_powers(m):
    ans=[]
    for p in primes(m):
        q=p
        while q*p<=m:q*=p
        ans.append(q)
    return ans

def normalized(ps):
    n=len(ps);L=prod(ps);hs=[-pow(L//p,-1,p)%p for p in ps]
    numer=sum(h*(L//p) for h,p in zip(hs,ps));assert (numer+1)%L==0
    a=(numer+1)//L;assert 1<=a<=n
    hs[0]+=(n-a)*ps[0]
    out=Counter({n*p:h for p,h in zip(ps,hs)})
    C=n*L
    assert sum((F(h,x) for x,h in out.items()),F(0))==1-F(1,C)
    assert sum(out.values())<n*max(ps)
    return C,out

def grouped(m,ps):
    Q=prime_powers(m);D=prod(Q);u=len(Q);s=len(ps);P=max(ps)
    assert D==lcm(*range(1,m+1)) and min(ps)>m and len(set(ps))==s
    if u*sum((F(1,p) for p in ps),F(0))+F(s,D)>1:return None
    L=prod(ps);hs=[u*D+(-pow(L//p,-1,p)-u*D)%p for p in ps]
    znum=D*L-1-sum(h*(L//p) for h,p in zip(hs,ps));assert znum%L==0
    z=znum//L;assert 0<=z<D
    hs[0]+=ps[0]*z
    out=Counter()
    for h,p in zip(hs,ps):
        c=[h*pow(D//q,-1,q)%q for q in Q];S=sum(v*(D//q) for v,q in zip(c,Q))
        assert S<=h and (h-S)%D==0
        for v,q in zip(c,Q):out[p*q]+=v
        out[p]+=(h-S)//D
    C=D*L;J=sum(out.values());assert all(v>=0 for v in out.values())
    assert sum((F(v,x) for x,v in out.items()),F(0))==1-F(1,C)
    assert max(out)<=m*P and J<s*sum(Q)+F(s*P,D)+P
    return C,out

def path(pool,n):
    idx=list(range(n));yield tuple(pool[j] for j in idx)
    for i in range(n-1,-1,-1):
        while idx[i]<len(pool)-n+i:
            idx[i]+=1;yield tuple(pool[j] for j in idx)

def main():
    rng=Random(5604);ps=primes(5000);ct=Counter()
    for n in range(1,12):
        for _ in range(100):normalized(rng.sample(ps[:80],n));ct['normalized']+=1
    for m in range(2,31):
        pool=[p for p in ps if p>max(m,100)]
        for _ in range(100):
            v=grouped(m,rng.sample(pool,rng.randrange(1,25)))
            if v:ct['grouped']+=1
            else:ct['condition failed (not a certificate)']+=1
    # Verify the improved <=1 criterion has actual instances beyond <=1/2.
    pool=[p for p in ps if 30<p<=100]
    weak=[]
    for n in range(1,len(pool)+1):
        s=pool[:n];m=3;D=6;u=2;bound=u*sum((F(1,p) for p in s),F(0))+F(n,D)
        if F(1,2)<bound<=1:
            v=grouped(m,s);assert v is not None;weak.append((n,str(bound),v[0],sum(v[1].values())))
    assert weak
    # Combinatorial traversal: all steps exchange exactly one adjacent prime;
    # endpoints are the n smallest / n largest, regardless of n.
    for n in range(1,21):
        p=ps[20:40];seq=list(path(p,n));assert seq[0]==tuple(p[:n]) and seq[-1]==tuple(p[-n:])
        for A,B in zip(seq,seq[1:]):
            a=set(A)-set(B);b=set(B)-set(A);assert len(a)==len(b)==1
            a=a.pop();b=b.pop();assert p.index(b)==p.index(a)+1;ct['adjacent steps']+=1
    print(dict(ct));print('new condition examples',weak);print('PASS')
if __name__=='__main__':main()

def scaling_tail():
    C=F(4693559110784424071552988327071891520,52541)
    W=[(23,1),(26,1),(27,1),(31,3),(32,1),(33,2),(36,1),(41,1),(43,3),(46,1),(49,3),(51,1),(53,3),(57,1),(58,1),(59,1),(61,2),(63,1),(64,1),(65,1),(69,1),(74,1),(76,1),(79,2),(81,2),(83,1),(86,1),(87,2),(94,1),(95,1),(97,6),(101,4),(103,2)]
    V=[(15,2),(18,1),(21,2),(27,2),(33,1),(43,5),(47,3),(49,5),(53,1),(61,1),(64,1),(69,1),(79,1),(81,1),(82,1),(87,1),(91,1),(93,1),(94,1),(97,3),(101,2),(102,1),(103,1),(106,1),(115,1),(116,1),(118,1),(124,1),(128,1),(129,1),(133,1),(141,2),(148,1),(155,2),(156,1),(166,1)]
    for c,w,B in [(C,W,103),(2*C,V,166)]:
        assert max(x for x,j in w)==B and all(x>=2 and j>=1 for x,j in w)
        assert sum((F(j,x) for x,j in w),F(0))==1-1/c
        for h in range(1,11):
            assert F(h-1,h)+sum((F(j,h*x) for x,j in w),F(0))==1-1/(h*c)
        print('tail witness',c,'terms',sum(j for x,j in w),'max',B)
    A=C/166
    assert A/F(173835522621645335983444012113773760,7303199)==F(3753,166)
    print('new strict bound',A,float(A),'factor',F(3753,166))
if __name__=='__main__':scaling_tail()
