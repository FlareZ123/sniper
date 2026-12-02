#!/usr/bin/env python3
"""Exact rational certificate for high-degree clique/module obstructions.
Uses the certified log-message polygon of Agent13 as an explicit premise.
No floating point comparison is used for acceptance.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from functools import lru_cache
from math import factorial

P=((-2,-1,1493),(-1,-1,85),(-1,-2,1637),(0,-1,1985),(1,-2,8730),(1,-1,7422),(2,-1,14960),(1,0,8134),(2,1,19240),(1,1,11706),(1,2,16950),(0,1,5912),(-1,2,10215),(-1,1,5329),(-2,1,6805),(-1,0,1789))
BLO=F(6180339887498948482,10**19);BHI=F(6180339887498948483,10**19)
assert BLO*BLO+BLO<1<BHI*BHI+BHI
SCALE=10**20
ONE=(SCALE,SCALE)
def rat(q):
    q=F(q);n=q.numerator*SCALE;d=q.denominator
    return n//d,-(-n//d)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def mul(x,y):
    t=[a*b for a in x for b in y]
    return min(t)//SCALE,-(-max(t)//SCALE)
def div(x,k):assert k>0;return x[0]//k,-(-x[1]//k)
def widen(x,err):return x[0]-err,x[1]+err
@lru_cache(maxsize=50000)
def exp_at(q):
    assert abs(q)<=4
    x=rat(q);u=ONE;v=ONE
    for k in range(1,33):u=div(mul(u,x),k);v=add(v,u)
    assert 64*4**33*10**15<factorial(33)
    return widen(v,10**5)
@lru_cache(maxsize=50000)
def sin_at(q):
    assert abs(q)<=6
    x=rat(q);xx=neg(mul(x,x));u=x;v=x
    for k in range(1,16):u=div(mul(u,xx),2*k*(2*k+1));v=add(v,u)
    assert 6**33*10**11<factorial(33)
    return widen(v,10**9)

def realpart_certificate():
    caps=[0,100,154,183,204,212,214,266,620]
    beta=rat(BHI);tested=0
    for d in range(1,9):
        lo=F(-1985*d,10000);hi=F(5912*d,10000)
        n=-(-(hi-lo)*1000//1);n=int(n)
        assert n>0 and (hi-lo)/n<=F(1,1000)
        maxupper=0
        for i in range(n):
            l=lo+(hi-lo)*i/n;h=lo+(hi-lo)*(i+1)/n;m=(l+h)/2
            L=max(min((F(c*d,10000)-b*l)/a,(F(c*d,10000)-b*h)/a) for a,b,c in P if a<0)
            sm=sin_at(m);ne=max(0,-sm[0]+rat((h-l)/2)[1])
            if ne:
                eu=exp_at(-L)[1]
                top=-(-(beta[1]*eu*ne)//(SCALE*SCALE))
                assert top*1000<caps[d]*SCALE,(d,i,top,caps[d])
                maxupper=max(maxupper,top)
            tested+=1
        print('clique d',d,'intervals',n,'bound',caps[d],'/1000','upper-ceil-millionths',-(-maxupper*10**6//SCALE),flush=True)
    print('CLIQUE REAL-PART PASS',tested,'intervals',flush=True)
    return caps

def sum_intervals(a,b):return a[0]+b[0],a[1]+b[1]
def scalar(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
@lru_cache(None)
def log_unit(x):
    assert 1<=x<=2
    w=(x-1)/(x+1);p=w;s=F(0)
    for i in range(24):s+=2*p/(2*i+1);p*=w*w
    err=2*p/(49*(1-w*w));return s,s+err
LOG2=log_unit(F(2))
def log_pos(x):
    assert x>0;k=0
    while x<1:x*=2;k-=1
    while x>2:x/=2;k+=1
    return sum_intervals(log_unit(x),scalar(LOG2,k))
def atan_small(x):
    assert abs(x)<=F(1,2)
    if x<0:return scalar(atan_small(-x),-1)
    p=x;s=F(0)
    for i in range(28):s+=(-1)**i*p/(2*i+1);p*=x*x
    return s,s+p/57
PI=sum_intervals(scalar(atan_small(F(1,5)),16),scalar(atan_small(F(1,239)),-4))
def atan(x):
    if x<0:return scalar(atan(-x),-1)
    if x>1:return sum_intervals(scalar(PI,F(1,2)),scalar(atan(1/x),-1))
    if x>F(1,2):return sum_intervals(scalar(PI,F(1,4)),atan_small((x-1)/(x+1)))
    return atan_small(x)
def square(a):
    l,h=a
    return (F(0) if l<=0<=h else min(l*l,h*h)),max(l*l,h*h)
def divide(a,b):
    assert not b[0]<=0<=b[1]
    v=[x/y for x in a for y in b];return min(v),max(v)
def beta_pair(a):
    u,v=a;z=(F(u)+v*BLO,F(u)+v*BHI);return min(z),max(z)
def beta_mul(a):u,v=a;return v,u-v

def minus_nonempty_poly(c):
    re=(0,0);im=(0,0);u=(1,0);v=(0,0)
    for j in range(1,len(c)):
        u,v=tuple(-a for a in beta_mul(v)),beta_mul(u)
        re=tuple(a-c[j]*b for a,b in zip(re,u));im=tuple(a-c[j]*b for a,b in zip(im,v))
    return re,im

def log_box(c):
    rr,ii=minus_nonempty_poly(c)
    if rr==(0,0)and ii==(0,0):return None
    a,b=beta_pair(rr),beta_pair(ii)
    n=sum_intervals(square(a),square(b));assert n[0]>0
    re=(log_pos(n[0])[0]/2,log_pos(n[1])[1]/2)
    if rr==(0,0):im=scalar(PI,F(1,2) if b[0]>0 else F(-1,2));assert b[0]>0 or b[1]<0
    else:
        z=divide(b,a);im=(atan(z[0])[0],atan(z[1])[1])
        if a[1]<0:
            if b[0]>=0:im=sum_intervals(im,PI)
            elif b[1]<0:im=sum_intervals(im,scalar(PI,-1))
            else:raise AssertionError(('ambiguous sign',c))
        else:assert a[0]>0
    return re,im

def outside(box,d):
    if box is None:return True
    re,im=box
    assert 0<=d<=20 and PI[0]>3
    for k in range(-4,5):
        y=sum_intervals(im,scalar(PI,2*k))
        if not any(sum_intervals(scalar(re,a),scalar(y,b))[0]>F(c*d,10000)for a,b,c in P):return False
    return True

def vectors(n):
    E=list(combinations(range(n),2));out=set()
    for code in range(1<<len(E)):
        adj=[0]*n
        for j,(u,v)in enumerate(E):
            if code>>j&1:adj[u]|=1<<v;adj[v]|=1<<u
        c=[1]+[0]*n;good=[True]+[False]*((1<<n)-1)
        for A in range(1,1<<n):
            b=A&-A;v=b.bit_length()-1;D=A^b
            good[A]=good[D] and not(D&adj[v])
            if good[A]:c[A.bit_count()]+=1
        out.add(tuple(c))
    return sorted(out)

def module_certificate():
    minima=[9,9,8,3,1,1];counts=[1,2,4,9,21,54]
    for n in range(1,7):
        vs=vectors(n);assert len(vs)==counts[n-1]
        hist=Counter();radii=[]
        for c in vs:
            box=log_box(c);r=0
            for d in range(21):
                if outside(box,d):r=d
                else:break
            assert outside(box,r)
            hist[r]+=1;radii.append((r,c))
        assert min(hist)>=minima[n-1]
        print('MODULE',n,'vectors',len(vs),'minimum radius',min(hist),'radii',sorted(hist.items()),flush=True)
        clique=(1,n)+(0,)*(n-1);independent=tuple(__import__('math').comb(n,k)for k in range(n+1))
        print('  clique / independent certified radii',dict((c,r)for r,c in radii)[clique],dict((c,r)for r,c in radii)[independent],flush=True)
    assert 1+BLO*BLO>F(138,100)
    assert F(138,100)**15>((1+BHI)**5-1)**2
    powers=[];u=(1,0);v=(0,0)
    for d in range(15):
        powers.append((u,v))
        u,v=tuple(a-b for a,b in zip(u,beta_mul(v))),tuple(a+b for a,b in zip(v,beta_mul(u)))
    for c in vectors(5):assert minus_nonempty_poly(c) not in powers
    print('FIVE-VERTEX MODULE ALL D PASS',21*15,'exact quadratic-field comparisons',flush=True)
    print('MODULE PASS',sum(counts),'polynomial vectors',flush=True)

@lru_cache(maxsize=50000)
def cos_at(q):
    assert abs(q)<=6
    x=rat(q);xx=neg(mul(x,x));u=ONE;v=ONE
    for k in range(1,17):u=div(mul(u,xx),2*k*(2*k-1));v=add(v,u)
    assert 6**33*10**11<factorial(33)
    return widen(v,10**9)

def tilted_certificate():
    assert F(-1985*3,10000)>-PI[0]/4 and F(5912*3,10000)<3*PI[0]/4
    table=[(4,F(399,400),F(1,280)),(5,F(14,25),F(1,9)),
           (6,F(27,100),F(1,6)),(7,F(-7,100),F(1,4)),
           (8,F(-43,100),F(1,2)),(9,F(-459,500),F(1))]
    beta=rat(BHI);tested=0
    for d,t,cap in table:
        todo=[(F(-1985*d,10000),F(5912*d,10000),0)];n=0;maxup=0
        while todo:
            l,h,dep=todo.pop();m=(l+h)/2
            L=max(min((F(c*d,10000)-b*l)/a,(F(c*d,10000)-b*h)/a) for a,b,c in P if a<0)
            v=add(sin_at(m),mul(rat(t),cos_at(m)))
            ne=max(0,-v[0]+rat((1+abs(t))*(h-l)/2)[1])
            top=0 if not ne else -(-(beta[1]*exp_at(-L)[1]*ne)//(SCALE*SCALE))
            if top*cap.denominator<cap.numerator*SCALE:
                n+=1;maxup=max(maxup,top)
            else:
                assert dep<30,(d,l,h,top,cap)
                todo.append((l,m,dep+1));todo.append((m,h,dep+1))
        print('TILTED d',d,'slope',t,'cap',cap,'leaves',n,'upper-ceil-millionths',-(-maxup*10**6//SCALE),flush=True);tested+=n
    print('TILTED PASS',tested,'leaves',flush=True)

if __name__=='__main__':
    if __import__('sys').argv[1:]==['--tilted']:tilted_certificate()
    else:realpart_certificate();tilted_certificate();module_certificate()
