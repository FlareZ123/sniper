#!/usr/bin/env python3
"""Exact integer dynamic-programming lower bounds; no finite-field enumeration."""
def bounds(k,n):
    assert k>=2 and n>=2*k
    def C(r,a): return (a*(n-r)-1)//(n-r-k)
    T=[0]*(k+1)
    for j in range(1,k+1):
        T[j]=max(T[r]+C(r,j-r) for r in range(j))
    O=[0]*(k+1)
    O[1]=1
    for j in range(2,k):
        O[j]=max(O[r]+C(r,j-r) for r in range(1,j))
    O[k]=O[k-1]+C(k-1,1)
    frac=k+(k*k+n-k-1)//(n-k)
    greedy=1+sum(C(r,1) for r in range(k))
    assert T[k]>=O[k]>=greedy-1
    return frac,max(frac,O[k]+1),T[k]+1

if __name__=='__main__':
    expected=[(4,8,8,10,10),(5,10,10,14,14),(5,11,10,10,11),
              (6,12,12,17,17),(8,16,16,26,26),(10,20,20,35,35),
              (20,40,40,83,83),(100,200,200,598,598),(100,250,167,202,204)]
    for k,n,*want in expected:
        actual=bounds(k,n)
        assert tuple(want)==actual
        print(k,n,*actual)
