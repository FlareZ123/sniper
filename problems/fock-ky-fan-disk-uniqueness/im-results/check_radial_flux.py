#!/usr/bin/env python3
"""Exact integer regression of radial complete-shell and finite-gain comparisons.
No external libraries. Finite tests, not proofs; see the manuscript.
"""
from math import comb, lcm
from random import Random

def multiplicities(d, B):
    return [comb(a+d-1,d-1) for a in range(B+1)]

def top(c, g, n):
    m = [0]*len(c)
    for a in sorted(range(len(c)), key=lambda a: (-c[a],a)):
        m[a] = min(g[a],n)
        n -= m[a]
        if n == 0: break
    assert n == 0
    return sum(x*y for x,y in zip(c,m)), m

def flux_checks():
    rng = Random(20261130)
    tests=0
    for d in range(1,9):
        g=multiplicities(d,14)
        for trial in range(2000):
            c=[rng.randrange(11) for _ in g]
            c[-1]=0
            derivative=[a*(c[a-1] if a else 0)-(a+d)*c[a] for a in range(len(c))]
            for L in range(9):
                n=comb(L+d,d)
                s,m=top(c,g,n)
                prev,_=top(c,g,n-g[L])
                ds=sum(x*y for x,y in zip(m,derivative))
                assert ds<=-(L+d)*(s-prev), (d,L,c,m,ds,s,prev)
                tests+=1
    return tests

def pack(g, mass):
    out=[]
    for ga in g:
        ma=min(ga,mass);out.append(ma);mass-=ma
    assert mass==0
    return out

def gain_checks():
    rng=Random(5132026)
    tested=complete=full=0
    for d in range(1,6):
        A=6; B=55
        g=multiplicities(d,B)
        H=lcm(*g[:A+1])
        complete_ranks=[comb(L+d,d) for L in range(8)]
        for p,r in [(1,5),(1,2),(4,5),(9,10)]:
            W=[[comb(b,a)*p**a*(r-p)**(b-a)*r**(B-b) if a<=b else 0 for a in range(A+1)] for b in range(B+1)]
            def evolve(m):
                h=[m[a]*(H//g[a]) for a in range(A+1)]
                return [sum(x*y for x,y in zip(row,h)) for row in W]
            for trial in range(250):
                if trial%4==0:
                    mass=comb(rng.randrange(0,4)+d,d)
                else: mass=rng.randrange(1,min(50,sum(g[:A+1]))+1)
                m=[0]*(A+1); rem=mass
                for a in rng.sample(range(A+1),A+1):
                    take=rng.randrange(min(g[a],rem)+1);m[a]=take;rem-=take
                for a in range(A+1):
                    take=min(g[a]-m[a],rem);m[a]+=take;rem-=take
                assert rem==0
                cp=evolve(pack(g[:A+1],mass));c=evolve(m)
                assert all(cp[i]>=cp[i+1] for i in range(B))
                assert p*(B+1)>=r*A # all omitted shell values nonincreasing past B
                for n in complete_ranks:
                    s,sel=top(c,g,n); s0,_=top(cp,g,n)
                    assert s<=s0,(d,p,r,m,n,s,s0)
                    assert min(c[a] for a in range(B+1) if sel[a])>=c[B]
                    complete+=1
                if mass in [comb(L+d,d) for L in range(A+1)]:
                    ranks=set(complete_ranks); n=0
                    for a in sorted(range(B+1),key=lambda a:(-c[a],a)):
                        n+=g[a]
                        if n<=complete_ranks[-1]:ranks.add(n)
                        else:break
                    for n in sorted(ranks):
                        s,sel=top(c,g,n);s0,_=top(cp,g,n)
                        assert s<=s0,(d,p,r,m,n,s,s0)
                        assert min(c[a] for a in range(B+1) if sel[a])>=c[B]
                        full+=1
                tested+=1
    return tested,complete,full

if __name__=='__main__':
    print('Complete-shell differential inequalities:',flux_checks())
    print('Gain profiles, certified complete-shell comparisons, full-rank breakpoints:',*gain_checks())
