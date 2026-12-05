#!/usr/bin/env python3
"""Exact diagnostics for cut-payment/cover-charge heavy-port replacement."""
from itertools import combinations
from random import Random
from functools import lru_cache

def masks(n,j):
    return (sum(1<<v for v in S) for S in combinations(range(n),j))

def adj(n,edges):
    a=[0]*n
    for u,v,w in edges:
        a[u]|=1<<v; a[v]|=1<<u
    return a

def components(a,S):
    while S:
        C=S&-S; front=C
        while front:
            v=front&-front; front^=v
            new=a[v.bit_length()-1]&S&~C
            C|=new; front|=new
        yield C
        S^=C

def cut(edges,S):
    return sum(w for u,v,w in edges if ((S>>u)^(S>>v))&1)

def exact(n,edges,A,h,r):
    if n<h: return False
    U=(1<<n)-1; a=adj(n,edges)
    cuts=[S for S in range(1,U,2) if cut(edges,S)<r]
    signatures={}
    for C in range(1,U+1):
        if C&A==0: continue
        pos=neg=0
        for i,S in enumerate(cuts):
            if C&~S==0: pos|=1<<i
            elif C&S==0: neg|=1<<i
        signatures[C]=(pos,neg)
    domains=set()
    for D in masks(n,h-1):
        opts=set(signatures[C] for C in components(a,U^D) if C&A)
        if not opts: return False
        if (0,0) in opts: continue
        opts={x for x in opts if not any(y!=x and y[0]&~x[0]==0 and y[1]&~x[1]==0 for y in opts)}
        domains.add(tuple(sorted(opts)))
    domains=tuple(domains)
    @lru_cache(None)
    def search(pos,neg):
        best=None
        for opts in domains:
            compatible=[]
            for x,y in opts:
                if x&neg or y&pos: continue
                if x&~pos==0 and y&~neg==0: break
                compatible.append((x,y))
            else:
                if not compatible: return False
                if best is None or len(compatible)<len(best): best=compatible
        return best is None or any(search(pos|x,neg|y) for x,y in best)
    return search(0,0)

def cover_size(edges,S,T,A):
    crosses=[(1<<u)|(1<<v) for u,v,w in edges if ((S>>u)^(S>>v))&1 and not (((1<<u)|(1<<v))&T) and (((1<<u)|(1<<v))&A)==((1<<u)|(1<<v))]
    if not crosses: return 0
    verts=[v for v in range(A.bit_length()) if A>>v&1 and not T>>v&1]
    for j in range(len(verts)+1):
        if any(all(sum(1<<v for v in H)&e for e in crosses) for H in combinations(verts,j)): return j
    raise AssertionError

def cert(nA,nB,ea,eb,att,h,r):
    p=len(set(u for u,v,w in att)); anchors=sorted(set(u for u,v,w in att))
    A=(1<<nA)-1; T=sum(1<<u for u in anchors); B=((1<<(nA+nB))-1)^A
    a=adj(nA+nB,eb)
    for j in range(min(p,nB+1)):
        for D0 in masks(nB,j):
            D=D0<<nA
            if not any(len({u for u,v,w in att if C>>v&1})>=p-j for C in components(a,B^D)): return False,'D'
    for S in range(1,1<<(nA+nB)):
        if cut(ea+eb+att,S)>=r: continue
        f0=any((S>>u&1) and (S>>v&1) for u,v,w in att)
        f1=any(not(S>>u&1) and not(S>>v&1) for u,v,w in att)
        c=cut(ea,S)
        if f0 and c+sum(w for u,v,w in att if not S>>u&1)>=r: return False,'P'
        if f1 and c+sum(w for u,v,w in att if S>>u&1)>=r: return False,'P'
        if f0 and f1 and p+cover_size(ea,S,T,A)>=h: return False,'C'
    return True,'ok'

def gadget(nA,ea,att,r):
    anchors=sorted(set(u for u,v,w in att)); pos={u:nA+i for i,u in enumerate(anchors)}
    p=len(anchors)
    return nA+p,ea+[(u,pos[u],w) for u,v,w in att]+[(u,v,r) for u,v in combinations(range(nA,nA+p),2)]

