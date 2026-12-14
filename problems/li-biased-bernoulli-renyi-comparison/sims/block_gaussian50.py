"""Rational certificate for gamma+eta<=1 for all blocks with >=3 coords.
Coordinates b=1/(n+1); even counts b<=1/3, odd b<=1/2.
The analytic Gaussian envelope and theta inequality are in the manuscript.
"""
from fractions import Fraction as Q
from math import prod
from itertools import product


def c(b,odd):
    return 2/(3+2*b) if odd else 2/(3-b)


def d(b,odd):
    return c(b,odd)*(1+b+Q(3,5)*b*b) if odd else c(b,odd)


def theta(B):
    if not B: return Q(11,7)
    x=Q(49,10)/B
    term=Q(1); s=term
    for k in range(1,17):
        term*=x/k; s+=term
    r=1/s
    return Q(11,7)*(1+2*r/(1-r**3))**2


def aratio(bs):
    B=sum(bs)
    return (1-prod(1-b for b in bs))/B if B else Q(1)


def upper(box,parities):
    lo=[x[0] for x in box]; hi=[x[1] for x in box]
    eta=prod(c(l if p else h,p) for l,h,p in zip(lo,hi,parities))
    gamma=prod(d(h,p) for h,p in zip(hi,parities))*aratio(lo)*theta(sum(hi))
    return eta+gamma


def run():
    count=0; mx=Q(0); deepest=0
    for odds in range(4):
        parities=(True,)*odds+(False,)*(3-odds)
        init=tuple((Q(0),Q(1,2) if p else Q(1,3)) for p in parities)
        todo=[(init,0)]; closed=0; maximum=Q(0)
        while todo:
            box,depth=todo.pop(); u=upper(box,parities);count+=1
            if u<=1:
                closed+=1; maximum=max(maximum,u);deepest=max(depth,deepest);continue
            if depth>=36: raise ValueError((parities,box,float(u)))
            i=max(range(3),key=lambda j:box[j][1]-box[j][0]);l,h=box[i];m=(l+h)/2
            for a,b in [(l,m),(m,h)]:
                new=list(box);new[i]=(a,b);todo.append((tuple(new),depth+1))
        print(odds, 'odd: leaves',closed,'largest certified bound',float(maximum))
        mx=max(mx,maximum)
        halves=[[(l,(l+h)/2),((l+h)/2,h)] for l,h in init]
        uniform=[upper(box,parities) for box in product(*halves)]
        assert len(uniform)==8 and max(uniform)<=1
    print('nodes',count,'max depth',deepest,'maximum',float(mx),'PASS')

if __name__=='__main__': run()
