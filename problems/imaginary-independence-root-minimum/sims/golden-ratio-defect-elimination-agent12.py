#!/usr/bin/env python3
"""Exact bounded-defect clique-ending elimination certificate; standard library."""
from itertools import combinations, chain
from fractions import Fraction as F
from collections import Counter

P=(1,1,0,0)
PINV=tuple(F(x,5) for x in (4,-4,1,-1))
X=(0,1,0,0)
ONE=(1,0,0,0)
H=(0,3,0,1)

def mul(a,b):
    c=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    for j in range(6,3,-1):
        c[j-4]-=c[j]
        c[j-2]-=3*c[j]
    return tuple(c[:4])

def power(x,j):
    if j<0:
        assert x==P
        return power(PINV,-j)
    y=ONE
    for i in range(j):
        y=mul(y,x)
    return y

def shapes(m):
    out={(0,0,ONE)}
    for k in range(1,m+1):
        for d in range(2,2*k+1):
            for edges in combinations(combinations(range(d),2),k):
                if len(set(chain.from_iterable(edges)))<d:
                    continue
                c=[0]*(d+1)
                alpha=0
                for s in range(1<<d):
                    if any(s>>i&1 and s>>j&1 for i,j in edges):
                        continue
                    j=s.bit_count()
                    c[j]+=1
                    alpha=max(alpha,j)
                w=tuple(sum(c[j]*power(X,j)[i] for j in range(alpha+1))
                        for i in range(4))
                out.add((alpha,d-alpha,w))
    return sorted(out)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def scale(v,s):
    out=tuple(x*s for x in v)
    assert all(x.denominator==1 for x in out)
    return tuple(map(int,out))

def check(m,N,r,D,sh):
    t=N-r
    unit=5**r
    p=[power(P,-j) for j in range(r+1)]
    vv=[(tau,scale(mul(p[r-a],w),unit))
        for alpha,tau,w in sh for a in range(r-alpha)]
    target=scale(H,unit)
    maxima=[max(dot(D,v) for tau,v in vv if tau<=l) for l in range(m+1)]
    groups=[min(l,m) for l in range(t)]
    S=sum(maxima[l] for l in groups)-dot(D,target)
    if S<0:
        return ("separated",)
    lists=[sorted(set((maxima[l]-dot(D,v),v)
                     for tau,v in vv if tau<=l and maxima[l]-dot(D,v)<=S))
           for l in range(m+1)]
    def half(gs):
        states={(0,0,0,0):0}
        for l in gs:
            new={}
            for (a,b,d,e),c in states.items():
                for s,(x,y,z,u) in lists[l]:
                    if c+s>S:
                        break
                    new[(a+x,b+y,d+z,e+u)]=c+s
            states=new
        return states
    a=half(groups[::2])
    b=half(groups[1::2])
    for w in b:
        v=tuple(x-y for x,y in zip(target,w))
        assert v not in a, ("cone match",m,N,r,v,w)
    return ("excluded",len(a),len(b))

# Run-length encoded exact integer directions, one per r=1,...,N.
TABLE=[
(1,47,"2:-1000,1000,-1000,1000;1:-839,1000,-1000,1000;1:-667,1000,1000,1000;1:-256,1000,1000,1000;1:63,1000,1000,-1000;1:18,611,1000,-1000;1:142,384,-127,-1000;1:193,377,-403,-1000;1:26,391,-40,-1000;1:9110,38461,-18466,-100000;3:5422,38777,-10398,-100000;15:54,388,-104,-1000;3:233,392,-586,-1000;3:151,395,-386,-1000;4:204,396,-525,-1000;1:229,396,-589,-1000;1:242,397,-622,-1000;1:797,1000,-1000,-1000;4:1000,1000,-964,1000;1:0,1,0,0"),
(2,37,"2:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,765;1:-719,1000,1000,1000;1:-65,722,1000,-1000;1:74,478,336,-1000;1:116,401,-2,-1000;1:131,384,-222,-1000;1:131,394,-307,-1000;1:13234,39304,-31353,-100000;1:13291,39190,-30945,-100000;2:13320,39303,-32157,-100000;13:133,393,-322,-1000;2:133,393,-325,-1000;2:134,395,-342,-1000;1:134,399,-360,-1000;2:87,1000,691,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
(3,30,"1:-1000,1000,-1000,1000;2:-1000,1000,-1000,0;1:-1000,1000,1000,-200;1:-193,781,1000,-1000;1:-120,792,1000,-1000;1:71,443,160,-1000;1:73,398,-55,-1000;1:53,400,-136,-1000;1:63,398,-107,-1000;1:5569,39823,-14160,-100000;1:58,398,-134,-1000;1:60,397,-131,-1000;11:58,397,-141,-1000;1:58,397,-143,-1000;1:-5,1000,959,-1000;1:159,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
(4,24,"1:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,-276;1:-1000,1000,1000,-200;1:-225,796,1000,-1000;1:-150,732,1000,-1000;1:39,460,247,-1000;1:15,404,67,-1000;1:-13,407,44,-1000;1:16,411,80,-1000;1:-1189,40416,3342,-100000;1:-17,402,21,-1000;1:-13,403,28,-1000;1:-9,403,30,-1000;4:-13,401,22,-1000;1:-8,402,27,-1000;1:-16,1000,745,-1000;1:243,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
]

if __name__=="__main__":
    assert mul(P,PINV)==ONE and mul(X,H)==(-1,0,0,0)
    for m,N,enc in TABLE:
        ds=[]
        for item in enc.split(";"):
            count,d=item.split(":")
            ds.extend([tuple(map(int,d.split(",")))]*int(count))
        assert len(ds)==N
        sh=shapes(m)
        assert len(sh)==[2,4,9,19][m-1]
        counts=Counter()
        for r,D in enumerate(ds,1):
            ans=check(m,N,r,D,sh)
            counts[ans[0]]+=1
            if ans[0]!="separated":
                print("DP",m,N,r,*ans[1:],flush=True)
        assert sum(counts.values())==N
        print("PASS",m,N,dict(counts),flush=True)
