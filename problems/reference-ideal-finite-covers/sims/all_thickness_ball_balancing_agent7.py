#!/usr/bin/env python3
"""Exact replay of positive telescoping identities and sharp onset of ordinary ball gap."""
from ordinary_band_balancing_agent7 import H, add, sub, mul, power, geom, mon, scale, S, base, divide_t, prefix

def positive(N,m):
    h=(N-1)//2;P=base(N,h);Ps=[base(N,i) for i in range(h+1)]
    V=mul(mon(N//2),geom(N//2))if N%2==0 else [0]
    U=[None]+[scale(mul(mon(N-i),geom(i)),2)for i in range(1,h+1)]
    delta=[None]+[mul(mon(i),geom(N-2*i))for i in range(1,h+1)]
    T=[add(*delta[i+1:])for i in range(h+1)]
    C=[None]+[mul([1,1],geom(i))for i in range(1,h+1)]
    d=add(mul(V,power(P,m)),*(mul(U[i],power(C[i],m))for i in range(1,h+1)))
    e=add(*(mul(mul(U[i],add(T[i-1],T[i])),power(C[i],m))for i in range(1,h+1)))
    if h:
        first=mul(mul(mon(1),U[1]),S(m,C[1],Ps[0]))
        d=add(d,mul(T[0],first));e=add(e,mul(power(T[0],2),first))
    for i in range(1,h):
        bracket=sub(mul(mul(mon(1),U[i+1]),S(m,C[i+1],Ps[i])),mul(U[i],S(m,C[i],Ps[i])))
        assert min(bracket)>=0
        d=add(d,mul(T[i],bracket));e=add(e,mul(power(T[i],2),bracket))
    assert min(d)>=0 and min(e)>=0
    return d,e

def main():
    rec=exchanges=0
    for N in range(2,25):
        hs=[H(N,m)for m in range(12)];P=base(N,(N-1)//2)
        ds=[divide_t(sub(hs[m+1],mul(P,hs[m])))for m in range(11)]
        es=[divide_t(sub(mul(P,ds[m]),ds[m+1]))for m in range(10)]
        for m in range(10):
            d,e=positive(N,m);assert d==ds[m] and e==es[m];rec+=1
        for m in range(10):
            for n in range(m+2,12):
                delta=divide_t(divide_t(sub(mul(hs[m+1],hs[n-1]),mul(hs[m],hs[n]))))
                b=prefix(mul([1,2,1],delta));gap=(N-1)*(n-m-1)
                assert b[:N]==[0]*N and b[N]==gap and min(b[N:])>=gap
                exchanges+=1
    print(f'PASS: {rec} positive recurrence identities, {exchanges} all-radius exchange certificates and exact onset')
if __name__=='__main__':main()
