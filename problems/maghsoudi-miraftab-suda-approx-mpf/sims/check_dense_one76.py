#!/usr/bin/env python3
"""Exact ordered-integer-product check for bridge/cocktail-party block family."""
from itertools import product

def verify(h,ell):
    V=list(product(range(h),range(2),range(ell),range(2)))
    n=len(V); special=lambda p,t: (p,t)==(0,0)
    red=[0]*n; blue=[0]*n; tar=[0]*n
    for i,(b,s,p,t) in enumerate(V):
      for j,(c,z,q,w) in enumerate(V):
        if b==c and ((s==z and p!=q) or (s!=z and special(p,t) and special(q,w))):
          red[i]|=1<<j
        if (b!=c and (p,t)==(q,w)) or (b==c==0 and s==z==1 and p==q and t!=w):
          blue[i]|=1<<j
        if (b!=c and (p!=q or special(p,t) and special(q,w))) or (b==c==0 and s==z==1 and p!=q) or ({V[i],V[j]}=={(0,0,0,0),(0,1,0,1)}):
          tar[i]|=1<<j
    errors=[]
    for i in range(n):
      assert not ((red[i]|blue[i]|tar[i])>>i)&1
      for j in range(n):
        assert ((red[i]>>j)&1)==((red[j]>>i)&1)
        assert ((blue[i]>>j)&1)==((blue[j]>>i)&1)
        assert ((tar[i]>>j)&1)==((tar[j]>>i)&1)
        v=(red[i]&blue[j]).bit_count()
        if v!=((tar[i]>>j)&1): errors.append((V[i],V[j],v))
    assert errors==[((0,1,0,1),(0,0,0,0),0)],errors
    edges=sum(v.bit_count() for v in tar)//2
    r=2*ell
    assert edges==h*(h-1)//2*4*(r*(r-2)+1)+r*(r-2)//2+1 and edges%2==1
    assert min(v.bit_count() for v in tar)==4*(h-1)*(ell-1)
    return n*n

if __name__=='__main__':
    count=sum(verify(h,ell) for h in range(1,9) for ell in range(1,9))
    print('PASS 64 parameter pairs;',count,'literal ordered integer entries')
