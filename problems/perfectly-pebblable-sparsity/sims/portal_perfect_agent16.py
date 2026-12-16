"""Constructive exact clearing for portal/path-power perfectly pebblable graphs.

Graph: k groups, p gateways per group; all gateways form a clique.
Each group's s private vertices induce P_s^R and are complete to its own gateways.
The theorem uses p=20, R=11 (or larger).
Every configuration of mass N+1 is cleared by explicit legal moves.
"""
from random import Random
from itertools import chain
import argparse


def solve(k,s,c,p=20,R=11,audit=False):
    n=k*(p+s)
    assert k>=1 and s>=1 and p>=20 and R>=11
    assert len(c)==n and sum(c)==n+1 and min(c)>=0
    c=list(c)
    group=lambda v:v//(p+s)
    portal=lambda v:v%(p+s)<p
    P=[list(range(i*(p+s),i*(p+s)+p)) for i in range(k)]
    X=[list(range(i*(p+s)+p,(i+1)*(p+s))) for i in range(k)]
    gateways=list(chain.from_iterable(P))
    def adjacent(v,w):
        if v==w:return False
        if portal(v) and portal(w):return True
        if group(v)!=group(w):return False
        if portal(v) or portal(w):return True
        return abs(v-w)<=R
    moves=0
    trace=[] if audit else None
    def move(v,w):
        nonlocal moves
        assert adjacent(v,w) and c[v]>=2,(v,w,c[v],c[w])
        c[v]-=2;c[w]+=1;moves+=1
        if trace is not None:trace.append((v,w))
    def many(v,w,t):
        for _ in range(t):move(v,w)
    # Choose a hub guaranteeing two pebbles after the normalization.
    h=next((v for v in gateways if c[v]>=2),None)
    pairs=[sum(c[v]//2 for v in xs) for xs in X]
    if h is None:
        for i in range(k):
            if pairs[i] and any(c[g] for g in P[i]):
                h=next(g for g in P[i] if c[g]);break
            if pairs[i]>=2:
                h=P[i][0];break
    assert h is not None,'hole/excess contradiction'
    j=group(h)
    L=0;P1=sum(pairs);P2=0
    lflags=[0]*k
    for i in range(k):
        if i==j:g=h
        elif pairs[i]%2:
            g=next((v for v in P[i] if c[v]%2),None)
            if g is None:
                g=P[i][0];L+=1;lflags[i]=1
        else:g=P[i][0]
        for v in X[i]:many(v,g,c[v]//2)
    for g in gateways:
        if g!=h:
            t=c[g]//2;P2+=t;many(g,h,t)
    H=c[h]
    assert H>=2 and all(v==h or a<=1 for v,a in enumerate(c))
    d=sum(a==0 for v,a in enumerate(c) if v!=h)
    assert H+sum(a for v,a in enumerate(c) if v!=h)+P1+P2==n+1
    assert 4*H>=d+2-L
    paths=[];portals=[];e=b0=b1=0
    for i in range(k):
        ps=[]
        for v in X[i]:
            if not c[v]:continue
            if not ps or v-ps[-1][-1]>R:ps.append([v])
            else:ps[-1].append(v)
        gs=[g for g in P[i] if g!=h and c[g]]
        assert len(ps)-1<=sum(c[v]==0 for v in X[i])//R
        if lflags[i]:assert len(gs)==1
        if ps:
            e+=len(ps)-1
            b0+=len(gs)==0;b1+=len(gs)==1
        paths.append(ps);portals.append(gs)
    q=e+b0+b1;cost=2*e+4*b0+2*b1
    assert d-L>=R*e+(p-1)*b0+(p-2)*b1
    assert d-L>=4*cost+3*q
    assert H>=cost+2
    paid=0
    main=[]
    for i in range(k):
        ps=paths[i];gs=portals[i]
        if not ps:continue
        if len(gs)>=2:
            main.append([gs[0]]+ps[0]+[gs[1]])
            ps=ps[1:];g=gs[0]
        else:
            g=gs[0] if gs else next(v for v in P[i] if v!=h)
        for path in ps:
            assert all(c[v]==1 for v in path)
            t=2-c[g];assert t in (1,2)
            many(h,g,t);paid+=2*t
            prev=g
            for v in path:move(prev,v);prev=v
            move(prev,g)
            assert c[g]==1
    assert paid==cost and c[h]==H-cost and c[h]>=2
    used=set(chain.from_iterable(main))
    for g in gateways:
        if g!=h and c[g] and g not in used:main.append([g]);used.add(g)
    S=list(chain.from_iterable(main))
    assert len(S)==len(set(S)) and set(S)=={v for v,a in enumerate(c) if a and v!=h}
    if S:
        H2=c[h]
        prev=h
        for v in S:assert c[v]==1;move(prev,v);prev=v
        assert portal(prev)
        if H2==4:
            w=next(g for g in gateways if g not in (h,prev))
            assert c[w]==0 and c[h]==c[prev]==2
            move(prev,w);move(h,w);move(w,h)
        else:move(prev,h)
    else:assert c[h]>=4
    # Clear the single stack (1, 2 or >=4) using a triangle in the portal clique.
    assert sum(c)==c[h] and c[h]!=3 and c[h]>=1
    u,v=[g for g in gateways if g!=h][:2]
    while c[h]>=7:
        move(h,u);move(h,u);move(u,h)
    t=c[h]
    if t==2:move(h,u)
    elif t==4:move(h,u);move(h,u);move(u,v)
    elif t==5:move(h,u);move(h,u);move(u,h);move(h,u)
    elif t==6:move(h,u);move(h,u);move(u,v);move(h,v);move(v,u)
    else:assert t==1
    assert sum(c)==1 and moves==n
    return {'moves':moves,'bad0':b0,'bad1':b1,'extra_paths':e,'hub':H,'paid':cost,'trace':trace}


def tests(count):
    rng=Random(1612022026)
    seen=[0,0,0,0];total=0
    for z in range(count):
        k=rng.randint(1,12);s=rng.randint(1,100);n=k*(20+s)
        c=[0]*n
        mode=z%10
        if mode==0:
            c=[1]*n;c[rng.randrange(n)]+=1
        elif mode==1:c[rng.randrange(n)]=n+1
        elif mode in (2,3):
            for i in range(n):c[i]=rng.randrange(2)
            c[rng.randrange(n)]+=n+1-sum(c)
        elif mode in (4,5):
            # Very many holes at gateways and separated private support.
            for i in range(k):
                base=i*(20+s)
                for g in range(20):c[base+g]=int(rng.random()<.04)
                for x in range(s):c[base+20+x]=int(x%rng.choice([12,23,35])==0)
            for _ in range(n+1-sum(c)):c[rng.randrange(n)]+=1
        elif mode==6:
            c=[1]*n
            for i in range(k):
                base=i*(20+s)
                for g in range(20):c[base+g]=0
            c[rng.randrange(n)]+=n+1-sum(c)
        elif mode==7:
            # Scattered large piles with many parity-zero cells.
            for _ in range(n+1):c[rng.randrange(n)]+=1
        elif mode==8:
            c=[1]*n
            for _ in range(rng.randint(1,n//2)):
                u=rng.randrange(n);v=rng.randrange(n)
                if c[u]:c[u]-=1;c[v]+=1
            c[rng.randrange(n)]+=1
        else:
            support=rng.sample(range(n),rng.randint(1,max(1,n//3)))
            for _ in range(n+1):c[rng.choice(support)]+=1
        a=solve(k,s,c,audit=(z<10))
        total+=a['moves'];seen[0]+=a['bad0']>0;seen[1]+=a['bad1']>0
        seen[2]+=a['extra_paths']>0;seen[3]+=a['hub']-a['paid']==4
    print('PASS',count,'explicit legal clearing sequences,',total,'moves')
    print('Coverage: zero-gateway groups',seen[0],'; one-gateway groups',seen[1],'; extra paths',seen[2],'; hub=4 after paid',seen[3])
    # Explicit simultaneous linear/sublinear family: k=100,s=20k; all ones + one.
    k=100;s=20*k;n=k*(20+s);c=[1]*n;c[-1]+=1
    a=solve(k,s,c)
    print('PASS large family N=',n,'Delta=',40*k-1,'moves=',a['moves'])

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',type=int,default=20000)
    tests(ap.parse_args().tests)
