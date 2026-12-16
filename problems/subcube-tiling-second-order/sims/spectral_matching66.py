#!/usr/bin/env python3
"""Exact rational diagnostics for Agent66's graph matching spectral expansion.

Counts, determinants, resolvents and occupancies are exact; logarithms and the
reported errors use 70-digit Decimal arithmetic. No external dependencies.
This is a finite diagnostic, not the proof of the uniform asymptotic bounds.
"""
from decimal import Decimal as Dec, getcontext
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations, permutations
getcontext().prec = 70
PI = Dec('3.141592653589793238462643383279502884197169399375105820974944592307816')


def dec(x):
    x = F(x)
    return Dec(x.numerator) / Dec(x.denominator)


def clique(n):
    return [factorial(n)//(2**k*factorial(k)*factorial(n-2*k)) for k in range(n//2+1)]


def bipartite(d):
    return [comb(d,k)**2*factorial(k) for k in range(d+1)]


def tripartite(s):
    fs = [factorial(j) for j in range(s+1)]
    out = [0]*(3*s//2+1)
    for i in range(s+1):
        for j in range(s-i+1):
            for k in range(min(s-i,s-j)+1):
                out[i+j+k] += fs[s]**3//(fs[s-i-j]*fs[s-i-k]*fs[s-j-k]*fs[i]*fs[j]*fs[k])
    return out


def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,p in enumerate(a):
        for j,q in enumerate(b): out[i+j]+=p*q
    return out


def switched_cliques(d):
    n=d+1
    a,b,c=clique(n),clique(n-1),clique(n-2)
    u=a[:]
    for i,v in enumerate(c): u[i+1]-=v
    out=conv(u,u); out += [0]*(n+1-len(out))
    for shift,p in [(1,conv(b,b)),(2,conv(c,c))]:
        for j,v in enumerate(p): out[j+shift]+= (2 if shift==1 else 1)*v
    return out


def moments(poly,z):
    # Common integer denominator: no repeated rational normalization needed.
    p,q=z.numerator,z.denominator
    degree=len(poly)-1
    a=b=0
    for k,c in enumerate(poly):
        w=c*p**k*q**(degree-k)
        a+=w; b+=k*w
    return F(a,q**degree), F(b,a)


def identity(n): return [[F(i==j) for j in range(n)] for i in range(n)]
def mm(a,b): return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]
def add(a,b): return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]
def scale(a,c): return [[x*c for x in r] for r in a]
def trace(a): return sum(a[i][i] for i in range(len(a)))


def det_inv(a):
    n=len(a); a=[list(map(F,r))+s for r,s in zip(a,identity(n))]; det=F(1)
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i])
        if j!=i: a[i],a[j]=a[j],a[i]; det=-det
        p=a[i][i]; det*=p; a[i]=[x/p for x in a[i]]
        for j in range(n):
            if j!=i:
                c=a[j][i]
                a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return det,[r[n:] for r in a]


def switched_quotient(d):
    b=d-1
    return [[0,0,1,0,b,0],[0,0,0,1,b,0],
            [1,0,0,0,0,b],[0,1,0,0,0,b],
            [1,1,0,0,d-2,0],[0,0,1,1,0,d-2]]


