#!/usr/bin/env python3
"""Literal unit-bundle transfers, canonical paths, complete binary graph checks."""
from collections import Counter, deque
from math import gcd
from random import Random
from functools import reduce

STATS=Counter()


def masses(A):
    return (sum(a*n for (a,b),n in A.items()),sum(b*n for (a,b),n in A.items()))


def sig(x,h,D,mul=1):
    if not D:return tuple(x)
    return tuple(('f',a) if a<h else ('r',a*mul%D) for a in x)


def residue_path(d,gs,start,end):
    prev={start:None}; todo=deque([start])
    while todo and end not in prev:
        v=todo.popleft()
        for g in gs:
            if g==d:continue
            w=(v+g)%d
            if w not in prev:prev[w]=(v,g);todo.append(w)
    assert end in prev
    path=[]
    while end!=start:
        end,g=prev[end];path.append(g)
    return path[::-1]


class Shore:
    def __init__(self,C,k,B):
        self.C=C;self.k=k;self.B=B
        self.N=masses(C)[0]
        units=sorted((a,b) for a,b in C if b==1)
        cheapest=[]
        for ab in units:
            cheapest.extend([ab]*min(C[ab], B-len(cheapest)))
            if len(cheapest)==B:break
        assert len(cheapest)==B
        self.T=sum(a for a,b in cheapest)
        self.moves={}
        self.thresholds=[]
        def add(P,Q):
            assert all((P+Q)[t]<=C[t] for t in P+Q)
            a,b=masses(P);c,e=masses(Q)
            assert b==e
            if a==c:return
            if a>c:P,Q,a,c=Q,P,c,a
            g=c-a
            assert a<=B and c<=self.T
            self.thresholds.append(a)
            if g not in self.moves or self.moves[g][2]>a:self.moves[g]=(P,Q,a,c)
        for i,p in enumerate(units):
            for q in units[i+1:]:add(Counter({p:1}),Counter({q:1}))
        for j in C:
            if j[1]>=2:add(Counter({j:1}),Counter(cheapest[:j[1]]))
        self.D=reduce(gcd,self.moves,0)
        self.h=min(self.thresholds,default=None)
        if self.D:
            self.d=max(self.moves)
            self.gh=next(g for g,v in self.moves.items() if v[2]==self.h)

    def fill(self,x,p=None,q=None,P=None,Q=None):
        """Return exact per-label compressed slot assignment with reservations."""
        k,C=self.k,self.C
        bins=[Counter() for _ in x]; cap=x[:]; rest=C.copy()
        for label,bundle in [(p,P),(q,Q)]:
            if bundle is None:continue
            cap[label]-=masses(bundle)[0];assert cap[label]>=0
            bins[label]+=bundle;rest.subtract(bundle)
        assert min(rest.values(),default=0)>=0
        for ab,n in rest.items():
            a,b=ab
            if a==1:continue
            for i in range(k):
                take=min(n,cap[i]//a)
                if take:bins[i][ab]+=take;cap[i]-=take*a;n-=take
            assert not n
        for ab,n in rest.items():
            if ab[0]!=1:continue
            for i in range(k):
                take=min(n,cap[i]);bins[i][ab]+=take;cap[i]-=take;n-=take
            assert not n
        assert not any(cap)
        assert sum(bins,Counter())==C
        assert [masses(a)[0] for a in bins]==x
        return bins

    def step(self,x,p,q,g):
        P,Q,a,b=self.moves[g]
        assert p!=q and x[p]>=a and x[q]>=b
        bins=self.fill(x,p,q,P,Q)
        other=[masses(c)[1] for c in bins]
        bins[p].subtract(P);bins[q].subtract(Q)
        bins[p]+=Q;bins[q]+=P
        assert sum(bins,Counter())==self.C
        xx=x[:];xx[p]+=g;xx[q]-=g
        assert [masses(c)[0] for c in bins]==xx
        assert [masses(c)[1] for c in bins]==other
        assert sig(xx,self.h,self.D)==sig(x,self.h,self.D)
        STATS['literal_even_moves']+=1
        return xx

    def canonical(self,x):
        if not self.D:
            self.fill(x);return x
        h,d,B=self.h,self.d,self.B
        before=sig(x,h,self.D)
        active=[i for i,v in enumerate(x) if v>=h]
        assert active
        t=active[0]
        d=self.gh
        for p in active:
            if p==t:continue
            while x[p]>=h+d:
                x=self.step(x,t,p,d);STATS['concentration_moves']+=1
        for p in active:
            if p==t:continue
            old=x[p];target=h+(old-h)%self.D
            assert x[p]+x[t]>=B+d-1+self.T
            while x[p]<B:
                x=self.step(x,p,t,d);STATS['lift_moves']+=1
            assert B<=x[p]<B+d
            for g in residue_path(d,self.moves,x[p]%d,target%d):
                x=self.step(x,p,t,g);STATS['residue_moves']+=1
                while x[p]>=B+d:
                    x=self.step(x,t,p,d);STATS['residue_moves']+=1
                assert B<=x[p]<B+d and x[t]>=self.T
            while x[p]>=h+d:
                x=self.step(x,t,p,d);STATS['lower_moves']+=1
            assert x[p]==target
        assert sig(x,h,self.D)==before
        assert all(x[i]<h or i==t or h<=x[i]<h+self.D for i in range(self.k))
        STATS['canonical_paths']+=1
        return x


def reference(C):
    if all(a==b for a,b in C):return (None,0,1,1)
    h=min(min(a,b) for a,b in C if a!=b)
    if (1,1) in C:a=c=1
    else:
        a=next(a for a,b in C if b==1)
        c=next(b for a,b in C if a==1)
    D=reduce(gcd,(b-c*a0 for a0,b in C),0)
    assert D==reduce(gcd,(a0-a*b for a0,b in C),0)>0
    assert (a*c-1)%D==0
    return h,D,a,c


def pairings(rng,k,B,mode):
    m=k*(B-1)+2+rng.randrange(B+1)
    if mode==0:
        x=[1]*m+[rng.randrange(2,B+1) for _ in range(rng.randrange(1,m+1))]
        y=x[:];rng.shuffle(y)
    elif mode==1:
        # all unit slots common; marked swaps only, or all diagonal
        x=[1]*m+[rng.randrange(2,B+1) for _ in range(2*B)]
        y=x[:m]+rng.sample(x[m:],len(x)-m)
    elif mode==2:
        # no common units, with possible nonidentity residue multiplier
        c=rng.randrange(2,B+1)
        x=[1]*m+[c]*m; y=[c]*m+[1]*m
        if rng.randrange(2):
            extra=[rng.randrange(2,B+1) for _ in range(B)]; x+=extra;y+=extra
    elif mode==3:
        # no common units, variable cheap bundle compositions
        x=[1]*m+[rng.randrange(2,B+1) for _ in range(m)]
        y=x[m:]+x[:m]
        rng.shuffle(x) # use independent random order for marked weights below
        marked=[a for a in x if a!=1];x=[1]*m+marked
        y=marked[:];rng.shuffle(y);y+=[1]*m
    elif mode==4:
        # one or few common units plus many noncommon units
        s=rng.randrange(1,min(B,m)+1)
        mark=[rng.randrange(2,B+1) for _ in range(m-s)]
        x=[1]*m+mark; y=[1]*s+mark+[1]*(m-s)
    else:
        x=[1]*m+[rng.randrange(2,B+1) for _ in range(B)];y=x[:]
    assert Counter(x)==Counter(y)
    return Counter(zip(x,y))


def profile(rng,k,N,B,h):
    typ=rng.randrange(3)
    if typ==0:
        v=[rng.choice([0,1,h-1,h,B-1,B,B+1]) for _ in range(k-1)]
        v.append(N-sum(v));assert v[-1]>=0;rng.shuffle(v);return v
    if typ==1:
        cuts=[0]+sorted(rng.randrange(N+1) for _ in range(k-1))+[N]
        return [b-a for a,b in zip(cuts,cuts[1:])]
    v=[rng.randrange(0,2*B+1) for _ in range(k-1)];v.append(N-sum(v));assert v[-1]>=0;rng.shuffle(v);return v


def literal_binary(C):
    h,D,a,c=reference(C);N=masses(C)[0]
    dp=[0]*(N+1);dp[0]=1;size=0
    for (u,v),n in C.items():
        for _ in range(n):
            for x in range(size,-1,-1):dp[x+u]|=dp[x]<<v
            size+=u
    parent=list(range(2*(N+1)))
    def find(x):
        while parent[x]!=x:parent[x]=parent[parent[x]];x=parent[x]
        return x
    def union(a,b):
        a,b=find(a),find(b)
        if a!=b:parent[a]=b
    for x,bits in enumerate(dp):
        assert bits
        while bits:
            low=bits&-bits;y=low.bit_length()-1;bits-=low
            union(x,N+1+y);STATS['binary_literal_edges']+=1
    sig_to_root={};root_to_sig={}
    for i in range(2*(N+1)):
        x=i%(N+1);s=sig([x,N-x],h,D,a if i>N else 1);root=find(i)
        assert sig_to_root.setdefault(s,root)==root
        assert root_to_sig.setdefault(root,s)==s
    expect=(N+1) if not D else ((h+D)**2-h**2)//D
    assert len(root_to_sig)==expect
    STATS['complete_binary_graphs']+=1
    STATS['binary_components']+=expect


def run():
    rng=Random(1320261207)
    for mode in range(6):
        for _ in range(20):
            k=rng.randrange(2,9);B=rng.randrange(2,12)
            C=pairings(rng,k,B,mode)
            B=max(max(ab) for ab in C)
            S=Shore(C,k,B); R=Shore(Counter({(b,a):n for (a,b),n in C.items()}),k,B)
            h,D,a,c=reference(C);N=S.N
            assert S.D==R.D==D and S.h==R.h==h
            m=sum(n for (a,b),n in C.items() if a==1);T=max(S.T,R.T)
            assert m>=k*(B-1)+2 and m*T<=B*N
            if D: assert N>=k*T+B-k
            if D and (c-1)%D:STATS['obstructed_pairings']+=1
            if D and h>1:STATS['frozen_positive_pairings']+=1
            for _ in range(3):
                x=profile(rng,k,N,B,h or 1)
                bins=S.fill(x); y=[masses(b)[1] for b in bins]
                assert sig(x,h,D)==sig(y,h,D,a)
                for W,z in [(S,x),(R,y)]:
                    canonical=W.canonical(z[:])
                    # A second arbitrary representative of this signature.
                    if D:
                        active=[i for i,v in enumerate(z) if v>=h]
                        z2=z[:]
                        if len(active)>1:
                            p,q=rng.sample(active,2)
                            n=(z2[q]-h)//D
                            g=rng.randrange(n+1)*D
                            z2[p]+=g;z2[q]-=g
                        assert W.canonical(z2)==canonical
                STATS['sample_profiles']+=1
            STATS['pairings']+=1
    for B in range(2,6):
        for mode in range(6):
            for _ in range(10):literal_binary(pairings(rng,2,B,mode))
    # Enumerate every balanced contingency matrix for small marked multiplicity
    # at the new uniform lower endpoint. Identical units/weights are compressed.
    def comps(n,k):
        if k==1:
            yield (n,);return
        for i in range(n+1):
            for z in comps(n-i,k-1):yield (i,)+z
    def matrices(rows,cols):
        if len(rows)==1:
            if sum(cols)==rows[0]:yield (tuple(cols),)
            return
        for x in comps(rows[0],len(cols)):
            if any(a>b for a,b in zip(x,cols)):continue
            for y in matrices(rows[1:],tuple(b-a for a,b in zip(x,cols))):yield (x,)+y
    for B in range(2,5):
        for marked in range(1,5):
            for q in comps(marked,B-1):
                if not q[-1]:continue
                shape=(2*(B-1)+2,)+q
                for mat in matrices(shape,shape):
                    C=Counter({(i+1,j+1):n for i,row in enumerate(mat) for j,n in enumerate(row) if n})
                    literal_binary(C);STATS['exhaustive_pairings']+=1
    print('PASS',dict(STATS))

if __name__=='__main__':run()
