"""Exact marked-cross matching counts with inactive-component information.

distribution(N,l,o,cat,C,q,kind) returns counts indexed by J, the total
number of inactive (=zero-cross) components. q is the number of DISTINCT
marked components which are inactive. kind is 'total', 'cross', or 'same'
(the latter means the marked B edge is noncross, as in exact_cross61).
The initial marked A edge is fixed; the B mark ranges over all its edges.
No Hamiltonian condition or signed-order orientation is imposed here.
"""
from functools import lru_cache as cache
from math import comb,factorial
from exact_cross61 import D,S,T,kernels,mul,scale,add,pack,unpack

def shift(poly,z=0,u=0):return {(a+z,b+u):v for (a,b),v in poly.items()}

@cache(None)
def h_tables(N,max_l):
    assert 0<=N<248 and 0<=max_l<248
    tables=[{0:1}]
    for m in range(N):
        out={}
        def append(src,dl,do,dc,factor):
            if not factor:return
            offset=pack(dl,do,dc)
            for key,value in src.items():
                l,o,c=unpack(key)
                if l+dl>max_l or c+dc>m+1:continue
                target=key+offset
                out[target]=out.get(target,0)+factor*value
        append(tables[m],1,1,1,1)
        if m>=1:
            for c in (0,2):
                append(tables[m-1],1,0,c,m)
                append(tables[m-1],0,0,c,m*(2*m+6))
        if m>=2:
            append(tables[m-2],1,1,1,m*(m-1))
            append(tables[m-2],1,1,3,-m*(m-1))
        if m>=3:
            factor=m*(m-1)*(m-2)
            for c,sgn in ((0,1),(2,-2),(4,1)):
                append(tables[m-3],1,0,c,-factor*sgn)
                append(tables[m-3],0,0,c,-factor*(m+5)*sgn)
        out={key:value for key,value in out.items() if value}
        assert all(value>0 for value in out.values())
        tables.append(out)
    return tuple(tables)

@cache(None)
def shifted_poly(h,a):
    p=[1]
    for i in range(h):
        out=[0]*(len(p)+1)
        for j,v in enumerate(p):out[j]+=2*(a+i)*v;out[j+1]+=v
        p=out
    return tuple(p)

@cache(None)
def Z(a,h,j):
    if not 0<=j<=h:return 0
    return factorial(2*h)*shifted_poly(h,a)[j]//((1<<h)*factorial(h))

@cache(None)
def typed_kernels(cat,q,kind):
    """Terms (a,dl,do,P) for K^(q) D^2; denominator (1-z^2)^a.

    The full q-marked kernel is v^q K^(q), with v recording inactive
    components. The G_v exponential counts all remaining components.
    """
    assert kind in ('total','cross','special')
    if kind=='special':
        # The B-mark component is odd, is distinct from the A-mark
        # component, and its marked edge is its unique cross B edge.
        # Its cross-pointed component series is u*z/(1-z^2).
        if cat=='eo':
            I=(2,2,1,shift(mul(D,D),3,1))
            if q==0:
                return ((1,2,1,shift(mul(D,S[0]),1,1)),
                        (I[0],I[1],I[2],scale(I[3],-1)))
            if q==1:return (I,)
        if cat=='oo' and q==0:
            return ((1,2,2,shift(mul(D,S[1]),1,1)),)
        return ()
    base={c:(dl,do,P,Q) for c,dl,do,P,Q in kernels()}
    dl,do,P,Q=base[cat]
    B=P if kind=='total' else Q
    original=(0,dl,do,B)
    DD=mul(D,D)
    if cat=='se':
        I=(2,1,0,scale(shift(DD,2),2))
        if kind=='cross':return (original,) if q==0 else ()
        if q==0:return (original,(I[0],I[1],I[2],scale(I[3],-1)))
        if q==1:return (I,)
        return ()
    if cat=='ee':
        E=(1,2,0,shift(mul(D,S[0] if kind=='total' else T[0]),2))
        F=(2,2,0,shift(DD,4))
        if kind=='cross':
            if q==0:return (original,(E[0],E[1],E[2],scale(E[3],-1)))
            if q==1:return (E,)
            return ()
        if q==0:return (original,(E[0],E[1],E[2],scale(E[3],-2)),F)
        if q==1:return ((E[0],E[1],E[2],scale(E[3],2)),(F[0],F[1],F[2],scale(F[3],-2)))
        if q==2:return (F,)
        return ()
    if cat=='eo':
        O=(1,2,1,shift(mul(D,S[1] if kind=='total' else T[1]),2))
        factor=2 if kind=='total' else 1
        if q==0:return (original,(O[0],O[1],O[2],scale(O[3],-factor)))
        if q==1:return ((O[0],O[1],O[2],scale(O[3],factor)),)
        return ()
    return (original,) if q==0 else ()

