#!/usr/bin/env python3
"""Exact diagnostics for the low-dimensional N-rational classification.

This checker is supplementary: it is not the proof of the unbounded theorem.
Uses only the Python standard library. Run with Python 3.10+.
"""
from itertools import product
from random import Random
from math import comb
from fractions import Fraction


def mul(A,B):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)) for i in range(n))

def eye(n):
    return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))

def prod(Ms,n):
    out=eye(n)
    for M in Ms: out=mul(out,M)
    return out

def rowsub(A): return all(sum(row)<=1 for row in A)
def colsub(A): return rowsub(tuple(zip(*A)))


def boolean_census():
    # Full alphabet support sets, up to repeated identical matrices.
    mats=[((a,b),(c,d)) for a,b,c,d in product(range(2),repeat=4)]
    idx={A:i for i,A in enumerate(mats)}
    trans=[[idx.get(mul(A,B),-1) for B in mats] for A in mats]
    ei=idx[eye(2)]
    ss=0; finite=0
    for mask in range(1<<16):
        gens=[i for i in range(16) if mask>>i&1]
        if not (any(mats[i][0][1] for i in gens) and any(mats[i][1][0] for i in gens)): continue
        ss+=1
        expect=all(rowsub(mats[i]) for i in gens) or all(colsub(mats[i]) for i in gens)
        seen={ei}; queue=[ei]; ok=True
        for i in queue:
            for j in gens:
                k=trans[i][j]
                if k<0:
                    ok=False; break
                if k not in seen:
                    seen.add(k); queue.append(k)
            if not ok: break
        assert ok==expect, (gens,ok,expect)
        finite+=ok
    return ss,finite


def tri(a,b,c,d,e,f): return ((a,b,c),(0,d,e),(0,0,f))
def unpack(A): return A[0]+A[1][1:]+A[2][2:]

def direct_formula(word, mats, lam, rho):
    ts=[unpack(mats[x]) for x in word]
    n=len(ts)
    a,b,c,d,e,f=(list(row) for row in zip(*ts)) if n else ([],)*6
    pre_a=[all(a[:i]) for i in range(n)]
    pre_d=[all(d[:i]) for i in range(n)]
    suf_d=[all(d[i+1:]) for i in range(n)]
    suf_f=[all(f[i+1:]) for i in range(n)]
    s=sum(lam[i]*rho[i]*all([a,d,f][i]) for i in range(3))
    s+=sum(lam[0]*rho[1]*pre_a[i]*b[i]*suf_d[i]+lam[1]*rho[2]*pre_d[i]*e[i]*suf_f[i]+lam[0]*rho[2]*pre_a[i]*c[i]*suf_f[i] for i in range(n))
    pairs=sum(pre_a[i]*b[i]*all(d[i+1:j])*e[j]*suf_f[j] for i in range(n) for j in range(i+1,n))
    return s+lam[0]*rho[2]*pairs,pairs


def commute(mats):
    core=[unpack(M) for M in mats if all(M[i][i] for i in range(3))]
    return all(x[1]*y[4]==y[1]*x[4] for x in core for y in core)


def block_formula(word,mats,require_commute):
    # Gap with real endpoints duplicated into neighboring gaps.
    ts=[unpack(mats[x]) for x in word]
    n=len(ts)
    a=[t[0] for t in ts]; d=[t[3] for t in ts]; f=[t[5] for t in ts]
    A=next((i for i in range(n) if not a[i]),n)
    F=next((i for i in range(n-1,-1,-1) if not f[i]),-1)
    cuts=[-1]+[i for i in range(n) if not d[i]]+[n]
    value=0; core_internal=0; endpoint_value=0; boundary_internal=0
    for l,r in zip(cuts,cuts[1:]):
        # Distinguish all endpoints and global boundary positions; partition remaining
        # interior into consecutive homogeneous flag segments. Tag includes actual letter
        # only for the core-count sum, not for segmentation.
        segs=[]
        for i in range(max(0,l),min(n-1,r)+1):
            flags=(i<=A,i>=F)
            tag=(flags, i if i in (l,r,A,F) else None)
            if not segs or segs[-1][0]!=tag: segs.append((tag,[]))
            segs[-1][1].append(i)
        B=[]; E=[]; v=0
        for (flags,single), inds in segs:
            p,q=flags
            B.append(p*sum(ts[i][1] for i in inds)); E.append(q*sum(ts[i][4] for i in inds))
            if single is None and p and q:
                assert all(a[i] and d[i] and f[i] for i in inds)
                ns={x:sum(word[i]==x for i in inds) for x in set(word[i] for i in inds)}
                brute=sum(ts[i][1]*ts[j][4] for i in inds for j in inds if i<j)
                if require_commute:
                    sym=sum(mats[x][0][1]*mats[x][1][2]*comb(k,2) for x,k in ns.items())
                    sym+=sum(mats[x][0][1]*mats[y][1][2]*ns[x]*ns[y] for x in ns for y in ns if x<y)
                    assert sym==brute
                    v+=sym
                else: v+=brute
        v+=sum(B[i]*E[j] for i in range(len(B)) for j in range(i+1,len(B)))
        value+=v
        # Independent endpoint/boundary/core split underlying the CFP criterion.
        for i in range(max(0,l),min(n-1,r)+1):
            for j in range(i+1,min(n-1,r)+1):
                wt=(i<=A)*ts[i][1]*ts[j][4]*(j>=F)
                if i==l or j==r: endpoint_value+=wt
                elif l<=A<=r or l<=F<=r: boundary_internal+=wt
                else:
                    if wt: assert F<i<j<A and a[i] and d[i] and f[i] and a[j] and d[j] and f[j]
                    core_internal+=wt
    assert value==core_internal+endpoint_value+boundary_internal
    active=any(all(M[k][k] for k in range(3)) and M[0][1]*M[1][2] for M in mats)
    reset=any(M[0][0] and not M[1][1] and M[2][2] for M in mats)
    if require_commute and not active: assert core_internal==0
    if not reset:
        contributing=0
        for l,r in zip(cuts,cuts[1:]):
            if not(l<=A<=r or l<=F<=r) and any(F<i<j<A and ts[i][1]*ts[j][4] for i in range(max(0,l+1),min(n,r)) for j in range(i+1,min(n,r))): contributing+=1
        assert contributing<=1
    return value


