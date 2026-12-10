#!/usr/bin/env python3
"""Nonabelian groups of orders 6,8,10,12,14,18,20,21,22 (all). Identity 0."""
from groups16_92 import validate,dihedral,abelian,quaternion
from itertools import product, permutations
import sys

def cyclic_action(m,k,r):
    assert pow(r,k,m)==1
    return [[(a%m+pow(r,a//m,m)*(b%m))%m+m*((a//m+b//m)%k) for b in range(m*k)] for a in range(m*k)]

def elementary18(sign):
    E=list(product(range(2),range(3),range(3)));ix={e:i for i,e in enumerate(E)}
    return [[ix[((a+d)%2,(x+(-1 if a else 1)*u)%3,(y+pow(sign,a)*v)%3)] for d,u,v in E] for a,x,y in E]

def permutation_group(degree, even):
    E=[p for p in permutations(range(degree)) if not even or sum(p[i]>p[j] for i in range(degree) for j in range(i+1,degree))%2==0]
    ix={e:i for i,e in enumerate(E)}
    return [[ix[tuple(p[q[i]] for i in range(degree))] for q in E] for p in E]

def tables(n):
    if n==6:return [('S3',dihedral(3))]
    if n==8:return [('D8',dihedral(4)),('Q8',quaternion())]
    if n==10:return [('D10',dihedral(5))]
    if n==12:return [('D12',dihedral(6)),('Dic3',cyclic_action(3,4,2)),('A4',permutation_group(4,True))]
    if n==14:return [('D14',dihedral(7))]
    if n==18:return [('D18',dihedral(9)),('S3xC3',elementary18(1)),('Dih(C3^2)',elementary18(-1))]
    if n==20:return [('D20',dihedral(10)),('Dic5',cyclic_action(5,4,4)),('F20',cyclic_action(5,4,2))]
    if n==21:return [('F21',cyclic_action(7,3,2))]
    if n==22:return [('D22',dihedral(11))]
    raise ValueError(n)

if __name__=='__main__':
    for n in map(int,sys.argv[1:]):
        for name,T in tables(n):
            validate(T);print(name,file=sys.stderr);print(n);print('\n'.join(' '.join(map(str,row)) for row in T))
