#!/usr/bin/env python3
"""Exact rational normalized coordinates for five-site counterexamples, R=a^2/b^2>3."""
from fractions import Fraction as F
import sys


def circle(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def squared(R,p,q):
    return R*(p[0]-q[0])**2 + (p[1]-q[1])**2


def margins(R,points):
    return [max(squared(R,p,points[(i-1)%5]),squared(R,p,points[(i+1)%5]))
            - min(squared(R,p,points[j]) for j in range(5) if (j-i)%5 in (2,3))
            for i,p in enumerate(points)]


def witness(R):
    R=F(R)
    if R<=3: raise ValueError('squared aspect ratio must exceed 3')
    u=F(1,2)
    while True:
        p,h=circle(u)
        if R*p*p+(1-h)**2>4: break
        u/=2
    v=F(1,2)
    while True:
        q,s=circle(v)
        points=[(F(0),F(1)),(-p,-h),(-s,-q),(s,-q),(p,-h)]
        if p>s>0 and q>h>0 and min(margins(R,points))>0:
            return points,margins(R,points)
        v/=2


if __name__=='__main__':
    for R in map(F,sys.argv[1:] or ['3000001/1000000','301/100','31/10','4','10','1000']):
        points,m=witness(R)
        assert min(m)>0 and len(set(points))==5 and all(x*x+y*y==1 for x,y in points)
        print('R=',R,'PASS min squared violation=',min(m),'normalized points=',points)
