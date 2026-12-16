"""Exact diagnostics of the parity-grid fixed-step theorem.
Scaled integer z: step h=20 (shift +/-10), each grid cell length 20.
Positive roots may lie arbitrarily close across cell boundaries.
"""
from random import Random
from math import comb
from sympy import Poly, symbols, Rational
x=symbols('x')
def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):out[i+j]+=c*d
    return out

def diff(a,H):
    out=[0]*(len(a)-1)
    for i,c in enumerate(a):
        for j in range(1,i+1,2):out[i-j]+=c*comb(i,j)*H**((j-1)//2)
    return out

def run():
    rng=Random(3201327);cases=checks=degrees=0;short=0
    for _ in range(110):
        s=rng.randrange(4);k=rng.randrange(2,7);n=rng.randrange(4)
        cells=sorted(rng.sample(range(0,8),k))
        if s%2:
            rs=[rng.randrange(1,10) if j==0 else 20*j-10+rng.randrange(1,20) for j in cells]
        else:rs=[20*j+rng.randrange(1,20) for j in cells]
        if any(b-a<20 for a,b in zip(rs,rs[1:])):short+=1
        p=[0]*s+[1]
        for a in rs:p=mul(p,[-a*a,0,1])
        for _ in range(n):
            b=rng.randrange(1,80);p=mul(p,[b*b,0,1])
        for j in range(1,len(p)-1):
            p=diff(p,100)
            f=Poly.from_list(p[(len(p)-1)%2::2][::-1],x)
            assert sum(m for _,m in f.intervals())==f.degree(),(rs,s,j,f)
            checks+=1;degrees+=f.degree()
        cases+=1
    print(f'PASS cases={cases} initially_short_mesh={short} repeated_checks={checks} total_squared_degrees={degrees}')
if __name__=='__main__':run()
