#!/usr/bin/env python3
"""Independent exact check: original forests, static event weights, matrix expansion,
and direct partial matching statistics. Python standard library only."""
from collections import Counter
from itertools import product
from math import comb
import sys

# Tuple (k,p,q,r,s,gamma,mu,y,z).
ZERO=(0,)*8

def forest_components(par):
    n=len(par)-1
    children=[[] for _ in par]
    for c in range(1,n+1):
        x=par[c]; seen={c}
        while x:
            if x in seen:return None
            seen.add(x);x=par[x]
        children[par[c]].append(c)
    return children

def spine(children, v):
    """Independent recursive version on nested tree objects: choose minimum by
    flattening, split via path rather than altering the original adjacency."""
    def minnode(t):return min([t[0]]+[minnode(c) for c in t[1]])
    def conv(t):
        m=minnode(t);chain=[];u=t
        while u[0]!=m:
            nxt=next(c for c in u[1] if minnode(c)==m)
            chain.append((u[0],tuple(c for c in u[1] if c is not nxt)))
            u=nxt
        return (m,tuple(sorted(map(conv,u[1]))),tuple(map(conv,chain)))
    def raw(v):return (v,tuple(raw(c) for c in children[v]))
    return conv(raw(v))

def recover(t):
    v,A,B=t
    u=(v,tuple(sorted(map(recover,A))))
    for item in reversed(B):
        w,cs=recover(item);u=(w,tuple(sorted(cs+(u,))))
    return u

def proper_count(ch,v):
    m=v;proper=0;bad=0
    for c in ch[v]:
        d,a,b=proper_count(ch,c);m=min(m,d)
        proper+=a+(v<d);bad+=b+(v>d)
    return m,proper,bad

def static_weight(n,trees):
    # All times in descending stage order; phase 0=A, 1=B, 2=birth.
    birth={c:(-c,2,0) for c in range(1,n+1)}
    death={c:(1,0,0) for c in range(1,n+1)}
    A=[];B=[]
    def visit(t):
        v,AA,BB=t
        for a in AA:
            c=a[0];assert v<c
            death[c]=(1-c,0,0);A.append((v,c));visit(a)
        for j,b in enumerate(BB):
            c=b[0];assert v<c
            death[c]=(-v,1,j);B.append((v,c));visit(b)
    for t in trees:visit(t)
    p=q=r=s=g=mu=0
    def peers(c):
        return [w for w in birth if w!=c and birth[w]<death[c]<death[w]]
    for v,c in A:
        p+=c-1-v;q+=v-1;g+=c-1+len(peers(c))
    for v,c in B:
        P=peers(c);r+=sum(w>c for w in P);s+=sum(w<c for w in P);mu+=v-1
    return (len(trees),p,q,r,s,g,mu,len(B),len(A))

def original(n):
    C=Counter()
    def raw(ch,v):return (v,tuple(raw(ch,c) for c in ch[v]))
    for ps in product(range(n+1),repeat=n):
        if any(c==p for c,p in enumerate(ps,1)):continue
        ch=forest_components((0,)+ps)
        if ch is None:continue
        ts=tuple(spine(ch,v) for v in ch[0]);w=static_weight(n,ts)
        assert tuple(sorted(map(recover,ts)))==tuple(raw(ch,v) for v in ch[0])
        counts=[proper_count(ch,v)[1:] for v in ch[0]]
        assert w[-1]==sum(a for a,b in counts) and w[-2]==sum(b for a,b in counts)
        C[w]+=1
    return C

def plus(e,delta):return tuple(a+b for a,b in zip(e,delta))

def transfer(n,mode='all'):
    # Direct expansion of exact product entries, without forests.
    D=Counter({(n,)+ZERO:1})
    for v in range(n-1,0,-1):
        E=Counter()
        for (h,*e),cnt in D.items():
            E[(h,)+tuple(e)]+=cnt
            if mode!='B':
                for j in range(1,v+1):
                    E[(h-1,)+plus(e,(v-j,j-1,0,0,h-1,0,0,1))]+=cnt
        if mode=='A':D=E;continue
        # Triangular geometric series: sum over any number of consecutive lower steps.
        D=Counter(E)
        while E:
            F=Counter()
            for (h,*e),cnt in E.items():
                ell=h-v
                for j in range(1,ell+1):
                    F[(h-1,)+plus(e,(0,0,ell-j,j-1,0,v-1,1,0))]+=cnt
            D.update(F);E=F
    return D

def partial_matchings(items, singles):
    if not items:
        if singles==0:yield (),()
        return
    x,*tail=items
    if singles:
        for arcs,ss in partial_matchings(tail,singles-1):yield arcs,(x,)+ss
    for i,y in enumerate(tail):
        for arcs,ss in partial_matchings(tail[:i]+tail[i+1:],singles):yield ((x,y),)+arcs,ss

def direct_matching(n,k):
    C=Counter()
    for arcs,ss in partial_matchings(list(range(2*n-k-1)),k-1):
        r=s=mu=0
        for i,(a,b) in enumerate(arcs):
            for c,d in arcs[i+1:]:
                assert a<c
                if b<c:mu+=1
                elif b<d:r+=1
                else:s+=1
            for u in ss:
                if b<u:mu+=1
                elif a<u:r+=1
                else:s+=1
        assert r+s+mu==comb(n-1,2)-comb(k-1,2)
        C[(k,0,0,r,s,0,mu,n-k,0)]+=1
    return C

if __name__=='__main__':
    maxn=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for n in range(maxn+1):
        F=original(n);T=transfer(n)
        assert F==T,(n,F-T,T-F)
        print('forest',n,sum(F.values()),len(F),flush=True)
    for n in range(1,9):
        M=Counter()
        for k in range(1,n+1):M.update(direct_matching(n,k))
        T=transfer(n,'B')
        assert M==T,(n,M-T,T-M)
        print('matching',n,sum(M.values()),len(M),flush=True)
