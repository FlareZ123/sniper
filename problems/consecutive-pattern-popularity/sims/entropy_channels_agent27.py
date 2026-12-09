#!/usr/bin/env python3
"""Direct replay of the rigid-channel lemma on mixed blocks."""
from collections import defaultdict,deque
from itertools import permutations
from random import Random
from zero_radius_entropy_agent27 import rank

def rows(ps,d):
    n=len(ps)+d;R=[0]*n
    for k,p in enumerate(ps):
        for i in range(d+1):
            for j in range(i+1,d+1):
                u,v=(k+i,k+j) if p[i]<p[j] else (k+j,k+i);R[u]|=1<<v
    return R

def closure(R):
    R=list(R)
    for k in range(len(R)):
        for i in range(len(R)):
            if R[i]>>k&1:R[i]|=R[k]
    return R

def type_of(ps,d):
    t=len(ps);R=closure(rows(ps,d));B=list(range(d))+list(range(t,t+d))
    return rank(ps[0][:-1]),rank(ps[-1][1:]),tuple(sum(1<<j for j,v in enumerate(B) if R[u]>>v&1) for u in B)

def channels(ps,d):
    t=len(ps);R=closure(rows(ps,d));Q=[0]*t
    for i,r in enumerate(rows(ps,d)):
        for j in range(t+d):
            if r>>j&1:Q[i%t]|=1<<(j%t)
    Q=closure(Q);a,b,M=type_of(ps,d);assert a==b
    E=defaultdict(list)
    for u,r in enumerate(M):
        for v in range(2*d):
            if r>>v&1:E[u%d].append((v%d,v//d-u//d))
    def walk(a,b,nonempty):
        if a==b and not nonempty:return ()
        todo=deque((v,(delta,)) for v,delta in E[a]);seen=set()
        while todo:
            v,P=todo.popleft()
            if v==b:return P
            if v in seen:continue
            seen.add(v)
            for z,delta in E[v]:todo.append((z,P+(delta,)))
        return None
    B=list(range(d))+list(range(t,t+d));out=[]
    for x in range(t):
        if not(Q[x]>>x&1):out.append(None);continue
        if x<d:
            z=walk(x,x,True);assert z is not None
            c=(x,x,True)
        else:
            c=None
            for u,uu in enumerate(B):
                if not(R[uu]>>x&1):continue
                for v,vv in enumerate(B):
                    if not(R[x]>>vv&1):continue
                    z=walk(v%d,u%d,False)
                    if z is not None:c=(u,v,False);break
                if c:break
            assert c is not None
        u,v,empty=c;h=v//d-u//d+sum(z);assert h!=0 and abs(h)<=d+1
        out.append((c,h))
    return out

def run():
    rng=Random(27);checks=0;varied=0;comparisons=0
    for d in (2,3):
        P=list(permutations(range(1,d+2)));by=defaultdict(list)
        for p in P:by[rank(p[:-1])].append(p)
        groups=defaultdict(list)
        for trial in range(5000):
            p=rng.choice(P);ps=[p]
            for _ in range(rng.randrange(d,5*d)-1):ps.append(rng.choice(by[rank(ps[-1][1:])]))
            typ=type_of(ps,d)
            if typ[0]==typ[1]:groups[typ].append(ps)
        for typ,words in groups.items():
            if len(words)<2:continue
            blocks=[rng.choice(words) for _ in range(2*(d+3)+12)];offs=[0];full=[]
            for p in blocks:full+=p;offs.append(len(full))
            R=closure(rows(full,d));CH=defaultdict(list)
            for j,p in enumerate(blocks):
                if j<d+3 or j>=len(blocks)-d-3:continue
                for i,c in enumerate(channels(p,d)):
                    if c is not None:
                        ch,h=c;CH[ch,h,j%abs(h)].append((j,offs[j]+i))
            for (ch,h,_),vs in CH.items():
                for j,u in vs:
                    for k,v in vs:
                        if (k-j)*h>0:
                            assert R[u]>>v&1,(typ,ch,h,j,k,u,v);comparisons+=1
            checks+=1;varied+=len({len(p) for p in blocks})>1
    print('channel lemma:',checks,'mixed-type trials,',varied,'with unequal lengths,',comparisons,'exact cross-child comparisons')
if __name__=='__main__':run()
