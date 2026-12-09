"""Finite constructive checks for the fixed-odd palette residue limit."""
from collections import Counter, defaultdict
from decimal import Decimal as D, localcontext, ROUND_HALF_EVEN
from fractions import Fraction as F
from itertools import combinations
from math import comb
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location("phase",Path(__file__).with_name("quadratic-phase-check-agent48.py"))
_phase=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_phase)
stats=_phase.stats

def maskset(d,r): return [sum(1<<j for j in c) for c in combinations(range(d),r)]

def paired_rows(N,a,b):
    if N==0:
        assert not any(a+b);return Counter()
    events=defaultdict(lambda:[0,0]);events[0];events[N]
    for side,counts in enumerate((a,b)):
        p=0
        for i,v in enumerate(counts):
            assert 0<=v<=N
            end=p+v
            if v:
                if end<=N: events[p][side]^=1<<i;events[end][side]^=1<<i
                else:
                    events[p][side]^=1<<i;events[N][side]^=1<<i
                    events[0][side]^=1<<i;events[end-N][side]^=1<<i
            p=end%N
        assert p==0
    out=Counter();ma=mb=0;last=0
    for t,(x,y) in sorted(events.items()):
        if t>last:out[ma,mb]+=t-last
        ma^=x;mb^=y;last=t
    assert ma==mb==0 and sum(out.values())==N
    return out

def realize(d,n,A,B,T):
    s=d//2;t0=s*(s+1);L=2*comb(d,s)**2
    np=sum(A)-s*n;nm=n-np
    assert sum(A)+sum(B)==n*d and sum(map(sum,T))==n*t0
    am=[sum(T[i])-s*A[i] for i in range(d)];ap=[A[i]-am[i] for i in range(d)]
    bp=[sum(T[i][j] for i in range(d))-s*B[j] for j in range(d)];bm=[B[j]-bp[j] for j in range(d)]
    if not(0<=np<=n and all(0<=x<=np for x in ap+bp) and all(0<=x<=nm for x in am+bm)):return None
    assert (sum(ap),sum(bp),sum(am),sum(bm))==((s+1)*np,s*np,s*nm,(s+1)*nm)
    C=paired_rows(np,ap,bp)+paired_rows(nm,am,bm)
    nn,_,_,aa,bb,T0=stats(C,d);assert(nn,aa,bb)==(n,A,B)
    M=[[T[i][j]-T0[i][j] for j in range(d)] for i in range(d)]
    assert all(sum(row)==0 for row in M) and all(sum(M[i][j] for i in range(d))==0 for j in range(d))
    budget=sum(abs(M[i][j]) for i in range(d-1) for j in range(d-1))
    for r in (s,s+1):
        for a in maskset(d,r):
            for b in maskset(d,d-r):C[a,b]+=budget
    for i in range(d-1):
        for j in range(d-1):
            u=sum(1<<l for l in [x for x in range(d-1) if x!=i][:s]);v=sum(1<<l for l in [x for x in range(d-1) if x!=j][:s-1]);h=M[i][j]
            C[u|1<<i,v|1<<j]+=h;C[u|1<<(d-1),v|1<<(d-1)]+=h
            C[u|1<<i,v|1<<(d-1)]-=h;C[u|1<<(d-1),v|1<<j]-=h
    N=n+budget*L;nn,_,_,aa,bb,TT=stats(C,d)
    assert all(v>=0 for v in C.values()) and nn==N
    assert aa==[x+budget*L//2 for x in A] and bb==[x+budget*L//2 for x in B]
    assert TT==[[x+budget*L*t0//d**2 for x in row] for row in T]
    assert all(not c or x.bit_count() in (s,s+1) for (x,y),c in C.items())
    return N,aa,bb,TT,C

def dec(x):return D(x.numerator)/D(x.denominator) if isinstance(x,F) else D(x)
def nearint(x):return int(x.to_integral_value(rounding=ROUND_HALF_EVEN))
def phase_approx(theta,phase,limit):
    return min(range(limit+1),key=lambda j:abs(theta*j-phase-nearint(theta*j-phase)))
def target_star(d,residue):
    t0=(d//2)*(d//2+1);r=(-residue*t0)%d
    M=[[int(i==0 and j<r) for j in range(d)] for i in range(d)]
    return [[F(M[i][j])-F(sum(M[i]),d)-F(sum(M[l][j] for l in range(d)),d)+F(r,d*d) for j in range(d)] for i in range(d)]

def approximate(d,residue,limit,target):
    s=d//2;q=d-1;t0=s*(s+1);L=2*comb(d,s)**2
    theta=(D(q)/D(q-1)).ln()/(D(q*q)/D(q*q-1)).ln();delta=(D(q*q)/D(q*q-1)).ln()
    mu0=F(residue*t0,d*d)
    u=[target[i][0] for i in range(d)];v=[target[0][j]-target[0][0] for j in range(d)]
    xi=[phase_approx(theta,dec(x-mu0),limit) for x in u]
    eta=[phase_approx(theta,dec(x),limit) for x in v[:-1]]
    eta.append(-sum(xi)-sum(eta));assert sum(xi)+sum(eta)==0
    n=residue+L*max(1,(2*d-residue+L-1)//L)
    for _ in range(40):
        A=[n//2+x for x in xi];B=[(n+1)//2+x for x in eta];mu=F(n*t0,d*d)
        T=[[nearint(theta*(xi[i]+eta[j])+dec(mu-target[i][j])) for j in range(d)] for i in range(d)]
        if sum(map(sum,T))!=n*t0:return None
        X=realize(d,n,A,B,T)
        if X is not None:
            N,AA,BB,TT,C=X;w=[[theta*(AA[i]+BB[j]-N)-D(TT[i][j])+dec(F(N*t0,d*d)) for j in range(d)] for i in range(d)]
            assert abs(sum(map(sum,w)))<D('1e-60')
            err=max(abs(w[i][j]-dec(target[i][j])) for i in range(d) for j in range(d));ratio=sum((delta*x).exp() for row in w for x in row)/D(d*d)
            return N,err,ratio
        n=residue+2*(n-residue)
    raise AssertionError('no feasible base')

if __name__=='__main__':
    with localcontext() as ctx:
        ctx.prec=80
        checks=0
        for d in (3,5,7):
            s=d//2;t0=s*(s+1);L=2*comb(d,s)**2
            assert L%(2*d*d)==0
            for r in range(d*d):
                n=r+L*max(1,(100*d-r+L-1)//L);mu=F(n*t0,d*d);h=mu.numerator//mu.denominator;rem=n*t0-d*d*h
                T=[[h+int(i*d+j<rem) for j in range(d)] for i in range(d)]
                X=realize(d,n,[n//2]*d,[(n+1)//2]*d,T)
                assert X is not None
                N,A,B,TT,C=X;assert all(a+b==N for a in A for b in B);assert max(x for row in TT for x in row)-min(x for row in TT for x in row)<=1
                checks+=1
            for r in (d,2*d,1,d+1):
                target=target_star(d,r)
                assert sum(map(sum,target))==0 and (sum(target[i][i] for i in range(d))-F(r*t0,d)).denominator==1
                for lim in (500,3000):
                    out=approximate(d,r,lim,target)
                    assert out is not None,(d,r,lim)
                    n,err,ratio=out;assert err<D('.05') and ratio>=1
                    print('approx',d,r,lim,'n',n,'max error',f'{err:.6g}','ratio',f'{ratio:.12f}')
                    checks+=1
        print('exact design and approximation checks',checks)
