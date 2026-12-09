#!/usr/bin/env python3
"""Exact cap count and invertibility certificate, Agent 34.
Standard library; no floating point. See planar-simple-cubic-agent34.md.
"""
from collections import Counter
from itertools import product
from math import gcd, prod

# Cap is K4 on A,B,C,D with AB subdivided by root r.
# Variables x=rA,y=rB,u=AC,v=AD,w=BC,t=BD,z=CD.
# Each row represents a BAD event: first seven entries act on variables;
# last two are coefficients of the right side e,d (e external label,
# d=external total-e). Avoid all fifteen affine hyperplanes.
ROWS = [tuple(int(i==j) for i in range(7))+(0,0) for j in range(7)] + [
 (0,1,-1,-1,0,0,0,-1,0), # r-A comparison
 (1,0,0,0,-1,-1,0,-1,0), # r-B
 (1,0,0,1,-1,0,-1,0,0), # A-C
 (1,0,1,0,0,-1,-1,0,0), # A-D
 (0,1,-1,0,0,1,-1,0,0), # B-C
 (0,1,0,-1,1,0,-1,0,0), # B-D
 (0,0,1,-1,1,-1,0,0,0), # C-D
 (1,1,0,0,0,0,0,0,1), # r-exterior comparison
]


def diag_form(rows):
    """Integer unimodular row/column operations; column operations act
    only on the seven variable columns. Divisibility order of diagonal
    pivots is unnecessary. Carry the last two RHS columns through rows.
    """
    a=[list(r) for r in rows];m=len(a);n=7;r=0
    while r<min(m,n):
        pos=next(((i,j)for i in range(r,m)for j in range(r,n)if a[i][j]),None)
        if pos is None:break
        i,j=pos;a[r],a[i]=a[i],a[r]
        if j!=r:
            for row in a:row[r],row[j]=row[j],row[r]
        while True:
            for i in range(r+1,m):
                if a[i][r]:
                    q=a[i][r]//a[r][r];a[i]=[x-q*y for x,y in zip(a[i],a[r])]
                    if a[i][r]:a[r],a[i]=a[i],a[r];break
            else:
                for j in range(r+1,n):
                    if a[r][j]:
                        q=a[r][j]//a[r][r]
                        for row in a:row[j]-=q*row[r]
                        if a[r][j]:
                            for row in a:row[r],row[j]=row[j],row[r]
                            break
                else:break
                continue
            continue
        if a[r][r]<0:a[r]=[-x for x in a[r]]
        r+=1
    assert all(a[i][j]==0 for i in range(m)for j in range(n)if i!=j or i>=r)
    factors=[]
    for i in range(r):
        s=a[i][i];c,d=a[i][7:]
        assert s>0
        if s>1:factors.append((s,c%s,d%s))
    zeros=[]
    for i in range(r,m):
        c,d=a[i][7:]
        if c or d:
            if c<0 or (c==0 and d<0):c,d=-c,-d
            zeros.append((c,d))
    return (r,tuple(sorted(factors)),tuple(sorted(set(zeros))))


def patterns():
    pat=Counter()
    for mask in range(1<<15):
        rows=[ROWS[i]for i in range(15)if mask>>i&1]
        p=diag_form(rows);pat[p]+=(-1)**mask.bit_count()
    return {p:w for p,w in pat.items() if w}


def variation_bound(pat):
    # Distinct supports -> all pairs have a unimodular 2x2 minor.
    assert all(len(r)==9 and all(c in (-1,0,1) for c in r)for r in ROWS)
    supports={tuple(j for j in range(7)if row[j])for row in ROWS}
    assert len(supports)==15 and all(supports)
    assert len(pat)==78
    var=Counter()
    for (r,fac,z),mult in pat.items():
        assert all(s==2 for s,c,d in fac)
        # e is nonzero, so these terms vanish for every admissible state.
        if (1,0) in z:continue
        # At fixed U=e+d, rows with equal RHS coefficients are constant.
        if all(c==d for c,d in z) and all(c==d for s,c,d in fac):continue
        # Each diagonal factor contributes at most h solutions per free
        # parameter; each indicator changes by at most one.
        var[7-r+len(fac)]+=abs(mult)
    assert var=={5:3,4:37,3:192,2:552,1:876,0:522},var
    assert sum(a*24**b for b,a in var.items())<5*24**5
    return var


