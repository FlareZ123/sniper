#!/usr/bin/env python3
"""Exact all-integer parameter sign certificates for rational Dyck h-rows.
Uses numerical guesses only to propose rational witnesses, always checked exactly.
"""
from math import comb, factorial, gcd, isqrt
from functools import lru_cache
from fractions import Fraction
import argparse, time, sys, json, os, subprocess
from pathlib import Path

@lru_cache(None)
def fac(k): return factorial(k)
def C(u,p):
    if u==0: return int(p==0)
    return comb(u-1,p-1) if 1<=p<=u else 0

def packed(n,c,delta,a):
    """F[r] = r! c^r [x^r] exp(sum Q_r x^r), truncated in defect.
    J[r] = rc Q_r is integral by the cyclic stabilizer divisor lemma.
    Nonnegative bivariate polynomial convolution via carry-free integer packing.
    """
    K=n*c+2*delta; stride=K+1; J=[[] for _ in range(n+1)]; sums=[[0]*(delta+1) for _ in range(n+1)]
    for r in range(1,n+1):
        for w in range(delta+1):
            l=r*a-w; U=r*c+w; V=w; d=min(l,U+V)
            if l<=0:continue
            for k in range(1,d+1):
                W=comb(l,k)*sum(comb(k,p)*C(U,p)*C(V,k-p) for p in range(k+1))
                v,rem=divmod(r*c*W,l);assert rem==0
                if v:J[r].append((w*stride+k,v));sums[r][w]+=v
    weights=[[] for _ in range(n+1)]; T=[[1]+[0]*delta]
    for r in range(1,n+1):
        weights[r]=[fac(r-1)//fac(r-s)*c**(s-1) for s in range(1,r+1)]
        T.append([sum(b*sums[s][w]*T[r-s][v-w] for s,b in enumerate(weights[r],1) for w in range(v+1)) for v in range(delta+1)])
    bits=max(1,max(map(max,T)).bit_length()+1)
    # Align to bytes for efficient extraction.
    bits=(bits+7)//8*8; mask=(1<<(bits*stride*(delta+1)))-1
    JP=[sum(v<<(bits*i) for i,v in row) for row in J]
    F=[1]
    for r in range(1,n+1):
        F.append(sum(b*JP[s]*F[r-s] for s,b in enumerate(weights[r],1))&mask)
    raw=F[n].to_bytes(bits//8*stride*(delta+1),'little')
    off=bits//8*stride*delta; step=bits//8
    return [int.from_bytes(raw[off+k*step:off+(k+1)*step],'little') for k in range(K+1)]

def coeff(n,c,delta,a):
    K=n*c+2*delta; m=n*a-delta
    if m<=0: return []
    s=1+int(delta>0)
    exe=Path(__file__).with_name("row_sign_gmp")
    if exe.is_file() and os.environ.get("ROW_SIGN_PYTHON")!="1":
        V=list(map(int,subprocess.check_output([str(exe),str(n),str(c),str(delta),str(a)]).split()))
        assert len(V)==K+1
    else:V=packed(n,c,delta,a)
    return [V[k]*m**(K-k) for k in range(s,K+1)]

def trim(P):
    P=list(P)
    while P and not P[-1]: P.pop()
    while P and not P[0]: P.pop(0)
    return P

def ev(P,p,q):
    # q^deg P(p/q), no division.
    a=P[-1]; h=q
    for c in P[-2::-1]: a=a*p+c*h; h*=q
    return a

def sign(x): return (x>0)-(x<0)

def checked(P,ws):
    d=len(P)-1
    return len(ws)==d+1 and ws[0]==0 and all(ws[i]>ws[i+1] for i in range(d)) and all(sign(ev(P,w.numerator,w.denominator))==(-1)**i for i,w in enumerate(ws))

def witness(P):
    """Exact rational sign witnesses from integer root isolation; signs rechecked."""
    P=trim(P)
    if not P:return []
    assert P[0]>0 and P[-1]>0
    d=len(P)-1
    if d==0:return [Fraction(0)]
    if d==1:return [Fraction(0),Fraction(-2*P[0],P[1])]
    from sympy import Poly, Symbol, ZZ, Rational
    poly=Poly.from_list(P[::-1],Symbol('x'),domain=ZZ)
    for j in [0,2,4,8,16,32,64]:
        iv=poly.intervals() if j==0 else poly.intervals(eps=Rational(1,10**j))
        if len(iv)!=d or any(mult!=1 for _,mult in iv):
            raise ValueError('NON-SIMPLE OR NONREAL',P,iv)
        rs=[(Fraction(a),Fraction(b)) for (a,b),_ in iv][::-1]
        ws=[Fraction(0)]+[(rs[i][0]+rs[i+1][1])/2 for i in range(d-1)]+[rs[-1][0]-1]
        if checked(P,ws):return ws
    raise ValueError('NO SIGN WITNESSES',P)

def differences(v):
    out=[]
    while v:
        out.append(v[0]); v=[y-x for x,y in zip(v,v[1:])]
    return out

def shift(b,h):
    assert h>=0
    return [sum(x*comb(h,j-i) for j,x in enumerate(b[i:],i) if j-i<=h) for i in range(len(b))]

def val(b,h):
    return sum(x*comb(h,j) for j,x in enumerate(b) if j<=h)

def allpos(b):return b[0]>0 and all(x>=0 for x in b)
def lower(b,H):return b[0]+sum(x*comb(H,j) for j,x in enumerate(b) if j and x<0 and j<=H)

def scalar(B,ws):
    # B[k] is the Newton coefficient vector of C_{s+k}(a).
    d=len(B)-1; out=[]
    for i,w in enumerate(ws):
        p,q=w.numerator,w.denominator
        a=[(-1)**i*p**k*q**(d-k) for k in range(d+1)]
        out.append([sum(x*y for x,y in zip(a,col)) for col in zip(*B)])
    return out

def tail(bs):
    assert all(b[-1]>0 for b in bs)
    if all(allpos(b) for b in bs): return 0
    lo=0;hi=1
    while not all(allpos(shift(b,hi)) for b in bs): lo=hi;hi*=2
    while hi-lo>1:
        mid=(hi+lo)//2
        if all(allpos(shift(b,mid)) for b in bs):hi=mid
        else:lo=mid
    return hi

def extend(bs,L,H):
    # Inclusive integer interval [L,L+u].
    bb=[shift(b,L) for b in bs]
    assert all(b[0]>0 for b in bb)
    lo=0; hi=H+1
    while hi-lo>1:
        mid=(hi+lo)//2
        if all(lower(b,mid)>0 for b in bb):lo=mid
        else:hi=mid
    return lo

def certificate(g,delta,n,verbose=False):
    assert g%n==0 and n>=2 and delta>=1
    c=g//n; K=g+2*delta; s=2
    amin=max(2,delta//n+1)
    a0=max(amin,delta+1,(K+delta+n-1)//n)
    finite=0; points=0; cells=0
    start=time.monotonic()
    for a in range(amin,a0):
        if gcd(a,c)!=1:continue
        P=trim(coeff(n,c,delta,a))
        if not P:continue
        ws=witness(P);assert checked(P,ws);finite+=1;points+=len(ws)
    # Degree of every scaled coefficient is <= K-1; K consecutive evaluations.
    samples=[coeff(n,c,delta,a) for a in range(a0,a0+K)]
    B=[differences(list(col)) for col in zip(*samples)]
    # Nonpremise check at one extra point. Degree bound is analytic.
    assert [val(b,K) for b in B]==coeff(n,c,delta,a0+K)
    limit=[b[-1] for b in B]
    assert limit[0]>0 and limit[-1]>0
    ws=witness(limit);assert checked(limit,ws)
    bs=scalar(B,ws);t=tail(bs)
    assert all(allpos(shift(b,t)) for b in bs)
    points+=len(ws);cells+=1
    pos=0; small=0
    while pos<t:
        if gcd(a0+pos,c)!=1:pos+=1;continue
        P=[val(b,pos) for b in B]
        ws=witness(P);assert checked(P,ws)
        zz=scalar(B,ws)
        h=extend(zz,pos,t-1-pos)
        assert all(lower(shift(b,pos),h)>0 for b in zz)
        pos+=h+1; cells+=1;points+=len(ws)
        if h==0:small+=1
        if verbose and cells%50==0:print('  progress',g,delta,n,'at',pos,'of',t,'cells',cells,flush=True)
    return dict(g=g,delta=delta,n=n,a0=a0,tail=a0+t,finite=finite,cells=cells,points=points,singletons=small,sec=round(time.monotonic()-start,3))

def main():
    p=argparse.ArgumentParser();p.add_argument('lo',type=int);p.add_argument('hi',type=int,nargs='?');p.add_argument('--g',type=int);p.add_argument('--delta',type=int);p.add_argument('--n',type=int);p.add_argument('--verbose',action='store_true');args=p.parse_args()
    total=[]
    for K in range(args.lo,(args.hi or args.lo)+1):
        for d in range(1,(K-2)//2+1):
            g=K-2*d
            if args.g and g!=args.g or args.delta and d!=args.delta:continue
            for n in range(2,g+1):
                if g%n or args.n and n!=args.n:continue
                try: r=certificate(g,d,n,args.verbose)
                except ValueError as ex:
                    print('FAIL',g,d,n,str(ex)[:1000],flush=True);raise
                total.append(r);print(json.dumps(r),flush=True)
        v=[x for x in total if x['g']+2*x['delta']==K]
        print('BAND',K,'families',len(v),'finite',sum(x['finite'] for x in v),'cells',sum(x['cells'] for x in v),'points',sum(x['points'] for x in v),'max_tail',max([x['tail'] for x in v]+[0]),flush=True)
    print('PASS',len(total),'families',sum(x['cells'] for x in total),'cells',sum(x['points'] for x in total),'witnesses',flush=True)
if __name__=='__main__':main()
