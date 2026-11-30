"""Exact integer checks for the two compressed star-clique chromatic witnesses."""
from math import prod
from fractions import Fraction
from itertools import product
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return c
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return c
def polyprod(factors):
    out=[1]
    for f in factors:out=mul(out,f)
    return out
cases=[
 ("C8",[1,-4,-10,10,15,-6,-7,1,1],840,-2520,[-1260,-840,-420,420,840,1260,1680],
  [28455,125440,49245,501025,376320,74235,609280],
  [27196,123761,47146,498086,372961,70456,605081],3508687,1747207),
 ("Q8",[144,0,-288,0,144,0,-24,0,1],5460,-43680,[-10920,-8190,0,8190,10920,16380,27300],
  [973440,2943850,31799040,16401450,11356800,253067360,615070560],
  [940681,2908361,31755361,16349581,11302201,253007301,614999581],1862875567,931306747)]
for name,p,M,A,r,n,e,N,b in cases:
    assert all(v>0 for v in n) and all(v>=0 for v in e)
    assert e==[1+A-ri+ni for ri,ni in zip(r,n)]
    assert N==sum(n)+sum(e) and b==N-sum(n)-A
    q=polyprod([[-ri,1] for ri in r])
    got=mul([-A,1],q)
    for i,ni in enumerate(n):
        got=add(got,[ni*v for v in polyprod([[-rj,1] for j,rj in enumerate(r) if j!=i])])
    expected=[v*M**(8-i) for i,v in enumerate(p)]
    assert got==expected
    print(name,"order",N+8,"offset",b,"exact identity PASS")
