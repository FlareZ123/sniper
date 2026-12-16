"""Finite simple-five small-factor cases; exact final partition checks."""
from collections import Counter,defaultdict
from math import gcd
from random import Random
from carousel_small_prime_lift50 import W,check,rep,lift,match
from carousel_five_base_cert50 import finite,angle,CERT
from carousel_terminal_three50 import pick_terminal_hold,terminal3,pair_alts,final_matching

def choose(m,old,b,terminal=False):
    F=check(m,old)
    for x in range(1,(m+1)//2):
        if b==11:
            if not 7*m<22*x<9*m:continue
        elif 25*x<7*m or 50*x>21*m:continue
        u=b*x%m;A={rep(u,m),rep(2*u,m)}
        if not A<=F:continue
        for v in sorted(F-A):
            if rep(2*v,m) not in F-A:continue
            if terminal:
                try:H=pick_terminal_hold(m,b,b,v)
                except StopIteration:continue
            else:H=None
            yield u,v,H

def small_match(lists,r,N,rng):
    t=len(lists[0]);last=lists[-1]
    def forced(d):return 1 if d%3==0 else -1
    for _ in range(200):
        rows=[rng.sample(L,t) for L in lists[:-1]]
        P=[sum(L[i] for L in rows)%r for i in range(t)]
        cov=[any(L[i]%3==N%3 for L in rows) for i in range(t)]
        F=[sum(forced(L[i]) for L in rows) for i in range(t)]
        owner=[None]*t
        def aug(i,seen):
            for j,d in enumerate(last):
                if j in seen or (P[i]+d)%r==0:continue
                if not cov[i] and d%3!=N%3 and (F[i]+forced(d))%3==0:continue
                seen.add(j)
                if owner[j] is None or aug(owner[j],seen):owner[j]=i;return True
            return False
        if all(aug(i,set()) for i in range(t)):
            A=[None]*t
            for j,i in enumerate(owner):A[i]=last[j]
            return list(map(list,zip(*(rows+[A]))))
    raise ValueError('finite copy matching')

def step(m,old,b,u,v,held,next_b=None,seed=0):
    rng=Random(seed);N=m*b;h=(b-1)//2;x=u*pow(b,-1,m)%m;terminal=held is not None
    if not terminal:
        H=set()
        for z in range(v,N,m):
            if gcd(z,N)==1 and angle(N,z,next_b,'full'):
                H={rep(z,N),rep(2*z,N)};break
        assert H;held=H
    rows=defaultdict(list)
    for d in range(1,(N+1)//2):rows[d%m].append(d)
    p=1 if b==11 else (b+1)//4;choices=[]
    for j in range(1,h):
        a=(-m*j+b*x)%N;c=(-m*j-b*x)%N
        choices.append((a if 1<=a<=N//2 else None,c if 1<=c<=N//2 else None))
    forced=sum(c is None for a,c in choices);assert forced<=p<=sum(a is not None for a,c in choices)
    fill=[];more=p-forced
    for a,c in choices:
        if c is None:fill.append(a)
        elif a is not None and more:fill.append(a);more-=1
        else:fill.append(c)
    fill += [m+b*x,m*h-b*x];assert all(1<=d<=N//2 for d in fill)
    pool=defaultdict(list)
    for d in rows[0]+fill:pool[d%b].append(d)
    B=[pool[y].pop() for y in W(b,m)];assert gcd(sum(B),N)==b
    for d in B:rows[d%m].remove(d)
    S={b*j%m for j in range(1,(m+1)//2)};c=2*u%m
    if c*pow(2,-1,m)%m in S:c=-c%m
    P=W(m,c);out=[None]*m;j0=P.index(c);slots=defaultdict(list)
    for j,y in enumerate(P):
        if j!=j0:slots[y].append(j)
    if terminal:
        d=next(d for y in range(1,m) if y not in S and y not in (u,-u%m) for d in rows[y] if d not in held and d%3==N%3)
        j=slots[d%m].pop();out[j]=d;rows[d%m].remove(d)
    for y in range(1,m):
        pool=rows[y];allowed=[d for d in pool if d not in held]
        if y==c:
            a,z=pair_alts(allowed,1,b)[0];allowed.remove(a);allowed.remove(z)
        mandatory=[d for d in allowed if d%b==0];extra=len(slots[y])-len(mandatory);assert extra>=0
        for d in mandatory:allowed.remove(d)
        rng.shuffle(allowed);allowed.sort(key=lambda d:terminal and d%3==N%3)
        vals=mandatory+allowed[:extra];assert len(vals)==len(slots[y])
        for j,d in zip(slots[y],vals):out[j]=d;pool.remove(d)
    d=a if (sum(d for d in out if d is not None)+a)%b else z;out[j0]=d;rows[d%m].remove(d)
    new=[B,out]
    for B0 in old:
        for sign in (1,-1):
            lists=[rows[sign*a%m] for a in B0]
            new.extend(small_match(lists,b,N,rng) if terminal else match(lists,b,1))
    assert held<=check(N,new);return new

def find_case(qs):
    q=qs[0];m=5*q;oldsets=CERT[q];b=qs[1]
    for j,old in enumerate(oldsets):
        for i,(u,v,H) in enumerate(choose(m,old,b,len(qs)==2)):
            try:
                A=step(m,old,b,u,v,H,None if len(qs)==2 else qs[2]);M=m*b
                if len(qs)==2:return terminal3(M,A),(j,i)
                path=[j,i]
                for k,c in enumerate(qs[2:],2):
                    for l,(u,v,H) in enumerate(choose(M,A,c,k==len(qs)-1)):
                        try:
                            B=step(M,A,c,u,v,H,None if k==len(qs)-1 else qs[k+1]);
                            if k==len(qs)-1:T=terminal3(M*c,B)
                            A=B;M*=c;path.append(l);break
                        except (ValueError,AssertionError,IndexError,StopIteration):pass
                    else:raise ValueError('no continuation')
                return T,tuple(path)
            except (ValueError,AssertionError,IndexError,StopIteration):pass
    raise ValueError(('no finite case',qs))

if __name__=='__main__':
    from itertools import combinations
    from math import prod
    for k in (2,3,4):
        for qs in combinations((7,11,13,17),k):
            T,path=find_case(qs);check(15*prod(qs),T);print('PASS',qs,path,len(T),flush=True)
