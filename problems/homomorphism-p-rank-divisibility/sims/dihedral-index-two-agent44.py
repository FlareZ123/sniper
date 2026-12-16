#!/usr/bin/env python3
"""Exact restricted-spectrum witness and exponent-inequality checks."""
from itertools import product

def v2(n): return (n & -n).bit_length()-1

def witness(s):
    M=2**(s+1); d=2*(s-1)+1
    def t(x):
        a,eps,*tail=x
        return ((-a+(M//2)*eps)%M,eps,*(tail[i^1] for i in range(len(tail))))
    def add(x,y):
        return ((x[0]+y[0])%M,*(a^b for a,b in zip(x[1:],y[1:])))
    Z=(0,)*(d+1)
    A=[(a,*b) for a in range(M) for b in product(range(2),repeat=d)]
    for x in A: assert t(t(x))==x
    K=[x for x in A if add(x,t(x))==Z]
    K_s=[x for x in K if (x[0]*2**s)%M==0]
    A2=[x for x in A if add(x,x)==Z]
    assert len(A)==2**(3*s)
    assert len(K)==len(A2)==2**(2*s) and len(K_s)==2**(2*s-1)
    I=[(x,0) for x in A2]+[(x,1) for x in K]
    def mul(g,h):
        x,e=g;y,f=h
        return add(x,t(y) if e else y),e^f
    def allowed(g,h):
        z=mul(g,h)
        for _ in range(s):z=mul(z,z)
        return z==(Z,0)
    if s<=3:
        H=sum(allowed(g,h) for g in I for h in I)
        assert H==7*2**(4*s-1)
    H=(len(K)+len(A2))**2-len(K)*(len(K)-len(K_s))
    assert H==7*2**(4*s-1)
    print('s',s,'order',2*len(A),'I',len(I),'Hom',H,'v2',v2(H))

if __name__=='__main__':
    for s in range(2,6): witness(s)
    checks=0
    for s,l,r,u,w in product(range(2,9),range(1,11),range(1,21),range(2,27),range(1,27)):
        if r>2*l or r<l or u<l+s or w<l+s-1 or w>=u:continue
        h=2**(2*r)+2**(r+u+1)+2**(u+w)
        v=v2(h)
        if v%2:
            assert v>=4*s-1
            assert u+r-l+1 >= s+(v-1)//2+2
        checks+=1
    print('exponent tuples',checks)
