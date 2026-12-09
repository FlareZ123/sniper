#!/usr/bin/env python3
"""Exact residue-layer compression of binary full unit/a swap with fixed b."""
from math import gcd

def first_at_least(x,c,b): return x+(c-x)%b
def last_at_most(x,c,b): return x-(x-c)%b

def compressed(a,b,s,p):
    d=a-1;h=a+1;T=2*s+b*p;N=d*s+T
    for r in range(min(d,N+1)):
        M=(N-r)//d
        nodes=[]; lookup={}; intervals=[[] for _ in range(b)]
        for q in range(max(-1,(T-r)//d)+1):
            A=r+h*q-b*p;B=r+h*q
            for c in range(b):
                cc=(B-c)%b
                lo=first_at_least(q,cc,b);hi=last_at_most(q+s,cc,b)
                if lo>hi:continue
                L=first_at_least(max(q,A-hi),c,b)
                U=last_at_most(min(q+s,B-lo),c,b)
                if L>U:continue
                k=len(nodes);nodes.append((q,c,L,U,cc));lookup[q,c]=k
                intervals[c].append((L,U,k))
        par=list(range(len(nodes)));bit=[0]*len(nodes);odd=[False]*len(nodes);size=[1]*len(nodes)
        def root(i):
            if par[i]==i:return i,0
            rt,p=root(par[i]);bit[i]^=p;par[i]=rt
            return rt,bit[i]
        def link(i,j,w):
            u,x=root(i);v,y=root(j)
            if u==v:
                if (x^y)!=w:odd[u]=True
            else:
                if size[u]>size[v]:u,v=v,u
                par[u]=v;bit[u]=x^y^w;odd[v]|=odd[u];size[v]+=size[u]
        for k,(q,c,L,U,cc) in enumerate(nodes):link(k,lookup[q,cc],1)
        for c,ints in enumerate(intervals):
            if c>M:continue
            end=c-b;rep=None
            for L,U,k in sorted(ints):
                if L>end+b:return False
                if L<=end:link(rep,k,0)
                if U>end:end=U;rep=k
            if end<last_at_most(M,c,b):return False
        if not all(odd[root(k)[0]] for k in range(len(nodes))):return False
    return True

def literal(a,b,s,p):
    N=(a+1)*s+b*p;par=list(range(2*N+2));size=[1]*(2*N+2)
    def root(k):
        while par[k]!=k:
            par[k]=par[par[k]];k=par[k]
        return k
    for i in range(s+1):
        for j in range(s+1):
            for l in range(p+1):
                x=root(i+a*j+b*l);y=root(N+1+a*i+j+b*l)
                if x!=y:
                    if size[x]>size[y]:x,y=y,x
                    par[x]=y;size[y]+=size[x]
    return all(root(k)==root(N+1+k) for k in range(N+1))

def check():
    import random
    rng=random.Random(8120261207)
    small=0
    for a in range(2,13):
        for b in range(2,17):
            if a==b:continue
            for s in range(1,10):
                for p in range(1,8):
                    assert compressed(a,b,s,p)==literal(a,b,s,p),(a,b,s,p)
                    small+=1
    for _ in range(400):
        a,b=rng.sample(range(2,45),2);s=rng.randrange(1,35);p=rng.randrange(1,35)
        assert compressed(a,b,s,p)==literal(a,b,s,p),(a,b,s,p)
    triples=0
    for a in range(4,50):
        for s in range(1,a+2):
            p=max(1,2*(a-s)//3+1)
            for pp in {1,max(1,p-1),p,p+1}:
                assert compressed(a,3,s,pp)==(s>=2 and gcd(a+1,3)==1 and 3*pp>2*(a-s)),(a,s,pp)
                triples+=1
    large=0
    for b in range(2,15):
        for a in range(3*b-2,3*b+12):
            if gcd(a+1,b)>1:continue
            for s in range(b-1,a):
                p=max(1,(2*(a-s)+2*b-5+b-1)//b)
                assert compressed(a,b,s,p),(a,b,s,p)
                large+=1
    print(f'PASS {small} exhaustive small and 400 random literal/compressed comparisons; {triples} triple boundary decisions; {large} general bound decisions')
if __name__=='__main__':check()
