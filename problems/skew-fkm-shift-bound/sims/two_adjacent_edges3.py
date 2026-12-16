#!/usr/bin/env python3
"""Exact endpoint and integral carry checks for two adjacent joining edges."""
from pure_square_eventual3 import square_Q_numerators,mul
from math import comb,factorial
from fractions import Fraction

def endpoint(d,C,L):
    X2=[1,2*(L-1),(L-1)**2];Y2=[1,-2,1]
    Ypow=[1];p=[C[-1]]
    for c in reversed(C[:-1]):
        Ypow=mul(Ypow,Y2);p=mul(p,X2)
        for k,v in enumerate(Ypow):p[k]+=c*v
    p=mul(p,[comb(d+1,j)*(L-1)**j for j in range(d+2)])
    return mul(p,[0,2*L,L*(L-2)])

def divX(p,L):
    q=[p[0]]
    for v in p[1:-1]:q.append(v-(L-1)*q[-1])
    assert p[-1]==(L-1)*q[-1]
    return q

def carry(c,d,L):
    n=3*d+3; e=n-(1 if L==3 else 2)
    scale=Fraction(factorial(n),4*factorial(2*d+3)*4**d*L**n)
    v=c[1:] if L==3 else c[1:-1]
    assert len(v)==e+1
    start=[]
    for j in range(e+1):
        w=scale*L**(e-j)*sum(v[i]*comb(e-i,j-i)*(-(L-1))**(j-i) for i in range(j+1))
        assert w.denominator==1
        start.append(w.numerator)
    coeff={(i,e-i,0):v for i,v in enumerate(start)}
    for b in range(e,0,-1):
        for a in range(e-b+1):
            c=e-b-a
            q,r=divmod(coeff.get((a,b,c),0),L)
            coeff[a,b,c]=r
            coeff[a+1,b-1,c]=coeff.get((a+1,b-1,c),0)+(L-1)*q
            coeff[a,b-1,c+1]=coeff.get((a,b-1,c+1),0)+q
    assert min(coeff.values())>=0,(d,L,min(coeff.values()))
    out=[0]*(e+1)
    for (a,b,c),w in coeff.items():
        if w:
            v0=w*L**(e-b)
            for k in range(b+1):out[a+k]+=v0*comb(b,k)*(L-1)**k
    assert all(Fraction(w,L**e)==scale*v[i] for i,w in enumerate(out))

def main(D,caps=(3,4)):
    C=dict(square_Q_numerators(D+1))
    for L in caps:
        H={d:endpoint(d,c,L) for d,c in C.items()}
        count=splits=carries=0
        for d in range(2,D+1):
            V=divX(H[d+1],L)
            YH=mul(H[d],[1,-2,1])
            for a in range(1,d//2+1):
                b=d-a
                s=factorial(2*d+3)//(factorial(2*a+1)*factorial(2*b+1))
                prod=mul(mul(H[a],H[b]),[1,L-1] if L==3 else [3,L-3])
                if L==3:c=[s*v+w for v,w in zip(prod,V)]
                else:c=[s*v+2*(2*d+3)*(2*d+2)*w-u for v,w,u in zip(prod,YH,V)]
                assert len(c)==3*d+4 and c[0]==0
                if L==4:assert c[-1]==0
                interior=c[1:] if L==3 else c[1:-1]
                assert min(interior)>0,(L,d,a,min(interior))
                if d<50:
                    carry(c,d,L);carries+=1
                else:
                    e=3*d+3-(1 if L==3 else 2)
                    M=Fraction(factorial(3*d+3),factorial(2*d+3)*2**((d+1)//2+3))
                    assert M.denominator==1 and M>(L-1)*e*L**e
                splits+=1;count+=len(interior)
        print('cap',L,'splits',splits,'endpoint signs',count,'explicit small integral carries',carries,'all passed',flush=True)
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 60,tuple(map(int,sys.argv[2:])) or (3,4))
