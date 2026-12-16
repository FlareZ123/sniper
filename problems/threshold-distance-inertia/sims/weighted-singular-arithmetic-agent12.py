#!/usr/bin/env python3
"""Exact singular minimum for weighted positive-integer diagonal paths.

Uses the half-path trace/Schur pivot join. Standalone stdlib only.
"""
from fractions import Fraction as F
from math import gcd,isqrt
from itertools import product


def intercept(edges):
    c=F(0)
    for w in edges:
        k=(c.numerator+isqrt(w*c.denominator*c.denominator))//c.denominator
        c=min(F(s)+w/(s-c) for s in (k,k+1) if s>c)
    return c


def pivots(edges,d):
    x=F(d[0]); out=[x]
    for w,a in zip(edges,d[1:]):
        if x<=0:return None
        x=F(a)-w/x;out.append(x)
    return out


def singular(edges,d):
    x=pivots(edges,d)
    return x is not None and all(t>0 for t in x[:-1]) and x[-1]==0


def normalize(edges,d):
    x=pivots(edges,d)
    assert x is not None and all(t>0 for t in x[:-1]) and x[-1]==0
    b=[t.denominator for t in x]
    h=[gcd(t.numerator,w) for t,w in zip(x,edges)]
    assert reconstruct(edges,h,b)==tuple(d)
    return h,b


