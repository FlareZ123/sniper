#!/usr/bin/env python3
"""Exact signs and integer carries for D^a +/- D +/- D^c, a,c>=1."""
from pure_square_eventual3 import square_Q_numerators,mul
from two_adjacent_edges3 import endpoint,divX
from fractions import Fraction as Q
from math import comb,factorial

def add(*terms):
    n=max(len(p) for _,p in terms);out=[0]*n
    for s,p in terms:
        for i,v in enumerate(p):out[i]+=s*v
    return out

def bound31():
    x=Q(21,10)
    def atan_bounds(q,n):
        a=sum((Q((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),Q(0))
        b=a+Q((-1)**n,(2*n+1)*q**(2*n+1))
        return min(a,b),max(a,b)
    a,b=atan_bounds(5,12);c,d=atan_bounds(239,4)
    pi_lo,pi_hi=16*a-4*d,16*b-4*c
    t0,t1=pi_lo/(2*x),pi_hi/(2*x)
    def sin_bounds(t,n):
        a=sum(((-1)**k*t**(2*k+1)/factorial(2*k+1) for k in range(n)),Q(0))
        b=a+(-1)**n*t**(2*n+1)/factorial(2*n+1)
        return min(a,b),max(a,b)
    sl=sin_bounds(t0,8)[0];sh=sin_bounds(t1,8)[1]
    wl,wh=Q(21615,10000),Q(21616,10000)
    assert wl < 1/sh**2 < 1/sl**2 < wh
    sl=x*(x*x-1)/(3*wh);sh=x*(x*x-1)/(3*wl);ah=2*(wh-1)/x;uh=wh/x;dd=ah-sl
    z=(2-wl)*sl+ah*ah*(sh-2+uh)+2*(uh-1)*ah*dd+uh*dd*dd
    assert z < -Q(1,100)
    print('uniform x=21/10 bound',z,flush=True)

def carry(c,d,L):
    n=3*d+3; e=n-(2 if L==3 else 1)
    scale=Q(factorial(n),4*factorial(2*d+4)*4**d*L**n)
    v=c[1:-1] if L==3 else c[1:]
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
    for t in (0,1,2,5):
        assert sum(w*t**a*(t+1)**b*(t+L)**c for (a,b,c),w in coeff.items() if w)==scale*sum(w*t**i*(t+L)**(e-i) for i,w in enumerate(v))

def main(D,caps=(3,4)):
    C=dict(square_Q_numerators(D+1));bound31()
    for L in caps:
        H={d:endpoint(d,c,L) for d,c in C.items()}
        count=splits=carries=obstructions=0
        for d in range(3,D+1):
            den=factorial(2*d+4)
            V=divX(H[d+1],L)
            YH=mul(H[d],[1,-2,1]);s0=den//factorial(2*d+1);s1=den//factorial(2*d+3)
            for a in range(1,(d-1)//2+1):
                b=d-1-a
                s2=den//(factorial(2*a+1)*factorial(2*b+3))
                s3=den//(factorial(2*a+3)*factorial(2*b+1))
                s4=den//(factorial(2*a+1)*6*factorial(2*b+1))
                s5=den//(factorial(2*a+3)*factorial(2*b+3))
                P=add((s2,mul(mul(H[a],H[b+1]),[1,-1])),(s3,mul(mul(H[a+1],H[b]),[1,-1])),(s4,mul(mul(H[a],H[1]),H[b])))
                W=mul(divX(H[a+1],L),divX(H[b+1],L))
                if L==3:
                    c=add((1,P),(s1,V),(-s5,W))
                    bad=add((1,P),(2*s0,YH),(-s1,V),(s5,W))
                    assert bad[-1]==0 and bad[-2]<0,(d,a)
                    obstructions+=1
                else:c=add((1,P),(2*s0,YH),(-s1,V),(s5,W))
                assert len(c)==3*d+4 and c[0]==0
                if L==3:assert c[-1]==0
                interior=c[1:-1] if L==3 else c[1:]
                assert min(interior)>0,(L,d,a,min(interior))
                if d<50:
                    carry(c,d,L);carries+=1
                else:
                    e=3*d+3-(2 if L==3 else 1)
                    M=Q(factorial(3*d+3),factorial(2*d+4)*2**((d+1)//2+4))
                    assert M.denominator==1 and M>(L-1)*e*L**e
                splits+=1;count+=len(interior)
        print('cap',L,'splits',splits,'endpoint signs',count,'explicit small integral carries',carries,'cap3 obstructions',obstructions,'all passed',flush=True)
if __name__=='__main__':
    import sys;main(int(sys.argv[1]) if len(sys.argv)>1 else 60,tuple(map(int,sys.argv[2:])) or (3,4))
