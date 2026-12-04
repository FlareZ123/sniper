#!/usr/bin/env python3
"""Exact weak-largest-mode girth-six certificate. Python stdlib only.
Build degree_mode_slots_agent62.cpp, then pass the executable as argv[1].
"""
from fractions import Fraction as F
from math import comb,isqrt
import subprocess,sys

# Five small residual duals, no solver needed. The 567 other residuals
# use just a Hall row and the outside count lower bound.
MENU={
 10:{'hall3':112,'hall4':116,'hall5':154,'marklower':727,'numlower':1000,'quad4':5},
 16:{'hall3':27,'hall4':21,'hall5':26,'hall6':34,'hall7':35,'hall8':71,'marklower':388,'numlower':1000,'quad4':1},
 18:{'hall2':1,'hall3':1,'hall4':2,'hall5':1,'hall6':1,'hall7':1,'hall8':1,'hall9':5,'marklower':5,'numlower':100},
 20:{'hall10':6,'hall6':1,'hall7':1,'hall8':1,'hall9':1,'numlower':100},
 22:{'hall10':1,'hall11':5,'hall5':1,'hall6':1,'hall7':1,'hall8':1,'hall9':1,'markedpair':1,'marklower':5,'numlower':100},
}

def pair_lower(k,t):
    K=k+1
    return max(0,K*t-comb(t,2)-k,2*t-comb(t,2),(2*K*t-t*t+2*t-2*k+1)//2)

def cover_max(k,t):
    return min(k-1,(t*t-4*t+2*k)//(2*t),(t*(k-3)+2*k)//(3*t))

def bounds(k,t,c):
    K=k+1
    fm=min(k+comb(t,2),t+isqrt(t*k*(k-1)),t*(k-1))
    lo=max(2,K*t-fm-comb(t,2),K*t-comb(t,2)-k+(t+1)//2,(t*(2*K-k+c+1)+1)//2-k)
    hi=min(t*(k-c),3*t*t-1-k)
    def lowsq(n):
        q,r=divmod(n,t)
        return t*q*(q+1)*(2*q+1)//6+r*(q+1)**2
    ns=[N for N in range(lo,hi+1) if t*K*K+lowsq(k+N-t)<=(k+N)*(k+N-1)]
    return (min(ns),max(ns),fm) if ns else None

def hall(k,j,r,u):
    J=j+r-1
    return (j-r)*((J>=u)-(J<=k-u))

def single(k,t,c,lo):
    for u in range(1,k+1):
        hs=[min(hall(k,j,r,u) for r in range(1,min(c,j,k-j)+1)) for j in range(1,k-c+1)]
        for q in sorted(set(h for h in hs if h>0)):
            gap=t*sum(min(0,h-q) for h in hs)+q*lo
            if gap>0:return gap
    return 0

def multi(k,t,c,lo,fmax,w):
    K=k+1; af=rhs=mark=count=markedpair=quad=0; halls=[]
    for name,y in w.items():
        assert type(y) is int and y>0
        if name=='numlower':count-=y;rhs-=y*lo
        elif name=='marklower':mark-=y;af-=y;rhs-=y*K*t
        elif name=='markedpair':markedpair+=y;af+=y;rhs+=y*(comb(t,2)+k-(t+1)//2)
        elif name.startswith('hall'):
            u=int(name[4:]);assert 1<=u<=k;halls.append((u,y))
        elif name.startswith('quad'):
            s=int(name[4:]);assert s>=0;quad+=4*y;af+=4*y*k*s;rhs+=y*k*(4*(k*t-t)+k*s*s)
        else:raise ValueError(name)
    lower=min(0,af*fmax)
    for j in range(1,k-c+1):
        best=0
        for r in range(1,min(c,j,k-j)+1):
            v=count+sum(y*hall(k,j,r,u) for u,y in halls)
            for m in range(min(r,t)+1):
                Q=m*(j-1)+(k-1)*m*(m-1)
                best=min(best,v+mark*m+markedpair*comb(m,2)+quad*Q)
        lower+=t*best
    return lower-rhs

def analytic_constants():
    k=1024
    # These are upper bounds for every k>=1024.
    assert F(1,2)+F(3,k)+F(2,32)<F(19,25)**2
    assert 2*(1-F(1,18)-F(19,25))>F(6,25)
    assert F(1,2)+F(188,25*k)<F(5,7)**2
    assert F(6*k,25)>225 and F(1,k)+F(1,15)<F(1,14)
    assert F(5,7)+F(7,6)<2 and k*k>=100**3
    A=F(5,9)*(F(1,2)+F(32,375)+F(2,100))+(2+F(5,9))**2/(4*F(5,9)*F(3*k,7))
    assert A<F(11,32)
    margin=F(49,10368)-F(41,27648)-F(101,32*k)
    assert margin==F(427,2654208)>0

def main():
    analytic_constants()
    ls=subprocess.check_output([sys.argv[1],'weak'],text=True).splitlines()
    counts=tuple(map(int,ls[0].split())); assert counts==(298302,221878,2573)
    pairs=[tuple(map(int,line.split())) for line in ls[1:]]
    assert len(set(pairs))==len(pairs)==counts[-1] and sum(counts)==1023*1022//2
    assert all(2<=t<=k<=1023 for k,t in pairs)
    pairs=[(k,t) for k,t in pairs if k+pair_lower(k,t)<3*t*t]
    assert len(pairs)==142
    triples=[(k,t,c) for k,t in pairs for c in range(1,cover_max(k,t)+1)]
    assert len(triples)==634
    nb=ns=nm=0; multi_cases=[];gaps=[]
    for k,t,c in triples:
        bd=bounds(k,t,c)
        if bd is None:nb+=1;continue
        lo,hi,fm=bd
        g=single(k,t,c,lo)
        if g>0:ns+=1;gaps.append(g);continue
        g=multi(k,t,c,lo,fm,MENU[k]);assert g>0,(k,t,c,g)
        nm+=1;multi_cases.append((k,t,c,g));gaps.append(g)
    assert (nb,ns,nm)==(62,567,5)
    print('PASS weak max:',counts,'global survivor pairs:',len(pairs),'cover triples:',len(triples),'bound/single/multi:',(nb,ns,nm),'min gap:',min(gaps))
    print('Five multi cases:',multi_cases)

if __name__=='__main__':main()