def spectral(fam,d,x):
    # Returns exact det(I+xP), tr(P(I+xP)^-1), and tr((I+DP)(I+xP)^-1).
    if fam=='clique': ev=[(F(1),1),(-F(1,d),d)]
    elif fam=='bipartite': ev=[(F(1),1),(F(-1),1),(F(0),2*d-2)]
    elif fam=='tripartite': ev=[(F(1),1),(-F(1,2),2),(F(0),3*d//2-3)]
    else:
        p=scale(switched_quotient(d),F(1,d)); i=identity(6)
        determinant, inv=det_inv(add(i,scale(p,x)))
        t=trace(mm(p,inv)); u=trace(mm(add(i,scale(p,d)),inv))
        ev=[(-F(1,d),2*(d-2))]
        for t0,m in ev:
            determinant*=(1+x*t0)**m; t+=m*t0/(1+x*t0); u+=m*(1+d*t0)/(1+x*t0)
        return determinant,t,u
    determinant=F(1); t=u=F(0)
    for t0,m in ev:
        determinant*=(1+x*t0)**m; t+=m*t0/(1+x*t0); u+=m*(1+d*t0)/(1+x*t0)
    return determinant,t,u


def pressure_test():
    print('family D max D^2 pressure-error max D^2 occupancy-error max D^2 microcanonical-error')
    for d in (8,16,32,64,128):
        for fam,n,poly in [('clique',d+1,clique(d+1)),('bipartite',2*d,bipartite(d)),
                           ('tripartite',3*d//2,tripartite(d//2)),('switched',2*(d+1),switched_cliques(d))]:
            assert poly[0]==1 and poly[1]==n*d//2
            pe=oe=me=Dec(0); rel=Dec(0)
            delta=F(6*(d-1),(d+1)*d*d)
            for x in (F(1,4),F(1,2),F(3,4),F(9,10)):
                r=1-x; z=x/(r*r*d); v,mean=moments(poly,z)
                determinant,t,u=spectral(fam,d,x)
                pressure=2*dec(v).ln()/n
                pstar=-dec(x)-2*dec(r).ln()
                pe=max(pe,d*d*abs(pressure-pstar+dec(determinant).ln()/n))
                dx=x*r/(1+x); occupancy=2*mean/n
                oe=max(oe,dec(d*d*abs(occupancy-x+dx*t/n)))
                if fam=='switched':
                    _,mk=moments(clique(d+1),z)
                    gap=occupancy-2*mk/(d+1)
                    lead=dx/d*(1/(1+x)-u/n)
                    assert lead>0
                    rel=max(rel,dec(d*d*abs(gap-lead)/(x**3*delta)))
                m=round(x*n/2); y=F(2*m,n)
                if 0<y<1 and m<len(poly) and poly[m]>0:
                    r2=1-y; det2,_,_=spectral(fam,d,y)
                    Q=2*(Dec(poly[m]).ln()-m*Dec(d).ln())/n
                    Fy=-dec(y)-dec(y)*dec(y).ln()-2*dec(r2)*dec(r2).ln()
                    approx=Fy-dec(det2).ln()/n-(PI*n*dec(y*r2/(1+y))).ln()/n
                    me=max(me,d*d*abs(Q-approx))
            print(f'{fam:11} {d:3} {pe:.7f} {oe:.7f} {me:.7f}',end='')
            if fam=='switched': print(f' weighted-gap-residual={rel:.7f}',end='')
            print()


def graph_from_edges(n,edges):
    a=[[0]*n for _ in range(n)]
    for u,v in edges: a[u][v]=a[v][u]=1
    return a


def walk_test():
    # All labelled regular graphs on <=5 vertices, plus selected 6- and 8-vertex graphs.
    graphs=[]
    for n in range(3,6):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=graph_from_edges(n,[e for j,e in enumerate(es) if mask>>j&1])
            d=sum(a[0])
            if d>=2 and all(sum(r)==d for r in a): graphs.append(a)
    graphs += [graph_from_edges(6,[(i,(i+1)%3) for i in range(3)]+[(i+3,(i+1)%3+3) for i in range(3)]+[(i,i+3) for i in range(3)]),
               graph_from_edges(8,[(i,i^(1<<j)) for i in range(8) for j in range(3) if i<i^(1<<j)])]
    exact_checks=0
    for a in graphs:
        n=len(a); d=sum(a[0]); p=scale(a,F(1,d)); i=identity(n); aa=-F(1,d)
        delta=1-F(1,d)-F(d,n)*trace(mm(mm(p,p),p))
        for x in (F(1,4),F(1,2),F(3,4)):
            _,inv=det_inv(add(i,scale(p,x)))
            q=mm(add(i,scale(p,d)),inv)
            b=add(p,scale(i,-aa)); b2=mm(b,b)
            hermite=scale(add(b,scale(b2,-x/(1+x))),F(d)/(1+x*aa))
            rhs=scale(mm(mm(add(i,scale(p,-1)),b2),inv),F(d)*x*x/((1+x*aa)*(1+x)))
            assert add(hermite,scale(q,-1))==rhs
            assert trace(hermite)/n==1/(1+x)
            gap=1/(1+x)-trace(q)/n
            assert gap>=x*x*delta/((1+x)**2*(1-x/d))
            exact_checks+=1
        walks=[(v,) for v in range(n)]
        for l in range(1,5):
            walks=[w+(u,) for w in walks for u in range(n) if a[w[-1]][u]]
            W=0; CW=0; ksum=0; hs=0; ha=0
            for w in walks:
                coll=len(set(w))!=len(w)
                wedge=any(a[u][v] and a[v][z] and u!=z and not a[u][z] for u,v,z in permutations(set(w),3))
                W+=wedge; CW+=wedge and coll
                h=sum(u!=w[-1] and not a[u][w[-1]] for u in w[:-1])
                ha+=h
                if not coll: hs+=h
            total=n*d**l
            assert F(W,total)<=(l+1)**3*delta
            assert F(CW,total)<=(l+1)**5*delta/d
            assert F(ha-hs,total)<=(l+1)**6*delta/d
            exact_checks+=3
    print('exact Hermite/resolvent and walk-event checks:',exact_checks,'on',len(graphs),'regular labelled graphs')

if __name__=='__main__':
    walk_test(); pressure_test()
