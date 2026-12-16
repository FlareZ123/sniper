"""Exact radical-rank census for incompatible oo classes (o>=4).

rank_distribution(N,l,o,C,cR,kind,max_l,a1) returns exact rank-cR
counts indexed by J. Cross a1=True/False fixes right nullity a0+1/a0;
None sums orientations. Same-color None counts both orientations rank
by rank. Eta layers are computed lazily; coefficients 0,1,2,3 are tested.

zero_distribution(N,l,o,C,kind,max_l,a1) returns counts indexed by J.
For cross/special marks a1=True or False specifies right nullity a0+1
or a0; a1=None sums their zero-radical counts. For a same-color mark,
use a1=None: exactly one of its two orientations has beta_b=0 when the
other component bits vanish. Thus this counts orientations, before the
Hamiltonian cap. Every marked component is odd, so q=0.

For o=2 only the zero-rank auxiliary component coefficients are compared
with radical_full117. The actual c_R interpretation here requires oo,
o>=4; no incompatible-radical theorem is asserted for o=2.
"""
from functools import lru_cache as cache
from math import comb
from exact_cross61 import D,S,T,mul,add,scale,pack,unpack
from marked_inactive117 import Z,factorial_coefficient
from radical_full117 import R,UZ,diff,falling,typed_kernels as full_kernels

@cache(None)
def rank_kernels(kind,a1):
    # (eta degree, inactive denominator power, numerator)/4D^2R^2.
    U=mul(UZ,D);SR=mul(S[1],R);TR=mul(T[1],R);DR=mul(D,R)
    Am=add(SR,scale(U,-1));Ap=add(SR,U)
    if kind=='special':
        P0=scale(mul(mul(UZ,Am),DR),2);P1=scale(mul(mul(UZ,Ap),DR),2)
        if a1 is True:return ((0,1,P0),(1,1,P1))
        if a1 is False:return ((1,1,P0),(2,1,P1))
        return ((0,1,P0),(1,1,add(P0,P1)),(2,1,P1))
    if kind=='same':assert a1 is None
    assert kind in ('same','cross')
    if a1 is None:
        B=T[1] if kind=='cross' else add(S[1],scale(T[1],-1));BR=mul(B,R)
        return ((0,0,scale(mul(Am,BR),2)),(1,0,scale(mul(add(Am,Ap),BR),2)),(2,0,scale(mul(Ap,BR),2)))
    Bp=add(TR,U);Bm=add(TR,scale(U,-1));B0,B1=(Bp,Bm) if a1 else (Bm,Bp)
    return ((0,0,mul(Am,B0)),(1,0,add(mul(Ap,B0),mul(Am,B1))),(2,0,mul(Ap,B1)))

