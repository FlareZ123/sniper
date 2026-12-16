from fractions import Fraction as F
from itertools import product
import random

def vp(x,p):
    if not x:return 10**9
    n,d=x.numerator,x.denominator
    v=0
    while n%p==0:n//=p;v+=1
    while d%p==0:d//=p;v-=1
    return v

def calc(m,k,edges,marks):
    o=[]
    for sv in (1,-1):
        x,y=m-1-(sv==1),m-(sv==-1)
        z=F(0)
        for sig0 in product((1,-1),repeat=k):
            sig=(1,sv)+sig0
            q=sig0.count(-1)
            ways=1
            for i in range(k-q):ways*=x-i
            for i in range(q):ways*=y-i
            c=F(ways)
            for i,s in enumerate(sig0):
                if s==-1 and marks>>i&1:c=-c
            for (u,v),r in edges.items():
                if sig[u]!=sig[v]:c*=r
            z+=c
        o.append(z)
    return o

def test(m,p,k,minval,rounds=15):
    t=m-1
    rng=random.Random((m<<12)+(p<<6)+k)
    ed=[(u,v) for u in range(k+2) for v in range(u+1,k+2) if (u,v)!=(0,1)]
    masks=range(1<<len(ed)) if len(ed)<=5 else [rng.randrange(1<<len(ed)) for _ in range(1000)]
    n=0
    for mask in masks:
        for _ in range(rounds):
            d={}
            for i,e in enumerate(ed):
                if mask>>i&1:
                    r=F(p**minval*rng.randint(-10,10),rng.choice([x for x in range(1,16) if x%p]))
                    if abs(r)==F(t,m):r=F(0)
                    d[e]=r
            for mk in range(1<<k):
                a,b=calc(m,k,d,mk)
                assert a,(m,p,k,d,mk,a,b)
                r=b/a
                assert abs(r)!=F(t,m),(m,p,k,d,mk,a,b)
                assert abs(r)==1 or vp(r,p)>=minval,(m,p,k,d,mk,a,b)
                n+=1
    print("PASS",m,p,k,minval,n,flush=True)
if __name__=="__main__":
    for m in (9,17,25,33,65,129):
        for k in (1,2):test(m,2,k,vp(F(m-1),2)-1)
    for k,p in ((1,3),(2,5),(3,7),(4,11)):
        test(p+1,p,k,1,1 if k>=3 else 5)
