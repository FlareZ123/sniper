#!/usr/bin/env python3
"""Exact (potentially expensive) multicolor single-order interaction test.

Input polynomial dictionaries with rational coefficients. K is symmetric
in k vector arguments of h colors, vanishes when any argument is the zero
vector; L(0)=0. F=sum of K over all ordered k-tuples (indices may repeat)
+sum L+c is promised nonnegative integer-valued. This does NOT verify
that value promise. For mixtures, all constituent kernels must already
be positive-box; the proof extends, but this implementation is single-order.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, ceil
from positive_box96 import clean, dominates, maximal_negative, box_decide, shift, Yes, No

# box coordinate = (base, free), representing base+y if free, else base.
def restrict(p, spec):
    out={}
    for e,c in p.items():
        terms={():c}
        for a,(b,f) in zip(e,spec):
            if f:
                terms={v+(j,):q*comb(a,j)*b**(a-j)
                       for v,q in terms.items() for j in range(a+1)}
            else:
                terms={v:q*b**a for v,q in terms.items()}
        for v,q in terms.items():
            out[v]=out.get(v,Q(0))+q
    return clean(out)

def common_cutoff(cert):
    return max([cert.threshold]+[common_cutoff(c) for c in cert.slices.values()])

def is_zero_point(B):
    return all(not f and b==0 for b,f in B)

def refine(K,L,k,B):
    r=sum(f for b,f in B)
    KB=restrict(K,B*k)
    LB=restrict(L,B)
    assert all(c>0 for c in KB.values())
    D={e[:r] for e in KB}
    covered=lambda e:any(dominates(a,e) for a in D)
    outside={e:c for e,c in LB.items() if not covered(e)}
    bad=maximal_negative(outside)
    if bad is not None:
        return No(("negative isolated box moment",B,bad))
    if r==0:
        return [B]
    delta=1
    while any(c<0 and not covered(e) for e,c in shift(LB,delta).items()):
        delta*=2
    upper=tuple((b+delta if f else b,f) for b,f in B)
    out=[upper]
    # disjoint lower slices, first free coordinate below delta
    for i,(b,f) in enumerate(B):
        if not f: continue
        for a in range(delta):
            sub=tuple((v+delta,g) if j<i and g else (v+a,False) if j==i else (v,g)
                      for j,(v,g) in enumerate(B))
            q=refine(K,L,k,sub)
            if isinstance(q,No): return q
            out.extend(q)
    return out

def poly_add(p,q):
    r=dict(p)
    for e,c in q.items(): r[e]=r.get(e,Q(0))+c
    return clean(r)

def poly_mul(p,q):
    r={}
    for e,c in p.items():
        for f,d in q.items():
            g=tuple(a+b for a,b in zip(e,f))
            r[g]=r.get(g,Q(0))+c*d
    return clean(r)

def poly_scale(p,c):
    return clean({e:c*v for e,v in p.items()})

def residual(K,L,k,h,c,boxes,pattern,M):
    """Polynomial with all abundant populations set to M base blocks.
    Each bounded population's individual free coordinates are independent.
    pattern j=M means abundant, else exactly j blocks.
    """
    fixed=[]
    variable=[]
    for B,n in zip(boxes,pattern):
        if n==M: fixed.append((B,M))
        else: variable.extend([B]*n)
    dim=sum(sum(f for b,f in B) for B in variable)
    z=(0,)*dim
    cache={}
    def moment(e):
        if e in cache:return cache[e]
        p={z:sum((Q(n)*prod_int(b**a for a,(b,f) in zip(e,B))
                   for B,n in fixed),Q(0))}
        off=0
        for B in variable:
            r=sum(f for b,f in B)
            q=restrict({e:1},B)
            q={(0,)*off+u+(0,)*(dim-off-r):v for u,v in q.items()}
            p=poly_add(p,q)
            off+=r
        cache[e]=clean(p)
        return cache[e]
    p={z:Q(c)}
    for e,a in L.items(): p=poly_add(p,poly_scale(moment(e),a))
    for e,a in K.items():
        q={z:Q(a)}
        for j in range(k):
            q=poly_mul(q,moment(e[j*h:(j+1)*h]))
        p=poly_add(p,q)
    return clean(p),dim

def prod_int(xs):
    p=1
    for x in xs:p*=x
    return p

def patterns(C,M):
    # Prioritize no blocks and one bounded/abundant category.
    # This is only enumeration order, not a heuristic decision.
    yield (0,)*C
    for i in range(C):
        for j in range(1,M+1):
            yield (0,)*i+(j,)+(0,)*(C-i-1)
    for p in product(range(M+1),repeat=C):
        if sum(x!=0 for x in p)>=2:yield p

def decide(K,L,k,h,c=0):
    K,L=clean(K),clean(L)
    assert k>=2 and h>=1
    assert all(len(e)==k*h and all(sum(e[j*h:(j+1)*h])>0 for j in range(k)) for e in K)
    assert all(len(e)==h and sum(e)>0 for e in L)
    for e,a in K.items():
        for j in range(k-1):
            p=j*h
            f=e[:p]+e[p+h:p+2*h]+e[p:p+h]+e[p+2*h:]
            assert K.get(f,0)==a
    if not K:
        return box_decide(L,h)  # value promise forces L>=0 everywhere; box test stronger
    kc=box_decide(K,k*h)
    if isinstance(kc,No):return No(("kernel",kc))
    T=common_cutoff(kc)
    boxes=[]
    for B in product([(s,False) for s in range(T)]+[(T,True)],repeat=h):
        q=refine(K,L,k,B)
        if isinstance(q,No):return q
        boxes.extend(b for b in q if not is_zero_point(b))
    M=1
    for B in boxes:
        r=sum(f for b,f in B)
        KB=restrict(K,B*k)
        LB=restrict(L,B)
        for e,a in LB.items():
            if a<0:
                pay=KB.get(e+(0,)*(r*(k-1)),Q(0))
                assert pay>0,(B,e,a,KB)
                M=max(M,ceil(-a/pay))
    checked=0
    for p in patterns(len(boxes),M):
        H,n=residual(K,L,k,h,c,boxes,p,M)
        hc=box_decide(H,n)
        if isinstance(hc,No):return No(("bounded residual",tuple(boxes),M,p,hc))
        checked+=1
    return {"boxes":tuple(boxes),"population_threshold":M,"residuals_checked":checked}

def self_test():
    # F=S^2-S where S counts both colors.
    K={(1,0,1,0):1,(1,0,0,1):1,(0,1,1,0):1,(0,1,0,1):1}
    L={(1,0):-1,(0,1):-1}
    yes=decide(K,L,2,2)
    assert not isinstance(yes,No),yes
    # F>= (sum A-sum B)^2 >=0.
    bad=decide({(1,0,1,0):1,(0,1,0,1):1},{(1,1):-2},2,2)
    assert isinstance(bad,No) and bad.reason[0]=="negative isolated box moment",bad
    # F= sum pair K + L, nonnegative: diagonal+L=C^2((A-B)^2+2(C-1)AB)
    K={(1,1,2,0,0,1):1,(0,0,1,1,1,2):1}
    L={(2,0,2):1,(0,2,2):1,(1,1,2):-4}
    bad=decide(K,L,2,3)
    assert isinstance(bad,No) and bad.reason[0]=="bounded residual",bad
    # Univariate exact case with negative degree beyond K rejected.
    bad=decide({(2,2):1},{(3,):-1},2,1)
    assert isinstance(bad,No),bad
    # Nonnegative additive (A-B)^2 violates positive-box.
    bad=decide({}, {(2,0):1,(0,2):1,(1,1):-2},2,2)
    assert isinstance(bad,No),bad
    print("5 exact decision tests; positive case:",yes)

if __name__=="__main__":self_test()
