#!/usr/bin/env python3
"""Exact certificate replay for singleton-a rank-three first deficit e=3.

Requires Python 3, NumPy, SciPy (HiGHS proposes multipliers ONLY).
All accepted LP certificates are checked using unbounded Python integers.
Run without arguments for full coverage; optional start/stop skeleton indices.
The earlier stock lemma (h4 >= 2h, h5 >= h) is a separate prerequisite.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import ceil, comb, lcm
import sys
import time
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog

@lru_cache(None)
def suffix(u, v):
    if u.startswith(v): return u[len(v):]
    if v.startswith(u): return v[len(u):]
    return None

def ud(code):
    """Literal Sardinas-Patterson; reject exactly an accessible empty residual."""
    seen, queue = set(), []
    def add(s):
        if s is not None and s not in seen:
            seen.add(s); queue.append(s)
    for u,v in combinations(code,2): add(suffix(u,v))
    for u in queue:
        if not u: return False
        for v in code: add(suffix(u,v))
    return True

def skeletons():
    for c in range(1,4):
        for L in range(c//2+1):
            M='a'*L+'b'+'a'*(c-L)
            groups=[['a'*l+'b'+'a'*g+'b'+'a'*r
                     for l in range(4-g) for r in range(4-g-l)]
                    for g in range(c)]
            for ws in product(*groups):
                C=('a',M,*ws)
                if ud(C):
                    yield c,L,sum(w.count('a') for w in ws)-comb(c,2),C

def words(s='',a=0,b=0):
    # Every literal word with A<=3, B<=7, high words only.
    if b>=3: yield s
    if a<3: yield from words(s+'a',a+1,b)
    if b<7: yield from words(s+'b',a,b+1)

@lru_cache(None)
def g(r,k):
    if k<0: return 0
    if r==0: return 3**k
    return g(r,k-1)+g(r-1,k)

def coeff(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-(i-j))

def target(C,S,j):
    return g(j,S)-sum(coeff(w.count('a'),j,S-w.count('b')) for w in C)+1

# Exact rational tail contributions of a word of rank i and B=t<=S.
def tailcost(p,S,t,i):
    d=S-t
    a=p/(1-p); b=p/(1-p)**2; c=p*(1+p)/(1-p)**3
    if i==3: return F(0)
    if i==2: return a
    if i==1: return (d+1)*a+b
    return comb(d+2,2)*a+F(2*d+3,2)*b+c/2

def future(C,S,p):
    return (comb(S+1,2)*p/(1-p)+F(2*S+1,2)*p/(1-p)**2
            +p*(1+p)/(2*(1-p)**3)
            -sum(tailcost(p,S,w.count('b'),w.count('a')) for w in C if w!='a'))

def topstock(S,p):
    return (3*p-1)*sum(p**(i-S)*v for i,v in [(3,1),(4,2),(5,1)] if i<S)

def lowerstock(S,p):
    a=p/(1-p)
    return ((2+2*a-1/p)*{3:1,4:2,5:1}.get(S-1,0)
            +(3*p-1)*sum(p**(i-S)*v for i,v in [(3,1),(4,2),(5,1)] if i<S-1))

def lowercap(C,S,p):
    u1=S-sum(w.count('a')==1 and w.count('b')>0 for w in C)-sum(S-w.count('b')+1 for w in C if w.count('a')==0)
    return p/(1-p)**2*u1+p/(1-p)**3-1/(1-p)

P=[F(2,5),F(3,7),F(5,12),F(4,9),F(1,2),F(1,3),F(3,8),F(5,11),F(7,20),F(9,20)]
def maxh(C,k,S,j):
    if j==3:
        vals=[(future(C,S,p)-1)/topstock(S,p) for p in P if p>F(1,3)]
    else:
        vals=[lowercap(C,S,p)/lowerstock(S,p) for p in P if p>=F(3,8)]
    v=min(vals)
    return min(k,v.numerator//v.denominator)

def introw(vals,rhs):
    vals=list(map(F,vals));rhs=F(rhs)
    d=lcm(rhs.denominator,*(x.denominator for x in vals))
    return [int(x*d) for x in vals],int(rhs*d)

def rows(C,S,j,h):
    inds=list(product(range(3,S+1),range(4)))
    # Biased Kraft for the selected truncated code.
    for p in (F(1,3),F(2,5),F(3,7),F(1,2),F(5,12),F(4,9),F(3,8)):
        yield introw([p**t*(1-p)**i for t,i in inds],1-sum(p**w.count('b')*(1-p)**w.count('a') for w in C))
    # Previously established stocks and simultaneous first-negative condition.
    for s,j0,stock in [(4,3,2*h),(5,3,h)]+[(s,j0,0) for s in range(3,S) for j0 in (2,3)]:
        if s<=S:
            yield [coeff(i,j0,s-t) for t,i in inds],target(C,s,j0)-1-stock
    # Future-tail necessary inequalities at rational biases.
    if j==3:
        for p in (F(2,5),F(3,7),F(5,12),F(1,2)):
            yield introw([tailcost(p,S,t,i) for t,i in inds],future(C,S,p)-1-topstock(S,p)*h)
    else:
        for p in (F(4,9),F(5,12),F(2,5),F(1,2)):
            beta=p/(1-p)**2
            yield introw([beta*(S-t+1) if i==0 else beta if i==1 else 1 if i==3 and t==S else 0 for t,i in inds],lowercap(C,S,p)-lowerstock(S,p)*h)

# A core is encoded by its sequence of internal a-gap lengths; len+1 is B.
def info(w):
    return (w.count('b'),len(w)-len(w.lstrip('a')),len(w)-len(w.rstrip('a')),
            tuple(map(len,w.strip('a').split('b')[1:-1])))

def occupancy(base,w,B,R):
    """Cores of realizations using >=1 occurrence of w and no other high identity.
    The prefix before the first w uses only low words. After it, low words and
    repeat occurrences of w are allowed. Each gap can include arbitrary a padding.
    """
    lo=[info(v) for v in base if 'b' in v]; hi=info(w); t,L,T,G=hi; ri=sum(G)
    out=set()
    def after(s,r,core,tail):
        out.add(core)
        for v,l,h,gaps in lo+[hi]:
            if s+v>B: continue
            rr=r+sum(gaps)
            for gap in range(tail+l,R-rr+1):
                after(s+v,rr+gap,core+(gap,)+gaps,h)
    def before(s,r,core,tail):
        rr=r+ri
        for gap in range(tail+L,R-rr+1):
            after(s+t,rr+gap,core+(gap,)+G,T)
        for v,l,h,gaps in lo:
            if s+v+t>B: continue
            rr=r+sum(gaps)
            for gap in range(tail+l,R-rr+1):
                before(s+v,rr+gap,core+(gap,)+gaps,h)
    after(t,ri,G,T)
    for v,l,h,gaps in lo:
        if v+t<=B: before(v,sum(gaps),gaps,h)
    return out

def matrix(C,W,S,j,h,k,extra=1,R=5):
    rs=list(rows(C,S,j,h)); inds=list(product(range(3,S+1),range(4)))
    W=[w for w in W if w.count('b')<=S and (coeff(w.count('a'),j,S-w.count('b'))>0 or w.count('b')==3) and (k>h or w.count('b')!=3)]
    ids=[inds.index((w.count('b'),w.count('a'))) for w in W]
    W=[w for w,i in zip(W,ids) if all(a[i]<=b for a,b in rs)]
    ids=[inds.index((w.count('b'),w.count('a'))) for w in W]
    obj=[coeff(w.count('a'),j,S-w.count('b')) for w in W];n=len(W)
    A=[{i:a[x] for i,x in enumerate(ids) if a[x]} for a,b in rs]; caps=[b for a,b in rs]
    A.append({i:1 for i,w in enumerate(W) if w.count('b')==3});caps.append(k-h)
    A.append({i:-1 for i,w in enumerate(W) if w.count('b')==3});caps.append(h-k)
    groups=defaultdict(list)
    for i,w in enumerate(W):
        for core in occupancy(C,w,S+extra,R): groups[core].append(i)
    # Different selected identities must have disjoint core sets. Singletons
    # also supply exact repair rows for the integer dual certificates.
    sets=set(tuple(v) for v in groups.values())
    for i in range(n): sets.add((i,))
    for row in sorted(sets): A.append(dict.fromkeys(row,1));caps.append(1)
    return W,obj,A,caps

# ONLY exact integer arithmetic decides acceptance. Floating point merely
# proposes multipliers or fails to provide a proof (then refine).
def exact_certificate(obj,A,B,target):
    n=len(obj)
    if any(rhs<0 and all(x>=0 for x in row.values()) for row,rhs in zip(A,B)): return True
    if not n: return target>0
    scale=[max(max(map(abs,row.values()),default=0),abs(rhs),1) for row,rhs in zip(A,B)]
    ri=[];ci=[];da=[]
    for k,(row,s) in enumerate(zip(A,scale)):
        for i,v in row.items(): ri.append(k);ci.append(i);da.append(v/s)
    mat=csr_matrix((da,(ri,ci)),shape=(len(A),n));vec=np.array([v/s for v,s in zip(B,scale)])
    res=linprog([-v for v in obj],A_ub=mat,b_ub=vec,bounds=(0,None),method='highs')
    if res.success and -res.fun>=target-1e-6: return False
    if res.success:
        vals=[max(0,-v/s) for v,s in zip(res.ineqlin.marginals,scale)]
    else:
        # Farkas certificate: nonnegative row multipliers, nonnegative
        # column sums, and strictly negative RHS.
        rr=linprog(vec,A_ub=-mat.T,b_ub=np.zeros(n),A_eq=np.ones((1,len(A))),b_eq=[1],bounds=(0,None),method='highs')
        if not rr.success or rr.fun>=-1e-12: return False
        vals=[max(0,v/s) for v,s in zip(rr.x,scale)];obj=[0]*n;target=0
    ub={next(iter(row)):k for k,row in enumerate(A) if len(row)==1 and next(iter(row.values()))==1 and B[k]==1}
    assert len(ub)==n
    for d in (10**12,10**18,10**24,10**36):
        u=[ceil(v*d) for v in vals];sums=[0]*n
        for v,row in zip(u,A):
            if v:
                for i,c in row.items(): sums[i]+=v*c
        for i,o in enumerate(obj):
            deficit=d*o-sums[i]
            if deficit>0: u[ub[i]]+=deficit;sums[i]+=deficit
        # Independent exact check of the proposed and repaired multipliers.
        sums=[0]*n
        for v,row in zip(u,A):
            if v:
                for i,c in row.items(): sums[i]+=v*c
        if (all(v>=0 for v in u) and all(v>=d*o for v,o in zip(sums,obj))
                and sum(v*b for v,b in zip(u,B))<d*target):
            return True
    return False

def low_extensions(C,W,n):
    groups=defaultdict(list)
    for w in W:
        if w.count('b')==3: groups[w.strip('a')].append(w)
    groups=sorted(groups.values(),key=lambda g:(len(g),g[0]))
    def dfs(i,chosen,r):
        if r==0: yield C+tuple(chosen);return
        if len(groups)-i<r: return
        if len(groups)-i>r: yield from dfs(i+1,chosen,r)
        for w in groups[i]:
            if ud(C+tuple(chosen)+(w,)): yield from dfs(i+1,chosen+[w],r-1)
    yield from dfs(0,[],n)

def profile(C1,C):
    return tuple(sum(w.count('a')==i for w in C1[len(C):]) for i in range(4))

def check_case(C,W,S,j,h,k,stats):
    T=target(C,S,j)
    if any(b<0 for a,b in rows(C,S,j,h)):
        stats['direct']+=1;return
    stats['cases']+=1
    for extra,R in [(1,5),(2,5),(2,6)]:
        V,obj,A,B=matrix(C,W,S,j,h,k,extra,R)
        if exact_certificate(obj,A,B,T):
            stats[f'dual_{extra}_{R}']+=1;return
    # Complete literal B3 enumeration, then certificate by each distinct
    # histogram. If unresolved, fix every literal B3 code in that histogram.
    stats['profile_cases']+=1
    exts=list(low_extensions(C,W,k-h)); hist=defaultdict(list)
    for C1 in exts: hist[profile(C1,C)].append(C1)
    for H,codes in sorted(hist.items()):
        AA=[];BB=[]
        for i,cnt in enumerate(H):
            row={v:1 for v,w in enumerate(V) if w.count('b')==3 and w.count('a')==i}
            AA.extend((row,{v:-a for v,a in row.items()}));BB.extend((cnt,-cnt))
        stats['profiles']+=1
        if exact_certificate(obj,A+AA,B+BB,T):
            stats['profile_pass']+=1;continue
        stats['profile_residual']+=1
        for C1 in codes:
            stats['literal']+=1
            if any(b<0 for a,b in rows(C1,S,j,h)):continue
            W1=[w for w in W if 4<=w.count('b')<=S and ud(C1+(w,))]
            # k=h because all B3 choices are fixed in the low base.
            for extra,R in [(1,5),(2,6)]:
                V1,o1,A1,B1=matrix(C1,W1,S,j,h,h,extra,R)
                if exact_certificate(o1,A1,B1,target(C1,S,j)):break
            else:
                raise AssertionError(('UNCERTIFIED',C1,S,j,h))

def main(start=0,stop=330,degree=0,rank=0):
    sk=list(skeletons());allw=list(words());stats=Counter();begin=time.monotonic()
    assert Counter((c,L) for c,L,k,C in sk)=={(1,0):10,(2,0):60,(2,1):50,(3,0):180,(3,1):30}
    assert len(sk)==330 and sum(k>=1 for c,L,k,C in sk)==327
    assert len(allw)==len(set(allw))==sum(comb(t+i,i) for t in range(3,8) for i in range(4))
    # S=8 top tail impossible at p=2/5 using the universal singleton-a tail.
    p=F(2,5);assert 1+topstock(8,p)>future(('a',),8,p)
    for ix,(c,L,k,C) in enumerate(sk):
        if not start<=ix<stop or k<1:continue
        stats['skeletons']+=1
        W=[w for w in allw if ud(C+(w,))]
        for S,j in [(5,2),(6,2),(6,3),(7,3)]:
            if degree and S!=degree or rank and j!=rank:continue
            for h in range(1,maxh(C,k,S,j)+1):
                stats[f'window_{S}_{j}']+=1
                check_case(C,W,S,j,h,k,stats)
        if ix%20==0:print('STATUS',ix,dict(stats),round(time.monotonic()-begin,3),flush=True)
    print('PASS',start,stop,dict(stats),'seconds',round(time.monotonic()-begin,3),flush=True)

if __name__=='__main__':
    main(*map(int,sys.argv[1:]))
