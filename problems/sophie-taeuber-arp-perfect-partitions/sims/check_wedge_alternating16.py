#!/usr/bin/env python3
"""Exact local scalar/strip checks; not a realization or global Q10.2 proof."""
from fractions import Fraction as F
from itertools import product
import random


def area(x, y, c, d):
    return 2*x*y-c*c-d*d


def gap(x, y, c, d):
    return y-max(c-x/2, 0)-max(d-x/2, 0)


def check_scalar():
    count = 0
    for x, y, c, d in product(range(1, 10), range(1, 10), range(10), range(10)):
        x,y,c,d = map(F,(x,y,c,d))
        g = gap(x,y,c,d)
        assert 2*x*g == area(x,y,c,d)+min(c*c,(x-c)**2)+min(d*d,(x-d)**2)
        for m in (1, 3):
            for u, v in product((-m,0,m), repeat=2):
                row = 2*y*m+(x/2-c)*(m-v)+(x/2-d)*(m-u)
                assert row >= 2*g*m
                count += 1
    return count


def chart(q, left, right, x0, top_twice):
    """One actual algebraic column, with integer widths and top slope."""
    h = len(q)
    q = [F(v) for v in q]+[F(top_twice,2)]
    left = list(map(F,left)); right = list(map(F,right))
    xs = [F(x0)]
    for j in range(1,h):
        xs.append(xs[-1]+left[j]+right[j]-2*q[j])
    zleft=q[h]+xs[-1]/2; zright=q[h]-xs[-1]/2
    cs=[q[j]-right[j] for j in range(h)]+[F(0)]
    ds=[left[j]-q[j] for j in range(h)]
    ys=[q[j+1]-q[j] for j in range(h)]
    if not all(x>0 and y>0 and 0<=c<=x and 0<=d<=x and area(x,y,c,d)>0
               for x,y,c,d in zip(xs,ys,cs[1:],ds)):
        return None
    if any(v.denominator!=1 for v in (zleft,zright)):
        return None
    ks=[area(x,y,c,d) for x,y,c,d in zip(xs,ys,cs[1:],ds)]
    return q,left,right,xs,ys,cs,ds,ks,zleft,zright


def check_pair(a,b):
    q,l,r,x,y,c,d,k,zl,zr=a; Q,L,R,X,Y,C,D,K,ZL,ZR=b
    h=len(x); e=[a-b for a,b in zip(q,Q)]
    sl=[l[j]-L[j]+e[j] for j in range(h)]+[2*e[h]]
    sr=[r[j]-R[j]+e[j] for j in range(h)]+[2*e[h]]
    t=[a-b for a,b in zip(x,X)]; tt=[t[0]]+t+[t[-1]]
    S=max(map(abs,sl+sr)); M=max(map(abs,t)); H=max(x+X)
    amin=min(k+K); defect=max(k+K)-amin
    for j in range(h):
        xx=(x[j]+X[j])/2; yy=(y[j]+Y[j])/2
        cc=(c[j+1]+C[j+1])/2; dd=(d[j]+D[j])/2
        assert e[j]==(sl[j]+sr[j]-tt[j+1]+tt[j])/4
        assert e[j+1]==(sl[j+1]+sr[j+1]-tt[j+2]+tt[j+1])/4
        a1=xx/2-cc; a0=xx/2-dd
        rem=a1*sl[j+1]+(xx/2+cc)*sr[j+1]-(xx/2+dd)*sl[j]-a0*sr[j]
        row=2*yy*t[j]+a1*(t[j]-tt[j+2])+a0*(t[j]-tt[j])
        assert k[j]-K[j]==row+rem
        assert abs(rem)<=4*xx*S
        assert gap(xx,yy,cc,dd)>=(gap(x[j],y[j],c[j+1],d[j])+gap(X[j],Y[j],C[j+1],D[j]))/2
        assert 2*gap(xx,yy,cc,dd)>=amin/H
        if abs(t[j])==M and M:
            sign=1 if t[j]>0 else -1
            assert sign*row>=2*gap(xx,yy,cc,dd)*M
    assert M<=H*(defect+4*H*S)/amin
    point=max(map(abs,e+[zl-ZL,zr-ZR]))
    assert point<=S/2+M/2
    assert point<=(F(1,2)+2*H*H/amin)*S+H*defect/(2*amin)
    if S==0 and H*defect<amin:
        assert M==0 and point==0
    return S==0, M>0, H*defect<amin


def check_charts():
    rng=random.Random(1616198)
    count=pure=nonzero=closed=0
    for attempt in range(40000):
        h=rng.randint(2,9); x0=120; base=[0]
        for j in range(1,h):
            base.append(base[-1]+rng.randint(80,240))
        old=[0]+[rng.randint(30,75) for j in range(1,h)]
        new=[0]+[rng.randint(30,75) for j in range(1,h)]
        left=[q+c for q,c in zip(base,old)]
        right=[q-c for q,c in zip(base,new)]
        xT=x0+sum(o-n for o,n in zip(old,new))
        top=2*(base[-1]+rng.randint(90,240))+(xT%2)
        a=chart(base,left,right,x0,top)
        if a is None: continue
        e=[0]+[rng.randint(-4,4) for j in range(1,h)]
        is_pure=(attempt%2==0)
        if attempt%10==0: e=[0]*h
        sl=[0]+[0 if is_pure else rng.randint(-4,4) for j in range(1,h)]
        sr=[0]+[0 if is_pure else rng.randint(-4,4) for j in range(1,h)]
        d0=0 if attempt%10==0 else 2*rng.randint(-3,3)
        # Adjust the nonpure top sum parity to match the second chart's width.
        tT=d0+sum(a+b-4*e0 for a,b,e0 in zip(sl,sr,e))
        eh2=0 if is_pure else (2*rng.randint(-4,4)+(tT%2))
        b=chart([v-u for v,u in zip(base,e)],
                [v-(s-u) for v,s,u in zip(left,sl,e)],
                [v-(s-u) for v,s,u in zip(right,sr,e)],x0-d0,top-eh2)
        if b is None: continue
        p,n,z=check_pair(a,b); count+=1; pure+=p; nonzero+=p and n; closed+=p and z
    assert count>10000 and pure>5000 and nonzero>1000
    # Nontrivial same-mass closure: identical narrow-defect homogeneous columns.
    a=chart([0,1000,2000],[0,1010,2010],[0,990,1990],100,6000)
    assert a is not None
    p,n,z=check_pair(a,a)
    assert p and not n and z
    return count,pure,nonzero,closed+1

if __name__=='__main__':
    print('scalar max-row cases:',check_scalar())
    print('chart pairs / pure / nonzero pure / exact closure:',check_charts())
