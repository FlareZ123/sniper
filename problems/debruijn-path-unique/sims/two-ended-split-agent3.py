"""Exact rank counts for the two-ended split, standard library only."""
import itertools
from fractions import Fraction
from math import factorial
def level(v):
    d=len(v);i=v.index(max(v))
    if i==0:s=v[1]!=max(v[1:])
    else:s=v[i-1]>max(list(v[:i-1])+list(v[i+1:i+2])+[-1])
    return d-1-i+s
for d in range(3,9):
    n=d+1;gain=loss=0
    for v in itertools.permutations(range(n)):
        base=0<v.index(n-1)<d
        new=level(v[:-1])<level(v[1:])
        gain+=new and not base
        loss+=base and not new
    G=Fraction(gain,factorial(n));L=Fraction(loss,factorial(n))
    assert G==Fraction(2*(n-3),n*(n-1)*(n-2))
    assert L==Fraction(2,n*(n-1)*(n-2))
    density=Fraction(d-1,d+1)+G-L
    assert Fraction(d,d+2)-density==Fraction(12,d*(d-1)*(d+1)*(d+2))
    print(d,G,L,density,Fraction(d,d+2)-density)