@cache(None)
def factorial_coefficient(N,M,h):
    assert M+2*h<=N-1
    return factorial(N-1)//(factorial(M)*factorial(2*h))

@cache(None)
def moment(N,l,o,cat,C,q,j,kind='total',max_l=32):
    if N==0:return 0
    if kind=='same':
        return moment(N,l,o,cat,C,q,j,'total',max_l)-moment(N,l,o,cat,C,q,j,'cross',max_l)
    if not 0<=o<=l<=max_l or not 0<=C<=N or not 0<=j<=l-o:return 0
    H=h_tables(N,max_l)
    result=0
    for b in range(min(q,j)+1):
        chosen=j-b
        multiplier=comb(q,b)
        for a,dl,do,P in typed_kernels(cat,q,kind):
            ll=l-dl-chosen;oo=o-do
            if not 0<=oo<=ll:continue
            for (degree,cross),v in P.items():
                cc=C-cross
                if cc<0 or degree>N:continue
                key=pack(ll,oo,cc)
                for h in range(chosen,(N-degree)//2+1):
                    M=N-degree-2*h
                    value=H[M].get(key,0)
                    if value:
                        result+=multiplier*v*factorial_coefficient(N,M,h)*Z(a,h,chosen)*value
    assert result>=0,(N,l,o,cat,C,q,j,kind,result)
    return result

@cache(None)
def distribution(N,l,o,cat,C,q,kind='same',max_l=32):
    if not 0<=o<=l<=max_l or not 0<=C<=N:return ()
    total=moment(N,l,o,cat,C,q,0,kind,max_l)
    if not total:return ()
    top=min(l-o,(N-C)//2)
    out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=moment(N,l,o,cat,C,q,j,kind,max_l)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
        assert out[j]>=0,(N,l,o,cat,C,q,j,kind,'negative inverse')
    assert sum(out)==total
    assert all(v==0 for j,v in enumerate(out) if j<q)
    return tuple(out)

def special_distribution(N,l,o,cat,C,q,max_l=32):
    """Exceptional-capable marked subset, indexed by inactive count J.

    The B-mark edge is cross; its odd component has exactly one cross B
    edge and is different from the A-mark component. Consequently this
    is a subset of distribution(...,kind='cross'). Both orientations are
    still allowed: the direction of the ordered boundary is not imposed.
    """
    return distribution(N,l,o,cat,C,q,'special',max_l)

if __name__=='__main__':
    import time
    start=time.monotonic()
    H=h_tables(90,32)
    print('H tables seconds',time.monotonic()-start,'stored',sum(map(len,H)),flush=True)
    for cat,C in [('se',28),('se',42),('ee',28),('eo',28),('oo',48)]:
        o=0 if cat in ('se','ee') else 2
        for q in range(3):
            ds=distribution(90,20,o,cat,C,q,'same')
            if ds:print(cat,C,q,'bits',sum(ds).bit_length(),'tails',[(j,sum(ds[j:])/sum(ds)) for j in (5,8,11,13,15)],flush=True)
    print('seconds',time.monotonic()-start,flush=True)
