"""Exact excess-20 obstruction to path-only optimal decorations."""
from fractions import Fraction
from math import factorial, prod
from ornamentation_excess_467 import H, count, size

def P(h):
    return prod(prod(range(j,2*j)) for j in range(1,h+1))

def path_denominators(D):
    best=[1]; shapes=[{()}]
    for d in range(1,D+1):
        value=0; winners=set()
        for h in range(2,d+2):
            w=h*(h-1)//2
            if w>d: break
            x=P(h)*best[d-w]
            candidates={tuple(sorted(q+(h,))) for q in shapes[d-w]}
            if x>value: value=x; winners=candidates
            elif x==value: winners.update(candidates)
        best.append(value); shapes.append(winners)
    return best,shapes

if __name__=='__main__':
    T=((),())
    for _ in range(5): T=(T,)
    assert (size(T),H(T),H(T)-size(T)+1)==(8,27,20)
    M=count(T); assert M==257688296
    best,shapes=path_denominators(20)
    assert best[20]==P(5)**2==20905817554944000000
    assert shapes[20]=={(5,5)}
    ratio=Fraction(M*best[20],factorial(H(T)))
    assert ratio==Fraction(225477259,455746863)<1
    print('D=20: terminal fork / best path-only decoration =',ratio)
    print('PASS')
