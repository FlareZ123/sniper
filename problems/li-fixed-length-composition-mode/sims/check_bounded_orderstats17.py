#!/usr/bin/env python3
"""Finite diagnostics for signed cap-transfer and bounded-composition order statistics."""
from functools import lru_cache
from itertools import product
from math import comb

@lru_cache(None)
def coeff_row(caps):
    if not caps:
        return (1,)
    if min(caps)<0:
        return ()
    prev=coeff_row(caps[:-1]);c=caps[-1];out=[];w=0
    for i in range(len(prev)+c):
        if i<len(prev):w+=prev[i]
        if i-c-1>=0 and i-c-1<len(prev):w-=prev[i-c-1]
        out.append(w)
    return tuple(out)

def coeff(caps,t):
    row=coeff_row(tuple(sorted(caps)))
    return row[t] if 0<=t<len(row) else 0

def term(n,r,U,S,k,a,u):
    # u of the r-1 upper coordinates occur after the pivot (strict);
    # a of the n-r lower coordinates occur before the pivot (strict).
    m=n-r
    caps=(U-k-1,)*u+(U-k,)*(r-1-u)+(k-1,)*a+(k,)*(m-a)
    return coeff(caps,S-r*k-u)

def row(n,r,U,S):
    m=n-r
    return [sum(comb(r-1-u+a,a)*comb(m-a+u,u)*term(n,r,U,S,k,a,u)
                for a in range(m+1) for u in range(r)) for k in range(U+1)]

def signed_test():
    checks=0
    for d in (1,2,3):
      cap_vectors=list(product(range(3),repeat=d))
      for p in cap_vectors:
       for q in cap_vectors:
        for pp in product(*(range(min(x,y),max(x,y)+1) for x,y in zip(p,q))):
         qq=tuple(x+y-z for x,y,z in zip(p,q,pp))
         hmin=sum(max(x-z,0) for x,z in zip(p,pp));margin=sum(max(x-w,0) for x,w in zip(p,qq))
         for A in range(sum(p)+1):
          for B in range(sum(q)+1):
           for H in range(hmin,A-B-margin+1):
            assert coeff(p,A)*coeff(q,B)<=coeff(pp,A-H)*coeff(qq,B+H),(p,q,pp,qq,A,B,H)
            checks+=1
    return checks

def witness_test():
    checks=0
    for d in (2,3,4):
     for C in product(range(1,5),repeat=d):
      for T in range(1,sum(C)):
       # Greedy integral allocation with at most one partially filled coordinate.
       remaining=T;v=[]
       for c in C:
        v.append(min(c,remaining));remaining-=v[-1]
       partial=[i for i in range(d) if 0<v[i]<C[i]]
       if partial:
        i=partial[0];j=next(j for j in range(d) if j!=i)
       else:
        i=next(i for i in range(d) if v[i]>0);j=next(j for j in range(d) if v[j]==0)
       if C[i]>C[j]:i,j=j,i
       c,b=C[i],C[j];s=v[i]+v[j];assert 0<s<c+b
       e=[2*x for x in v]
       if s<=c:e[i]=e[j]=s
       elif s<=b:e[i]=c;e[j]=2*s-c
       else:w=c+b-s;e[i]=2*c-w;e[j]=2*b-w
       assert sum(e)==2*T
       w=[min(z,2*c-z) for z,c in zip(e,C)]
       assert all(x>=0 for x in w)
       right=coeff(w,sum(w)//2)
       for signs in product((-1,1),repeat=d):
        p=[c+s for c,s in zip(C,signs)];q=[c-s for c,s in zip(C,signs)]
        l=[max(0,z-b) for z,b in zip(e,q)];u=[min(z,a) for z,a in zip(e,p)];wl=[b-a for a,b in zip(l,u)]
        if min(wl)<0:continue
        # Any left reflected rank at least one away from the new midpoint.
        for jrank in range(sum(w)//2):
         assert coeff(wl,jrank)<right,(C,T,e,signs,jrank,wl,w)
         checks+=1
    return checks

def main():
    lc=strict=cross=literal=0
    for n in range(1,8):
     for U in range(1,9):
      if (U+1)**n<=120_000:
       brute=[[[0]*(U+1) for _ in range(n)] for _ in range(n*U+1)]
       for xs in product(range(U+1),repeat=n):
        for r,k in enumerate(sorted(xs,reverse=True)):brute[sum(xs)][r][k]+=1
      else:brute=None
      for S in range(n*U+1):
       for r in range(1,n+1):
        q=row(n,r,U,S)
        assert sum(q)==coeff((U,)*n,S)
        if brute is not None:
         assert q==brute[S][r-1],(n,U,S,r,q,brute[S][r-1]);literal+=1
        for k,x in enumerate(q):
         assert bool(x)==(r*k<=S<=(r-1)*U+(n-r+1)*k)
         L=q[k-1] if k else 0;R=q[k+1] if k<U else 0
         assert x*x>=L*R,(n,U,S,r,k,q);lc+=1
         if n>=3 and x:
          assert x*x>L*R,(n,U,S,r,k,q);strict+=1
         if 1<=k<U and n<=5 and U<=5:
          for a,u in product(range(n-r+1),range(r)):
           for b,v in product(range(n-r+1),range(r)):
            assert term(n,r,U,S,k-1,a,u)*term(n,r,U,S,k+1,b,v)<=term(n,r,U,S,k,a,u)*term(n,r,U,S,k,b,v),(n,r,U,S,k,a,u,b,v)
            cross+=1
    print('literal rows',literal,'LC inequalities',lc,'strict inequalities',strict,'cross inequalities',cross)
    print('signed cap-transfer product inequalities',signed_test())
    print('strict fiber witness inequalities',witness_test())

if __name__=='__main__':main()
