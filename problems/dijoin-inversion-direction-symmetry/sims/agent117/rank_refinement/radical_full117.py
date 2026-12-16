"""Exact compatible-low census for maximal polar radical r=l=N-d.

radical_full_distribution(N,l,cat,C,q,kind,max_l,low_a1) returns counts
indexed by inactive components J. Use se/o=0 or oo/o=2. With low_a1=True
it additionally requires a cross B mark and low right nullity a0+1.
kind='special' means the single-cross, distinct odd B-mark component.
All counts precede the Hamiltonian restriction.
"""
from functools import lru_cache as cache
from math import comb
from exact_cross61 import D,S,T,mul,add,scale,pack,unpack
from marked_inactive117 import Z,factorial_coefficient,typed_kernels as old_kernels

R={(0,0):1,(2,0):-1,(2,2):1}
UZ={(1,1):1}
def diff(poly):return {(z-1,u):z*v for (z,u),v in poly.items() if z}
def falling(n,k):
    out=1
    for j in range(k):out*=n-j
    return out

@cache(None)
def h_tables(N,max_l):
    """H=D^(-x/8-2)*R^(-x/4-2), as M! [z^M] H.

    Its exact differential equation is
    8 D R H' = -[(x+16)R D' + (2x+16)D R'] H.
    """
    assert 0<=N<248 and 0<=max_l<248
    P=mul(D,R)
    A=scale(add(mul(R,diff(D)),scale(mul(D,diff(R)),2)),-1)
    B=scale(diff(P),-16)
    tables=[{0:1}]
    for m in range(N):
        out={}
        def append(src,dl,dc,factor):
            if not factor:return
            offset=pack(dl,0,dc)
            for key,value in src.items():
                l,o,c=unpack(key)
                if l+dl>max_l or c+dc>m+1:continue
                target=key+offset
                out[target]=out.get(target,0)+factor*value
        for (z,u),v in P.items():
            if z and z<=m:append(tables[m-z+1],0,u,-8*v*falling(m,z))
        for (z,u),v in A.items():
            if z<=m:append(tables[m-z],1,u,v*falling(m,z))
        for (z,u),v in B.items():
            if z<=m:append(tables[m-z],0,u,v*falling(m,z))
        assert all(v%8==0 for v in out.values())
        tables.append({k:v//8 for k,v in out.items() if v})
    return tuple(tables)

@cache(None)
def typed_kernels(cat,q,kind,low_a1):
    """Terms (a,P) with universal denominator 4*D^2*R^2*(1-z^2)^a.

    The omitted marked-component factor is x for se and x^2*y^2 for oo.
    """
    if kind=='total':
        assert not low_a1
        return typed_kernels(cat,q,'same',False)+typed_kernels(cat,q,'cross',False)
    DD=mul(D,D);RR=mul(R,R);DR=mul(D,R)
    if cat=='se':
        if kind=='special':return ()
        if low_a1:
            assert kind=='cross'
            if q:return ()
            base=old_kernels('se',0,'cross')[0][3]
            signed=scale(mul(mul(UZ,UZ),DD),-4)
            return ((0,add(scale(mul(base,RR),2),signed)),)
        parts=((kind,1),) if kind!='same' else (('total',1),('cross',-1))
        return tuple((a,scale(mul(P,RR),4*sgn)) for ki,sgn in parts for a,dl,do,P in old_kernels(cat,q,ki))
    if cat!='oo' or q:return ()
    A=add(mul(S[1],R),scale(mul(UZ,D),-1))
    if kind=='special':
        # The B-mark component contains no other cross edge, so its
        # parity is zero and maximal-radical implies low_a1 automatically.
        return ((1,scale(mul(mul(UZ,A),DR),2)),)
    if low_a1:
        assert kind=='cross'
        B=add(mul(T[1],R),mul(UZ,D))
        return ((0,mul(A,B)),)
    B=T[1] if kind=='cross' else add(S[1],scale(T[1],-1))
    return ((0,scale(mul(mul(A,B),R),2)),)

@cache(None)
def moment(N,l,cat,C,q,j,kind='cross',max_l=32,low_a1=False):
    dl=2 if cat=='oo' else 1;odd=2 if cat=='oo' else 0
    if N==0 or not dl<=l<=max_l or not 0<=C<=N or not 0<=j<=l-odd:return 0
    H=h_tables(N,max_l);result=0
    for b in range(min(q,j)+1):
        chosen=j-b;ll=l-dl-chosen
        if ll<0:continue
        multiplier=comb(q,b)
        for a,P in typed_kernels(cat,q,kind,low_a1):
            for (degree,cross),v in P.items():
                cc=C-cross
                if cc<0 or degree>N:continue
                key=pack(ll,0,cc)
                for h in range(chosen,(N-degree)//2+1):
                    M=N-degree-2*h;value=H[M].get(key,0)
                    if value:
                        result+=multiplier*v*factorial_coefficient(N,M,h)*Z(a,h,chosen)*value
    assert result>=0 and result%4==0,(N,l,cat,C,q,j,kind,low_a1,result)
    return result//4

@cache(None)
def radical_full_distribution(N,l,cat,C,q,kind='cross',max_l=32,low_a1=False):
    total=moment(N,l,cat,C,q,0,kind,max_l,low_a1)
    if not total:return ()
    top=min(l-(2 if cat=='oo' else 0),(N-C)//2)
    out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=moment(N,l,cat,C,q,j,kind,max_l,low_a1)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
        assert out[j]>=0,(N,l,cat,C,q,j,kind,low_a1,'negative inverse')
    assert sum(out)==total
    assert all(v==0 for j,v in enumerate(out) if j<q)
    return tuple(out)
