#!/usr/bin/env python3
"""Exact independent checks for the finite-character bound and double-star stabilization."""
from fractions import Fraction as Q
from functools import lru_cache as cache
from itertools import permutations
from collections import Counter, defaultdict
from math import comb

@cache(None)
def parts(n, m=None):
    if n == 0:
        return ((),)
    if m is None:
        m = n
    return tuple((k,) + p for k in range(min(n,m),0,-1) for p in parts(n-k,k))

@cache(None)
def char(shape, cycles):
    if not cycles:
        return int(not shape)
    k = cycles[0]
    B = [a + len(shape)-1-i for i,a in enumerate(shape)]
    result = 0
    for i,b in enumerate(B):
        c = b-k
        if c < 0 or c in B:
            continue
        A = sorted(B[:i]+[c]+B[i+1:],reverse=True)
        nu = tuple(x for j,a in enumerate(A) if (x:=a-len(A)+1+j))
        result += (-1)**sum(c<a<b for a in B)*char(nu,cycles[1:])
    return result

def moment_coords(shape):
    N = sum(shape)
    result = []
    for i,row in enumerate(shape):
        if row <= i:
            break
        arm = row-i-1
        leg = sum(r>i for r in shape)-i-1
        u,v = Q(2*arm+1,2*N),Q(2*leg+1,2*N)
        result.extend(((u,u),(-v,v)))
    assert sum(w for _,w in result)==1
    return result

def check_characters():
    count=0
    for N in range(1,13):
        for shape in parts(N):
            dim=char(shape,(1,)*N)
            assert dim>0
            coords=moment_coords(shape)
            P={k:sum(w*u**(k-1) for u,w in coords) for k in range(1,N+1)}
            for mu in parts(N):
                prod=Q(1)
                for k in mu:
                    prod*=P[k]
                s=N-mu.count(1)
                exact=Q(char(shape,mu),dim)
                assert abs(exact-prod)<=Q(s*s,N),(shape,mu,exact,prod)
                count+=1
    print("PASS exact character-bound pairs:",count,flush=True)

@cache(None)
def poly(a,u):
    return tuple(Q(comb(a,i))*(u-1)**i for i in range(a+1))

@cache(None)
def I(a,b,u,v):
    # Literal triangular integral of the two monomial expansions.
    return sum((c*d/Q((i+1)*(i+j+2))
                for i,c in enumerate(poly(a,u))
                for j,d in enumerate(poly(b,v))),Q(0))

@cache(None)
def M(m,u):
    return u*sum((c/Q(i+2) for i,c in enumerate(poly(m,u))),Q(0))

def check_kernels():
    count=0
    grid=[Q(i,8) for i in range(-8,9)]
    for a in range(1,10):
        for b in range(1,10):
            m=a+b; h=m+1; n=m+2; d=a+1; e=b+1
            if m%2==0:
                value=I(a,b,Q(-1),Q(-1))+M(m,Q(-1))
                want=-Q(1,2*h) if a%2 else -Q(a*b,2*h*d*e)
                assert value==want<0,(a,b,value,want)
                continue
            for u in grid:
                for v in grid:
                    if a%2:
                        assert I(a,b,u,v)+M(m,u)>=Q(a,4*e*h*n)
                    else:
                        if u*v<0 and abs(u)+abs(v)>1:
                            continue
                        k=I(a,b,u,v)+I(a,b,v,u)+M(m,u)+M(m,v)
                        assert k>0,(a,b,u,v,k)
                        if (a,b)!=(2,1) and u<1 and v<1:
                            A=Q(h*n,e)
                            L=(A*(2-u**e-v**e)-b*(2-u**n-v**n)
                               -d*(1-v)*(1+h*u**n)-d*(1-u)*(1+h*v**n))
                            assert k>=L/(d*h*n*(1-u)*(1-v)),(a,b,u,v,k,L)
                        if (a,b)!=(2,1) and u*v<=0:
                            p=max(u,v); q=-min(u,v)
                            if p>=0 and q>=0 and p+q<=1:
                                if q<=Q(1,2):
                                    assert k/2>=Q(a,8*e*h*n)
                                else:
                                    assert k/2>=Q(7,96*e*n)
                    count+=1
    print("PASS exact kernel comparisons:",count,flush=True)

def check_scalar():
    count=0
    for a in range(2,102,2):
        for b in range(1,102,2):
            if (a,b)==(2,1): continue
            h=a+b+1; d=a+1; e=b+1; C=d*h-b
            # F_min>0 iff h*(h/C)^(e/d)<a.
            assert h**(d+e)<a**d*C**e,(a,b)
            count+=1
    print("PASS exact scalar-minimum inequalities:",count,flush=True)

def add_box(coeffs):
    out=defaultdict(int)
    for p,val in coeffs.items():
        for i in range(len(p)+1):
            if i and i<len(p) and p[i]==p[i-1]:
                continue
            q=list(p)
            if i==len(p):
                q.append(1)
            else:
                q[i]+=1
            out[tuple(q)]+=val
    return dict(out)

def check_exception():
    # Vertex order: root, two root leaves, lower center, its leaf.
    parents=(-1,0,0,0,3)
    distribution=Counter()
    for labels in permutations(range(5)):
        mx=[-1]*5; component=[-1]*5; sizes=Counter()
        for v,p in enumerate(parents):
            if p==-1 or labels[v]>mx[p]:
                mx[v]=labels[v]; component[v]=v
            else:
                mx[v]=mx[p]; component[v]=component[p]
            sizes[component[v]]+=1
        distribution[tuple(sorted(sizes.values(),reverse=True))]+=1
    order=parts(5)
    assert [distribution[p] for p in order]==[24,18,8,14,14,30,12]
    coeffs={p:sum(w*char(p,mu) for mu,w in distribution.items()) for p in order}
    assert [coeffs[p] for p in order]==[120,90,80,68,40,-14,8]
    c1=add_box(coeffs)
    assert {p:v for p,v in c1.items() if v<0}=={(2,1,1,1,1):-6}
    c2=add_box(c1)
    assert set(c2)==set(parts(7)) and min(c2.values())==2
    print("PASS literal 120-labeling exceptional pair; exact least padding two",flush=True)

if __name__=="__main__":
    check_characters()
    check_scalar()
    check_kernels()
    check_exception()
