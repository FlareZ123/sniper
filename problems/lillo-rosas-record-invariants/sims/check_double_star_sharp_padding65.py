#!/usr/bin/env python3
"""Exact diagnostics for double-star sharp padding (standard library only)."""
import argparse
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial

def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def weights(a,b):
    d,e=a+1,b+1; n=d+e; out=Counter()
    for k in range(2,n+1):
        out[(k,)]+= (k-1)*factorial(n-2)
    for L in range(1,n):
        cdf=[0]*(d+2)
        for t in range(d,-1,-1):
            cdf[t]=cdf[t+1]+choose(d,t)*choose(e,L-t)
        for i in range(max(0,L-1-b),min(a,L-1)+1):
            j=L-1-i
            z,rem=divmod(factorial(n)*cdf[i+1],d*e*comb(n,L))
            assert rem==0
            key=tuple(sorted((k for k in (i+1,j+1) if k>=2),reverse=True))
            out[key]+=z
    assert sum(out.values())==factorial(n)
    assert out[()]*n*e==factorial(n)
    return out

@lru_cache(None)
def K(p,q):
    return sum((Q(comb(q,j)*(-1)**(q-j)*2**j,p+j+1) for j in range(q+1)),Q(0))

def threshold(a,b):
    if (a+b)%2==0: return None
    if a%2: return 0 if a>=b-1 or (a,b)==(1,4) else 1
    return 2 if a>b else 3

def sign(k):
    return (-1)**(sum(k)-len(k))

def check_threshold(a,b):
    d,e=a+1,b+1;n=d+e
    if (a+b)%2==0:
        s= -Q(1,2*(n-1)) if a%2 else -Q(a*b,2*d*e*(n-1))
        assert s<0
        return s,None
    if a%2:
        s=Q(b+2,2*n*e)
        c=(d*(d-b)+e*(3-n*(2*K(d,b)+K(b,d))))/Q(2*d*n*e)
    else:
        s=Q(a,2*n*d)
        c=-s*(2+Q(n,a)*(2*K(d,b)+K(b,d)-Q(1,e)))
    t=threshold(a,b)
    assert c+t*s>=0 and (t==0 or c+(t-1)*s<0),(a,b,c,s,t)
    return s,c

def poly_power(p,t):
    # (t-(t+1)x)^p
    return [comb(p,i)*t**(p-i)*(-t-1)**i for i in range(p+1)]

def one_minus(p):
    return [comb(p,i)*(-1)**i for i in range(p+1)]

def triangle(A,B):
    return sum((Q(x*y,(i+1)*(i+j+2)) for i,x in enumerate(A)
                for j,y in enumerate(B)),Q(0))

def pgf_formula(a,b,t):
    n=a+b+2;d,e=a+1,b+1;h=n-1;m=n-2
    alpha=Q(a,e*n*h);beta=Q(1,d*e);sigma=(-1)**e
    B0=(alpha*t**n-sigma*beta*t**d+Q(t,h)+Q(a,d*n))/(t+1)**2
    U=t**a*triangle(one_minus(a),poly_power(b,t))
    V=t**b*triangle(poly_power(a,t),one_minus(b))
    return B0+(t-1)*(U+V)+(t-1)**2*Q(t**m,n*e)

def check_pgf(a,b):
    n=a+b+2;W=weights(a,b);fn=factorial(n)
    s,c=check_threshold(a,b)
    assert sum(Q(sign(k)*v,fn) for k,v in W.items())==s
    if c is not None:
        assert sum(Q(sign(k)*(n-sum(k)-1)*v,fn) for k,v in W.items())==c
        # n+1 distinct points verify the degree-n polynomial after
        # multiplying by (t+1)^2; use n+3 points for degree n+2.
        for t in range(n+3):
            assert sum(Q(sign(k)*v*t**(n-sum(k)),fn) for k,v in W.items())==pgf_formula(a,b,t)

@lru_cache(None)
def cycle_schur(cycles):
    # Murnaghan--Nakayama multiplication by a power sum via beta-set lifts.
    if not cycles: return {():1}
    r=cycles[-1]; prev=cycle_schur(cycles[:-1]); L=sum(cycles)
    out=Counter()
    for p,c in prev.items():
        beta=[(p[i] if i<len(p) else 0)+L-i-1 for i in range(L)]
        occupied=set(beta)
        for x in beta:
            y=x+r
            if y in occupied: continue
            b=sorted((occupied-{x})|{y},reverse=True)
            q=tuple(v-L+i+1 for i,v in enumerate(b) if v-L+i+1)
            ht=sum(x<v<y for v in beta)
            out[q]+=c*(-1)**ht
    return {p:c for p,c in out.items() if c}

@lru_cache(None)
def add_box(p):
    q=[p+(1,)]
    for i in range(len(p)):
        if i==0 or p[i]<p[i-1]:
            q.append(p[:i]+(p[i]+1,)+p[i+1:])
    return tuple(q)

def pieri(D):
    R=Counter()
    for p,v in D.items():
        if v:
            for q in add_box(p): R[q]+=v
    return R

def schur(a,b,M):
    n=a+b+2;W=weights(a,b); source={}
    for cy,w in W.items():
        if cy:
            c=source.setdefault(sum(cy),Counter())
            for p,v in cycle_schur(cy).items(): c[p]+=w*v
    D=Counter({():W[()]})
    for j in range(1,n+M+1):
        D=pieri(D)
        D.update(source.get(j,{}))
    assert D[(n+M,)]==factorial(n)
    return D

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-order",type=int,default=28)
    parser.add_argument("--threshold-limit",type=int,default=80)
    args=parser.parse_args()
    ct=0
    for a in range(1,args.threshold_limit+1):
        for b in range(1,args.threshold_limit+1):
            check_threshold(a,b);ct+=1
    print("Exact near-column thresholds:",ct,flush=True)
    ct=0
    for a in range(1,11):
        for b in range(1,11):
            check_pgf(a,b);ct+=1
    print("Weight and signed-pgf identities:",ct,flush=True)
    failures=[];ct=0
    for n in range(5,args.max_order+1,2):
        for a in range(1,n-2):
            b=n-a-2;M=threshold(a,b);D=schur(a,b,M)
            # Corroborate character formula directly via the exact expansions.
            s,c=check_threshold(a,b);N=n+M;fn=factorial(n)
            assert Q(D[(1,)*N],fn)==s
            assert Q(D[(2,)+(1,)*(N-2)],fn)==c+M*s
            neg=[(p,v) for p,v in D.items() if v<0]
            if neg:
                extra=0
                while neg and extra<12:
                    D=pieri(D);extra+=1
                    neg=[(p,v) for p,v in D.items() if v<0]
                failures.append((a,b,M,M+extra,not neg))
            ct+=1
        print("Finished order",n,"cumulative pairs",ct,"failures",len(failures),flush=True)
    print("FULL EXPANSION failures at proposed minimum (a,b,M,final,positive):",failures,flush=True)
    print("Exact expansions:",ct,flush=True)

if __name__=="__main__": main()
