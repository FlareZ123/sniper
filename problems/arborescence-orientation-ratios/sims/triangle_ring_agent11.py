from fractions import Fraction as F
from itertools import product
from math import comb


def det(a):
    a = [r[:] for r in a]
    sign, prev = 1, 1
    for k in range(len(a)-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1,len(a)) if a[j][k]),None)
            if j is None:
                return 0
            a[k],a[j] = a[j],a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                v = p*a[i][j]-a[i][k]*a[k][j]
                assert v % prev == 0
                a[i][j] = v//prev
            a[i][k]=0
        prev = p
    return sign*a[-1][-1]


def arbs(n, arcs):
    a = [[0]*n for _ in range(n)]
    for i,j in arcs:
        a[i][i] += 1
        a[i][j] -= 1
    return det([r[1:] for r in a[1:]])


def triangles(k, dirs):
    arcs = []
    for i,(d,e) in enumerate(dirs):
        j,h = (i+1)%k,k+i
        p = [(i,j)] if d else [(j,i)]
        q = [(i,h),(h,j)] if e else [(j,h),(h,i)]
        arcs += p+q
    return arcs


def main():
    checked=0
    for k in range(3,10):
        for d in product((0,1), repeat=k):
            arcs=triangles(k,[(x,1-x) for x in d])
            assert arbs(2*k,arcs)==k
            checked+=1
        for x in (0,1):
            assert arbs(2*k,triangles(k,[(x,x)]*k))==2**(k-1)
            checked+=1
    print('Exact triangle-ring orientations:',checked)
    first=None
    for n in range(8,81,2):
        arcs=[(i,(i+j)%n) for i in range(n) for j in (-3,-2,-1,1,2,3)]
        tau=arbs(n,arcs)
        wins=(2**(n//2))*tau > n*6**(n-1)
        if wins and first is None: first=n
        if n>=22: assert wins
    print('First even order at which comparison bound suffices:',first)
    x=F(4419,1000)
    assert F(26457,10000)**2 < 7
    assert x+1/x < F(46457,10000)
    assert F(99,70)**2 > 2
    a=F(137,3300)
    assert x/(3*F(99,70)) == 1+a
    assert sum(comb(22,j)*a**j for j in range(5))>F(12,5)
    assert x**11>1000
    assert F(7,3)*F(1000,999)**4<F(12,5)
    print('All exact rational comparison checks PASS')


if __name__ == '__main__':
    main()
