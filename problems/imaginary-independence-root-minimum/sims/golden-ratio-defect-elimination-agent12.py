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
    assert t>=m
    a=half(list(range(0,m,2))+[m]*((t-m)//2))
    b=half(list(range(1,m,2))+[m]*(t-m-(t-m)//2))
    for w in b:
        v=tuple(x-y for x,y in zip(target,w))
        assert v not in a, ("cone match",m,N,r,v,w)
    return ("excluded",len(a),len(b))

# Run-length encoded exact integer directions, one per r=1,...,N.
TABLE=[
(1,48,"2:-1000,1000,-1000,1000;1:-839,1000,-1000,1000;1:-667,1000,1000,1000;1:-256,1000,1000,1000;1:63,1000,1000,-1000;1:18,611,1000,-1000;1:142,384,-127,-1000;1:193,377,-403,-1000;1:26,391,-40,-1000;1:9110,38461,-18466,-100000;4:5422,38777,-10398,-100000;15:54,388,-104,-1000;3:233,392,-586,-1000;3:151,395,-386,-1000;4:204,396,-525,-1000;1:229,396,-589,-1000;1:242,397,-622,-1000;1:797,1000,-1000,-1000;4:1000,1000,-964,1000;1:0,1,0,0"),
(2,38,"2:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,765;1:-719,1000,1000,1000;1:-65,722,1000,-1000;1:74,478,336,-1000;1:116,401,-2,-1000;1:131,384,-222,-1000;1:131,394,-307,-1000;1:13234,39304,-31353,-100000;1:13291,39190,-30945,-100000;3:13320,39303,-32157,-100000;13:133,393,-322,-1000;2:133,393,-325,-1000;2:134,395,-342,-1000;1:134,399,-360,-1000;2:87,1000,691,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
(3,31,"1:-1000,1000,-1000,1000;2:-1000,1000,-1000,0;1:-1000,1000,1000,-200;1:-193,781,1000,-1000;1:-120,792,1000,-1000;1:71,443,160,-1000;1:73,398,-55,-1000;1:53,400,-136,-1000;1:63,398,-107,-1000;1:5569,39823,-14160,-100000;1:5840,39761,-13427,-100000;1:6047,39687,-13133,-100000;2:5835,39700,-14063,-100000;10:58,397,-141,-1000;1:58,397,-143,-1000;1:-5,1000,959,-1000;1:159,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
(4,25,"1:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,-276;1:-1000,1000,1000,-200;1:-225,796,1000,-1000;1:-150,732,1000,-1000;1:39,460,247,-1000;1:15,404,67,-1000;1:-13,407,44,-1000;1:1643,41108,7992,-100000;1:-1189,40416,3342,-100000;1:-1737,40206,2137,-100000;1:-1266,40282,2756,-100000;1:-913,40279,2982,-100000;5:-13,401,22,-1000;1:-8,402,27,-1000;1:-16,1000,745,-1000;1:243,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"),
]



def check_witness():
    # Build H explicitly: K12, anchor u, two clique attachments and
    # 34 independent vertices with a single missing edge in their neighborhoods.
    from math import comb
    K=set(range(12))
    edges=set(combinations(range(12),2))
    def attach(neighbors):
        v=max(chain.from_iterable(edges),default=11)+1
        # All attachments here are nonempty; use sorted edge tuples.
        edges.update((i,v) for i in neighbors)
        return v
    u=attach(range(8))
    attach(range(5))
    attach(range(7))
    for a,c in [(0,15),(1,10),(2,2),(6,7)]:
        for _ in range(c):
            attach(set(range(a))|{u,8})
    assert max(chain.from_iterable(edges))==48
    # Later-neighbor order: all attachments other than u first, then u, then K.
    order=list(range(13,49))+[12]+list(range(12))
    C=[1]+[0]*49
    for j,v in enumerate(order):
        w=[i for i in order[j+1:] if tuple(sorted((i,v))) in edges]
        missing=[(i,k) for i,k in combinations(w,2)
                 if tuple(sorted((i,k))) not in edges]
        assert len(missing)<=1
        for s in range(1<<len(w)):
            if any(s>>w.index(i)&1 and s>>w.index(k)&1 for i,k in missing):
                continue
            C[1+s.bit_count()]+=1
    assert C[:13]==[1,49,210,498,950,1287,1254,918,518,221,66,12,1]
    assert not any(C[13:])
    rem=C[:]
    for j in range(len(rem)-1,3,-1):
        a=rem[j];rem[j]=0;rem[j-2]-=3*a;rem[j-4]-=a
    assert not any(rem)
    print("PASS exact 49-vertex cap-one witness",flush=True)

if __name__=="__main__":
    check_witness()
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
