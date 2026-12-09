#!/usr/bin/env python3
"""Independent bit-mask reconstruction of the early-game certificates and
exact arithmetic for Agent 5's n>=68 extension. Python 3.10+, no dependencies.
Run without -O: assertions are the certificate checks.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from math import comb

def pop(a): return a.bit_count()
@lru_cache(None)
def layer(m,k):
    return tuple(sum(1<<i for i in xs) for xs in combinations(range(m),k))
def members(a,F,batches):
    return pop(a^F)<=2 or any(a&p==p and pop(a^p)==q and (a^p)&((1<<lower)-1)==0
                             for p,lower,q in batches)
def allowed(a,S):
    t=len(S)+2
    return pop(a)>=t and all(pop(a^b)>t-j for j,b in enumerate(S,2))
@lru_cache(None)
def canon_domain(m,qmax):
    return tuple(a|(((1<<i)-1)<<m) for a in range(1<<m) for i in range(qmax+1))
@lru_cache(None)
def witness_data(c):
    D=(0,)+layer(c,1)+layer(c,2)
    centers=tuple(a for j in range(4) for a in layer(c,j))
    balls=tuple(sum(1<<i for i,d in enumerate(D) if pop(a^d)<=1) for a in centers)
    return D,balls
def goodcore(R,e,S):
    return all(e+2*pop(a&~R)>pop(a)-j for j,a in enumerate(S,2))
def safepat(D,R,e):
    return sum(1<<i for i,d in enumerate(D) if e<2-pop(d)+2*pop(d&R))
@lru_cache(None)
def terminal(m,S,exact):
    c=m+2
    if c>(11 if exact else 10):return None
    C=(1<<c)-1; D,balls=witness_data(c)
    W0=sum(1<<i for i,d in enumerate(D) if all(pop(a)-j<2-pop(d)+2*pop(a&d) for j,a in enumerate(S,2)))
    if pop(W0)<3:return None
    def robust(w):
        p=pop(w)
        return p>=3 and all(pop(w&b)<=p-2 for b in balls)
    Ps=[(p,W0&safepat(D,p,0)) for p in layer(c,2) if goodcore(p,0,S)]
    pats=[(e,l,W0&safepat(D,C^l,e)) for e in range(2 if exact else 1)
          for ell in range(0 if e else 1,3-e) for l in layer(c,ell) if goodcore(C^l,e,S)]
    for p,w in Ps:
        valid=[(e,l,ww&w) for e,l,ww in pats if (e or p&l) and pop(ww&w)>=3]
        for e,l,v in valid:
            if not exact or e+pop(l)<2:
                if robust(v):return (p,e,l,None,tuple(d for i,d in enumerate(D) if v>>i&1),c)
            else:
                for ee,ll,vv in valid:
                    if ee<e or ee==e and not(ll&~l):continue
                    ww=v&vv
                    if robust(ww):return (p,e,l,(ee,ll),tuple(d for i,d in enumerate(D) if ww>>i&1),c)
    return None

def lex_bits(a):
    return tuple(i for i in range(a.bit_length()) if a>>i&1)
@lru_cache(None)
def solve_quad(F,m,batches,S):
    """Use pinned quadratic candidate ordering, different bit-mask algorithms."""
    t=len(S)+2
    if t==5:return terminal(m,S,False)
    old=set(a for a in canon_domain(m,2) if members(a,F,batches) and allowed(a,S))
    opts=[p for ps in {2:(1,),3:(1,2),4:(2,)}[t] for p in layer(m,ps)]
    opts.sort(key=lambda p:(-sum(bool(p&a) for a in S),-bool(p&F),-pop(p),lex_bits(p)))
    for p in opts:
        a=p|(3<<m)
        if not allowed(a,S) or members(a,F,batches):continue
        children=[]
        bb=batches+((p,m,2),)
        for b in sorted(old|{a},key=lambda b:(-pop(b),pop(b&F),lex_bits(b))):
            ch=solve_quad(F,max(m,b.bit_length()),bb,S+(b,))
            if ch is None:break
            children.append((b,ch))
        else:return (((p,2),),tuple(children))
    return None

@lru_cache(None)
def solve_exact(F,m,batches,S):
    t=len(S)+2
    if t==5:return terminal(m,S,True)
    if m>7:return None
    old=tuple(a for a in canon_domain(m,4) if members(a,F,batches) and allowed(a,S))
    valid=[]
    for q in range(2,5):
        for psize in range(max(0,t-q),5-q):
            for p in layer(m,psize):
                a=p|(((1<<q)-1)<<m)
                if allowed(a,S) and not members(a,F,batches):
                    valid.append((p,q,a))
    valid.sort(key=lambda z:(pop(z[2]),-sum(bool(z[0]&a) for a in S),-bool(z[0]&F),-pop(z[0]),z[0]))
    groups=[(z,) for z in valid if z[1]>=3]+list(combinations([z for z in valid if z[1]==2],2))
    groups.sort(key=lambda g:(max(pop(z[2]) for z in g),max(z[1] for z in g),-sum(pop(z[0]) for z in g)))
    if t==4:
        oldchildren=[]
        for a in old:
            child=terminal(max(m,a.bit_length()),S+(a,),True)
            if child is None:return None
            oldchildren.append((a,child))
        for g in groups:
            children=list(oldchildren)
            for p,q,a in g:
                child=terminal(max(m,a.bit_length()),S+(a,),True)
                if child is None:break
                children.append((a,child))
            else:return (tuple((p,q) for p,q,a in g),tuple(children))
        return None
    for g in groups:
        bb=batches+tuple((p,m,q) for p,q,a in g)
        options=sorted(set(old)|{a for p,q,a in g},key=lambda a:(-pop(a),pop(a&F),a))
        children=[]
        for a in options:
            child=solve_exact(F,max(m,a.bit_length()),bb,S+(a,))
            if child is None:break
            children.append((a,child))
        else:return (tuple((p,q) for p,q,a in g),tuple(children))
    return None

def verify(F,m,batches,S,tree,exact,stats):
    """Independent literal family expansion and literal Hamming verifier."""
    t=len(S)+2
    stats[t]+=1
    if t==5:
        p,e,l,extra,W,c=tree
        assert c==m+2 and c<=(11 if exact else 10)
        C=(1<<c)-1;U=(1<<32)-1
        assert pop(p)==2 and p&~C==0 and l&~C==0
        assert e in ((0,1) if exact else (0,))
        assert (e or p&l) and 1<=e+pop(l)<=2
        assert len(W)==len(set(W))>=3 and all(d&~C==0 and pop(d)<=2 for d in W)
        assert all(pop((U^d)^a)>30-j for d in W for j,a in enumerate(S,2))
        def check(R,ex,t):
            z=t+ex-pop(R)
            assert 0<=z<=32-c
            a=R|(((1<<z)-1)<<c)
            assert pop(a)==t+ex and all(pop(a^b)>t-j for j,b in enumerate(S,2))
            assert all(pop((U^d)^a)>30-t for d in W)
        check(p,0,5);check(C^l,e,28)
        if exact and e+pop(l)==2:
            assert extra is not None
            ee,ll=extra
            assert ll&~C==0 and e<=ee<=1 and ee+pop(ll)<=2
            assert ee or p&ll
            assert ee>e or ll&~l
            check(C^ll,ee,28)
        else: assert extra is None
        for a in range(1<<(c+1)):
            if pop(a)<=3:assert sum(pop(a^d)>1 for d in W)>=2
        stats['maxcore']=max(stats['maxcore'],c)
        stats['minW']=min(stats.get('minW',100),len(W))
        return
    G,children=tree
    assert m<=(7 if exact else 6)
    if exact:
        assert (len(G)==1 and G[0][1] in (3,4)) or (len(G)==2 and all(q==2 for p,q in G))
    else:
        assert len(G)==1 and G[0][1]==2 and pop(G[0][0]) in {2:(1,),3:(1,2),4:(2,)}[t]
    maxq=4 if exact else 2
    size=m+maxq
    old={F^sum(1<<j for j in js) for q in range(3) for js in combinations(range(size),q)}
    for p,lower,q in batches:
        old.update(p|sum(1<<j for j in js) for js in combinations(range(lower,size),q))
    new=set()
    for p,q in G:
        assert p<(1<<m) and t<=pop(p)+q<=4
        raw={p|sum(1<<j for j in js) for js in combinations(range(m,size),q)}
        assert raw.isdisjoint(old|new)
        assert all(pop(a^b)>t-j for a in raw for j,b in enumerate(S,2))
        new.update(raw)
    actual=set()
    for a in old|new:
        if pop(a)<t or any(pop(a^b)<=t-j for j,b in enumerate(S,2)):continue
        lo=a&((1<<m)-1);num=pop(a>>m)
        actual.add(lo|(((1<<num)-1)<<m))
    assert set(a for a,_ in children)==actual and len(children)==len(actual)
    bb=batches+tuple((p,m,q) for p,q in G)
    for a,child in children:
        verify(F,max(m,a.bit_length()),bb,S+(a,),child,exact,stats)

def B(n):return 1+n+comb(n,2)
def capacities(n):
    k=B(n);N=n-11;r=6
    while comb(r,r//2)<k+n:r+=1
    s=r//2;m=N-s+3;h=r+5
    assert 2*comb(N,2)>=k and comb(N,3)>=k and comb(N,4)>=k
    assert m>=s+2 and comb(m,3)>=k
    assert N-s+3-r>=0 and h<=N
    assert all(comb(N,q)-comb(h+1,q+1)+1>=k for q in range(3,h+1))
    assert 2*comb(N,2)-comb(r+4,3)+1>=k
    return r

def main():
    for exact,solver,expected in [(False,solve_quad,(48,104,220)),(True,solve_exact,(102,214,861))]:
        for f,leaves in enumerate(expected):
            F=(1<<f)-1;m=3 if exact else 2
            tree=solver(F,m,(),())
            assert tree is not None
            stat=Counter();verify(F,m,(),(),tree,exact,stat)
            assert stat[5]==leaves
            print('exact',exact,'radius',f,dict(stat))
    for n in range(68,4096):capacities(n)
    print('PASS: 372 quadratic and 1177 exact histories; 4028 dimensions 68..4095.')

if __name__=='__main__':main()
