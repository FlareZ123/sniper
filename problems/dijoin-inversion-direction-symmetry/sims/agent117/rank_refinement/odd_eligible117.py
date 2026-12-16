"""Exact necessary w-label eligibility count for compatible components.

eligible_distribution(N,l,cat,C,q,kind,max_l) counts marked matchings in
the compatible se/o=0 or oo/o=2 categories which admit the following
necessary odd-total common-kernel labels w:
the A-mark endpoints are both 1, every other A edge has opposite values,
every unmarked B edge has equal values, the B-mark has opposite values,
and every unmarked cross B edge has both values 0.

The returned tuple is indexed by the inactive component count J. It is
an exact relaxed matching count, before the Hamiltonian or orientation
conditions. A-mark is fixed and all B marks are counted.
"""
from functools import lru_cache as cache
from math import comb
from exact_cross61 import pack,unpack,mul,scale,add
from marked_inactive117 import factorial_coefficient,Z

@cache(None)
def h_tables(N,max_l):
    """H=exp(x Ce*)/Q^2, stored as M! [z^M] H.

    Q=(1-z^2)^2-u^2*z^4,
    Ce*=-log(Q)/2+log(1-z^2)/2.
    """
    assert 0<=N<248 and 0<=max_l<248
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
        if m>=1:
            append(tables[m-1],1,0,m)
            append(tables[m-1],0,0,m*(3*m+5))
        if m>=3:
            f=m*(m-1)*(m-2)
            append(tables[m-3],0,0,-f*(3*m+7))
            append(tables[m-3],0,2,f*(m+5))
            append(tables[m-3],1,0,-2*f)
            append(tables[m-3],1,2,2*f)
        if m>=5:
            f=m*(m-1)*(m-2)*(m-3)*(m-4)
            append(tables[m-5],0,0,f*(m+3))
            append(tables[m-5],0,2,-f*(m+3))
            append(tables[m-5],1,0,f)
            append(tables[m-5],1,2,-f)
        out={k:v for k,v in out.items() if v}
        assert all(v>0 for v in out.values())
        tables.append(out)
    return tuple(tables)

@cache(None)
def typed_kernels(cat,q,kind):
    # Each term (a,P) means P/(Q^2*(1-z^2)^a). The omitted component
    # powers are x^2*y^2 for oo and x for se; v^q records marked inactive.
    if kind=='total':return typed_kernels(cat,q,'same')+typed_kernels(cat,q,'cross')
    if cat=='oo':
        if q:return ()
        if kind=='same':return ((0,{(6,2):2}),)
        if kind=='cross':return ((1,{(4,2):1,(6,2):-2,(8,2):1,(8,4):1}),)
        if kind=='special':return ((1,{(4,2):1,(6,2):-2,(8,2):1,(8,4):-1}),)
    elif cat=='se':
        if kind=='special':return ()
        if kind=='cross':return ((0,{(4,2):4,(6,2):-4}),) if q==0 else ()
        if kind=='same':
            Q={(0,0):1,(2,0):-2,(4,0):1,(4,2):-1}
            inactive={ (z+2,u):2*v for (z,u),v in mul(Q,Q).items() }
            if q==0:
                return ((0,{(2,0):2,(4,0):-4,(6,0):2,(6,2):2}),
                        (2,scale(inactive,-1)))
            if q==1:return ((2,inactive),)
            return ()
    else:return ()
    raise ValueError(kind)

@cache(None)
def typed_moment(N,l,cat,C,q,j,kind='cross',max_l=32):
    dl=2 if cat=='oo' else 1
    odd=2 if cat=='oo' else 0
    if N==0 or not dl<=l<=max_l or not 0<=C<=N or not 0<=j<=l-odd:return 0
    H=h_tables(N,max_l);result=0
    for b in range(min(q,j)+1):
        chosen=j-b;ll=l-dl-chosen
        if ll<0:continue
        multiplier=comb(q,b)
        for a,P in typed_kernels(cat,q,kind):
            for (degree,cross),v in P.items():
                cc=C-cross
                if cc<0 or degree>N:continue
                key=pack(ll,0,cc)
                for h in range(chosen,(N-degree)//2+1):
                    M=N-degree-2*h;value=H[M].get(key,0)
                    if value:
                        result+=multiplier*v*factorial_coefficient(N,M,h)*Z(a,h,chosen)*value
    assert result>=0,(N,l,cat,C,q,j,kind,result)
    return result

@cache(None)
def moment(N,l,C,j,kind='cross',max_l=32):
    return typed_moment(N,l,'oo',C,0,j,kind,max_l)

@cache(None)
def eligible_distribution(N,l,cat,C,q,kind='cross',max_l=32):
    """Necessary odd-total common eligibility, including inactive marks.

    Use cat='se' only for o=0, or cat='oo' only for o=2. kind='special'
    is the exact intersection with the single-cross B-mark exceptional
    subset. It is zero for se. Other kind conventions match the census.
    """
    total=typed_moment(N,l,cat,C,q,0,kind,max_l)
    if not total:return ()
    top=min(l-(2 if cat=='oo' else 0),(N-C)//2)
    out=[0]*(top+1)
    for j in range(top,-1,-1):
        out[j]=typed_moment(N,l,cat,C,q,j,kind,max_l)-sum(comb(k,j)*out[k] for k in range(j+1,top+1))
        assert out[j]>=0,(N,l,cat,C,q,j,kind,'negative inverse')
    assert sum(out)==total
    assert all(v==0 for j,v in enumerate(out) if j<q)
    return tuple(out)

@cache(None)
def eligible_oo_distribution(N,l,C,kind='cross',max_l=32):
    return eligible_distribution(N,l,'oo',C,0,kind,max_l)

if __name__=='__main__':
    from time import monotonic
    from marked_inactive117 import distribution
    start=monotonic()
    for C in (28,36,40,44,48):
        for kind in ('same','cross'):
            ds=eligible_oo_distribution(90,20,C,kind)
            base=distribution(90,20,2,'oo',C,0,kind)
            assert all(v<=base[j] for j,v in enumerate(ds))
            print('C',C,kind,'ratio',sum(ds)/sum(base) if base else None,'Jmax',len(ds)-1,flush=True)
    print('seconds',monotonic()-start)