def heavy(V,k): return [(u,v,k) for u,v in combinations(V,2)]

def negative(p,k):
    m=k-p; nA=2*m+p; nB=p
    X=[0]+list(range(p,p+m)); Y=list(range(1,p))+list(range(p+m,nA))
    ea=heavy(X,k)+heavy(Y,k)+[(p+i,p+m+i,1) for i in range(m)]
    eb=heavy(range(nA,nA+p),1); att=[(i,nA+i,1) for i in range(p)]
    return nA,nB,ea,eb,att

def positive(p,k,balanced):
    assert p%2==0 or not balanced
    nA=p+1; ea=[(0,i,2) for i in range(1,p+1)]
    if balanced:
        t=p//2; nB=2*p
        eb=heavy(range(nA,nA+p),1)+heavy(range(nA+p,nA+2*p),1)+[(nA+t+i,nA+p+t+i,1) for i in range(t)]
        att=[(1+i,nA+i,1) for i in range(t)]+[(1+t+i,nA+p+i,1) for i in range(t)]
    else:
        nB=p; eb=heavy(range(nA,nA+p),1); att=[(1+i,nA+i,1) for i in range(p)]
    return nA,nB,ea,eb,att

def check_instance(data,h,r):
    nA,nB,ea,eb,att=data; A=(1<<nA)-1
    ng,eg=gadget(nA,ea,att,r)
    c=cert(nA,nB,ea,eb,att,h,r)
    x=exact(nA+nB,ea+eb+att,A,h,r)
    y=exact(ng,eg,A,h,r)
    assert not x or y, (data,h,r,c,x,y)
    if c[0]: assert x==y,(data,h,r,c,x,y)
    return c,x,y

def main():
    for p,k in [(3,4),(3,5),(4,5),(4,6),(5,6)]:
        d=negative(p,k)
        c,x,y=check_instance(d,k,k)
        assert c==(False,'C') and not x and y,(p,k,c,x,y)
        nA,nB,ea,eb,att=d; n=nA+nB
        ng,eg=gadget(nA,ea,att,k)
        assert exact(n,ea+eb+att,(1<<n)-1,k-1,k-1)
        assert not exact(n,ea+eb+att,(1<<n)-1,k,k)
        assert exact(ng,eg,(1<<ng)-1,k,k)
        assert not exact(ng,eg,(1<<ng)-1,k+1,k+1)
        print('negative',p,k,'ordinary and directional exact thresholds',k-1,k,flush=True)
    for p,balanced in [(3,False),(4,False),(4,True),(5,False)]:
        k=p+1; d=positive(p,k,balanced)
        c,x,y=check_instance(d,k,k)
        assert c[0] and x and y,(p,balanced,c,x,y)
        nA,nB,ea,eb,att=d
        assert not exact(nA,ea,(1<<nA)-1,k,k)
        print('strict positive',p,k,'balanced',balanced,flush=True)
    rng=Random(411546); tally={}; examples=0
    for i in range(350):
        nA=rng.randrange(2,6); nB=rng.randrange(2,6); p=rng.randrange(2,min(nA,4)+1)
        att=[(u,rng.randrange(nA,nA+nB),rng.randrange(1,3)) for u in range(p)]
        if rng.randrange(3)==0: att.append((rng.randrange(p),rng.randrange(nA,nA+nB),1))
        ea=[(u,v,rng.randrange(0,5)) for u,v in combinations(range(nA),2) if rng.random()<.57]
        eb=[(u,v,rng.randrange(1,5)) for u,v in combinations(range(nA,nA+nB),2) if rng.random()<.65]
        if len(list(components(adj(nA+nB,eb),((1<<(nA+nB))-1)^((1<<nA)-1))))!=1: continue
        r=rng.randrange(2,7); h=rng.randrange(2,nA+1)
        c,x,y=check_instance((nA,nB,ea,eb,att),h,r)
        key=(c[1],x,y); tally[key]=tally.get(key,0)+1
        examples+=1
    print('random',examples,'tally',sorted(tally.items()),flush=True)
if __name__=='__main__': main()
