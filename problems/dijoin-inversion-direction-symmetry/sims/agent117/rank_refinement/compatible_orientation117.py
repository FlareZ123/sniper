"""Exact nullity-orientation split of compatible cross-marked matchings.

low_a1_distribution(N,l,cat,C,kind,max_l) returns J counts for which the
compatible low-rank orientation has right nullity a0+1, a0=N/2-C/2.
Use se only with o=0, oo only with o=2; the marked B edge is cross.
kind='special' intersects the exceptional single-cross B component.
Subtract from the corresponding marked_inactive117 cross/special count
to obtain the low-a0 class. High-rank counterparts swap a0 and a0+1.
"""
from functools import lru_cache as cache
from math import comb
from exact_cross61 import pack
from marked_inactive117 import Z,factorial_coefficient,distribution

@cache(None)
def h_tables(N,max_l):
    # H=R^(-x/2-2), R=1-(1-u^2)z^2. The coefficients are signed.
    assert 0<=N<248 and 0<=max_l<248
    tables=[{} for _ in range(N+1)]
    for h in range(N//2+1):
        out={}
        for l in range(min(h,max_l)+1):
            factor=Z(2,h,l)
            if not factor:continue
            for c in range(h+1):out[pack(l,0,2*c)]=factor*comb(h,c)*(-1)**c
        tables[2*h]=out
    return tuple(tables)

def kernels(cat,kind):
    if cat not in ('se','oo'):return ()
    if kind=='cross':return ((0,{(2,2):-2 if cat=='se' else -1}),)
    if kind=='special':
        return ((1,{(2,2):-1,(4,2):1,(4,4):-1}),) if cat=='oo' else ()
    raise ValueError(kind)

@cache(None)
def signed_moment(N,l,cat,C,j,kind='cross',max_l=32):
    dl=2 if cat=='oo' else 1;odd=2 if cat=='oo' else 0
    if N==0 or not dl<=l<=max_l or not 0<=C<=N or not 0<=j<=l-odd:return 0
    ll=l-dl-j
    if ll<0:return 0
    H=h_tables(N,max_l);result=0
    for a,P in kernels(cat,kind):
        for (degree,cross),v in P.items():
            cc=C-cross
            if cc<0 or degree>N:continue
            key=pack(ll,0,cc)
            for h in range(j,(N-degree)//2+1):
                M=N-degree-2*h;value=H[M].get(key,0)
                if value:
                    result+=v*factorial_coefficient(N,M,h)*Z(a,h,j)*value
    return result

@cache(None)
def signed_distribution(N,l,cat,C,kind='cross',max_l=32):
    if cat not in ('se','oo') or not 0<=C<=N or not 0<=l<=max_l:return ()
    top=min(l-(2 if cat=='oo' else 0),(N-C)//2)
    if top<0:return ()
    out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=signed_moment(N,l,cat,C,j,kind,max_l)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
    assert sum(out)==signed_moment(N,l,cat,C,0,kind,max_l)
    return tuple(out)

@cache(None)
def low_a1_distribution(N,l,cat,C,kind='cross',max_l=32):
    total=distribution(N,l,2 if cat=='oo' else 0,cat,C,0,kind,max_l)
    signed=signed_distribution(N,l,cat,C,kind,max_l)
    assert all(v==0 for v in signed[len(total):])
    out=[]
    for j,num in enumerate(total):
        diff=signed[j] if j<len(signed) else 0
        assert abs(diff)<=num and (num+diff)%2==0,(N,l,cat,C,j,kind,num,diff)
        out.append((num+diff)//2)
    return tuple(out)
