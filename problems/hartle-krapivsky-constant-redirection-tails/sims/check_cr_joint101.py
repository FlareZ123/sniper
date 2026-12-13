#!/usr/bin/env python3
"""Check explicit spectral-integral coefficients of the CR joint law."""
from fractions import Fraction as F
import mpmath as mp


def poly_h(n):
    prev = []
    cur = [F(1)]
    yield cur
    for l in range(n):
        out = [F(0)]*max(len(cur),len(prev)+1)
        for j,c in enumerate(cur): out[j] += F(2*l+1,l+1)*c
        if l >= 1:
            for j,c in enumerate(prev): out[j+1] -= F(l-1,l+1)*c
        while len(out)>1 and not out[-1]: out.pop()
        prev,cur=cur,out
        yield cur


def joint_rows(max_k):
    old=[F(1,2)]
    yield old
    for k in range(2,max_k+1):
        row=[F(0)]*k
        for l in range(k-1,-1,-1):
            src=F(0)
            if l: src+=(1 if k==2 else l-1)*old[l-1]
            if l+1<k: src+=(l+1)*row[l+1]
            row[l]=src/(1+2*l)
        yield row
        old=row


def protected_integral(k):
    def fn(w):
        if not w: return mp.mpf(0)
        return w*mp.exp(-k*mp.log1p(w*w)-(mp.pi-mp.atan(w))/w)/(-mp.expm1(-mp.pi/w))
    return mp.quad(fn,[0,mp.mpf('.1'),1,10,mp.inf])


def main():
    mp.mp.dps=55
    max_k=12
    h=list(poly_h(max_k))
    assert h[0]==[1] and h[1]==[1] and h[2]==[F(3,2)]
    assert h[3]==[F(5,2),-F(1,3)] and h[4]==[F(35,8),-F(4,3)]
    P={k:protected_integral(k) for k in range(2,max_k+1)}
    ncheck=0
    for k,row in enumerate(joint_rows(max_k),1):
        if k==1: continue
        for l,n in enumerate(row):
            assert all(k-j>=2 for j in range(len(h[l])))
            value=sum((mp.mpf(c.numerator)/c.denominator)*P[k-j] for j,c in enumerate(h[l]))
            assert abs(value-mp.mpf(n.numerator)/n.denominator)<mp.mpf('1e-40'),(k,l,value,n)
            ncheck+=1
    print('All',ncheck,'joint probabilities vs exact rational recurrence: PASS')
    C=mp.e*(mp.pi/2)**(mp.mpf(1)/3)*mp.sqrt(mp.pi/3)
    for k in [100,1000,10000,100000]:
        scale=(mp.pi/(2*k))**(mp.mpf(1)/3)
        Q=k*scale**2
        def fn(u):
            w=u*scale
            if not w:return mp.mpf(0)
            return u*mp.exp(-k*mp.log1p(w*w)-(mp.pi-mp.atan(w))/w+3*Q)/(-mp.expm1(-mp.pi/w))
        ratio=scale**2*mp.quad(fn,[0,mp.mpf('.5'),1,2,mp.inf])*k**(mp.mpf(5)/6)/C
        print('protected degree ratio',k,mp.nstr(ratio,12))

if __name__=='__main__':main()
