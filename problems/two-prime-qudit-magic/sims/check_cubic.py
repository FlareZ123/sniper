#!/usr/bin/env python3
"""Exact finite-field tensor census, no floating point or dependencies."""
from collections import Counter
from itertools import product
from fractions import Fraction

def directions(p):
    return [(1,t) for t in range(p)]+[(0,1)]

def ranks(p, tensor):
    a,b,c,d=tensor
    out=[]
    for s,t in directions(p):
        x,y,z=(a*s+b*t)%p,(b*s+c*t)%p,(c*s+d*t)%p
        out.append(2 if (x*z-y*y)%p else int(bool(x or y or z)))
    return out

def census(p):
    actual=Counter()
    for tensor in product(range(p),repeat=4):
        if p==2 and tensor[1]!=tensor[2]: continue
        rr=ranks(p,tensor)
        S=1+(p-1)*sum((Fraction(1,p**r) for r in rr),Fraction(0))
        actual[S]+=1
    if p==2:
        assert actual[Fraction(7,4)]==1, actual
    else:
        g=p*(p-1)**2*(p+1)
        expected=Counter({Fraction(p*p):1,Fraction(2*p-1):p*p-1,
            3-Fraction(2,p):p*(p*p-1),
            (2-Fraction(1,p))**2:g//2,2-Fraction(1,p*p):g//2})
        assert actual==expected,(p,actual,expected)
    print(p,dict(sorted(actual.items())))

def qutrit_obstruction():
    p=3
    points=list(product(range(p),repeat=2))
    directions=[x for x in points if x!=(0,0)]
    index={x:i for i,x in enumerate(points)}
    def add(x,y): return tuple((a+b)%p for a,b in zip(x,y))
    shifts={s:[index[add(x,s)] for x in points] for s in directions}
    tested=accepted=0
    for tail in product(range(p),repeat=8):
        f=(0,)+tail
        tested+=1
        good=True
        for s in directions:
            d=[(f[j]-f[i])%p for i,j in enumerate(shifts[s])]
            for t in directions:
                counts=Counter((d[j]-d[i])%p for i,j in enumerate(shifts[t]))
                if any(counts[a]!=3 for a in range(3)):
                    good=False;break
            if not good:break
        accepted+=good
    assert tested==6561 and accepted==0
    print("qutrit third-root functions modulo constant:",tested,"equality:",accepted)

if __name__=="__main__":
    for p in (2,3,5,7,11,13,17): census(p)
    qutrit_obstruction()