def parts(n,m=1):
    if n==0:yield ()
    else:
        for k in range(m,n+1):
            for tail in parts(n-k,k):yield (k,)+tail


def types(h):
    # Fundamental theorem: partitions of each primary exponent.
    n=h;fs=[];p=2
    while p*p<=n:
        a=0
        while n%p==0:n//=p;a+=1
        if a:fs.append([tuple(p**k for k in pa)for pa in parts(a)])
        p+=1
    if n>1:fs.append([(n,)])
    for t in product(*fs):yield tuple(k for s in t for k in s)


def group_data(inv):
    H=list(product(*(range(n)for n in inv)));h=len(H);ix={a:i for i,a in enumerate(H)}
    add=[[ix[tuple((a+b)%n for a,b,n in zip(x,y,inv))]for y in H]for x in H]
    neg=[ix[tuple((-a)%n for a,n in zip(x,inv))]for x in H]
    sub=[[r[neg[j]]for j in range(h)]for r in add]
    return H,add,sub


def cap_counts(inv,pat):
    H,add,sub=group_data(inv);h=len(H)
    W=[[0]*h for _ in range(h)]
    for e in range(1,h):
        for d in range(h):
            a,b=H[e],H[d];count=0
            for (r,fac,z),mult in pat.items():
                if any(any((c*x+t*y)%n for x,y,n in zip(a,b,inv))for c,t in z):continue
                if any(any((c*x+t*y)%gcd(s,n)for x,y,n in zip(a,b,inv))for s,c,t in fac):continue
                count+=mult*h**(7-r)*prod(prod(gcd(s,n)for n in inv)for s,c,t in fac)
            W[e][d]=count
    return W,H,add,sub


def literal_counts(inv):
    # Independent literal cap graph with every edge label nonzero.
    H,add,sub=group_data(inv);h=len(H);W=[[0]*h for _ in range(h)]
    for x,y,u,v,w,t,z in product(range(1,h),repeat=7):
        A=add[add[x][u]][v]; B=add[add[y][w]][t]
        C=add[add[u][w]][z]; D=add[add[v][t]][z]
        if A==C or A==D or B==C or B==D or C==D:continue
        b=add[x][y]
        for e in range(1,h):
            U=add[e][b]
            if U==A or U==B:continue
            for d in range(h):
                if d!=b:W[e][d]+=1
    return W


def full_rank(A,p):
    A=[[x%p for x in row]for row in A];n=len(A)
    for j in range(n):
        k=next((k for k in range(j,n)if A[k][j]),None)
        if k is None:return False
        A[k],A[j]=A[j],A[k];q=pow(A[j][j],-1,p)
        A[j]=[(q*a)%p for a in A[j]]
        for k in range(j+1,n):
            a=A[k][j]
            if a:A[k]=[(x-a*y)%p for x,y in zip(A[k],A[j])]
    return True


def verify():
    pat=patterns();var=variation_bound(pat)
    counts=Counter();primes=Counter();literal=0
    for h in range(4,24):
        for inv in types(h):
            assert prod(inv)==h
            W,H,add,sub=cap_counts(inv,pat)
            if h<=6:
                assert W==literal_counts(inv),inv
                literal+=(h-1)*h
            for U in range(h):
                B=[[W[e][sub[U][e]] if e else 0 for c in range(1,h) for e in [sub[U][add[a][c]]]] for a in range(1,h)]
                p=next((p for p in (101,103)if full_rank(B,p)),None)
                assert p is not None,(inv,U)
                primes[p]+=1;counts['blocks']+=1
            counts['groups']+=1
    assert counts=={'groups':31,'blocks':413}
    assert primes=={101:388,103:25}
    assert literal==74
    print('PASS 32768 subsets -> 78 patterns; variation coefficients',dict(sorted(var.items(),reverse=True)))
    print('PASS',counts['groups'],'groups and',counts['blocks'],'invertible total blocks (388 mod 101, 25 mod 103);',literal,'literal cap counts')


if __name__=='__main__':verify()
