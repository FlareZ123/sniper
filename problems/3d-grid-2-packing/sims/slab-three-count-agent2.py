#!/usr/bin/env python3
"""Exact band-template and seam certificate; optional independent torus counts."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
from itertools import product
from collections import defaultdict
from math import gcd,lcm,comb
import sys
s=spec_from_file_location('torus',Path(__file__).with_name('slab-three-torus-agent2.py'))
torus=module_from_spec(s);s.loader.exec_module(torus)

def block(d,p,a,c):
    if a==3:return tuple(tuple(4-x if x in (1,3) else x for x in r) for r in block(d,4-p,1,c))
    A='2002010'
    if d==-2:
        B='0203020';U,V=[('0130030','3001001'),('0310300','1000103')][c]
    else:
        B=str(4-p)+'020020';U='0130003' if c==0 else '0310030'
        V=({1:'0001301',3:'3001301'} if c==0 else {1:'1003100',3:'0003100'})[p]
    return tuple(tuple(map(int,s)) for s in (A,U,V,B))

def legal(P):
    pts=[(i,j,x) for i,r in enumerate(P) for j,x in enumerate(r) if x]
    return all(abs(i-k)+abs(j-l)+abs(x-y)>=3 for z,(i,j,x) in enumerate(pts) for k,l,y in pts[:z])

def check():
    h,w,T=torus.eq.exact_tight(3);P,_=torus.eq.prune(T,h,w);assert len(P)==512
    P4=P
    for i,expected in enumerate((550,640,704,824,928,1032)):
        P,h,w=torus.expand(P,h,w,i%2);P,_=torus.eq.prune(P,h,w);assert len(P)==expected
    assert (h,w)==(7,7)
    observed=set()
    for p in P:
        for i in range(4):
            A=p[i*w:(i+1)*w];B=p[(i+3)*w:(i+4)*w]
            if A[0]==A[3]==2 and A[5] in (1,3) and sum(x!=0 for x in A)==3:
                for d in (-2,2):
                    if B[d%7]==B[(d+3)%7]==2 and B[(d+5)%7] in (1,3) and sum(x!=0 for x in B)==3:
                        observed.add((d,tuple(p[j*w:(j+1)*w] for j in range(i,i+4))))
    expected={(d,block(d,p,a,c)) for d,p,a,c in product((-2,2),(1,3),(1,3),(0,1))}
    assert observed==expected and len(expected)==12
    for d,p,a,b,c,e in product((-2,2),(1,3),(1,3),(1,3),(0,1),(0,1)):
        X=block(d,p,a,c);Y=block(d,a,b,e)
        assert legal(X)
        assert legal(tuple(x+y for x,y in zip(X,Y)))==(e==(c^(a!=b)) if d==-2 else (c==1 or e==(a!=b)))
        gain=sum(x!=0 for row in Y[1:3] for x in row)-6
        assert gain==(0 if d==-2 or a==b else 1-2*e)
        if d==2 and (c==1 or e==(a!=b)):
            assert gain<=c-e
            assert (gain==c-e)==(e==(c^(a!=b)))
    for d,e,g,h,p,a,b in product((-2,2),(-2,2),(0,1),(0,1),(1,3),(1,3),(1,3)):
        V=block(d,p,a,g^(a==3))[2];alpha={-1:p,0:a,1:b};U=[]
        for j in range(7):
            k=(j-d)//7;x=4-alpha[k];c=h^(x==3)
            assert block(e,1,x,c)[1]==block(e,3,x,c)[1]
            U.append(block(e,1,x,c)[1][(j-d)%7])
        good=all(not x or x!=y for x,y in zip(V,U))
        assert good==(h==1-g and (d!=e or ((((a if d==-2 else p)==3)^g)==(d==-2)))),(d,e,g,h,p,a,b,good,V,U)
    print('12 exact templates and all horizontal/vertical seam and weight rules verified')
    return P4

def C(q):return sum(q*comb(q-k,k)//(q-k) for k in range(q//2+1) if (q-2*k)%7==0)
def count(b,n):
    A=14*(2**(b*n//(7*lcm(b//gcd(b,2),n)))+2**(b*n//(7*lcm(b,n//gcd(n,2))))) if b%7==n%7==0 else 0
    B=84*(2**(n//7)-2+C(b//3)) if b%6==0 and n%7==0 else 0
    D=84*(2**(b//7)-2+C(n//3)) if n%6==0 and b%7==0 else 0
    return A+B+D

def cyclic4(P,w):
    idx=defaultdict(list)
    for p in P:
        rows=[p[i*4:(i+1)*4] for i in range(4)]
        idx[tuple(x[:3] for x in rows)].append(tuple(x[-1] for x in rows))
    S={tuple(p[i*4:(i+1)*4] for i in range(4)) for p in P}
    for k in range(4,w+3):
        S={tuple(row+(q[i],) for i,row in enumerate(p)) for p in S for q in idx[tuple(row[-3:] for row in p)] if all(k<w or q[i]==p[i][k-w] for i in range(4))}
    return {tuple(row[:w] for row in p) for p in S}

def count_test(P):
    for w in (6,7,12,14):
        S=cyclic4(P,w);adj=defaultdict(set)
        for p in S:adj[p[:3]].add(p[1:])
        V=set(adj)|{y for Q in adj.values() for y in Q}
        while True:
            I={y for x in V for y in adj[x] if y in V}
            W={x for x in I if adj[x]&V}
            if W==V:break
            V=W
        adj={x:adj[x]&V for x in V};T=[0]*61
        for x in V:
            D={x:1}
            for k in range(1,len(T)):
                E=defaultdict(int)
                for v,z in D.items():
                    for u in adj[v]:E[u]+=z
                D=E;T[k]+=D.get(x,0)
        assert all(T[b]==count(b,w) for b in range(3,len(T)))
        print('independent closed-walk count agrees for circumference',w,'periods 3..60')

if __name__=='__main__':
    P=check()
    if '--counts' in sys.argv:count_test(P)
