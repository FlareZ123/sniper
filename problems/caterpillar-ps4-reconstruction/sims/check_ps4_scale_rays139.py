#!/usr/bin/env python3
"""Exact diagnostics for scale-ray signatures (not a uniform injectivity proof)."""
from collections import Counter, defaultdict
from itertools import combinations, product
from functools import lru_cache

@lru_cache(None)
def colorings(m, palette=(0,1,2,3)):
    if m == 1:
        return tuple((c,) for c in palette)
    return tuple(c+(a,) for c in colorings(m-1,palette) for a in palette if a!=c[-1])

def weak(total,m):
    if m==1:
        yield (total,)
    else:
        for a in range(total+1):
            for b in weak(total-a,m-1):
                yield (a,)+b

def canonical(m,total):
    for t in weak(total-2,m):
        a=(t[0]+1,)+t[1:-1]+(t[-1]+1,)
        if a<=a[::-1]:
            yield a

def joint(a):
    result=Counter()
    for c in colorings(len(a)):
        w=[0]*4
        for i,j in enumerate(c):w[j]+=a[i]
        result[(sum(c),*w)]+=1
    return tuple(sorted(result.items()))

def leaf_slope(C,c):
    # (q, q+1, q^2+1, q^2-q+1, q^2+q+1, q^3+q^2+1, q^3+q+1)
    S=tuple(j for j in C if j!=c)
    if len(S)==1:return (S[0],0,0,0,0,0,0)
    if len(S)==2:
        lo,hi=S; d=hi-lo
        return (lo,int(d in (1,3)),int(d==2),int(d==3),0,0,0)
    return ((1,0,0,0,1,0,0),(0,0,0,0,0,1,0),(0,0,0,0,0,0,1),(0,0,0,0,1,0,0))[c]

def slope(a,k):
    result=Counter()
    for C in combinations(range(4),k):
        f={c:leaf_slope(C,c) for c in C}
        for c in colorings(len(a),C):
            e=tuple(sum(ai*f[ci][j] for ai,ci in zip(a,c)) for j in range(7))
            result[(sum(c),*e)]+=1
    return result

def eval_slope(S,W,q):
    F=(q,q+1,q*q+1,q*q-q+1,q*q+q+1,q**3+q*q+1,q**3+q+1)
    ans=0
    for (x,*e),n in S.items():
        v=n*q**x
        for f,j in zip(F,e):v*=f**(W*j)
        ans+=v
    return ans

def eval_direct(a,k,W,q):
    ans=0
    for C in combinations(range(4),k):
        for c in colorings(len(a),C):
            v=q**sum(c)
            for ai,ci in zip(a,c):v*=sum(q**j for j in C if j!=ci)**(W*ai)
            ans+=v
    return ans

def main():
    # Exact first/second covariance screen, then complete joint signature comparison.
    checked=0; survivors=0; pairs=0; coll=[]
    for m in range(2,9):
        M=tuple(tuple((-1)**abs(i-j)*3**(m-1-abs(i-j)) for j in range(m)) for i in range(m))
        shell=tuple((-1)**i*3**(m-1-i)+(-1)**(m-1-i)*3**i for i in range(m))
        for h in range(2,13):
            groups=defaultdict(list)
            for a in canonical(m,h):
                s=sum(x*y for x,y in zip(a,shell))
                Q=sum(a[i]*a[j]*M[i][j] for i in range(m) for j in range(m))
                groups[s,Q].append(a);checked+=1
            for G in groups.values():
                if len(G)<2:continue
                survivors+=len(G);pairs+=len(G)*(len(G)-1)//2
                seen={}
                for a in G:
                    J=joint(a)
                    if J in seen:coll.append((seen[J],a))
                    seen[J]=a
    # Verify exact palette-factor regrouping separately at several scales and q values.
    tests=0
    for m in range(2,6):
        for h in range(2,7):
            for a in canonical(m,h):
                for k in (2,3,4):
                    S=slope(a,k)
                    for W,q in ((1,2),(2,3),(5,2)):
                        assert eval_slope(S,W,q)==eval_direct(a,k,W,q),(a,k,W,q)
                        tests+=1
    print('canonical vectors',checked,'covariance survivors',survivors,'candidate pairs',pairs,'joint collisions',len(coll),'exact regrouping checks',tests)
    for a,b in coll:print('COLLISION',a,b)
    assert not coll

if __name__=='__main__':main()
