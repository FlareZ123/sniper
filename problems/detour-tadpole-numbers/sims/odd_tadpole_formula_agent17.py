#!/usr/bin/env python3
"""Exact divisor formula for odd tadpole lower DDD numbers; independent diagnostics.
No external libraries. All arithmetic integral. n counts pendant edges.
"""
from functools import lru_cache
from itertools import combinations
from math import isqrt

@lru_cache(None)
def divisors(m):
    ds=set()
    for d in range(1,isqrt(m)+1):
        if m%d==0: ds.update((d,m//d))
    return tuple(sorted(ds))

@lru_cache(None)
def largest_proper(m):
    return divisors(m)[-2]

@lru_cache(None)
def prime_power(m):
    p=divisors(m)[1]; q=m; e=0
    while q%p==0: q//=p; e+=1
    return (p,e) if q==1 else None

def state(m,g,j):
    h=m//2
    l=h-j+1 if j else h
    d=h+j+1
    return l,d,d+g-2

def allowed(t,l,d,cap):
    return t>=l and (t<d or (t<=cap and (t-d)%2==1))

def divisor_formula(m,n):
    assert m>=3 and m%2 and n>=1
    h=m//2; G=largest_proper(m)
    if G==1: return 1 if n<h else 2
    if n>=h+G+1: return 2
    # Here n<m. Whole tail is always a proper maximal set.
    best=n+1
    for g in divisors(m)[1:]:
        k=m//g
        if k>=best: continue
        H=largest_proper(g)
        # Empty tail, or low consecutive tail block.
        if prime_power(g) and n<=h-max(1,(H-1)//2):
            best=min(best,k)
        j=max(1,(H-1)//2,h-n+1)
        if j<=(g-3)//2:
            best=min(best,k+min(n-h+j,2*j))
        # Antipodal cycle part (j=0).
        if n>=h+(H+1 if H>1 else 0):
            best=min(best,k+1)
        # One high endpoint and a backward odd-step progression.
        if k+2>=best: continue
        for j in range(1,(g-3)//2+1):
            c=(g-1)//2-j
            l,d,cap=state(m,g,j)
            if d+1>n: break
            ext=[]
            for gp in divisors(g)[1:-1]:
                cp=min(c%gp,(-c)%gp)
                if cp:
                    jp=(gp-1)//2-cp
                    ext.append(state(m,gp,jp))
            for e in range(d+1,min(n,cap)+1,2):
                theta=e-d+2
                # e-l and theta are both odd; largest gaps first.
                for q in range(e-l,theta-1,-2):
                    if largest_proper(q)>=theta: continue
                    kq=(e-l)//q
                    if k+1+kq>=best: continue
                    x=e-kq*q; b=e-q
                    if any(x>=ll and allowed(e,ll,dd,cc) and allowed(b,ll,dd,cc)
                           for ll,dd,cc in ext): continue
                    best=k+1+kq
    return best

def power_formula(p,e,n):
    m=p**e; h=m//2
    if e==1:return 1 if n<h else 2
    vals=[n+1,p**(e-1)+(n>=h)]
    for r in range(2,e+1):
        k=p**(e-r);G=p**(r-1);j=(G-1)//2
        if n<=h-j: v=k
        elif n<=h+j+1: v=k+min(n-h+j,2*j)
        elif n<=h+G: v=k+2
        else: v=k+1
        vals.append(v)
    return min(vals)

def semiprime_formula(p,q,n):
    assert p<=q
    m=p*q; h=m//2; B=(m-q)//2; D=m-B
    if p==q and n<=B:return 1
    if n<=B+1 or n>=h+q+1:return 2
    if n>D:return 3
    return min(1+min(n-B,q-1),p+(n>=h))

def raw_minimum(m,n):
    """Independent exact search using raw detour equalities, not radius cutoffs.
    Candidate cycle/interval parts follow Agent4's frozen classification.
    All supersets checked by least tie closure after single-vertex insertions.
    """
    N=m+n; r=lambda a:min(a%m,(-a)%m)
    dist=[[0]*N for _ in range(N)]
    for i in range(N):
        for j in range(i):
            if i<m: x=m-r(i-j)
            elif j<m: x=(m-r(j) if j else 0)+i-m+1
            else: x=i-j
            dist[i][j]=dist[j][i]=x
    ties=[[0]*N for _ in range(N)]
    for i in range(N):
        for j in range(i):
            ties[i][j]=ties[j][i]=sum(1<<w for w in range(N) if dist[w][i]==dist[w][j])
    full=(1<<N)-1
    def closure(S, v):
        queue=1<<v
        while queue:
            bit=queue&-queue;queue^=bit;v=bit.bit_length()-1
            if S&bit:continue
            old=S;S|=bit
            while old:
                b=old&-old;old^=b
                queue|=ties[v][b.bit_length()-1]&~S
            if S==full:return full
        return S
    def test(pts):
        S=sum(1<<v for v in pts)
        if any(ties[a][b]&~S for a,b in combinations(pts,2)):return False
        return all(closure(S,v)==full for v in range(N) if not(S>>v&1))
    # Odd m: whole tail is maximal. Reflection reduces c to half the residues.
    cycs=[]
    for g in divisors(m)[1:]:
        for c in range(1,(g+1)//2):
            cycs.append(tuple(range(c,m,g)))
    for k in range(1,n+1):
        for A in cycs:
            ell=k-len(A)
            if ell<0:continue
            if ell==0:
                if test(A):return k
            elif ell==1:
                for t in range(m,N):
                    if test(A+(t,)):return k
            else:
                for q in range(1,(n-1)//(ell-1)+1,2):
                    for t in range(m,N-(ell-1)*q):
                        if test(A+tuple(t+j*q for j in range(ell))):return k
    return n+1

def diagnostics():
    # Compare exact finite graph minima, including every tail in the transition.
    count=0
    for m in range(3,26,2):
        h=m//2; G=largest_proper(m)
        for n in range(1,h+G+3):
            a=divisor_formula(m,n); b=raw_minimum(m,n)
            assert a==b,(m,n,a,b)
            count+=1
    print('raw detour/tie-closure minima PASS',count,flush=True)
    # Independently compare closed forms with the general divisor formula.
    count=0
    ps=[p for p in range(3,80,2) if largest_proper(p)==1]
    for p in ps:
        m=p*p
        for q in ps:
            if q<p or p*q>300:continue
            m=p*q; h=m//2;G=m//p
            for n in range(1,h+G+3):
                assert divisor_formula(m,n)==semiprime_formula(p,q,n),(p,q,n)
                count+=1
        e=2
        while p**e<=300:
            m=p**e;h=m//2;G=m//p
            for n in range(1,h+G+3):
                assert divisor_formula(m,n)==power_formula(p,e,n),(p,e,n)
                count+=1
            e+=1
    print('semiprime/prime-power formula PASS',count,flush=True)
    count=0
    for m in range(9,502,2):
        G=largest_proper(m)
        if G<5:continue
        h=m//2; B=(m-G)//2; D=m-B
        H=max([(G-1)//2]+[g for g in divisors(m)[1:-1] if G%g and 2*g>=G+3])
        prime_exists=any(largest_proper(q)==1 for q in range(H+1,G+1) if q>=3 and q%2)
        assert (divisor_formula(m,D+1)==3)==prime_exists,(m,G,H)
        count+=1
    print('first late triple / prime-interval equivalence PASS',count,flush=True)

if __name__=='__main__':
    diagnostics()
