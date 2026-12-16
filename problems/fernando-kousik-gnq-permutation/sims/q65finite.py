#!/usr/bin/env python3
"""Finite cases and exact source exponent checks for Q6.5 at q=4."""
from q62 import mul,power,trace,irreducibility_data
from q6678 import original


def g65(e,p,x):
    t=trace(x,e,p);y=power(x,4**(e-1),p);a=x^power(x,4,p)
    return y^mul(mul(x^t,y^t,p),power(a,2,p),p)


def h(p,v):return v^power(v,13,p)^power(v,37,p)


def check(e,p,x):
    f=g65(e,p,x)
    assert f==original(e,p,x,[(0,3),(2,2),(e-1,1),(e+1,1)])
    t=trace(x,e,p);v=x^t
    assert power(f,4,p)==h(p,v)^t
    return f

if __name__=='__main__':
    for e,p in [(4,283),(5,1033),(7,16417)]:
        d=irreducibility_data(p)
        assert d[0]==2 and all(g==1 for _,g in d[1])
        if e==5:
            vals=[check(e,p,x) for x in range(1024)]
            assert sorted(vals)==list(range(1024))
            print('e=5 full original and reduced permutation PASS')
        else:
            a,b,c=(4,33,175) if e==4 else (206,430,5023)
            assert a!=b and check(e,p,a)==check(e,p,b)==c
            print('collision',e,a,b,c)
    # In F8, roots of X^3+X^2+1 are nonzero roots of h.
    p=13;d=irreducibility_data(p)
    assert d[0]==2 and all(g==1 for _,g in d[1]) and h(p,2)==0
    print('F8 root PASS')
