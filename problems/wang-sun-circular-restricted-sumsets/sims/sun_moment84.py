#!/usr/bin/env python3
"""Exact coefficient-layer certificate for even Wang--Sun cycles.

The analytic reduction bounds minimal counterexample profiles by 3*E.
All arithmetic below is integer or rational; no numerical rank tests.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import gcd, lcm
from fractions import Fraction
from sympy import Matrix
from sympy.polys.matrices import DomainMatrix

I = (1, 0, 0, 1)

def mul(A, B):
    a,b,c,d=A; e,f,g,h=B
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)

def M(d):
    return (d,-1,d*(d-1),-d)

def tr(A):
    return A[0]+A[3]

@lru_cache(maxsize=200000)
def F(d):
    A=I
    for e in d:
        A=mul(A,M(e))
    return tr(A)

def shift(d, *steps):
    a=list(d)
    for i,step in steps:
        a[i]+=step
    return tuple(a)

def compositions(s,k):
    if k==1:
        yield (s,)
        return
    for a in range(1,s-k+2):
        for b in compositions(s-a,k-1):
            yield (a,)+b

def canonical(d):
    n=len(d);r=d[::-1]
    return min(*(d[i:]+d[:i] for i in range(n)),*(r[i:]+r[:i] for i in range(n)))

def profiles(s):
    out=set()
    for k in range(1,s+1):
        for p in compositions(s,k):
            for z in product(range(3),repeat=k):
                n=k+sum(z)
                if n<4 or n%2:
                    continue
                out.add(canonical(tuple(v for a,b in zip(p,z) for v in (a+1,)+(1,)*b)))
    return sorted(out)

def clear(row):
    row=[Fraction(x) for x in row]
    den=lcm(*(x.denominator for x in row))
    a=[int(x*den) for x in row]
    g=gcd(*a)
    return [v//g for v in a] if g else a

def kernel(rows,ncol):
    if not rows:
        return [tuple(int(i==j) for i in range(ncol)) for j in range(ncol)]
    a=DomainMatrix.from_Matrix(Matrix(rows)).nullspace().to_Matrix()
    out=[]
    for row in a.tolist():
        out.append(tuple(clear(row)))
    # DomainMatrix returns a basis over Q after scaling; verify annihilation.
    assert all(len(v)==ncol and all(sum(x*y for x,y in zip(r,v))==0 for r in rows) for v in out)
    return out

def second_values(beta, full):
    """Evaluate F(beta), F(beta+e_i), and requested F(beta+e_i+e_j)."""
    n=len(beta);m=[M(x) for x in beta]
    pre=[I]
    for a in m:pre.append(mul(pre[-1],a))
    suf=[I]*(n+1)
    for i in range(n-1,-1,-1):suf[i]=mul(m[i],suf[i+1])
    f0=tr(pre[-1]);f1=[];f2=[[0]*n for _ in range(n)]
    for i in range(n):
        p=mul(pre[i],M(beta[i]+1))
        f1.append(tr(mul(p,suf[i+1])))
        f2[i][i]=tr(mul(mul(pre[i],M(beta[i]+2)),suf[i+1]))
        if full:
            for j in range(i+1,n):
                f2[i][j]=f2[j][i]=tr(mul(mul(p,M(beta[j]+1)),suf[j+1]))
                p=mul(p,m[j])
    return f0,f1,f2

def first_rows(d):
    n=len(d)
    rows=[]
    for i in range(n):
        b=shift(d,(i,-1))
        rows.append([F(shift(b,(j,1))) for j in range(1,n)]+[-F(b)])
    return rows

def second_rows(d,means):
    n=len(d);k=len(means);pairs=list(combinations_with_replacement(range(k),2))
    rows=[]
    for i,j in combinations_with_replacement(range(n),2):
        b=shift(d,(i,-1),(j,-1))
        if min(b)<0:continue
        f,f1,f2=second_values(b,bool(k))
        row=[Fraction((d[p]+1)*f2[p][p],(b[p]+1)*(b[p]+2)) if b[p]+2>d[p] else 0 for p in range(n)]+[-f]
        if k:
            # Include mean_C as the last coordinate of the symmetric quadratic form.
            H=[r+[-f1[a]] for a,r in enumerate(f2)]+[[-x for x in f1]+[f]]
            hv=[[sum(a*b for a,b in zip(r,u)) for r in H] for u in means]
            for a,c in pairs:
                h=sum(x*y for x,y in zip(hv[a],means[c]))
                row.append(h if a==c else 2*h)
        rows.append(clear(row))
    return rows

def product_coeff(a,b):
    """Coefficients of (a dot z)(b dot z) in z_i z_j, i<=j."""
    m=len(a)
    return [a[i]*b[j]+(a[j]*b[i] if i!=j else 0) for i,j in combinations_with_replacement(range(m),2)]

def rank_one_rows(null,n,k):
    """Linear equations on products of parameters from 2x2 minors."""
    m=len(null);G=[[None]*k for _ in range(k)]
    for p,(i,j) in enumerate(combinations_with_replacement(range(k),2),n+1):
        G[i][j]=G[j][i]=[v[p] for v in null]
    rows=[]
    for i,j in combinations(range(k),2):
        for a,b in combinations(range(k),2):
            x=product_coeff(G[i][a],G[j][b]);y=product_coeff(G[i][b],G[j][a])
            row=clear([u-v for u,v in zip(x,y)])
            if any(row):rows.append(row)
    return rows

def analyze(d):
    n=len(d);s=sum(d)-n
    assert s>=2 and not F(d)
    # Translation symmetry lets us take mu_0=0.
    means=[(0,*v) for v in kernel(first_rows(d),n)]
    k=len(means);nc=n+1+k*(k+1)//2
    null=kernel(second_rows(d,means),nc)
    if any(all(v[j]==0 for v in null) for j in range(n+1)):
        return 'forced-zero'
    m=len(null)
    # Actual real means have a rank-one product matrix (rank at most one).
    r=rank_one_rows(null,n,k)
    null2=kernel(r,m*(m+1)//2)
    for i in range(n+1):
        q=product_coeff([v[i] for v in null],[v[i] for v in null])
        if all(sum(x*y for x,y in zip(q,w))==0 for w in null2):
            return 'rank-one'
    return 'unresolved'

# Expected counts are audits, not pruning conditions.
EXPECTED={2:(3,1,1,0),3:(7,0,0,0),4:(27,7,7,0),5:(64,0,0,0),6:(221,70,66,4),7:(645,3,3,0),8:(2253,586,520,66)}

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--max-excess',type=int,default=8)
    p.add_argument('--min-excess',type=int,default=2)
    a=p.parse_args()
    for s in range(a.min_excess,a.max_excess+1):
        ps=profiles(s);zs=[d for d in ps if not F(d)]
        count=Counter()
        for d in zs:
            ans=analyze(d);count[ans]+=1
            if ans=='unresolved':print('UNRESOLVED',d,flush=True)
        got=(len(ps),len(zs),count['forced-zero'],count['rank-one'])
        print('excess',s,'profiles',got[0],'zero trace',got[1],
              'forced zero',got[2],'rank one',got[3],'unresolved',count['unresolved'],flush=True)
        if s in EXPECTED:assert got==EXPECTED[s],(s,got,EXPECTED[s])
        assert not count['unresolved'],(s,count)

if __name__=='__main__':main()
