from shifted_skeleton39 import *
from collections import defaultdict
import random

def state_from(shape,co):
    n=co[-3]-1; sp=set(co); v=[1]
    for k in range(1,n): v.append(v[-1] if k in sp else 1-v[-1])
    return tuple(2*x for x in v)

def move_list(c):
    q=[]; v=0
    for x in c: v=max(0,v+x-1); q.append(v)
    q+=list(range(v-1,-1,-1)); q.append(0)
    top=max((j for j,x in enumerate(c) if x==1),default=-1)
    out=[]
    for j,x in enumerate(c):
        if j==top or x==2 and j>top:
            b=j
            while q[b]: b+=1
            out.append((j,b-j))
    return q,out

def dec(c,j,k=1): return c[:j]+(c[j]-k,)+c[j+1:]
def norm(c):
    while True:
        q,m=move_list(c); ss=[(j,d) for j,d in m if d<2]
        if not ss: return c
        j,d=ss[0]; c=dec(c,j,2 if d==1 and c[j]==2 else 1)

def layouts(c):
    def rec(c,z,b,k):
        c=norm(c)
        if not any(c):
            if b==k==3: yield tuple(z)
            return
        q,m=move_list(c)
        R=[q[i]-int(i<len(c) and (c[i]==2 or c[i]==1 and q[i]%2))
           for i in range(len(q))]
        for j,d in m:
            s=j+d%2
            if R[s]-(R[s-1] if s else 0)!=1: continue
            if (d%2==0 and b==3) or (d%2 and k==3): continue
            z.append((j,d))
            yield from rec(dec(c,j),z,b+(d%2==0),k+d%2)
            z.pop()
    yield from rec(c,[],0,0)

rng=random.Random(394168); cnt=0; states=0; words=0; maxw=0
for s in shapes():
    if sum(sum(s[:i+1])==0 for i in range(len(s)-1))>=3: continue
    pp=set(paths(s))
    for rep in range(2):
        co=[1+2*rng.randrange(4)]
        for i,(a,b) in enumerate(zip(s,s[1:])):
            co.append(co[-1]+(1 if a==b else 2)+(2*rng.randrange(4) if i<9 else 0))
        c=state_from(s,co); n=len(c); assert sum(c)-n==4
        bits=[int(co[i+1]-co[i]>(1 if a==b else 2))
              for i,(a,b) in enumerate(zip(s,s[1:])) if i<9 and (a==b or i==8)]
        cr=coords2(s,bits); groups=defaultdict(set)
        for h in layouts(c):
            d=tuple(d for j,d in h); ep=tuple(x%2 for x in d)
            p=tuple((co.index(j+x%2),co.index(j+x)) for j,x in h)
            assert p in pp,(c,h,p)
            w=pathweight(s,cr,p,ep)
            assert w>0,(c,h,co,cr,p,ep)
            groups[d].add(p); cnt+=1
        for d,ps in groups.items():
            assert all(compat(p,q) for p in ps for q in ps)
            ws=sum(pathweight(s,cr,p,tuple(x%2 for x in d)) for p in ps)
            maxw=max(maxw,ws)
        states+=1; words+=len(groups)
print('PASS states',states,'literal normalized layouts',cnt,'words',words,
      'max realized weight',maxw)
