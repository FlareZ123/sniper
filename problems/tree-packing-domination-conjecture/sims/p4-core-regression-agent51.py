#!/usr/bin/env python3
"""Integer regression for p=4 structural core bound."""
from functools import lru_cache
from random import Random

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in shapes(s))
    out=[]
    def rec(rem,i,kids):
        if rem==0:out.append(tuple(kids));return
        for j in range(i,len(opts)):
            sz,t=opts[j]
            if sz>rem:break
            rec(rem-sz,j,kids+[t])
    rec(n-1,0,[])
    return tuple(out)

def path(n):
    t=()
    for _ in range(1,n):t=(t,)
    return t

def random_tree(n,rng):
    ch=[[] for _ in range(n)]
    for i in range(1,n):ch[rng.randrange(i)].append(i)
    def f(i):return tuple(f(j) for j in ch[i])
    return f(0)

@lru_cache(None)
def data(t,d):
    Q=d-1;children=[data(v,d) for v in t];n=1+sum(v[0] for v in children)
    kap=0 if t==path(Q) else 1+sum(v[2] for v in children)
    if not children:return n,(1,None)+(0,)*Q,kap
    if all(not v for v in t):return n,(1,1)+(0,)*Q,kap
    sums=[sum(v[1][r] for v in children) for r in range(2,Q+2)]
    R=1+sums[0];P=sums[1]+min(v[1][0]-v[1][3] for v in children)
    z=sums[2]+min(v[1][1]-v[1][4] for v in children if v[1][1] is not None)
    c=(R,P,sums[1],sums[2])+tuple(min(sums[r],z) for r in range(3,Q))+(z,)
    assert len(c)==Q+2
    return n,c,kap

def phi(m):
    Q=len(m)-2;d=Q+1;R,P=m[:2]
    return max(R-1,R+P-2,*[R+P+sum(m[d-h+2:])-h-1 for h in range(2,d+1)])

def transition(m):
    Q=len(m)-2;d=Q+1;R,P,H1=m[:3]
    t=max(0,max(sum(m[d-h+2:])-h+2 for h in range(2,d-1)))
    r=list(m);l=t
    for j in range(Q+1,3,-1):
        z=min(l,r[j]);l-=z;r[j]-=z
    assert l==0 and m[-1]<=t<=sum(m[4:])
    a=(P,t,R,m[2],m[3],*r[4:Q+1]);b=(0,0,R,m[2]+P,m[3]+t,*r[4:Q+1])
    assert sum(a)==sum(b)==Q and len(a)==len(b)==len(m)
    M=phi(m)-R+1
    assert M==max(0,P-1,P+t-2)
    assert phi(a)==max(P-1,P+t-2,-R-H1)
    assert phi(b)==max(-1,-R-P-H1)
    s=M-phi(a)
    assert s==int(P==0 and t<=1 and R+H1>0)
    return a,b,s,t

def compositions(n,k):
    if k==1:yield (n,);return
    for x in range(n+1):
        for a in compositions(n-x,k-1):yield (x,*a)

def check_states(d,exhaustive):
    Q=d-1;L=Q+16
    roots=[(0,0,*[sum(abs(i-j)+1==r for j in range(Q)) for r in range(1,Q+1)]) for i in range(Q)]
    roots.append((0,0,0,0,Q,*[0]*(Q-3)))
    queue=list(set(roots));seen=set(queue);sides=set()
    for m in queue:
        a,b,s,t=transition(m)
        if phi(b)==0:
            assert b[:4]==(0,0,0,0) and b[4]>=3
            assert all(sum(b[d-h+2:])<=h-1 for h in range(2,d-2))
            sides.add(b)
        for v in (a,b):
            if v not in seen:seen.add(v);queue.append(v)
    count=0
    for m in compositions(Q,Q+2) if exhaustive else seen:
        cur=m
        for i in range(L):
            a,b,s,t=transition(cur)
            if s:break
            cur=a
        else:raise AssertionError(('long zero a run',d,m))
        count+=1
    if d>=5:
        m=(0,1,0,0,0,Q-1)+(0,)*(Q-4)
        for j in range(Q-1):
            a,b,s,t=transition(m)
            assert phi(b)==-1
            assert m[0]+m[1]-phi(m)+j<=Q-1
            assert s==int(j==Q-2)
            m=a
    return seen,sides,count

def check_tree(t,d,states,sides):
    Q=d-1;L=Q+16;K=4*L+3*Q+2
    n,c,kap=data(t,d)
    assert n-Q*c[4]>=0
    assert (n-Q*c[4]==0)==(t==path(Q))
    for m in states:
        if m[1] and c[1] is None:continue
        s=n+phi(m)-sum(a*v for a,v in zip(m,c) if a)
        assert s>=0 and kap<=K*(s+1),(d,n,m,c,kap,s)
        if m in sides:assert (s==0)==(t==path(Q))
    return n

if __name__=='__main__':
    rng=Random(510404)
    for d in range(4,11):
        states,sides,count=check_states(d,d<=8)
        trees=[*(t for n in range(1,11) for t in shapes(n)),*(random_tree(rng.randrange(1,502),rng) for _ in range(200)),path(d-1)]
        for t in trees:check_tree(t,d,states,sides)
        print('d',d,'checked phase starts',count,'reachable',len(states),'side states',len(sides),'trees',len(trees),'PASS',flush=True)
