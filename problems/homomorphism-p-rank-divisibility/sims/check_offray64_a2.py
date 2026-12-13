#!/usr/bin/env python3
"""Check the all-rank spectrum from the exact central-extension census."""
from collections import Counter
import sys
def v2(n):
    assert n
    return (abs(n)&-abs(n)).bit_length()-1
rows=[(int(n),int(i),[tuple(map(int,p.split(","))) for p in ps])
      for n,i,*ps in map(str.split,open(sys.argv[1]))]
assert Counter(n for n,_,_ in rows)=={1:1,2:1,4:2,8:5,16:14,32:51,64:267}
def expected(e,d):
    s={i*d for i in range(7)}|{3*d+1,3*d+2,4*d+1}
    return s if e==2 else s|{2*d+1,2*d+2,2*d+3}
for e in range(2,7):
    polynomials={ps[e-2] for _,_,ps in rows}
    forms=set()
    for p in polynomials:
        k=next(k for k,c in enumerate(p) if c)
        a=v2(p[k])
        assert a<=3
        forms.add((k,a))
    # For d>=4 every higher term has valuation at least d*(k+1)>d*k+a.
    target={(k,0) for k in range(7)}|{(3,1),(3,2),(4,1)}
    if e>=3:target|={(2,1),(2,2),(2,3)}
    assert forms==target,(e,forms)
    # Exceptional d=2,3: evaluate the finite set of literal polynomials.
    for d in (2,3):
        assert {v2(sum(c*2**(d*k) for k,c in enumerate(p)))
                for p in polynomials}==expected(e,d)
    print("e",e,"polynomials",len(polynomials),"forms",sorted(forms),"PASS")
print("All ranks d>=2; all e>=2 (e>=6 identical): PASS")
