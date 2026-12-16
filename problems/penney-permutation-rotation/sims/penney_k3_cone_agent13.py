#!/usr/bin/env python3
"""Integer Bernstein cone certificates for k=3 stopping-time advantage."""
from collections import defaultdict
from fractions import Fraction
from math import factorial
PATTERNS=((231,132,123),(321,312,213))

def rotate(A):
    return int(str(A)[-1]+str(A)[:-1])

def hazard(A,B):
    result=[defaultdict(int),defaultdict(int)]
    for orient in range(2):
        for p,pat in enumerate(PATTERNS[orient]):
            idx=tuple(int(i==p) for i in range(3))
            result[orient][idx]=int(pat==B)-int(pat==A)
    return result

def step(f,A,B):
    g=[defaultdict(int),defaultdict(int)]
    for out,patlist in enumerate(PATTERNS):
        for interval,pat in enumerate(patlist):
            if pat in (A,B):continue
            source=1 if (out==0 and interval<2) or (out==1 and interval==0) else 0
            for (i,j,l),c in f[source].items():
                if not c:continue
                if out==0 and interval==0:
                    for a in range(j+1):g[out][i+a+1,j-a,l]+=c
                elif out==0 and interval==1:
                    for a in range(i+1):g[out][i-a,a+j+1,l]+=c
                elif out==0 and interval==2:
                    for a in range(i+1):g[out][a,i-a,j+l+1]+=c
                elif out==1 and interval==0:
                    for a in range(l+1):g[out][i+j+1,a,l-a]+=c
                elif out==1 and interval==1:
                    for a in range(l+1):g[out][i,j+a+1,l-a]+=c
                elif out==1 and interval==2:
                    for a in range(j+1):g[out][i,j-a,a+l+1]+=c
    return g

def elevate(f):
    g=[defaultdict(int),defaultdict(int)]
    for s in range(2):
        for (i,j,l),c in f[s].items():
            g[s][i+1,j,l]+=(i+1)*c
            g[s][i,j+1,l]+=(j+1)*c
            g[s][i,j,l+1]+=(l+1)*c
    return g

def integral(f,d):
    return Fraction(sum(sum(p.values()) for p in f),factorial(d+2))

def check(A,d,e,expected):
    B=rotate(A);f=hazard(A,B);ints=[]
    for i in range(1,d+1):
        assert all(sum(t)==i for p in f for t in p)
        v=integral(f,i);ints.append(v)
        assert v==0 if i==1 else v>0
        if i<d:f=step(f,A,B)
    for _ in range(e):f=elevate(f)
    assert all(c>=0 for p in f for c in p.values())
    counts=tuple(sum(c>0 for c in p.values()) for p in f)
    assert counts==expected and all(counts)
    assert integral(f,d+e)==ints[-1]
    print('PASS',A,B,'degree',d,'elevation',e,'positive coefficients',counts,'integrals',','.join(map(str,ints[1:])))

if __name__=='__main__':
    check(123,4,0,(9,11));check(132,8,0,(44,43));check(213,6,4,(66,55))
