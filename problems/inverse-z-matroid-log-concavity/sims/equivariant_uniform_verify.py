"""Independent exact character-table verification of uniform inverse Z SELC.

Uses the invariant-subset trace formula, not the proof's orbit comparison.
All characters computed by Murnaghan--Nakayama via beta numbers.
"""
from collections import Counter
from functools import lru_cache
from math import factorial, prod
import sys

@lru_cache(None)
def partitions(n, upper=None):
    if n==0: return ((),)
    if upper is None: upper=n
    return tuple((a,)+p for a in range(min(n,upper),0,-1)
                 for p in partitions(n-a,a))

@lru_cache(None)
def character(lam, typ):
    if not typ: return int(not lam)
    if not lam: return 0
    length=len(lam); beta=tuple(x+length-1-i for i,x in enumerate(lam))
    k=typ[0]; total=0
    for b in beta:
        a=b-k
        if a<0 or a in beta: continue
        sign=(-1)**sum(a<x<b for x in beta)
        nxt=sorted([x for x in beta if x!=b]+[a],reverse=True)
        part=tuple(v-length+1+i for i,v in enumerate(nxt) if v-length+1+i>0)
        total+=sign*character(part,typ[1:])
    return total

def class_size(n,typ):
    return factorial(n)//prod(k**a*factorial(a) for k,a in Counter(typ).items())

def traces(n,r,typ):
    # sign-twisted coefficients: each cycle goes into selected subset,
    # or contributes det(1+t*g) on the complement permutation space.
    d=n-r; h=r//2
    f=[[0]*(d+1) for _ in range(h+1)];f[0][0]=1
    for k in typ:
        g=[row[:] for row in f]
        for i in range(h+1):
            for j in range(d+1):
                x=f[i][j]
                if i+k<=h:g[i+k][j]+=x
                if j+k<=d:g[i][j+k]-=(-1)**k*x
        f=g
    # divide by (1+t), since complement nonempty.
    return tuple(sum((-1)**(d-j)*f[i][j] for j in range(d+1)) for i in range(h+1))

def main(N):
    cnt=0; positives=0
    for n in range(1,N+1):
        pts=partitions(n); sz=[class_size(n,p) for p in pts]; fact=factorial(n)
        assert sum(sz)==fact
        table=[[character(lam,p) for p in pts] for lam in pts]
        for row in table:
            assert sum(s*c*c for s,c in zip(sz,row))==fact
        for i in range(len(pts)):
            assert sum(row[i]**2 for row in table)*sz[i]==fact
        weighted=[[s*c for s,c in zip(sz,row)] for row in table]
        for r in range(1,n+1):
            tr=list(zip(*(traces(n,r,p) for p in pts)))
            for v in tr:
                assert min(sum(a*b for a,b in zip(w,v)) for w in weighted)>=0
            full=tr+tr[:(r-1)//2+1][::-1]
            assert len(full)==r+1
            for i in range(1,r):
                for j in range(i,r):
                    if i+j>r:continue
                    det=[a*b-c*d for a,b,c,d in zip(full[i],full[j],full[i-1],full[j+1])]
                    for w in weighted:
                        num=sum(a*b for a,b in zip(w,det))
                        assert num%fact==0
                        assert num>=0,(n,r,i,j,pts[weighted.index(w)],num//fact)
                        cnt+=1; positives+=num>0
        character.cache_clear()
        print(n,len(pts),cnt,positives,flush=True)
    print('PASS',cnt,'irreducible multiplicities;',positives,'positive')
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
