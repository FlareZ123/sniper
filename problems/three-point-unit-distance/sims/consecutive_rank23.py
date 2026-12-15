#!/usr/bin/env python3
"""Exact rational diagnostics for Agent23 consecutive-pencil and far-rank bounds."""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict
from functools import cmp_to_key
from random import Random


def sign(x): return (x > 0) - (x < 0)
def cross(a, b): return a[0]*b[1]-a[1]*b[0]
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def evalc(c,p): return dot(p,p)+c[0]*p[0]+c[1]*p[1]+c[2]
def ctr(c): return (-c[0]/2,-c[1]/2)
def avg(points): return tuple(sum(p[i] for p in points)/len(points) for i in range(len(points[0])))


def cyclic(points, center):
    def cmp(p,q):
        a,b=sub(p,center),sub(q,center)
        ha=(a[1]<0 or (a[1]==0 and a[0]<0))
        hb=(b[1]<0 or (b[1]==0 and b[0]<0))
        if ha!=hb: return 1 if ha else -1
        return -sign(cross(a,b))
    return sorted(points,key=cmp_to_key(cmp))


def line_normal(p,q):
    det=cross(p,q)
    assert det
    return ((q[1]-p[1])/det,(p[0]-q[0])/det)


def chord_side(p,q,x): return sign(cross(sub(q,p),sub(x,p)))


def second_on_circle(c,p,v):
    s=-(2*dot(p,v)+c[0]*v[0]+c[1]*v[1])/dot(v,v)
    return tuple(p[i]+s*v[i] for i in range(2))


def translated(c,o):
    return (c[0]+2*o[0],c[1]+2*o[1],evalc(c,o))


def check_local(c, vertices, Y, W):
    if len(vertices)<3: return 0
    o=avg(vertices)
    V=[sub(v,o) for v in cyclic(vertices,ctr(c))]
    L=[line_normal(p,q) for p,q in zip(V,V[1:]+V[:1])]
    assert all(dot(l,v)<=1 for l in L for v in V)
    assert len(set(L))==len(V)
    cc=translated(c,o)
    vals={y:[(dot(l,sub(y,o))-1)/evalc(c,y) for l in L] for y in Y}
    reps={}
    for w in W:
        ww=translated(w,o)
        idx=[i for i,(p,q) in enumerate(zip(V,V[1:]+V[:1])) if evalc(ww,p)==evalc(ww,q)==0]
        assert len(idx)==1
        i=idx[0];t=ww[2]-cc[2]
        assert t and (ww[0],ww[1])==(cc[0]-t*L[i][0],cc[1]-t*L[i][1])
        key=(i,1/t)
        assert key not in reps
        reps[key]=w
        for y in Y: assert (vals[y][i]==1/t)==(evalc(w,y)==0)
    # Each affine difference crosses the convex cyclic path <=2 times,
    # including edge coincidence. Sample only for larger Y.
    yy=sorted(Y)
    if len(yy)>60: yy=Random(23).sample(yy,60)
    for x,y in combinations(yy,2):
        sg=[sign(a-b) for a,b in zip(vals[x],vals[y])]
        zeros=[i for i,s in enumerate(sg) if not s]
        assert len(zeros)<=2
        changes=sum(a*b<0 for a,b in zip(sg,sg[1:]+sg[:1]))
        assert len(zeros)+changes<=2
    return len(W)


