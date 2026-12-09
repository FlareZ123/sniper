#!/usr/bin/env python3
"""Deterministic signed certificates for the odd-cycle clearing upper bound.
The large-n theorem is analytic; this program checks its finite tip table and
constructs complete move-count certificates for diagnostic configurations.
"""
from functools import lru_cache
from collections import defaultdict, deque
import random, sys

def F(s): return 2*s-3 if s<=1 else s//2-s%2
def I(z): return 2*z+3*max(0,(2-z)//2)
def good(t): return t==0 or t==2 or t>=4

@lru_cache(None)
def normalize(a,b,s):
    if good(a) and good(b) and s!=0: return ()
    choices=[]
    if a>=2: choices.append((a-2,b+1,(s-1)%3,'AB'))
    if b>=2: choices.append((a+1,b-2,(s-1)%3,'BA'))
    if a>=4: choices.append((a-3,b,s,'A3'))
    if b>=4: choices.append((a,b-3,s,'B3'))
    for aa,bb,ss,op in choices:
        out=normalize(aa,bb,ss)
        if out is not None:return (op,)+out
    return None

EXPECTED={(0,0,0),(1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(1,1,2),
          (2,0,0),(2,1,1),(2,2,0),(3,0,0),(3,0,1),(3,0,2),(3,1,2),(3,3,2),(4,1,1),(5,0,0)}
assert {(a,b,s) for a in range(10) for b in range(a+1) for s in range(3) if normalize(a,b,s) is None}==EXPECTED

class Cert:
    def __init__(self,c):
        self.initial=list(c); self.c=list(c);self.N=len(c);self.n=(self.N-1)//2;self.moves=defaultdict(int);self.prefix=[]
    def legal(self,u,v):
        assert (u-v)%self.N in (1,self.N-1) and self.c[u]>=2
        self.c[u]-=2;self.c[v]+=1;self.prefix.append((u,v))
    def compress(self,u,v):
        self.legal(u,v);self.legal(u,v);self.legal(v,u)
    def add(self,u,v,p,q):
        assert p>=0 and q>=0
        self.moves[u,v]+=p;self.moves[v,u]+=q
    def inward(self,path,override=None):
        # path includes root, then vertices toward tip; return message to root.
        z=0;active=False
        for i in range(len(path)-1,0,-1):
            v=path[i];u=path[i-1]
            c=self.c[v] if override is None or i!=len(path)-1 else override
            active=active or c>0 or (override is not None and i==len(path)-1)
            if not active:continue
            s=c+z;z=F(s)
            p=(2*s-z)//3;q=(s-2*z)//3
            assert p>=1 and q>=0 and 2*p-q==s and p-2*q==z
            self.add(v,u,p,q)
        return z
    def outward(self,path,z):
        # signed delivery to tip; return source cost.
        for i in range(len(path)-1,0,-1):
            v=path[i];u=path[i-1]
            q=max(0,(2-z)//2);p=z+2*q
            assert p>=1 and q>=0
            self.add(u,v,p,q)
            z=2*p-q-(self.c[u] if i>1 else 0)
        return z
    def augment(self,path,h):
        assert h>=0 and h%3==0
        self.add(path[0],path[1],2*(h//3),h//3)
    def validate(self,final):
        d=list(self.c)
        for (u,v),p in self.moves.items():
            if p:assert (u-v)%self.N in (1,self.N-1)
            d[u]-=2*p;d[v]+=p
        assert d==final and all(x>=0 for x in d),(self.initial,self.c,dict(self.moves),d,final)
        reached={i for i,x in enumerate(d) if x>0}
        pred=defaultdict(list);active=set()
        for (u,v),p in self.moves.items():
            if p:pred[v].append(u);active|={u,v}
        queue=deque(reached)
        while queue:
            for u in pred[queue.popleft()]:
                if u not in reached:reached.add(u);queue.append(u)
        assert active<=reached
        return True
    def clear_pair(self,a,b):
        # after a move-multiset certified to reach the given pair, the pair's
        # mod-3 difference is enough: subsequent legal edge moves end at 1.
        assert (a-b)%3!=0 and a>=0 and b>=0

def arm_cost(c,path,z):
    for i in range(len(path)-1,0,-1):
        z=I(z)-(c[path[i-1]] if i>1 else 0)
    return z
def arm_msg(c,path,tip=None):
    z=0;active=False
    for i in range(len(path)-1,0,-1):
        t=c[path[i]] if tip is None or i!=len(path)-1 else tip
        active=active or t>0 or (tip is not None and i==len(path)-1)
        if active:z=F(t+z)
    return z

def construct(c):
    N=len(c);n=(N-1)//2;B=1<<n;T=3*B-2;U=sum(c);d=T-U
    assert n>=7 and 1<=d<=B//2-10
    cap=max((U+3*N)//2,3*B//2-3);h=U-cap-B
    # choose max pile among roots satisfying the proved heavy balance cap.
    candidates=[]
    for r,x in enumerate(c):
        if x<4:continue
        A=[(r+i)%N for i in range(n+1)];D=[(r-i)%N for i in range(n+1)]
        mA=sum(c[i] for i in A[1:]);mD=sum(c[i] for i in D[1:])
        if max(mA,mD)<=cap:candidates.append((x,r,A,D,mA,mD))
    x,r,A,D,mA,mD=max(candidates)
    if c[A[-1]]<c[D[-1]]:A,D,mA,mD=D,A,mD,mA
    a,b=c[A[-1]],c[D[-1]];qA=mA-a;qD=mD-b
    assert max(a,b)<=x and min(x+mA,x+mD)>=B+h
    w=x+sum((-1)**i*(c[A[i]]+c[D[i]]) for i in range(1,n+1))
    s=(w*((-1)**n))%3
    C=Cert(c)
    def inward_pair(label):
        score=x+C.inward(A)+C.inward(D)
        w2=C.c[r]+sum((-1)**i*(C.c[A[i]]+C.c[D[i]]) for i in range(1,n+1))
        assert score>0 and score%3==w2%3 and score%3!=0,(c,label,score)
        final=[0]*N;final[r]=score;C.validate(final)
        return label
    if a>=10:
        j=next(j for j in range(4) if good(b+j) and (s-j)%3!=0)
        for _ in range(j):C.legal(A[-1],D[-1])
        assert good(C.c[A[-1]]) and good(C.c[D[-1]])
        return inward_pair('large-good')
    seq=normalize(a,b,s)
    if seq is not None:
        for op in seq:
            if op=='AB':C.legal(A[-1],D[-1])
            elif op=='BA':C.legal(D[-1],A[-1])
            elif op=='A3':C.compress(A[-1],A[-2])
            elif op=='B3':C.compress(D[-1],D[-2])
        return inward_pair('small-good')
    def outboth(u,v,label):
        K=C.outward(A,u-a)+C.outward(D,v-b)
        assert K<=x and (x-K)%3==0,(c,label,a,b,s,x,K)
        C.augment(A,x-K)
        final=[0]*N;final[A[-1]]=u;final[D[-1]]=v
        C.validate(final);C.clear_pair(u,v);return label
    def outone(P,Q,u,label):
        K=C.outward(P,u-c[P[-1]])-C.inward(Q[:-1])
        assert K<=x and (x-K)%3==0,(c,label,a,b,s,x,K)
        C.augment(P,x-K)
        final=[0]*N;final[P[-1]]=u;final[Q[-1]]=c[Q[-1]]
        C.validate(final);C.clear_pair(u,c[Q[-1]]);return label
    key=(a,b,s)
    pA=sum(((1<<j)-1)*c[A[j]] for j in range(1,n))
    pD=sum(((1<<j)-1)*c[D[j]] for j in range(1,n))
    if key==(0,0,0):
        u,v=(2,1) if pA>=pD else (1,2)
        K=arm_cost(c,A,u)+arm_cost(c,D,v)
        if K>x:
            assert U+pA+pD<=T-1 and (U+pA+pD)%3==0,(c,d,r,K,x,pA,pD)
            return 'obstruction'
        return outboth(u,v,'empty-both')
    if key==(1,0,1):
        K=arm_cost(c,A,0)-arm_msg(c,D[:-1])
        if K<=x:return outone(A,D,1,'single-zero')
        return outone(D,A,3,'single-heavy-fallback')
    if key==(1,1,1):return outone(A,D,3,'double-one') if pA>=pD else outone(D,A,3,'double-one')
    if key==(1,1,2):
        p=C.outward(A,1);C.add(A[-1],D[-1],1,0)
        score=x-p+C.inward(D,2)
        assert score>0 and score%3!=0
        final=[0]*N;final[r]=score;C.validate(final);return 'sweep'
    if key in {(1,0,0),(3,0,0),(5,0,0)}:return outboth(2,1,'cheap-both')
    recipes={(1,0,2):(0,2),(1,1,0):(0,2),(2,0,0):(1,1),(2,1,1):(0,3),(2,2,0):(0,1),
             (3,0,1):(0,1),(3,0,2):(0,2),(3,1,2):(1,2),(3,3,2):(0,2),(4,1,1):(0,3)}
    k,u=recipes[key]
    return outone(A,D,u,'cheap-one') if k==0 else outone(D,A,u,'cheap-one')

def distance_weight(c,r):
    N=len(c)
    return sum((1<<min((j-r)%N,(r-j)%N))*v for j,v in enumerate(c))

def diagnostics():
    rng=random.Random(19120742);hist=defaultdict(int)
    for n in range(7,21):
        B=1<<n;T=3*B-2;N=2*n+1;M=T-1
        for rep in range(5000):
            d=rng.choice([1,2,B//2-10,rng.randrange(1,B//2-9)])
            U=T-d; c=[0]*N; mode=rep%7
            if mode==0:
                c[rng.randrange(N)]=U
            elif mode==1:
                k=rng.randrange(2,N+1);ids=rng.sample(range(N),k);cuts=sorted([0,U]+[rng.randrange(U+1) for _ in range(k-1)])
                for i,j in enumerate(ids):c[j]=cuts[i+1]-cuts[i]
            elif mode==2:
                c=[rng.randrange(10) for _ in range(N)];j=rng.randrange(N);c[j]+=U-sum(c)
            elif mode==3:
                k=rng.randrange(2,5);ids=rng.sample(range(N),k);cuts=sorted([0,U]+[rng.randrange(U+1) for _ in range(k-1)])
                for i,j in enumerate(ids):c[j]=cuts[i+1]-cuts[i]
            elif mode==4:
                c=[rng.randrange(4) for _ in range(N)];rem=U-sum(c);j=rng.randrange(N);k=(j+rng.randrange(1,N))%N
                a=rng.randrange(rem+1);c[j]+=a;c[k]+=rem-a
            elif mode==5:
                # Near-obstruction: build small weighted penalties around one root,
                # then perturb the residue or the deficit. No assumed clearability.
                r=rng.randrange(N);rem=rng.randrange(0,d+max(2,d//8)+1)
                for j in rng.sample([j for j in range(N) if j!=r],N-1):
                    cost=(1<<min((j-r)%N,(r-j)%N))-1
                    c[j]=rng.randrange(rem//cost+1);rem-=cost*c[j]
                c[r]=U-sum(c)
            else:
                # Stress high adjacent reservoirs and the exceptional tip pattern.
                r=rng.randrange(N);c[(r+n)%N]=rng.choice([0,1,2,3]);c[(r-n)%N]=rng.choice([0,1,2,3]);
                q=U-sum(c);y=rng.randrange(q+1);c[r]=y;c[(r+1)%N]=q-y
            assert min(c)>=0 and sum(c)==U
            # The claimed obstruction has > half mass at its root, so only max pile need be tested.
            r=max(range(N),key=c.__getitem__);v=distance_weight(c,r);obstruction=v<=M and v%3==0
            ans=construct(c)
            assert (ans=='obstruction')==obstruction,(n,d,c,ans,v)
            hist[ans]+=1
    print('band diagnostics',sum(hist.values()),dict(sorted(hist.items())))
if __name__=='__main__':diagnostics()
