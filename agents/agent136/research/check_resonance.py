#!/usr/bin/env python3
"""Exact diagnostics for the inverse-rotation mesh theorem (no floating point)."""
from fractions import Fraction as F
from math import gcd
from argparse import ArgumentParser

def gaps(m, v, b):
    z = sorted((i*v) % m for i in range(b))
    assert len(set(z)) == b
    return [z[i+1]-z[i] for i in range(b-1)] + [z[0]+m-z[-1]]

def mesh_replay(limit):
    checked = 0
    for m in range(2,limit+1):
        for v in range(1,m):
            if gcd(v,m) != 1: continue
            for b in range(2,m+1):
                a0 = b*v//m
                for a in (a0,a0+1):
                    e = b*v-a*m
                    if gcd(a,b)!=1 or abs(e)*b>m: continue
                    k=pow(a,-1,b)
                    G=gaps(m,v,b)
                    assert b*sum(g*g for g in G)==m*m+k*(b-k)*e*e, (m,v,a,b)
                    assert 4*k*(b-k)<=b*b
                    checked+=1
    return checked

def dirichlet_replay(limit):
    checked=0
    for m in range(2,limit+1):
        for v in range(1,m):
            if gcd(v,m)!=1: continue
            best=m
            for H in range(1,m):
                r=(H*v)%m
                best=min(best,r,m-r)
                assert best*(H+1)<=m, (m,v,H,best)
                checked+=1
    return checked

def constants():
    h=F(256); q=F(128); upper=1+1/(2*q)
    target=(1-1/(q*q))*(1-1/q)/6
    for b,ratio in ((4,F(5,4)),(5,F(3,2)),(6,F(7,4)),(7,F(257,128))):
        left=1/F(b)+(b-2+1/F(b))/h+16*b/(h*h)
        right=F(1,8)+8/h+8/(h*h)
        bound=ratio/2*max(left,right)
        assert bound<target, (b,bound,target)
        print('band', b, 'm/q<=', ratio, 'bound',bound,'margin',target-bound)
    assert upper==F(257,256)
    checked=0
    for L in range(2,15):
        for R in range(L+1,60):
            for b in range(L,R+1):
                left=F(R-b,R-L)/L+F(b-L,R-L)/R-F(1,b)
                right=F((b-L)*(R-b),L*b*R)
                assert left==right>=0
                checked+=1
    return checked

if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--limit',type=int,default=80);a=p.parse_args()
    print('mesh exact identities:',mesh_replay(a.limit))
    print('Dirichlet exact cases:',dirichlet_replay(a.limit))
    print('convexity exact cases:',constants())
    print('PASS inverse mesh resonance diagnostics')
