"""Rank-three singleton-a, first deficit 2, multiplicity h>=2.
Run from sims: python3 deficit_two_103.py (SciPy for dual *discovery* only).
All accepted inequalities checked with arbitrary-precision integers.
The companion C++ source enumerates dominating literal short profiles.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, ceil
from pathlib import Path
import subprocess, tempfile
from scipy.optimize import linprog

P = [(7,20),(2,5),(1,3),(3,8),(1,2),(3,10),(4,9),(5,12),
     (5,13),(4,11),(3,7),(2,7),(5,14),(7,18),(6,17)]

@lru_cache(None)
def g(r,k):
    if k < 0: return 0
    if r == 0: return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))

def coeff(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-(i-j))

def choose(k,r):
    return comb(k+r,k) if r>=0 else 0

def marker_cap(c,s,r):
    return choose(s-1,r)-choose(s-1,r-c*(s-1))

def occ(c,L,k,i,r):
    # Exactly one non-marker positive-b factor, k marker factors, padded gaps.
    if k<0: return 0
    if k==0: return int(i<=r)
    t=r-i-(k-1)*c
    return choose(k,t-L)+choose(k,t-(c-L))+(k-1)*choose(k,t)

def kraft_rows(I,S,low):
    for a,b in P:
        K=b**(S+3)-(b-a)*b**(S+2)-sum(
            a**t*(b-a)**i*b**(S+3-t-i) for t,i,L,R in low)
        yield [a**t*(b-a)**i*b**(S+3-t-i) for t,i in I],K

STATS=Counter()

def dual(A,B,obj,base):
    # A,B,obj nonnegative except an impossible negative RHS.
    if any(v<0 for v in B): STATS['impossible']+=1; return True
    if base<0: return False
    if not obj: return True
    scale=[max(max(row),abs(rhs),1) for row,rhs in zip(A,B)]
    result=linprog([-v for v in obj],A_ub=[[x/s for x in row] for row,s in zip(A,scale)],
                   b_ub=[v/s for v,s in zip(B,scale)],bounds=(0,None),method='highs')
    if not result.success: return False
    # No trust in the optimizer's status/objective/rounded values. Only accept
    # an explicitly checked nonnegative integer vector u and denominator d.
    vals=[max(0,-v/s) for v,s in zip(result.ineqlin.marginals,scale)]
    for d in (10**12,10**18,10**24):
        u=[ceil(v*d) for v in vals]
        if all(v>=0 for v in u) and all(sum(v*row[i] for v,row in zip(u,A))>=d*o
                for i,o in enumerate(obj)) and sum(v*b for v,b in zip(u,B))<d*(base+1):
            STATS['integer dual']+=1
            return True
    return False

def coarse(c,L,h,S,j,m,p):
    I=list(product(range(2,S+1),range(1,4)));A=[];B=[]
    for s in range(2,S+1):
        for r in range(4):
            A.append([occ(c,L,s-t,i,r) for t,i in I])
            B.append(marker_cap(c,s,r)-occ(c,L,s-m,0,r))
    A.append([int(t==2) for t,i in I]);B.append(c-h-(m==2))
    for k,u in enumerate(p):
        if k>=len(I): break
        A.append([int(i==k) for i in range(len(I))]);B.append(u)
    low=((1,c,L,c-L),)+(((m,0,0,0),) if m<=S else ())
    for row,rhs in kraft_rows(I,S,low): A.append(row);B.append(rhs)
    base=g(j,S)-g(j-1,S)-sum(coeff(i,j,S-t) for t,i,L,R in low)
    return dual(A,B,[coeff(i,j,S-t) for t,i in I],base)

@lru_cache(None)
def capacities(low,S):
    # Nonnegative polynomial coefficients of Q^-1; list identities retained,
    # including repetitions of identical (b-count,a-count,left,right) tuples.
    q=[[0]*4 for _ in range(S+1)];q[0][0]=1
    for s in range(S+1):
        for i in range(4):
            if i: q[s][i]+=q[s][i-1]
            for t,a,L,R in low:
                if s>=t and i>=a: q[s][i]+=q[s-t][i-a]
    o=[[0]*4 for _ in range(S+1)]
    for t,a,L,R in low:
        if t<=S: o[t][a-L-R]+=1
    for t,a,L,R in low:
        for v,b,U,V in low:
            s=t+v;i=a-L+b-V
            for s0 in range(s,S+1):
                for i0 in range(i,4): o[s0][i0]+=q[s0-s][i0-i]
    return tuple(tuple(choose(s-1,r)-sum(o[s][:r+1]) for r in range(4))
                 for s in range(1,S+1))

@lru_cache(None)
def fixed_low(low,S,j):
    I=list(product(range(4,S+1),range(1,4)));A=[];B=[]
    caps=capacities(low,S)
    if any(v<0 for row in caps for v in row): STATS['impossible low']+=1;return True
    effects=[capacities(tuple(sorted(low+((t,i,0,0),))),S) for t,i in I]
    for s in range(4,S+1):
        for r in range(4):
            row=[caps[s-1][r]-v[s-1][r] for v in effects]
            assert all(x>=0 for x in row)
            A.append(row);B.append(caps[s-1][r])
    for row,rhs in kraft_rows(I,S,low): A.append(row);B.append(rhs)
    base=g(j,S)-g(j-1,S)-sum(coeff(i,j,S-t) for t,i,L,R in low)
    return dual(A,B,[coeff(i,j,S-t) for t,i in I],base)

def ud(code):
    def suffix(u,v):
        if u.startswith(v): return u[len(v):]
        if v.startswith(u): return v[len(u):]
        return None
    seen=set();todo=[]
    for u,v in combinations(code,2):
        s=suffix(u,v)
        if s is not None and s not in seen: seen.add(s);todo.append(s)
    while todo:
        u=todo.pop()
        if not u:return False
        for v in code:
            s=suffix(u,v)
            if s is not None and s not in seen: seen.add(s);todo.append(s)
    return True

def words(t):
    for i in range(1,4):
        for a in combinations(range(t+i),i):
            yield ''.join('a' if k in a else 'b' for k in range(t+i))

def summary(code):
    return tuple(sorted((w.count('b'),w.count('a'),len(w)-len(w.lstrip('a')),
                        len(w)-len(w.rstrip('a'))) for w in code if 'b' in w))

@lru_cache(None)
def low_summaries(c,L,p,m):
    base=('a','a'*L+'b'+'a'*(c-L))+(('b'*m,) if m else ())
    if not ud(base): return ()
    groups={}
    for t in (2,3):
        for w in words(t):
            i=w.count('a');k=(t-2)*3+i-1
            if p[k] and ud(base+(w,)): groups.setdefault(w.strip('a'),[]).append(w)
    G=sorted(groups.values(),key=lambda g:(g[0].count('b'),len(g)))
    rem=[[0]*6 for _ in range(len(G)+1)]
    for k in range(len(G)-1,-1,-1):
        rem[k]=rem[k+1][:]
        for i in {(w.count('b')-2)*3+w.count('a')-1 for w in G[k]}:rem[k][i]+=1
    out=set();v=list(p)
    def rec(k,C):
        if any(a>b for a,b in zip(v,rem[k])):return
        if sum(v)==0:out.add(summary(C));return
        if k==len(G):return
        for w in G[k]:
            i=(w.count('b')-2)*3+w.count('a')-1
            if v[i] and ud(C+(w,)):
                v[i]-=1;rec(k+1,C+(w,));v[i]+=1
        rec(k+1,C)
    rec(0,base)
    return tuple(sorted(out))

def verify(exe):
    @lru_cache(None)
    def profiles(c,L,h,m):
        out=subprocess.check_output([exe,str(c),str(L),str(m if m<=3 else 0),str(h)],text=True)
        return tuple(tuple(map(int,line.split())) for line in out.splitlines())
    for c in range(1,4):
        for L in range(c//2+1):
            for h in range(1,c+1):
                for m in (2,3,4):
                    for p in profiles(c,L,h,m):
                        for S,j in product((2,3),(2,3)):
                            base=g(j,S)-g(j-1,S)-coeff(c,j,S-1)-(g(j,S-m) if m<=S else 0)
                            val=base-sum(coeff(i,j,S-t)*p[(t-2)*3+i-1] for t,i in product((2,3),range(1,4)))
                            assert val>=h*(S-1),(c,L,h,m,p,S,j,val)
                            STATS['stock']+=1
                if h<2:continue
                for S in range(4,8):
                    if S>=5 and 2*(1+2**(S-2)*h)>S*S+5*S+8:continue
                    for m,j in product(range(2,S+2),(2,3)):
                        if m==2 and c==h:continue
                        for p in profiles(c,L,h,m if m<=3 else 4):
                            STATS['outer']+=1
                            if coarse(c,L,h,S,j,m,p):continue
                            for v in product(*(range(u+1) for u in p)):
                                if sum(v[:3])!=c-h-(m==2):continue
                                STATS['fixed profile']+=1
                                low=((1,c,L,c-L),)+(((m,0,0,0),) if m<=S else ())
                                low=tuple(sorted(low+tuple((t,i,0,0) for t,i in product((2,3),range(1,4)) for _ in range(v[(t-2)*3+i-1]))))
                                if fixed_low(low,S,j):continue
                                for low in low_summaries(c,L,v,m if m<=S else 0):
                                    STATS['literal summary']+=1
                                    assert fixed_low(low,S,j),(c,L,h,S,j,m,v,low)
                print(c,L,h,dict(STATS),flush=True)
    print('PASS',dict(STATS))

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'profiles')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('deficit_two_profiles103.cpp')),'-o',exe],check=True)
        verify(exe)
