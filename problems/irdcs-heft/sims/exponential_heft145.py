#!/usr/bin/env python3
"""Exact small cyclic-block stress tests for the convolution lemma.
The manuscript proves the unbounded statements; this is not exhaustive proof.
"""
def cyclic_conv(a,b):
    d=len(a)
    return [sum(a[j]*b[(i-j)%d] for j in range(d)) for i in range(d)]

def check(D=64):
    cases=0
    for d in range(2,D+1):
        for m in range(1,3*d+1):
            if 4*m<3*d:continue
            v=[m//d+int(j<m%d) for j in range(d)]
            p=[1]+[0]*(d-1)
            for r in range(1,9):
                p=cyclic_conv(p,v)
                den=m**r
                assert sum(p)==den
                if r>=3 and r%2:
                    assert all(d*x*3**r <= den*(3**r+1) for x in p),(d,m,r)
                    cases+=1
                if r>=2 and not r%2:
                    assert all(d*x*3**r >= den*(3**r-1) for x in p),(d,m,r)
                    cases+=1
    print('PASS',cases,'integer cyclic-convolution tests')
if __name__=='__main__':check()
