#!/usr/bin/env python3
"""Exact signed-count diagnostic for post-half-band theorem (not the proof).
Each successful recipe is checked for integer balance and last-exit reachability.
Independent seed-weight classification at the unique dominant root.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from random import Random
import argparse

F=lambda s:2*s-3 if s<=1 else s//2-s%2
def good(t):return t in (0,2) or t>=4

def arms(n,r):
    N=2*n+1
    return [r]+[(r+i)%N for i in range(1,n+1)], [r]+[(r-i)%N for i in range(1,n+1)]
def residue(c,n,r):
    a,b=arms(n,r)
    return ((-1)**n*c[r]+sum((-1)**(n-i)*(c[a[i]]+c[b[i]]) for i in range(1,n+1)))%3

def penalty(c,a):return sum(((1<<i)-1)*c[v] for i,v in enumerate(a[1:-1],1))
def add(E,u,v,k):
    assert k>=0
    if k:E[u,v]+=k

def inward(c,a,E):
    d=0;active=False
    for i in range(len(a)-1,0,-1):
        u,v=a[i],a[i-1]
        if not active and c[u]==0:continue
        active=True;s=c[u]+d;d=F(s)
        p,q=2*s-d,s-2*d
        assert p%3==q%3==0 and p>=3 and q>=0
        add(E,u,v,p//3);add(E,v,u,q//3)
    return -d

def outward(c,a,z,E):
    for i in range(len(a)-1,0,-1):
        q=max(0,(2-z)//2);p=z+2*q
        assert p>=1 and q>=0
        add(E,a[i-1],a[i],p);add(E,a[i],a[i-1],q)
        cost=2*p-q;z=cost-c[a[i-1]]
    return cost

def audit(c,E,expected):
    bal=c[:];active=set(i for i,v in enumerate(c) if v)
    for (u,v),k in E.items():
        assert (u-v)%len(c) in (1,len(c)-1) and k>0
        bal[u]-=2*k;bal[v]+=k;active.update((u,v))
    assert bal==expected,(c,E,bal,expected)
    seen={i for i,v in enumerate(bal) if v}
    while True:
        new=seen|{u for (u,v),k in E.items() if v in seen}
        if new==seen:break
        seen=new
    assert active<=seen,(active-seen,c,E,bal)
    support=list(i for i,v in enumerate(bal) if v)
    assert len(support) in (1,2)
    if len(support)==1:assert bal[support[0]]%3
    else:
        u,v=support;assert (u-v)%len(c) in (1,len(c)-1) and (bal[u]-bal[v])%3

def pair(c,a,b,u,v,mode):
    E=defaultdict(int);r=a[0]
    if mode in (0,1):ka=outward(c,a,u-c[a[-1]],E)
    else:
        assert u==c[a[-1]];ka=inward(c,a[:-1],E)
    if mode in (0,2):kb=outward(c,b,v-c[b[-1]],E)
    else:
        assert v==c[b[-1]];kb=inward(c,b[:-1],E)
    rem=c[r]-ka-kb
    assert rem%3==0 and (u-v)%3
    if rem<0:return False
    p=a if mode in (0,1) else b
    add(E,r,p[1],2*(rem//3));add(E,p[1],r,rem//3)
    dest=[0]*len(c);dest[a[-1]]=u;dest[b[-1]]=v
    audit(c,E,dest);return True

@lru_cache(None)
def tip_prefix(a,b,s):
    if good(a) and good(b) and s:return ()
    for k,cond,new in ((0,a>=2,(a-2,b+1,(s-1)%3)),(1,b>=2,(a+1,b-2,(s-1)%3)),
                       (2,a>=4,(a-3,b,s)),(3,b>=4,(a,b-3,s))):
        if cond:
            p=tip_prefix(*new)
            if p is not None:return (k,)+p
    return None

def legal(c,u,v):
    assert c[u]>=2 and (u-v)%len(c) in (1,len(c)-1)
    c[u]-=2;c[v]+=1

def witness(c,n):
    N=len(c);cap=(sum(c)+3*N-6)//2
    choices=[]
    for r,x in enumerate(c):
        if x<4:continue
        a,b=arms(n,r)
        if max(sum(c[v] for v in a[1:]),sum(c[v] for v in b[1:]))<=cap:choices.append((x,r,a,b))
    assert choices
    x,r,a,b=max(choices);s=residue(c,n,r)
    if c[a[-1]]<c[b[-1]]:a,b=b,a
    t,u=c[a[-1]],c[b[-1]];assert max(t,u)<=x
    if t>=10:
        pref=next((tuple([0]*k) for k in range(4) if good(t-2*k) and good(u+k) and (s-k)%3),None)
        assert pref is not None
    else:pref=tip_prefix(t,u,s)
    if pref is not None:
        cc=c[:]
        for k in pref:
            if k<2:
                p,q=(a,b) if k==0 else (b,a);legal(cc,p[-1],q[-1])
            else:
                p=a if k==2 else b;legal(cc,p[-1],p[-2]);legal(cc,p[-1],p[-2]);legal(cc,p[-2],p[-1])
        E=defaultdict(int);v=x-inward(cc,a,E)-inward(cc,b,E)
        assert v>0 and v%3,(c,cc,n,r,t,u,s,v,pref)
        dest=[0]*N;dest[r]=v;audit(cc,E,dest)
        return 'large-good' if t>=10 else 'small-good'
    key=t,u,s
    if key==(1,1,2):
        E=defaultdict(int);R=outward(c,a,1,E);add(E,a[-1],b[-1],1)
        cc=c[:];cc[b[-1]]+=1;D=inward(cc,b,E);v=x-R-D
        assert v>0 and v%3
        dest=[0]*N;dest[r]=v;audit(c,E,dest);return 'sweep'
    cheap={(1,0,0):(2,1,0),(1,0,2):(2,0,1),(1,1,0):(2,1,1),(2,0,0):(2,1,2),
           (2,1,1):(3,1,1),(2,2,0):(1,2,1),(3,0,0):(2,1,0),(3,0,1):(1,0,1),
           (3,0,2):(2,0,1),(3,1,2):(3,2,2),(3,3,2):(2,3,1),(4,1,1):(3,1,1),
           (5,0,0):(2,1,0)}
    if key in cheap:
        assert pair(c,a,b,*cheap[key]),(key,c,r)
        return 'cheap'
    if key in ((0,0,0),(1,1,1)):
        if penalty(c,a)<penalty(c,b):a,b=b,a
        if key==(0,0,0):return 'empty-both' if pair(c,a,b,2,1,0) else None
        if pair(c,a,b,3,1,1) or pair(c,a,b,1,3,2):return 'double-one'
        return None
    assert key==(1,0,1),key
    return 'single-zero' if pair(c,a,b,1,0,1) or pair(c,a,b,1,3,2) else None

def classify(c,n,j):
    A=1<<(n-1);r=max(range(len(c)),key=c.__getitem__);U=sum(c)
    if 2*c[r]<=U:return None
    a,b=arms(n,r);V=c[r]+sum((1<<i)*(c[a[i]]+c[b[i]]) for i in range(1,n+1))
    if V<=6*A-3 and V%3==0:return 'pure'
    for tag,verts in [('four',[a[-2],a[-1],b[-1],b[-2]]),('two',[a[-1],b[-2]]),('two',[b[-1],a[-2]])]:
        if any(c[v]!=1 for v in verts):continue
        W=V-sum((1<<min((v-r)%len(c),(r-v)%len(c))) for v in verts)
        if W<=5*A-6 and (W-(5*A-6))%3==0 and (tag=='four' or j>=2):return tag
    return None

def splitmass(rng,M,k):
    if k==1:return [M]
    cuts=[-1]+sorted(rng.sample(range(M+k-1),k-1))+[M+k-1]
    return [cuts[i+1]-cuts[i]-1 for i in range(k)]

def seed_desc(rng,n,j,tag):
    A=1<<(n-1);N=2*n+1;r=rng.randrange(N);a,b=arms(n,r);c=[0]*N
    if tag=='pure':e=A+j-1
    elif tag=='four':
        e=j
        for v in (a[-2],a[-1],b[-1],b[-2]):c[v]=1
    else:
        e=j-2;assert e>=0
        if rng.randrange(2):a,b=b,a
        c[a[-1]]=c[b[-2]]=1
    rem=e
    for i in range(n,0,-1):
        cost=(1<<i)-1
        if cost>rem:continue
        for v in (a[i],b[i]):
            k=rng.randrange(rem//cost+1);c[v]+=k;rem-=k*cost
    c[a[1]]+=rem%3
    c[r]=5*A-2-j-sum(c)
    assert c[r]>0
    return c

def gen(rng,n,j,k):
    A=1<<(n-1);N=2*n+1;U=5*A-2-j;r=rng.randrange(N);a,b=arms(n,r)
    mode=k%10
    if mode<3:
        tag=['pure','four','two'][mode];return seed_desc(rng,n,j,tag if j>=2 or tag!='two' else 'four')
    if mode<6:
        tag=rng.choice(['pure','four']+(['two'] if j>=2 else []));c=seed_desc(rng,n,j,tag)
        for _ in range(1+rng.randrange(4)):
            u=rng.choice([i for i,v in enumerate(c) if v]);v=rng.randrange(N);m=rng.randint(1,min(c[u],max(1,A//64)));c[u]-=m;c[v]+=m
        return c
    if mode==6:
        verts=rng.sample(range(N),rng.randint(2,min(N,7)));c=[0]*N
        for v,m in zip(verts,splitmass(rng,U,len(verts))):c[v]=m
        return c
    if mode==7:return splitmass(rng,U,N)
    if mode==8:
        c=[0]*N;t,u=rng.choice([(0,0),(1,1),(1,0),(2,1),(3,3),(10,9)])
        c[a[-1]]=t;c[b[-1]]=u
        x=rng.randint(max(t,u,4),U-t-u);c[r]=x
        m=U-x-t-u;q=rng.randrange(m+1)
        for path,total in ((a,q),(b,m-q)):
            verts=rng.sample(path[1:-1],rng.randint(1,min(4,n-1)))
            for v,z in zip(verts,splitmass(rng,total,len(verts))):c[v]=z
        return c
    c=[0]*N;c[a[-1]],c[b[-1]]=rng.choice([(1,0),(0,1),(1,1),(0,0)])
    m=U-sum(c);q=rng.randrange(m+1);c[r]=q;c[a[1]]=m-q
    for _ in range(3):
        u=rng.choice([i for i,v in enumerate(c) if v]);v=rng.randrange(N);z=rng.randint(0,min(c[u],A));c[u]-=z;c[v]+=z
    return c

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=3000);ap.add_argument('--max-n',type=int,default=18);args=ap.parse_args()
    rng=Random(331202);C=Counter();O=Counter()
    for n in range(8,args.max_n+1):
        A=1<<(n-1)
        for k in range(args.trials):
            j=[0,1,2,A//3,A//3-1,rng.randrange(A//3+1)][k%6]
            c=gen(rng,n,j,k);assert sum(c)==5*A-2-j
            w=witness(c,n);o=classify(c,n,j)
            assert (w is None)==(o is not None),(n,j,c,w,o)
            C[w or 'obstruction']+=1
            if o:O[o]+=1
    print('post-half signed-balance diagnostic',sum(C.values()),dict(C),dict(O),'PASS')
if __name__=='__main__':main()
