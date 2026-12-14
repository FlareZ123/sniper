"""Exact multiplicities of symmetric-form factorizations over F2."""
from functools import lru_cache as cache
from math import prod
from tight import G,I,L,Q,high
from invariant61 import orth_order,sp_order
from update143 import restriction
from active49 import symtypes

@cache(None)
def types(n):
    return (True,False) if n>0 and n%2==0 else (True,) if n==0 else (False,)

@cache(None)
def group(n,alt):
    return sp_order(n) if alt else orth_order(n)

@cache(None)
def factor_count(v,c,alt,j,jalt):
    """# linear maps F:F2^v -> nonsingular C, F^T C F = fixed rank-j form."""
    if not 0<=j<=min(v,c) or alt not in types(c) or jalt not in types(j):return 0
    ans=0
    for ell in range(min(v-j,(c-j)//2)+1):
        for residual,num in symtypes(c,ell,alt):
            d=c-2*ell
            for complement in types(d-j):
                if residual != (jalt and complement):continue
                numF=group(d,residual)//group(d-j,complement)
                ans+=num*numF*Q(v-j,ell)*(1<<(j*ell))
    return ans

@cache(None)
def exact_section(m,v,z,c,alt):
    """Upper count of isotropic P of dim v and maps into nonsingular C
    making h|P + L^T C L zero, h on symplectic V with right nullity z.
    Exact factor weights, cumulative restriction caps; no random averaging.
    """
    if not 0<=v<=m or not 0<=z<=m or alt not in types(c):return 0
    top=min(c,v);weights=[max(factor_count(v,c,alt,j,jalt) for jalt in types(j)) for j in range(top+1)]
    for j in range(top-1,-1,-1):weights[j]=max(weights[j],weights[j+1])
    cap0=2*(m-v);allp=I(m,v);den=L(m-v);ans=0
    for j in range(top+1):
        delta=weights[j]-(weights[j+1] if j<top else 0)
        if not delta:continue
        cnt=min(allp,min(high(m,j+cap0),restriction(m,j+cap0,z,z))*G(m,v)//den)
        ans+=delta*cnt
    return ans
