#!/usr/bin/env python3
"""Exact overlap certificate for periodic-slab equality."""
from functools import lru_cache
from importlib.util import spec_from_file_location,module_from_spec
from itertools import combinations,product
from pathlib import Path
def load(name):
    s=spec_from_file_location(name,Path(__file__).with_name(name+'.py'))
    m=module_from_spec(s);s.loader.exec_module(m);return m
three=load('slab-density-three-agent2')
other=load('slab-density-four-five-agent2')
def legal_states(a):
    states=[tuple(i for i in range(a) if k>>i&1) for k in range(1<<a)]
    return [s for s in states if all(j-i>=3 for i,j in combinations(s,2))]
def exact_tight(a):
    if a==3:return 4,4,{p for p in three.patterns() if three.slack(p)==0}
    h,w,c,table=other.TABLES[a]
    states=legal_states(a)
    sw=[states.index(tuple(sorted(a-1-x for x in s))) for s in states]
    values={(int(W),tuple(map(int,p))):int(v) for W,p,v in (line.split() for line in table.strip().splitlines())}
    @lru_cache(None)
    def F(p,W):
        rows=[p[i:i+W] for i in range(0,len(p),W)]
        orbit=[]
        for r,sign in ((rows,1),(rows[::-1],-1)):
            for k in (r,[t[::-1] for t in r]):
                q=tuple(x for t in k for x in t)
                orbit.extend([(q,sign),(tuple(sw[x] for x in q),sign)])
        key=min(q for q,s in orbit);signs={s for q,s in orbit if q==key}
        if len(signs)==2:
            assert (W,key) not in values
            return 0
        return next(iter(signs))*values.get((W,key),0)
    prev=[[(j,abs(i//w-j//w)+abs(i%w-j%w)) for j in range(i) if abs(i//w-j//w)+abs(i%w-j%w)<=2] for i in range(h*w)]
    compatible=[[[all(abs(x-y)+d>=3 for x in s for y in t) for t in states] for s in states] for d in range(3)]
    def generate(p):
        i=len(p)
        if i==h*w:yield p;return
        for x in range(len(states)):
            if all(compatible[d][x][p[j]] for j,d in prev[i]):yield from generate(p+(x,))
    tight=set()
    for p in generate(()):
        t=tuple(p[i*w+j] for j in range(w) for i in range(h))
        slack=c*(a*h*w-7*sum(len(states[x]) for x in p))+F(p[:-w],w)-F(p[w:],w)+F(t[:-h],h)-F(t[h:],h)
        assert slack>=0
        if not slack:tight.add(p)
    return h,w,tight
def sides(p,h,w):
    return (p[:-w],p[w:],tuple(p[i] for i in range(h*w) if i%w!=w-1),tuple(p[i] for i in range(h*w) if i%w!=0))
def prune(P,h,w):
    counts=[len(P)]
    while True:
        ss={p:sides(p,h,w) for p in P}
        sets=[{s[j] for s in ss.values()} for j in range(4)]
        Q={p for p,s in ss.items() if all(s[j] in sets[j^1] for j in range(4))}
        if Q==P:return P,counts
        P=Q;counts.append(len(P))
def affine(a,h,w):
    states=legal_states(a);out=set()
    for (u,v),s,t,phase in product(((2,3),(3,2)),(-1,1),(-1,1),range(7)):
        def enc(i,j):
            X=tuple(x for x in range(a) if (x+s*u*i+t*v*j-phase)%7==0)
            if a==6:
                p=next((x+1 for x in X if x<3),0)
                q=next((x-2 for x in X if x>=3),0)
                return p+4*q
            return states.index(X)
        out.add(tuple(enc(i,j) for i in range(h) for j in range(w)))
    return out
def unique_sides(P,h,w):
    assert len(P)==56
    assert all(len({sides(p,h,w)[j] for p in P})==56 for j in range(4))
if __name__=='__main__':
    expect={3:[2790,938,784,704,656,624,592,552,528,512],4:[2976,404,156,64,56],5:[1038,434,200,136,116,92,84,68,56]}
    for a in (3,4,5):
        h,w,T=exact_tight(a);P,counts=prune(T,h,w)
        assert counts==expect[a],(a,counts)
        print(f'a={a}: '+ ' -> '.join(map(str,counts)))
        if a==3:P3=P;h3=h;w3=w
        else:
            assert P==affine(a,h,w)
            unique_sides(P,h,w)
    h,w=h3,w3
    near=[[(j,abs(i//w-j//w)+abs(i%w-j%w)) for j in range(h*w) if abs(i//w-j//w)+abs(i%w-j%w)<=1] for i in range(h*w)]
    Q=set()
    for p in P3:
        for q in P3:
            if all(not p[i] or not q[j] or 3+q[j]-p[i]+d>=3 for i in range(h*w) for j,d in near[i]):
                Q.add(tuple(x+4*y for x,y in zip(p,q)))
    P,counts=prune(Q,h,w)
    assert counts==[1800,104,56],counts
    assert P==affine(6,h,w)
    unique_sides(P,h,w)
    print('a=6: '+' -> '.join(map(str,counts)))
    masks=[32800,9220,131073,32912,4100,17409,131208]
    pts=[(i//6,i%6,z) for z,v in enumerate(masks) for i in range(18) if v>>i&1]
    assert len(pts)==18
    assert all(abs(x-u)+min(abs(y-v),6-abs(y-v))+min(abs(z-w),7-abs(z-w))>=3 for (x,y,z),(u,v,w) in combinations(pts,2))
    print('56 affine words at each of a=4,5,6; nonaffine equality witness at a=3 verified.')
