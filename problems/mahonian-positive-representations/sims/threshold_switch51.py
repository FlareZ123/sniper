#!/usr/bin/env python3
"""Independent exact diagnostic for the endpoint-gap threshold-switch theorem."""
from itertools import permutations
from pathlib import Path
import argparse

PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
TYPES={p:i for i,p in enumerate(permutations(range(3)))}
def typ(w): return TYPES[tuple(sum(y<x for y in w) for x in w)]
def raw(w):
    n=len(w); a,b,c,d=w[0],w[1],w[-2],w[-1]
    f=[0]*50
    f[typ(w[:3])]+=1; f[6+typ(w[-3:])]+=1
    for i in range(1,n-3): f[12+typ(w[i:i+3])]+=1
    for y in w[1:-1]: f[18+typ((a,y,d))]+=1
    for y in w[2:]: f[24+typ((a,b,y))]+=1
    for y in w[:-2]: f[36+typ((y,c,d))]+=1
    for i in range(1,n-1): f[30+typ((a,w[i],w[i+1]))]+=1
    for i in range(n-2): f[42+typ((w[i],w[i+1],d))]+=1
    f[48+int(a>d)]+=1
    return [f[i] for i in PIV]
def N(n): return n*(n-1)//2
def des(v): return sum(x>y for x,y in zip(v,v[1:]))
def q(v,k=0,L=0,long=False):
    return sum(int(v[i]>v[i+1] and v[i]>v[j])+int(v[j-1]>v[j] and v[i]<v[j])
               for i in range(k,len(v)-k) for j in range(i+2,len(v)-k)
               if not long or j-i+1>L)
def mak(v): return q(v)+des(v)
def weights(a,v,d,lam,reflection):
    m=len(v);A=sum(x<a for x in v);D=sum(x<d for x in v);e=int(a<d)
    t=D-A if reflection else A
    gaps=(m-D,D-t,t) if e else (m-A,A-D,D)
    assert min(gaps)>=0 and sum(gaps)==m
    W=sum(x*y for x,y in zip(gaps,lam))
    return A,D,e,W,gaps
def F(w,lam,reflection):
    a,d=w[0],w[-1];v=w[1:-1];m=len(v)
    A,D,e,W,_=weights(a,v,d,lam,reflection)
    h=int(v[0]>d)+sum(x<d<y for x,y in zip(v,v[1:]))
    C=(1-e)*(1-int(v[0]<a)-int(v[0]<d))
    return mak(v)+1-h+D*int(v[-1]>d)+C+W
def switched(y,d):
    R=T=direct=0
    for i in range(len(y)):
        for j in range(i+2,len(y)):
            r=int(y[i]>d>y[i+1] and y[j]<d)
            t=int(y[i]<d<y[i+1] and y[j]<d)
            left=int(y[i]>y[i+1] and y[i]>y[j])
            right=int(y[j-1]>y[j] and y[i]<y[j])
            assert r<=left
            R+=r;T+=t;direct+=left-r+t+right
    c=sum(x>d>z for x,z in zip(y,y[1:]));D=sum(z<d for z in y)
    assert R+c==T+D*int(y[0]>d)
    assert direct==q(y)-R+T
    return direct
def G_positive(w,lam,reflection):
    d,a=w[0],w[-1];y=w[1:-1]
    A,D,e,W,gaps=weights(a,y,d,lam,reflection)
    z=switched(y,d)+des(y)+e*int(y[-1]>d)+(1-e)*int(y[-1]<a)
    gap=sum((2-x)*v for x,v in zip(lam,gaps))
    assert gap==2*len(y)-W
    return z+gap
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--maxn',type=int,default=7)
    args=ap.parse_args()
    packet=[]
    for line in Path(__file__).with_name('EndpointGap55.txt').read_text().splitlines():
        a=[int(x) for x in line.split('|')[0].split()]
        assert len(a)==40
        packet.append(a)
    assert len(packet)==24 and [x[0] for x in packet]==list(range(24))
    fail=[x[0] for x in packet[12:] if x[2]!=2]
    assert fail==[12,15,17,19,20,21,22,23]
    comparisons=0; word_count=0; packet_checks=0
    for n in range(4,args.maxn+1):
        for w in permutations(range(1,n+1)):
            word_count+=1
            v=w[1:-1];y=v[::-1];assert q(v)+q(y)==N(n-2)-(n-3)
            assert mak(v)+mak(y)==N(n-2)
            for row in packet[:12]:
                ix,_,l0,l1,l2,rf=row[:6];lam=(l0,l1,l2)
                f=F(w,lam,rf);g=N(n)-F(w[::-1],lam,rf)
                assert f>=q(v)
                assert g==G_positive(w,lam,rf) and g>=0
                if l0==2: assert g>=q(v)
                if n<=5:
                    z=raw(w); M=mak(w)
                    assert f==M+sum(a*b for a,b in zip(row[6:],z))
                    assert g==M+sum(a*b for a,b in zip(packet[ix+12][6:],z))
                    packet_checks+=2
                comparisons+=1
    witness_count=0
    for row in packet[12:]:
        ix,_,l0,l1,l2,rf=row[:6]
        if l0==2: continue
        mu=2-l0
        for k in range(9):
            for L in range(3,11):
                H=max(1,k);D=mu*H+k+L;n=D+H+2
                # e=1, t=0 when lambda1=2, t=D otherwise.
                t=0 if l1==2 else D
                A=D-t if rf else t
                d=D+2;a=1 if A==0 else D+1
                low=list(range(2,D+2)) if A==0 else list(range(1,D+1))
                high=list(range(D+3,n+1))
                w=(d,*high,*low,a)
                assert sorted(w)==list(range(1,n+1))
                assert n>=2*max(2,k+1)
                g=N(n)-F(w[::-1],(l0,l1,l2),rf)
                assert g==mu*H+1==G_positive(w,(l0,l1,l2),rf)
                assert q(w,k,L,True)>=mu*H+2>g
                witness_count+=1
    print('PASS literal words',word_count,'family comparisons',comparisons,
          'coordinate checks',packet_checks,'witnesses',witness_count,'uncovered rows',fail)
if __name__=='__main__':main()
