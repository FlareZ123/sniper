"""Exact low-index certificates and finite search checks for d=3, m=7."""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations

V=[v for v in product((-1,0,1),repeat=3) if any(v) and next(a for a in v if a)>0]
P=list(product(range(7),repeat=3))
S=(1<<len(V))-1

def dot(x,y):return sum(a*b for a,b in zip(x,y))
def neg(x):return tuple(-a%7 for a in x)
def fibers(w,k):
    for v in V:
        f=[0]*7
        for x,a in w.items():f[dot(x,v)%7]+=a
        assert f==[k]*7,(v,f)
    assert sum(w.values())==7*k

def array(s):return Counter(tuple(map(int,t)) for t in s.split())

def check_certificates():
    plus=array('032 164 233 246 321 352');minus=array('022 243 346')
    w=Counter({(0,0,0):1})
    for C,c in [(plus,1),(minus,-1)]:
        for u in C:w[u]+=c;w[neg(u)]+=c
    fibers(w,1);assert sum(-x for x in w.values() if x<0)==6
    A4=array('001 012 016 040 106 123 130 155 204 243 250 253 311 324 336 362 410 424 431 466 502 541 555 565 625 634 642 663')
    A5=array('025 035 043 060 066 101 120 121 130 133 204 204 251 255 262 306 313 334 342 345 410 411 425 441 456 502 516 532 546 553 614 622 650 663 664')
    A6=array('013 015 031 052 060 066 111 123 135 140 146 154 203 206 225 242 244 252 301 306 313 320 322 364 406 436 440 441 455 461 523 523 534 535 552 564 605 610 611 630 654 662')
    fibers(A4,4);fibers(A5,5);fibers(A6,6)
    C4=Counter({(0,0,0):2})
    for u in array('120 155 312 262 345 231 214 024 306 146 243 114 351'):
        C4[u]+=1;C4[neg(u)]+=1
    fibers(C4,4)
    A7=Counter((a,b,2*b%7) for a,b in product(range(7),repeat=2))
    fibers(A7,7)
    print('signed mass 13-6; indices 4,5,6,7 and central index 4 OK')

def clique9():
    adj=[0]*len(P)
    for i,x in enumerate(P):
        for j in range(i):
            y=P[j];z=tuple(a-b for a,b in zip(x,y))
            if sum(dot(v,z)%7==0 for v in V)==1:
                adj[i]|=1<<j;adj[j]|=1<<i
    best=[0];nodes=0;curr=[0]
    def expand(cand):
        nonlocal best,nodes
        nodes+=1;vs=[];cols=[];rem=cand;c=0
        while rem:
            c+=1;allowed=rem
            while allowed:
                bit=allowed&-allowed;i=bit.bit_length()-1
                vs.append(i);cols.append(c);rem^=bit;allowed&=~(bit|adj[i])
        for i,col in zip(reversed(vs),reversed(cols)):
            if len(curr)+col<=len(best):return
            curr.append(i);nxt=cand&adj[i]
            if nxt:expand(nxt)
            elif len(curr)>len(best):best=curr[:]
            curr.pop();cand&=~(1<<i)
    expand(adj[0]);assert len(best)==9
    assert all(adj[i]>>j&1 for i,j in combinations(best,2))
    print('type-one clique max',len(best),'nodes',nodes,'witness',[P[i] for i in best])

def central3():
    C=[];by=[[] for _ in V]
    for x in P:
        if x>=neg(x):continue
        a=[dot(v,x)%7 for v in V];a=[min(t,7-t) for t in a]
        mask=sum((t==0)<<i for i,t in enumerate(a));assert mask
        j=len(C);C.append((x,mask,a))
        for i in range(len(V)):
            if mask>>i&1:by[i].append(j)
    count=[[0]*4 for _ in V];nodes=0
    def allowed(j,used):
        x,mask,a=C[j]
        return not(mask&used) and all(t==0 or count[i][t]<3 for i,t in enumerate(a))
    def dfs(used,n):
        nonlocal nodes
        nodes+=1;z=13-used.bit_count();left=10-n
        if z<left or z>4*left:return False
        if not z:return left==0
        opts=min(([j for j in by[i] if allowed(j,used)] for i in range(13) if not used>>i&1),key=len)
        for j in opts:
            x,mask,a=C[j]
            for i,t in enumerate(a):count[i][t]+=1
            if dfs(used|mask,n+1):return True
            for i,t in enumerate(a):count[i][t]-=1
        return False
    assert not dfs(0,0)
    print('central index 3 impossible; nodes',nodes)

def partition_masks():
    M={1<<i for i in range(13)}
    for a,b in combinations(V,2):
        h=(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
        M.add(sum((dot(v,h)==0)<<i for i,v in enumerate(V)))
    for x in P[1:]:
        mask=sum((dot(v,x)%7==0)<<i for i,v in enumerate(V))
        assert mask in M
    @lru_cache(None)
    def dp(mask):
        if not mask:return 0
        j=mask&-mask
        return 1+min(dp(mask^m) for m in M if m&j and m&mask==m)
    J=set()
    for m in M:
        t=m
        while t:J.add(t);t=(t-1)&m
    hist=Counter(dp(S^j) for j in J)
    assert hist=={4:3,5:106,6:31}
    print('exact complement kernel partitions',dict(hist))

if __name__=='__main__':
    check_certificates();clique9();central3();partition_masks()