def circle_case(seed):
    rng=Random(seed)
    unit=(F(0),F(0),F(-1))
    V={(F(1),F(0)),(F(-1),F(0)),(F(0),F(1)),(F(0),F(-1))}
    for t in (F(1,2),F(2),F(-1,3),F(-3)):
        V.add(((1-t*t)/(1+t*t),2*t/(1+t*t)))
    V=cyclic(V,(0,0))
    circles=[unit]; families=[]
    for p,q in zip(V,V[1:]+V[:1]):
        l=line_normal(p,q)
        for t in rng.sample([F(i,3) for i in range(-9,10) if i],5):
            c=(-t*l[0],-t*l[1],-1+t)
            circles.append(c);families.append((p,q,c,rng.choice([-1,1])))
    assert len(circles)==len(set(circles))
    X=set(V)
    # Four private points on one chord side, with no unintended incidences.
    for p,q,c,side in families:
        count=0
        dx,dy=sub(q,p)
        for k in range(10,300):
            eps=F(side,k)
            v=(dx-eps*dy,dy+eps*dx)
            y=second_on_circle(c,p,v)
            if y in X or chord_side(p,q,y)!=side:continue
            if any(w!=c and evalc(w,y)==0 for w in circles):continue
            assert evalc(c,y)==0
            X.add(y);count+=1
            if count==4:break
        assert count==4
    inc={c:cyclic([p for p in X if evalc(c,p)==0],ctr(c)) for c in circles}
    classes=defaultdict(list)
    for c,Vc in inc.items():
        assert len(Vc)>=3
        for p,q in zip(Vc,Vc[1:]+Vc[:1]):
            p,q=sorted((p,q)); s={chord_side(p,q,y) for y in Vc if y not in (p,q)}
            assert len(s)==1 and 0 not in s
            classes[(p,q,next(iter(s)))].append(c)
    witnessed=defaultdict(set); rank=defaultdict(int)
    small={c:min((-1,1),key=lambda s:sum(sign(evalc(c,p))==s for p in X)) for c in circles}
    for (p,q,s),C in classes.items():
        C.sort()
        for j,c in enumerate(C):
            got=[]
            for w in C:
                if w==c:continue
                signs={sign(evalc(c,y)) for y in inc[w] if y not in (p,q)}
                assert len(signs)==1 and 0 not in signs
                if signs=={small[c]}:got.append(w)
            rank[c]+=min(j,len(C)-1-j)
            assert len(got)>=min(j,len(C)-1-j)
            assert not witnessed[c].intersection(got)
            witnessed[c].update(got)
    total=0
    for c in circles:
        assert rank[c]<=len(witnessed[c])
        Y={p for p in X if sign(evalc(c,p))==small[c]}
        total+=check_local(c,inc[c],Y,witnessed[c])
    return len(X),len(circles),total


def far_case(A,B,r2):
    # Exact integer distances; radius can be scaled to 1 without changing graph.
    U=[];H=[]
    for x in B:
        ds=[dot(sub(a,x),sub(a,x)) for a in A]
        U.append(sum(1<<i for i,d in enumerate(ds) if d==r2))
        H.append(sum(1<<i for i,d in enumerate(ds) if d>r2))
    n=len(A);q={}
    for u,h in zip(U,H):
        k=(u|h).bit_count()-2
        for i,j in combinations([i for i in range(n) if u>>i&1],2):
            pair=(1<<i)|(1<<j)
            q[pair]=min(q.get(pair,k),k)
    # Every sample: two deterministic consequences of planarity.
    for S in range(1<<n):
        good=[u&S for u,h in zip(U,H) if not S&h]
        assert sum(max(0,u.bit_count()-2) for u in good)<=2*S.bit_count()
        shadow={u for u in good if u.bit_count()==2}
        assert len(shadow)<=3*S.bit_count()
    # Exact expectations with nonuniform probabilities for (1).
    pp=[F(i%4+1,5) for i in range(n)]
    lhs=F(0)
    for u,h in zip(U,H):
        prob=[F(1)]
        for i in range(n):
            if u>>i&1:
                p=pp[i];prob=[(prob[k]*(1-p) if k<len(prob) else 0)+(prob[k-1]*p if k else 0) for k in range(len(prob)+1)]
        factor=F(1)
        for i in range(n):
            if h>>i&1:factor*=1-pp[i]
        lhs+=factor*sum(max(0,k-2)*v for k,v in enumerate(prob))
    assert lhs<=2*sum(pp)
    for p in (F(1,4),F(1,2),F(1)):
        assert p*sum((1-p)**k for k in q.values())<=3*n
    return 1<<n


if __name__=='__main__':
    stats=[circle_case(i) for i in range(3)]
    print('circle polar/rank cases:',stats)
    rng=Random(23); grid=[(x,y,z) for x in range(-2,3) for y in range(-2,3) for z in range(-1,2)]
    samples=0
    for r2 in (1,2,4,5,8,9):
        for _ in range(6):
            A=rng.sample(grid,9);B=rng.sample(grid,18)
            samples+=far_case(A,B,r2)
    # Degenerate multiple contacts and two-center intersection circles.
    samples+=far_case([(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)],[(0,0,0),(1,1,0),(-1,-1,0)],1)
    samples+=far_case([(-3,0,0),(3,0,0),(0,0,0)],[(0,4,0),(0,-4,0),(0,0,4),(0,0,-4)],25)
    print('far-rank subset realizations:',samples)
