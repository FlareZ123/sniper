#!/usr/bin/env python3
"""Independent literal test of directed product hulls and cross-gauge transfer."""
from collections import defaultdict
from itertools import permutations
from random import Random
D=1<<18
K=1<<80

def hull(points,upper):
    p=sorted(set((-x,-y) if upper else (x,y) for x,y in points))
    a=[]
    for x,y in p:
        if a and a[-1][1]<=y: continue
        while len(a)>1:
            (u,v),(w,z)=a[-2:]
            if (w-u)*(y-z)>(z-v)*(x-w):break
            a.pop()
        a.append((x,y))
    return [(-x,-y) for x,y in a] if upper else a

def test(n,t,L,seed):
    rng=Random(seed);G=n-L
    Q=list(permutations(range(n),t)); idx={q:i for i,q in enumerate(Q)}
    def mask(q):return sum(1<<j for j,y in enumerate(q) if y<L)
    S=[mask(q) for q in Q]; masks=sorted(set(S)); bits=1<<(t-1)
    factors=[]
    for z in range(3):
        vf={};wf={}
        for s in masks:
            b=s.bit_count()
            for v in permutations(range(L),b):vf[s,v]=rng.randrange(1,25)
            for w in permutations(range(G),t-b):wf[s,w]=rng.randrange(1,25)
        factors.append((vf,wf))
    def local(q):return tuple(y for y in q if y<L),tuple(y-L for y in q if y>=L)
    loc=[local(q) for q in Q]
    W=[[v[s,a]*w[s,b] for s,(a,b) in zip(S,loc)] for v,w in factors]
    edges=[]; prefix=[]
    for q in Q:
        occupied=set(q); holes=[y for y in range(n) if y not in occupied]
        e=[]
        for a in range(n):
            hs=[y for y in holes if y<=a]
            if hs:e.append(idx[q[1:]+(hs[-1],)])
        edges.append(e)
        occupied=set(); p=1
        for y in q:
            p*=next((z for z in range(y+1,n) if z not in occupied),n)-y
            occupied.add(y)
        prefix.append(p)
    assert sum(prefix)==(n-t+1)*(n+1)**(t-1)
    checks=[0,0]
    for upper in (False,True):
        def rnd(x,y):return (x+(y-1 if upper else 0))//y
        def extreme(a):return (max if upper else min)(a)
        cache={}
        for j,(dv,dw) in enumerate(factors):
          for i,(lv,lw) in enumerate(factors):
           for k,(hv,hw) in enumerate(factors):
            X=defaultdict(set);Y=defaultdict(set)
            for s in masks:
                b=s.bit_count();sl=(s>>1)|bits;sh=s>>1
                for v in permutations(range(L),b):
                    surv=v[1:] if s&1 else v
                    h=[y for y in range(L) if y not in v]
                    A=sum((z-y)*lv.get((sl,surv+(y,)),0) for y,z in zip(h,h[1:]+[L]))
                    Z=lv.get((sl,surv+(h[-1],)),0) if h else 0
                    F=hv.get((sh,surv),0)
                    for r in range(G+1):
                        X[s,r].add((rnd(D*(A+r*Z),dv[s,v]),rnd(D*F,dv[s,v])))
                for w in permutations(range(G),t-b):
                    surv=w if s&1 else w[1:]
                    h=[y for y in range(G) if y not in w];r=h[0] if h else G
                    U=lw.get((sl,surv),0)
                    B=sum((z-y)*hw.get((sh,surv+(y,)),0) for y,z in zip(h,h[1:]+[G]))
                    Y[s,r].add((rnd(D*U,dw[s,w]),rnd(D*B,dw[s,w])))
            for s in masks:
                z=[]
                for r in range(G+1):
                    if not Y[s,r]:continue
                    for a,b in hull(X[s,r],upper):
                        for c,d in hull(Y[s,r],upper):z.append((rnd(a*c,D),rnd(b*d,D)))
                cache[j,i,k,s]=hull(z,upper)
        u=[{s:rnd(K,(min if upper else max)(w[q] for q in range(len(Q)) if S[q]==s)) for s in masks} for w in W]
        exact=[1]*len(Q);scale=K
        for h in range(7):
            next_u=[{} for _ in W]
            for j in range(len(W)):
                for s in masks:
                    sl=(s>>1)|bits;sh=s>>1
                    candidates=[]
                    for i in range(len(W)):
                        for k in range(len(W)):
                            a,b=u[i].get(sl,0),u[k].get(sh,0)
                            candidates.append(extreme(x*a+y*b for x,y in cache[j,i,k,s]))
                    next_u[j][s]=(min if upper else max)(candidates)
            count=0;truth=0
            for q,s in enumerate(S):
                p=(min if upper else max)(W[j][q]*u[j][s] for j in range(len(W)))
                assert p>=exact[q]*scale if upper else p<=exact[q]*scale
                count+=prefix[q]*p;truth+=prefix[q]*exact[q]*scale
                row=sum((min if upper else max)(W[j][a]*u[j][S[a]] for j in range(len(W))) for a in edges[q])
                for j in range(len(W)):
                    p=W[j][q]*next_u[j][s]
                    assert p>=D*row if upper else p<=D*row
                    checks[upper]+=1
            assert count>=truth if upper else count<=truth
            exact=[sum(exact[a] for a in e) for e in edges];u=next_u;scale*=D
    return len(Q),*checks

if __name__=='__main__':
    a=b=c=configs=0
    for n in range(3,8):
        for t in range(1,min(n,5)):
            for L in range(1,n):
                q,l,u=test(n,t,L,20261215+100*n+10*t+L)
                a+=q;b+=l;c+=u;configs+=1
        print(n,configs,a,b,c,flush=True)
    print('PASS',configs,'literal queues',a,'lower',b,'upper',c,flush=True)