@cache(None)
def h_tables(N,max_l):
    # H=exp(x*(Ce+Ce^-)/2+xy*Co)/(D^2 R^2).
    assert 0<=N<248 and 0<=max_l<248
    P=mul(D,R)
    A=scale(add(mul(R,diff(D)),scale(mul(D,diff(R)),2)),-1)
    B=scale(diff(P),-16)
    O=scale(mul(R,{(0,1):1,(2,1):1,(2,3):-1}),8)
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
        for (z,u),v in P.items():
            if z and z<=m:append(tables[m-z+1],0,0,u,-8*v*falling(m,z))
        for (z,u),v in A.items():
            if z<=m:append(tables[m-z],1,0,u,v*falling(m,z))
        for (z,u),v in B.items():
            if z<=m:append(tables[m-z],0,0,u,v*falling(m,z))
        for (z,u),v in O.items():
            if z<=m:append(tables[m-z],1,1,u,v*falling(m,z))
        assert all(v%8==0 for v in out.values())
        tables.append({k:v//8 for k,v in out.items() if v})
    return tuple(tables)

@cache(None)
def kernels(kind,a1):
    if kind=='same':
        assert a1 is None
        return full_kernels('oo',0,'same',False)
    assert kind in ('cross','special')
    if a1 is None:return full_kernels('oo',0,kind,False)
    if a1:return full_kernels('oo',0,kind,True)
    if kind=='special':return ()
    return full_kernels('oo',0,kind,False)+tuple((a,scale(P,-1)) for a,P in full_kernels('oo',0,kind,True))

@cache(None)
def weights(N,a,degree,chosen):
    out=[]
    for h in range(chosen,(N-degree)//2+1):
        z=Z(a,h,chosen)
        if z:
            M=N-degree-2*h
            out.append((M,factorial_coefficient(N,M,h)*z))
    return tuple(out)

# Exact eta layers. H_eta adds eta*x*(Ce-Ce^-)/2 in the exponent.
@cache(None)
def h_layer(N,max_l,c):
    if c==0:return h_tables(N,max_l)
    previous=h_layer(N,max_l,c-1)
    P=mul(D,R)
    A=scale(add(mul(R,diff(D)),scale(mul(D,diff(R)),2)),-1)
    A1=add(scale(mul(R,diff(D)),-1),scale(mul(D,diff(R)),2))
    B=scale(diff(P),-16)
    O=scale(mul(R,{(0,1):1,(2,1):1,(2,3):-1}),8)
    tables=[{}]
    for m in range(N):
        out={}
        def append(src,dl,do,dc,factor):
            if not factor:return
            offset=pack(dl,do,dc)
            for key,value in src.items():
                l,o,u=unpack(key)
                if l+dl>max_l or u+dc>m+1:continue
                target=key+offset
                out[target]=out.get(target,0)+factor*value
        for (z,u),v in P.items():
            if z and z<=m:append(tables[m-z+1],0,0,u,-8*v*falling(m,z))
        for (z,u),v in A.items():
            if z<=m:append(tables[m-z],1,0,u,v*falling(m,z))
        for (z,u),v in B.items():
            if z<=m:append(tables[m-z],0,0,u,v*falling(m,z))
        for (z,u),v in O.items():
            if z<=m:append(tables[m-z],1,1,u,v*falling(m,z))
        for (z,u),v in A1.items():
            if z<=m:append(previous[m-z],1,0,u,v*falling(m,z))
        assert all(v%8==0 for v in out.values())
        tables.append({k:v//8 for k,v in out.items() if v})
    return tuple(tables)

@cache(None)
def moment(N,l,o,C,j,kind='cross',max_l=32,a1=None):
    if N==0 or not 2<=o<=l<=max_l or not 0<=C<=N or not 0<=j<=l-o:return 0
    ll=l-2-j;oo=o-2
    if not 0<=oo<=ll:return 0
    H=h_tables(N,max_l);result=0
    for a,P in kernels(kind,a1):
        for (degree,cross),v in P.items():
            cc=C-cross
            if cc<0 or degree>N:continue
            key=pack(ll,oo,cc)
            for M,coefficient in weights(N,a,degree,j):
                value=H[M].get(key,0)
                if value:result+=v*coefficient*value
    assert result>=0 and result%4==0,(N,l,o,C,j,kind,a1,result)
    return result//4

@cache(None)
def zero_distribution(N,l,o,C,kind='cross',max_l=32,a1=None):
    total=moment(N,l,o,C,0,kind,max_l,a1)
    if not total:return ()
    top=min(l-o,(N-C)//2)
    out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=moment(N,l,o,C,j,kind,max_l,a1)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
        assert out[j]>=0,(N,l,o,C,j,kind,a1,'negative inverse')
    assert sum(out)==total
    return tuple(out)

@cache(None)
def rank_moment(N,l,o,C,cR,j,kind='cross',max_l=32,a1=None):
    if N==0 or not 2<=o<=l<=max_l or not 0<=C<=N or not 0<=j<=l-o or cR<0:return 0
    ll=l-2-j;oo=o-2
    if not 0<=oo<=ll:return 0
    result=0
    for eta,a,P in rank_kernels(kind,a1):
        if eta>cR:continue
        H=h_layer(N,max_l,cR-eta)
        for (degree,cross),v in P.items():
            cc=C-cross
            if cc<0 or degree>N:continue
            key=pack(ll,oo,cc)
            for M,coefficient in weights(N,a,degree,j):
                value=H[M].get(key,0)
                if value:result+=v*coefficient*value
    assert result>=0 and result%4==0,(N,l,o,C,cR,j,kind,a1,result)
    return result//4

@cache(None)
def rank_distribution(N,l,o,C,cR,kind='cross',max_l=32,a1=None):
    total=rank_moment(N,l,o,C,cR,0,kind,max_l,a1)
    if not total:return ()
    top=min(l-o,(N-C)//2);out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=rank_moment(N,l,o,C,cR,j,kind,max_l,a1)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
        assert out[j]>=0,(N,l,o,C,cR,j,kind,a1,'negative inverse')
    assert sum(out)==total
    return tuple(out)