def reconstruct(edges,h,b):
    n=len(edges)+1
    assert len(h)==n-1 and len(b)==n and b[0]==b[-1]==1 and min(b)>0
    for i,w in enumerate(edges):
        assert h[i]>0 and w%h[i]==0 and gcd(b[i],h[i]*b[i+1])==1 and gcd(b[i+1],w//h[i])==1
    d=[h[0]*b[1]]
    for i in range(1,n-1):
        v=h[i]*b[i+1]+(edges[i-1]//h[i-1])*b[i-1]
        assert v%b[i]==0
        d.append(v//b[i])
    d.append((edges[-1]//h[-1])*b[-2])
    assert singular(edges,d)
    return tuple(d)


def half_states(edges,k,B,all_ties=False):
    """Orient from an endpoint. edges includes the edge to the omitted center.
    For each attainable pivot retain only minimum prefix trace (and optional ties).
    For a prefix length j, exact necessary completion bound is S+c_suffix+w_j/x<=B.
    """
    if k==0:return {None:(0,[()])}
    n=len(edges)+1
    c=[intercept(edges[j:][::-1]) for j in range(1,k+1)]
    # suffix j+1..n has edge list edges[j:]; pivot sought at its left end.
    states={F(a):(a,[(a,)]) for a in range(1,B+1) if a+c[0]+F(edges[0],a)<=B}
    for j in range(1,k):
        new={}; w=edges[j-1]; nextw=edges[j]; tail=c[j]
        for x,(s,words) in states.items():
            v=w/x
            for a in range(v.numerator//v.denominator+1,(F(B-s)-tail).__floor__()+1):
                y=a-v; S=s+a
                if S+tail+nextw/y>B:continue
                if y not in new or S<new[y][0]:
                    new[y]=(S,[u+(a,) for u in words])
                elif all_ties and S==new[y][0]:
                    new[y][1].extend(u+(a,) for u in words)
        states=new
    return states


def solve(edges,B=None,all_ties=False):
    """Returns (minimum trace, tuple of minimizing words, half-state counts).
    With all_ties=False, returns one witness. A supplied budget B may be infeasible.
    """
    edges=tuple(edges);m=len(edges);assert m>0 and min(edges)>0
    if B is None:B=sum(w+1 for w in edges)
    k=m//2; l=m-k
    A=half_states(edges,k,B,all_ties); C=half_states(edges[::-1],l,B,all_ties)
    # right pivot at edge k (zero-based); left pivot at edge k-1.
    def correction(x,w):return w/x if x is not None else F(0)
    right={}
    for y,(s,seqs) in C.items():
        z=correction(y,edges[k]); key=z%1; cost=s+z
        if key not in right or cost<right[key][0]:right[key]=(cost,[(z,seqs)])
        elif all_ties and cost==right[key][0]:right[key][1].append((z,seqs))
    best=None; sol=set()
    for x,(s,seqs) in A.items():
        z=correction(x,edges[k-1]);key=(-z)%1
        if key not in right:continue
        cost,rs=right[key]; total=s+z+cost
        if total>B:continue
        assert total.denominator==1
        if best is not None and total>best:continue
        if best is None or total<best:best=int(total);sol=set()
        for rz,rseqs in rs:
            mid=z+rz;assert mid.denominator==1 and mid>0
            for u in seqs:
                for v in rseqs:
                    d=u+(int(mid),)+v[::-1]
                    assert sum(d)==best and singular(edges,d)
                    if all_ties or not sol:sol.add(d)
    return best,tuple(sorted(sol)),(len(A),len(C))


def divisors(n):
    return sorted({d for k in range(1,isqrt(n)+1) if n%k==0 for d in (k,n//k)})


def prime4(p):
    assert p>=3
    best=min(p+2*d+2+(p+1)//d for d in divisors(p+1))
    out=set()
    for d in divisors(p+1):
        w=(d+1,p,1+(p+1)//d,d)
        if sum(w)==best:out.update((w,w[::-1]))
    return best,tuple(sorted(out))


def prime5(p):
    assert p>=11
    B=2*p+7;best=B+1;out=set()
    def add(w,i):
        nonlocal best,out
        if w[i]!=p or any(not 1<=d<p for j,d in enumerate(w) if j!=i):return
        s=sum(w)
        if s>best or s>B:return
        if s<best:best=s;out=set()
        out.update((w,w[::-1]))
    for A in range(1,p-1):
        for d in divisors(p+A):
            if (p*d+1)%A==0:add((A+1,p,1+(p*d+1)//A,(p+A)//d,d),1)
    for g in range(1,(p+7)//5):
        for u in divisors(g*p+1):
            v=(g*p+1)//u
            if (u+1)%g or (v+1)%g:continue
            a,d=(u+1)//g,(v+1)//g
            if a>=2 and d>=2 and gcd(a,d)==1:add((a,g*d,p,g*a,d),2)
    assert out and best<=B
    return best,tuple(sorted(out))


def compositions(S,n):
    if n==1:
        if S>0:yield (S,)
        return
    for a in range(1,S-n+2):
        for t in compositions(S-a,n-1):yield (a,)+t


def brute(edges,B):
    for S in range(len(edges)+1,B+1):
        z=tuple(d for d in compositions(S,len(edges)+1) if singular(edges,d))
        if z:return S,z
    return None,()


def diagnostic():
    words=records=normalized=0
    # Unrestricted exact comparison on all variable-weight words up to four edges.
    for m in range(1,5):
        for e in product(range(1,4),repeat=m):
            B=sum(w+1 for w in e)
            b=brute(e,B);s=solve(e,B,True)
            assert b==(s[0],s[1]),(e,b,s)
            words+=1;records+=len(b[1])
            for d in b[1]:
                h,q=normalize(e,d)
                hr,qr=normalize(e[::-1],d[::-1])
                assert hr==[w//x for w,x in zip(e,h)][::-1] and qr==q[::-1]
                normalized+=1
    print('variable-weight words',words,'minimizers',records,'normalization/reversal checks',normalized,'PASS')
    primes=[p for p in range(3,152,2) if all(p%d for d in range(2,isqrt(p)+1))]
    a4=a5=0
    for p in primes:
        # For small primes retain direct enumeration separately; the all-prime formula holds p>=11.
        v=prime4(p);s=solve((p,)*3,v[0],True)
        assert s[:2]==v,(p,v,s)
        a4+=len(v[1])
        if p>=11:
            v=prime5(p);s=solve((p,)*4,v[0],True)
            assert s[:2]==v,(p,v,s)
            a5+=len(v[1])
    for p in (2,3,5,7):
        for m in (3,4):
            s=solve((p,)*m,None,True)
            b=brute((p,)*m,s[0]);assert s[:2]==b
            print('small prime',p,'vertices',m+1,'minimum',s[0],'minimizers',len(s[1]),s[1])
    print('prime 4-vertex checks',len(primes),a4,'minimizers; 5-vertex checks',len(primes)-3,a5,'minimizers PASS')


if __name__=='__main__':diagnostic()