def tri_census():
    rng=Random(3415071)
    cases=0; symmetric=0; witnesses=0
    for z in range(3500):
        k=rng.randrange(1,6)
        if z%2:
            # Force every core pair into one ray, while arbitrary reset letters remain.
            u,v=rng.randrange(4),rng.randrange(4)
            mats=[]
            for _ in range(k):
                a,d,f=(rng.randrange(2) for _ in range(3)); t=rng.randrange(4)
                b,e=(u*t,v*t) if a and d and f else (rng.randrange(5),rng.randrange(5))
                mats.append(tri(a,b,rng.randrange(5),d,e,f))
        else:
            mats=[tri(rng.randrange(2),rng.randrange(5),rng.randrange(5),rng.randrange(2),rng.randrange(5),rng.randrange(2)) for _ in range(k)]
        sym=commute(mats); symmetric+=sym
        lam=[rng.randrange(4) for _ in range(3)]; rho=[rng.randrange(4) for _ in range(3)]
        for _ in range(10):
            word=[rng.randrange(k) for _ in range(rng.randrange(20))]
            P=prod([mats[x] for x in word],3)
            actual=sum(lam[i]*P[i][j]*rho[j] for i in range(3) for j in range(3))
            expected,pairs=direct_formula(word,mats,lam,rho)
            assert actual==expected
            assert block_formula(word,mats,sym)==pairs
            cases+=1
        core=[M for M in mats if all(M[i][i] for i in range(3))]
        for X in core:
            for Y in core:
                diff=X[0][1]*Y[1][2]-Y[0][1]*X[1][2]
                if diff:
                    p=rng.randrange(1,4); q=rng.randrange(1,4); r=rng.randrange(1,5)
                    W=prod(([X]*p+[Y]*p)*q,3)
                    U=prod(([X]*(2*p)+[Y]*p)*q,3)
                    V=prod(([X]*p+[Y]*(2*p))*q,3)
                    Z=prod([W]*r+[U]+[W]*r+[V]+[W]*r,3)
                    Zp=prod([W]*r+[V]+[W]*r+[U]+[W]*r,3)
                    assert Z[0][2]-Zp[0][2]==(2*r+3)*(p*q)**2*diff
                    assert all(Z[i][j]==Zp[i][j] for i in range(3) for j in range(3) if (i,j)!=(0,2))
                    witnesses+=1
    return cases,symmetric,witnesses


def rank(M):
    A=[list(map(Fraction,row)) for row in M]; h=0
    for j in range(len(A[0])):
        i=next((i for i in range(h,len(A)) if A[i][j]),None)
        if i is None: continue
        A[h],A[i]=A[i],A[h]; p=A[h][j]; A[h]=[x/p for x in A[h]]
        for i in range(len(A)):
            if i!=h:
                p=A[i][j]; A[i]=[x-p*y for x,y in zip(A[i],A[h])]
        h+=1
    return h


def small_examples():
    A3=tri(1,1,0,1,1,1); B3=tri(1,0,0,0,0,1)
    A4=((1,1,0,0),(0,1,0,0),(0,0,1,1),(0,0,0,1))
    B4=((1,0,0,0),(0,0,1,0),(0,0,1,0),(0,0,0,1))
    mats3={'a':A3,'#':B3}; mats4={'a':A4,'#':B4}
    def val(w,mats,n): return prod([mats[x] for x in w],n)[0][n-1]
    checks=0
    for n in range(13):
        for w in map(''.join,product('a#',repeat=n)):
            t=[len(u) for u in w.split('#')]
            assert val(w,mats3,3)==sum(comb(v,2) for v in t)
            assert val(w,mats4,4)==sum(t[i]*t[j] for i in range(len(t)) for j in range(i+1,len(t)))
            checks+=1
    words3=['','a','aa']; words4=['','a','a#','a#a']; suffix4=['','a','#a','a#a']
    H3=[[val(x+y,mats3,3) for y in words3] for x in words3]
    H4=[[val(x+y,mats4,4) for y in suffix4] for x in words4]
    assert rank(H3)==3 and rank(H4)==4
    return checks,H3,H4

if __name__=='__main__':
    print('2x2 strongly connected alphabet support sets; bounded:',boolean_census())
    print('3x3 matrix/path/gap evaluations; symmetric samples; swap witnesses:',tri_census())
    print('examples words and Hankel minors:',small_examples())
    print('PASS: all exact diagnostics')
