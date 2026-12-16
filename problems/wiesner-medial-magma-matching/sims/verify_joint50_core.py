"""Exact rational certificate for the universal D>141/20 bound (Agent 50).
Only standard-library arithmetic. No floating-point optimizer premise.
Run in the repository's sims directory.
"""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
from bisect import bisect_left
from itertools import accumulate
import gzip,json
from verify_charge_capped50 import check_test,TS
import verify_joint16 as base
D=F(141,20);C=F(847,200);T=[F(t,192) for t in TS];N=len(T);HERE=Path(__file__).parent
S=10**9

def sqrt_up(x):
    assert x>=0
    z=isqrt((x.numerator*S*S)//x.denominator)
    if z*z*x.denominator<x.numerator*S*S:z+=1
    return F(z,S)
def down(x):return F((x*S).__floor__(),S)
def up(x):return F((x*S).__ceil__(),S)

def prepare(rows,data):
    sc=data['scale'];ys=data.get('yscale',10000);assert sc>0 and ys>0 and data['ts']==TS
    out={}
    for yi,entries in data['anchors']:
        w=[F(0)]*N;tau=w.copy();J=F(0);kap=F(0);ymax=F(10);dmax=F(10)
        for ix,li,qsp in entries:
            assert 0<=ix<len(rows) and li>=0
            if not li:continue
            l=F(li,sc);a,b,b0,k,ycap,dcap=rows[ix];q=[F(0)]*N
            for j,v in qsp:
                assert 0<=j<N and 0<=v<=sc;q[j]=F(v,sc)
            J+=l*(1+b0+sum(b)+sum(max(F(0),aa-bb)*qq*qq for aa,bb,qq in zip(a,b,q)))
            kap+=l*k;ymax=min(ymax,ycap);dmax=min(dmax,dcap)
            for i,(aa,bb,qq) in enumerate(zip(a,b,q)):
                w[i]+=2*l*aa;tau[i]+=l*(2*bb+2*(aa-bb)*qq if aa>=bb else aa+bb)
        out[F(yi,ys)]=([down(x) for x in w],[down(x) for x in tau],up(J),down(kap),ymax,dmax)
    return out

def water(E,cap,W,K):
    blocks=[]
    for w,k in zip(W,K):
        assert w>=0 and k>0;blocks.append((w,k))
        while len(blocks)>1 and blocks[-2][0]*blocks[-1][1]>blocks[-1][0]*blocks[-2][1]:
            a,b=blocks.pop();c,d=blocks.pop();blocks.append((a+c,b+d))
    coords=[(F(1),F(1),cap)]+[(w,k,F(1)) for w,k in blocks if w>0]
    coords.sort(key=lambda z:z[1]*z[2]/z[0]);Q=sum(w*w/k for w,k,c in coords);val=F(0)
    for w,k,c in coords:
        if E<=Q*(k*c/w)**2:return val+sqrt_up(E*Q)
        E-=k*c*c;Q-=w*w/k;val+=w*c
        assert E>=0 and Q>=0
    return val

def upper_charge(y,anchor,Z0,den):
    assert den%192==0
    omega,tau,J,k,ycap,dcap=anchor;assert y<=ycap and D<=dcap and Z0>=0
    tail=list(accumulate(tau[::-1]))[::-1]+[F(0)];pref=[F(0)]+list(accumulate(omega));inv=1/(y*y);mx=None
    assert F(1,4)+4/y**2>1 and y<=F(23,10)
    for j in range(den//4+1,den//2+1):
        l=F(j-1,den);r=F(j,den);h=min(r,max(l,1/y));E=1-h-inv/h
        if E<0:continue
        n=bisect_left(T,r);kk=n-int(n>0 and T[n-1]==l)
        K=[(1/T[i]-1/(T[i+1] if i+1<n else l))*inv for i in range(kk)]
        sc=water(E,sqrt_up(1-2*l),omega[:kk],K)-pref[kk]-tail[n]
        if mx is None or sc>mx:mx=sc
    assert mx is not None
    return J-k*Z0+mx

def positive_lower(a):return a/sqrt_up(D)*(1-a+a**3/D)
def negative_lower(a,b):
    A=(D-max(C,a*a))**2/D;assert A>0
    X=sqrt_up(D);m=None
    for i in range(2000):
        t,u=F(i,2000),F(i+1,2000);s=min(F(1),(1-u)**2/A);z=1-X*(1-s)
        v=C*t+4*(1-u*u)**2*max(F(0),z-u)
        if m is None or v<m:m=v
    return m/(X*b)

def verify():
    data=json.load(gzip.open(HERE/'joint50_core_data.json.gz','rt'))
    assert base.TS==TS
    old=[(*x,F(0),F(10),F(10)) for x in base.make_rows(json.load(open(HERE/'joint16_tests.json')))]
    olddata=json.load(open(HERE/'joint16_anchors.json'))
    assert len(old)==29
    rows=old.copy();cnt=0
    for t in data['tests']:
        row,c=check_test(t);rows.append(row);cnt+=c
    print('PASS exact new endpoint checks',cnt,flush=True)
    olda=prepare(old,olddata);newa=prepare(rows,data['anchors'])
    Y=F(23,10);z=1-Y+Y**3/D
    assert 2<D<8 and -1+8/D>0 and -1+12/D>0
    assert Y*Y/D*z*z+2/Y>1 and 2*Y/D*z*z+2*Y*Y/D*z*(-1+3*Y*Y/D)-2/(Y*Y)>0
    assert F(2057,1000)**2<C
    mins={};counts={};ends={'positive':F(2),'negative':F(2057,1000)}
    for branch,al,br,yi,src in data['boxes']:
        assert branch in ends;a,b,y=F(al),F(br),F(yi);assert a==ends[branch] and a<b
        if branch=='positive':low=positive_lower(a);z0=low*low
        else:low=negative_lower(a,b);z0=F(0);assert src=='old'
        anchor=(olda if src=='old' else newa)[y];assert src in ('old','new')
        U=upper_charge(b,anchor,z0,1536);gap=low-U;assert gap>0,(branch,a,b,y,gap)
        ends[branch]=b;mins[branch]=min(mins.get(branch,gap),gap);counts[branch]=counts.get(branch,0)+1
    assert ends['positive']==Y
    e=ends['negative'];assert e<Y and (D-e*e<=0 or (D-e*e)**2<D)
    print('PASS complete branch coverage',counts,'minimum gaps (rational lower, 1e-9 units)',{k:(v*S).__floor__() for k,v in mins.items()},flush=True)
    return mins
if __name__=='__main__':verify()
