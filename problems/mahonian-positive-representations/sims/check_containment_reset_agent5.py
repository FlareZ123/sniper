#!/usr/bin/env python3
"""Exact scaled interval-containment reset diagnostics; proof is analytic."""
from itertools import combinations
from random import Random

def inside(x,e): return min(e)<x<max(e)
def q(x,y): return 4-2*sum(inside(v,x) for v in y)-sum(inside(v,y) for v in x)
def windows(w): return list(zip(w,w[1:]))
def core(w): return sum(q(x,y) for x,y in combinations(windows(w),2))

def check(w,A,D):
    n=len(w); B=2*D-1
    E=windows(w); I=set(range(A,n-A-1)); boundary=set(range(n-1))-I
    band={(i,j) for i in range(n-1) for j in range(i+1,n-1)
          if i in boundary or j in boundary or j-i<=B}
    J=sum(q(E[i],E[j]) for i,j in band)
    deg={i:0 for i in I}
    for i,j in band:
        if i in I and j in I and q(E[i],E[j]): deg[i]+=1;deg[j]+=1
    high={i for i in I if deg[i]>=D}; s=len(high)
    if not s:
        assert J==core(w)
        return s,0,0
    cuts=[A-1]+sorted(high)+[n-A]
    allocated=set(); new_total=0; long=0
    for p,r in zip(cuts,cuts[1:]):
        start=p+1; stop=r
        if stop-start<10:continue
        long+=1
        C=list(range(start+1,stop-7)); ci=set(C[:-1]); tail=set(range(C[-1],stop-1)); first={start}
        # Every allocated positive pair is in the band; zero pairs need no budget.
        local={(i,j) for i,j in combinations(sorted(ci),2)}
        for i in ci:
            local.update(tuple(sorted((i,j))) for j in first|tail|boundary)
        assert not allocated&local
        assert all((i,j) in band or q(E[i],E[j])==0 for i,j in local)
        allocated|=local
        u=w[A-1]; m=w[A]; a=w[C[0]]; z=w[start]
        lo=min(w)-10; hi=max(w)+10
        e1=hi if m>u else lo
        e2=hi+1 if z>a else lo-1
        pre=[e1]+([lo-2 if e1>max(w) else hi+2] if (e1>max(w))==(e2>max(w)) else [])+[e2]
        c=sorted(w[stop-7:stop])[3]; v=w[n-A]
        middle=[w[i] for i in C]
        new=w[:A]+pre+middle+[c]+w[n-A:]
        assert len(new)==len(set(new))
        for i in ci:
            X=E[i]
            if i!=min(ci):
                assert sum(q(Y,X) for Y in windows([u]+pre+[a]))<=q(E[A-1],X)+q(E[start],X)
            if i!=max(ci):
                assert sum(q(X,Y) for Y in windows([w[C[-1]],c,v]))<=sum(q(X,E[j]) for j in tail)+q(X,E[n-A-1])
        nn=core(new); new_total+=nn
        bound=4*((2*A+4)*(2*A+3)//2)+24
        assert nn<=sum(q(E[i],E[j]) for i,j in local)+bound
    incident={(i,j) for i,j in band if i in I and j in I and (i in high or j in high)}
    assert not incident&allocated
    H=sum(q(E[i],E[j]) for i,j in incident)
    assert 2*H>=D*s
    bound=4*((2*A+4)*(2*A+3)//2)+24
    assert J+bound*long>=new_total+H
    return s,long,int(J<core(w))

if __name__=='__main__':
    rng=Random(20261206); ntest=nhigh=nlong=ndiscard=0
    for _ in range(2500):
        A=rng.randint(1,4); blocks=[]; total=2*A
        for _ in range(rng.randint(1,6)):
            m=rng.randint(3,30); b=list(range(total,total+m)); total+=m
            if rng.randrange(3):
                t=[]
                while b:
                    t.append(b.pop(0))
                    if b:t.append(b.pop())
                b=t
            else:rng.shuffle(b)
            blocks+=b
        rng.shuffle(blocks) if rng.randrange(7)==0 else None
        w=list(range(A))+blocks+list(range(A,2*A))
        # Rank-remap context positions arbitrarily without changing middle structure.
        for j in rng.sample(range(A),rng.randint(0,A)):
            k=rng.randrange(A,len(w)-A); w[j],w[k]=w[k],w[j]
        D=rng.randint(2,22); s,l,d=check(w,A,D)
        ntest+=1;nhigh+=bool(s);nlong+=l;ndiscard+=d
    assert nhigh and nlong and ndiscard
    print('PASS',ntest,'words;',nhigh,'high-cut cases;',nlong,'reset runs;',ndiscard,'nonempty long complements')
