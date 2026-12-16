from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import comb

def profiles(p):
    for s in range(p,(p*p-4*p+3)//2+1):
        if s%p==0: continue
        H=[h for h in range(2,p) if s%h==0 and s//h<p]
        if not H: continue
        @lru_cache(None)
        def rec(i,left,total):
            if i==len(H):
                return ((),) if left==0 and total==0 else ()
            if left<0 or total<H[i]*left or total>H[-1]*left:return ()
            h=H[i]
            return tuple(((h,n),)+tail if n else tail
                         for n in range(min(left,total//h)+1)
                         for tail in rec(i+1,left-n,total-n*h))
        for pp in rec(0,p+1,s+p):
            yield s,pp

def gap(p,s,pp):
    for h,n in pp:
        t=s//h;e=p-t
        if n>t:return False
        for g,m in pp:
            eg=p-s//g
            if eg>e and n>=e+eg:return False
    return True

def vectors(p,hs,ns,es):
    def rec(i,left,v):
        if i==len(hs):
            if left==0:yield tuple(v)
            return
        h=hs[i]
        for a in range(min(ns[i],left//h)+1):
            if a<=es[i] or a==ns[i]:
                yield from rec(i+1,left-a*h,v+[a])
    return list(rec(0,p,[]))

def rref(rows,cols):
    a=[list(map(F,row)) for row in rows]; k=0
    for j in range(cols):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None:continue
        a[k],a[i]=a[i],a[k]
        v=a[k][j];a[k]=[x/v for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        k+=1
    if any(row[-1] for row in a[k:]):return None
    return a[:k]

def feasible(p,s,pp):
    hs,ns=map(list,zip(*pp));es=[p-s//h for h in hs]
    vs=vectors(p,hs,ns,es)
    if not vs:return False
    rows=[[1]*len(vs)+[p*p-s]]
    for i,(n,e) in enumerate(zip(ns,es)):
        rows.append([v[i] for v in vs]+[n*e*p])
        rows.append([comb(v[i],2) for v in vs]+[comb(n,2)*e*e])
        for j in range(i):
            rows.append([v[i]*v[j] for v in vs]+[n*ns[j]*e*es[j]])
    rr=rref(rows,len(vs))
    if rr is None:return False
    r=len(rr)
    for I in combinations(range(len(vs)),r):
        z=rref([[row[i] for i in I]+[row[-1]] for row in rr],r)
        if z is not None and len(z)==r and all(row[-1]>=0 for row in z):
            return True
    return False

if __name__=="__main__":
    for p in (11,13,17,19,23,29,31):
        a=list(profiles(p))
        b=[(s,pp) for s,pp in a if gap(p,s,pp) and feasible(p,s,pp)]
        print(p,len(a),b,flush=True)
