#!/usr/bin/env python3
"""Literal ternary reverse histories: mixed even-two fixed-set bounds.
Run: python3 even_two_fixed113.py [max_length=8]. No external libraries.
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial
import sys

def carries(c):
    q = 0
    Q, O = [], set()
    for i, x in enumerate(c + (0,) * (sum(c)+1)):
        if q + x > 0:
            O.add(i)
        q = max(0, q + x - 1)
        Q.append(q)
    return Q, O

def audit(c):
    n = len(c)
    q, occ = carries(c)
    ev = {j for j,x in enumerate(c) if x==2 or (x==1 and q[j]%2==0)}
    odd = {j for j,x in enumerate(c) if x==2 or (x==1 and q[j]%2==1)}
    t = c.count(2)
    p = sum(x<n for x in occ)
    h = (p+1)//2
    doubles = sorted(j for j in range(n) if c[j]==2)
    clusters=[]
    for j in doubles:
        if not clusters or j-clusters[-1][-1]>2:
            clusters.append([])
        clusters[-1].append(j)
    fixed=Counter(); words=Counter(); Bsets=defaultdict(set)
    histories=0
    a_cache={}
    def walk(s,w,events,B):
        nonlocal histories
        if not any(s):
            histories+=1
            fixed[w,B]+=1; words[w]+=1; Bsets[w].add(B)
            if B not in a_cache:
                Eev={j+2*(j in B) for j in ev}
                assert len(Eev)==len(ev) and Eev<=occ
                E=occ-Eev
                k=sum(b<=n for b in E)
                if t:
                    l=doubles[0]; a=l+1
                    while a<n and c[a]==2 and a not in B: a+=1
                    assert min(E)==a and a-1 in odd
                else: a=None
                a_cache[B]=(E,k,a)
            E,k,a=a_cache[B]
            odd_events=[(j+1,j+d,c[j]==1) for j,d in events if d%2]
            assert {b for x,b,I in odd_events}==E
            if t: assert (a,a,False) in odd_events
            for cl in clusters:
                flags=[j in B for j in cl]
                assert flags==sorted(flags)
                pos=[j for j,d in events if d==2 and j in cl]
                assert pos==sorted(pos,reverse=True)
            q0=0
            while q0<len(odd_events) and odd_events[q0][2] and odd_events[q0][1]>n:
                q0+=1
            rem=odd_events[q0:]
            assert not any(I and b>n for x,b,I in rem)
            ext=sorted((x,b) for x,b,I in rem if b>n)
            assert [b for x,b in ext]==sorted((b for x,b in ext),reverse=True)
            for i,(x,b) in enumerate(ext,1):
                assert sum(y<=x<z for y,z,I in rem)==i
                assert all(sum(y<=v<z for y,z,I in rem)>=i for v in range(x,n+1))
            return
        Q,_=carries(s)
        last=max((i for i,x in enumerate(s) if x==1),default=-1)
        for j,x in enumerate(s):
            if not ((x==1 and j==last) or (x==2 and j>last)): continue
            b=j
            while Q[b]>0: b+=1
            d=b-j
            if d%2==0 and d>2: continue
            ns=s[:j]+(x-1,)+s[j+1:]
            walk(ns,w+(d,),events+((j,d),),B|{j} if d==2 else B)
    walk(c,(),(),frozenset())
    for (w,B),v in fixed.items():
        E,k,a=a_cache[B]
        b=len(B); z=len(ev)-b
        assert v<=factorial(k) and v<=factorial(b)*factorial(z)
        assert v<=factorial(h)
    for w,v in words.items():
        if len(clusters)<=1: assert len(Bsets[w])==1 and v<=factorial(h)
        assert v<=sum(min(factorial(a_cache[B][1]),factorial(len(B))*factorial(len(ev)-len(B))) for B in Bsets[w])
    return histories,len(fixed),len(words),sum(len(s)>1 for s in Bsets.values()),len(words) if len(clusters)<=1 else 0

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 8
    totals=[0]*5
    for n in range(lim+1):
        vals=[0]*5
        for c in product(range(3),repeat=n):
            a=audit(c)
            vals=[x+y for x,y in zip(vals,a)]
        totals=[x+y for x,y in zip(totals,vals)]
        print(n,*vals,flush=True)
    print('TOTAL histories fixed_B_fibers words multiple_B_words single_cluster_words:',*totals,flush=True)
if __name__=='__main__': main()
