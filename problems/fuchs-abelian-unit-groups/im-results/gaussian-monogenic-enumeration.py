#!/usr/bin/env python3
"""Exhaustive monogenic Gaussian nilpotent algebras of length <= D.

Enumerate (1+i,X)-primary ideals J of index 2^n in Z[i][X]/(X^D)
as column-HNF integer lattices, via all stable index-two sublattices.
The nonunital monogenic algebra is Z[i][X]/J with product a*b=Xab;
its distinguished generator is 1. Pure integer arithmetic and SymPy HNF.

Run: python gaussian-monogenic-enumeration.py --depth 8 --minexp 4
"""
import argparse, collections, itertools, math
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form

def nullspace_gf2(rows,n):
    piv={}
    for r in rows:
        while r:
            j=r.bit_length()-1
            if j in piv:r^=piv[j]
            else:piv[j]=r;break
    basis=[]
    for j in range(n):
        if j in piv:continue
        x=1<<j
        for k,r in sorted(piv.items()):
            if (r&x).bit_count()%2:x|=1<<k
        basis.append(x)
    return basis

def all_nonzero(basis):
    v=[0]
    for x in basis:v += [y^x for y in v]
    return v[1:]

def coords(H,v):
    c=[0]*len(v);v=list(v)
    for k in range(len(v)-1,-1,-1):
        a,r=divmod(v[k],H[k][k]);c[k]=a
        assert r==0
        for j in range(k):v[j]-=a*H[j][k]
    return c

def reduce(H,v):
    v=list(v)
    for k in range(len(v)-1,-1,-1):
        a=v[k]//H[k][k]
        if a:
            for j in range(k+1):v[j]-=a*H[j][k]
    return tuple(v)

def children(H):
    n=len(H);cols=list(zip(*H));rows=[]
    for v in cols:
        vi=[-v[j+1] if j%2==0 else v[j-1] for j in range(n)]
        for w in [[a-b for a,b in zip(vi,v)],[0,0]+list(v[:-2])]:
            c=coords(H,w)
            rows.append(sum((a&1)<<j for j,a in enumerate(c)))
    for mask in all_nonzero(nullspace_gf2(rows,n)):
        pivot=(mask&-mask).bit_length()-1
        v=cols[pivot];new=[]
        assert all((mask&r).bit_count()%2==0 for r in rows)
        for j,w in enumerate(cols):
            if j==pivot:new.append([2*a for a in v])
            elif mask>>j&1:new.append([a-b for a,b in zip(w,v)])
            else:new.append(w)
        H2=hermite_normal_form(Matrix(new).T)
        yield tuple(tuple(int(a) for a in row) for row in H2.tolist())

def gen_pow(H,k):
    n=len(H);v=[0]*n
    for j in range(min(n//2,1<<k)):
        v[2*j]=math.comb(1<<k,j+1)
    return reduce(H,v)

def square(H,v):
    n=len(v);d=n//2;w=[2*x for x in v]
    for i in range(d):
        a,b=v[2*i:2*i+2]
        if not(a or b):continue
        for j in range(d-i-1):
            c,e=v[2*j:2*j+2];k=2*(i+j+1)
            w[k]+=a*c-b*e;w[k+1]+=a*e+b*c
    return reduce(H,w)

def profile(H,depth):
    freq=collections.Counter();n=len(H)
    for v in itertools.product(*(range(H[j][j]) for j in range(n))):
        k=0
        while any(v):
            v=square(H,v);k+=1
            assert k<=depth
        freq[k]+=1
    assert sum(freq.values())==2**depth
    logs=[]
    for k in range(max(freq)+1):
        c=sum(v for j,v in freq.items() if j<=k)
        assert c&(c-1)==0
        logs.append(c.bit_length()-1)
    ranks=[b-a for a,b in zip(logs,logs[1:])]+[0]
    return tuple(i+1 for i in reversed(range(len(ranks)-1)) for _ in range(ranks[i]-ranks[i+1]))

def run(D,minexp):
    n=2*D
    current={tuple(tuple(int(i==j) for j in range(n)) for i in range(n))}
    counts=[];witnesses=[]
    for depth in range(1,D+1):
        nxt=set()
        for H in current:nxt.update(children(H))
        hist=collections.Counter();valid=[]
        for H in nxt:
            assert math.prod(H[j][j] for j in range(n))==2**depth
            if any(gen_pow(H,minexp-1)):
                p=profile(H,depth);hist[p]+=1
                if len(p)<=3 and (len(p)==1 or p[1]<=2):valid.append((p,H))
        counts.append(len(nxt));witnesses+=valid
        print('depth',depth,'ideals',len(nxt),'high profiles',dict(sorted(hist.items())),
              'rank<=3 second<=2',len(valid),flush=True)
        for p,H in valid:print('WITNESS',p,H,flush=True)
        current=nxt
    if D==8 and minexp==4:
        assert counts==[1,3,7,19,43,115,259,659]
        assert not witnesses
    print('total nonzero lengths',sum(counts),'witnesses',len(witnesses))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--depth',type=int,default=8)
    p.add_argument('--minexp',type=int,default=4)
    a=p.parse_args();run(a.depth,a.minexp)
