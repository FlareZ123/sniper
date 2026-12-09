#!/usr/bin/env python3
"""Exact witnesses in the quotient of a two-chain fiber product.

Elements are even-even or odd-odd pairs, modulo the two-element ideal
spanned by the paired socle elements. Square-root exclusion is by exact
valuation classes, not enumeration of the exponentially large ring.
"""
import argparse

def check(a):
    e=1<<a; na=3*e+1; nb=2*e+a+3
    A=1<<na; B=1<<nb; sa=A>>1; sb=B>>1
    def canon(x):
        x=(x[0]%A,x[1]%B)
        assert (x[0]^x[1])&1==0
        return min(x,((x[0]+sa)%A,(x[1]+sb)%B))
    def edge(x,y):
        return canon((pow(x[0]*y[0],e,A),pow(x[1]*y[1],e,B)))
    c=canon((0,(1<<(2*e))+sb))
    vs=[canon(x) for x in [(2,2),(4,2),(0,6)]]
    assert len(set(vs))==3
    assert all(edge(vs[i],vs[j])==c for i in range(3) for j in range(i))
    assert 3*e%(2*e)!=0
    assert all(2*e*v!=3*e for v in range(na))
    assert all(pow(u,2*e,1<<(a+3))==1 for u in range(1,1<<(a+3),2))
    assert pow(3,e,1<<(a+3))==1+(1<<(a+2))
    assert 4*e>=nb
    return e,na+nb-2,6*e-3

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-a',type=int,default=10);a=p.parse_args()
    for i in range(1,a.max_a+1):
        e,L,old=check(i)
        print(f'e={e}: witness length={L}, char2 sharp={old}, improvement={old-L}')
if __name__=='__main__':main()
