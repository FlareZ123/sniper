#!/usr/bin/env python3
"""Independent exact reconstruction of A21's Q4.13 finite obligations."""
from collections import Counter
from itertools import product

def cyclic(p):
    n=sum(p); perm=[]; h=n
    for a in p:
        perm+=range(h-a,h); h-=a
    x=0; seen=set()
    while x not in seen:
        seen.add(x);x=perm[x]
    return len(seen)==n

def children(p):
    a,b=p[0],p[-1]
    if a>b: yield 'A', a-b,(2*a-b,)+p[1:-1]+(a,)
    for tag,q in [('L',p),('R',p[::-1])]:
        if len(q)>1 and q[1]!=0:
            yield 'B'+tag,q[1],(q[0]+2*q[1],)+q[2:]+(q[1],)
        yield 'C'+tag,q[0],(2*q[0],)+q[1:]+(q[0],)

def macros(N=22):
    buckets=[Counter() for _ in range(N+1)]; buckets[0][(2,0,2,1)]=1
    h=[0]*(N+1)
    for k in range(N+1):
        for p,multiplicity in buckets[k].items():
            assert p.count(0)==1 and p[0]>p[-1]>0
            for _,cost,q in children(p):
                assert q.count(0)==1 and q[0]>q[-1]>0 and cost>0
                assert sum(q)-sum(p)==2*cost
                if k+cost>N: continue
                if q[0]==2 and q[-2:]==(2,1):
                    assert len(q)>=4 and q.index(0) not in (0,len(q)-2,len(q)-1)
                    h[k+cost]+=multiplicity
                else:
                    buckets[k+cost][q]+=multiplicity
    return h

def tail_graph():
    cap=lambda t:min(3,t)
    def rep(b,d,i):
        return cap(b),cap(d),tuple(cap(x) for x in i)
    S=[(b,d,i) for b,d in product((1,2,3),repeat=2)
       for length in (0,1,2) for i in product((1,2,3),repeat=length)]
    def abstract(p):
        i=p[1:-1]
        if len(i)>2:i=(i[0],i[-1])
        return rep(p[-1],p[0]-p[-1],i)
    E={}
    for b,d,i in S:
        full=i if len(i)<2 else (i[0],1,i[-1])
        p=(b+d,)+full+(b,)
        E[b,d,i]=[(cap(cost),abstract(q)) for _,cost,q in children(p)]
        assert len(E[b,d,i])==5 and all(t in S for c,t in E[b,d,i])
    return S,E

def potential():
    S,E=tail_graph();D=169**3;W=lambda c:64**c*169**(3-c)
    V={s:1 for s in S}
    for _ in range(70):
        V={s:1+(sum(W(c)*V[t] for c,t in E[s])+D-1)//D for s in S}
    for s in S:
        assert D+sum(W(c)*V[t] for c,t in E[s])<=D*V[s]
    assert max(V.values())<=97
    return S,V

def comp(n):
    for mask in range(1<<(n-1)):
        parts=[];prev=0
        for i in range(1,n):
            if mask>>(i-1)&1: parts.append(i-prev);prev=i
        yield tuple(parts+[n-prev])

def check_reduction():
    counts=[]
    for n in range(1,17):
        a=0
        for p in comp(n):
            c=cyclic(p)
            if n>2 and (len(p)==1 or p[0]==p[-1]): assert not c
            if n>2 and len(p)>1 and p[0]>p[-1]:
                u,v=p[0],p[-1];m=p[1:-1]
                q=(v,)+m+(2*v-u,) if u<2*v else ((v,)+m if u==2*v else (u-2*v,v)+m)
                assert cyclic(q)==c
            if c:
                for _,cost,q in children(p):
                    assert cyclic(q) and sum(q)==n+2*cost
                if p[-1]==1:a+=1
        counts.append(a)
    return counts

if __name__=='__main__':
    h=macros();assert h==[0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]
    assert sum(h[j]*3**j*5**(22-j) for j in range(1,23))==2399838362160396>5**22
    S,V=potential();assert len(S)==117; print('renewal and independent 117-row potential PASS:',max(V.values()))
    print('literal cycle and growth diagnostics through n=16:',check_reduction())
    assert (169+4*64*97)*13<400*169*5
    print('exact final tail inequality PASS')
