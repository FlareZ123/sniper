#!/usr/bin/env python3
"""Symbolic matching-number-four certificate via compressed vertex-cover boards."""
from itertools import product, combinations_with_replacement
from collections import Counter
from math import factorial
from sympy import symbols, expand, Poly, Integer
from functools import lru_cache

def words(m):
    def go(l,u,w):
        if u==m: yield w; return
        if l<m: yield from go(l+1,u,w+'L')
        if u<l: yield from go(l,u+1,w+'U')
    return go(0,0,'')

def patterns(a,b):
    """Each output is a compressed board: row/col multiplicities fixed 1 or 1+y (row), x (col)."""
    for w in words(a):
      L=[i for i,c in enumerate(w) if c=='L']; U=[i for i,c in enumerate(w) if c=='U']
      for cs in combinations_with_replacement(range(2*a+1),b):
        segs=[];fixed=[];J=[]
        for s in range(2*a+1):
            segs.append(s);fixed.append(False)
            for k in range(cs.count(s)):
                J.append(len(segs));segs.append(s);fixed.append(True)
                segs.append(s);fixed.append(False)
        # Endpoint prefix boundaries index first column after endpoint.
        P=[sum(t<=e for t in segs) for e in range(2*a)]
        types=[(l,r) for l in range(b) for r in range(l,b)]
        for bs in product((False,True),repeat=(a+1)*len(types)):
            if b and not any(bs):continue
            active=[(gap,l,r) for gap in range(a+1) for t,(l,r) in enumerate(types) if bs[gap*len(types)+t]]
            if any(l>ll or r>rr for (_,l,r),(_,ll,rr) in zip(active,active[1:])):continue
            zero=set();valid=True
            def le(i,j): # prefix sum at boundary i <= prefix sum at j
                if i<=j:return True
                if any(fixed[j:i]):return False
                zero.update(range(j,i));return True
            for gap,l,r in active:
                low,high=J[l],J[r]+1
                # The ordinary row has no non-cover column in its interval.
                zero.update(j for j in range(low,high) if not fixed[j])
                for i in range(a):
                    if gap<=i:valid=valid and le(low,P[L[i]]) and le(high,P[U[i]])
                    else:valid=valid and le(P[L[i]],low) and le(P[U[i]],high)
                    if not valid:break
                if not valid:break
            if not valid:continue
            raw=[];rf=[]
            for gap in range(a+1):
                for g,l,r in active:
                    if g==gap:raw.append(sum(1<<j for j in J[l:r+1]));rf.append(False)
                if gap<a:raw.append(sum(1<<j for j,t in enumerate(segs) if L[gap]<t<=U[gap]));rf.append(True)
            keep=[j for j in range(len(segs)) if j not in zero]
            rows=tuple(sum(1<<i for i,j in enumerate(keep) if x>>j&1) for x in raw)
            cf=tuple(fixed[j] for j in keep)
            # Merge adjacent ordinary columns with identical memberships, and
            # remove all zero-membership ordinary columns (their total size is z).
            blocks=[]
            for j,f in enumerate(cf):
                mask=sum(1<<i for i,row in enumerate(rows) if row>>j&1)
                if not f and not mask:continue
                if blocks and not f and not blocks[-1][1] and blocks[-1][0]==mask:continue
                blocks.append((mask,f))
            rows=tuple(sum(1<<j for j,(mask,f) in enumerate(blocks) if mask>>i&1) for i in range(len(rows)))
            cf=tuple(f for mask,f in blocks)
            yield rows,tuple(rf),cf

def numerator(pattern,K):
    rows,rf,cf=pattern
    # Each free row block has >=1 rows; free col segments have >=0 cols.
    m=len(rows);n=len(cf);vv=symbols('x:'+str(sum(not v for v in rf)+sum(not v for v in cf)+1));it=iter(vv)
    rm=[Integer(1) if f else 1+next(it) for f in rf]
    cm=[Integer(1) if f else next(it) for f in cf];z=next(it)
    D=sum(rm)+sum(cm)+z-1
    # Count increasing placements by block multiplicities; each rook meets cover.
    W=[Integer(1)]
    for s in range(1,K+1):
        v=Integer(0)
        for rr in combinations_with_replacement(range(m),s):
            rc=Counter(rr)
            if any(rf[i] and k>1 for i,k in rc.items()):continue
            p=Integer(1)
            for i,k in rc.items():
                for h in range(k):p*=rm[i]-h
                p/=factorial(k)
            for cc in combinations_with_replacement(range(n),s):
                if any(not (rows[i]>>j&1) for i,j in zip(rr,cc)):continue
                cnt=Counter(cc)
                if any(cf[j] and k>1 for j,k in cnt.items()):continue
                q=p
                for j,k in cnt.items():
                    for h in range(k):q*=cm[j]-h
                    q/=factorial(k)
                v+=q
        W.append(expand(v))
    out=Integer(0)
    for s,w in enumerate(W):
        p=(-1)**s*factorial(s)*w
        for i in range(s,K):p*=D-i
        out+=p
    return Poly(expand(out),*vv)

def certify(P):
    coeff={k:2*v for k,v in P.terms()}; n=len(P.gens)
    negs=[(a,-v) for a,v in coeff.items() if v<0]
    if not negs:return True,0
    for a,need in negs:
        for i in range(n):
            for j in range(i+1,n):
                if not (a[i] and a[j]):continue
                b=list(a);b[i]+=1;b[j]-=1;b=tuple(b)
                c=list(a);c[i]-=1;c[j]+=1;c=tuple(c)
                t=min(need/2,coeff.get(b,0),coeff.get(c,0))
                if t>0:coeff[b]-=t;coeff[c]-=t;need-=2*t
                if not need:break
            if not need:break
        if need:return False,len(negs)
        coeff[a]=0
    return True,len(negs)

if __name__=='__main__':
 import sys,time
 K=int(sys.argv[1]) if len(sys.argv)>1 else 4
 for b in range(K//2+1):
    a=K-b; pp=sorted(set(patterns(a,b)));print('cover',a,b,'patterns',len(pp),flush=True)
    bad=neg=0;t=time.time()
    for i,pat in enumerate(pp):
        P=numerator(pat,K);ok,nneg=certify(P);neg+=bool(nneg)
        if not ok:bad+=1;print('FAIL',pat,'negative terms',nneg,flush=True)
        if i%20==0:print('at',i,'time',time.time()-t,flush=True)
    print('DONE',a,b,'patterns',len(pp),'negative coefficient cases',neg,'failed',bad,flush=True)
