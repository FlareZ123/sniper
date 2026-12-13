"""Exact polynomial checks for the co-tree crossing median companion.
Requires only Python for family tests; --all-trees N optionally needs networkx.
Coefficients are ascending. The tree recurrence and explicit hub formula are
computed independently.  No finite enumeration is used in the theorem proof.
"""
from math import comb
import argparse

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return z

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def linear_power(a,b,k):
    return [comb(k,j)*a**(k-j)*b**j for j in range(k+1)]

def hub_formula(legs,t=1):
    prod=[1]
    for a in legs:
        p=add(linear_power(1+2*t,2,a),mul([t,1],linear_power(1+t,1,a)))
        prod=mul(prod,p)
    return add(prod,mul([t,1],linear_power(1+2*t,2,sum(legs))))

def tree(legs):
    g=[[]]
    def attach(v):
        u=len(g);g.append([v]);g[v].append(u);return u
    for a in legs:
        h=attach(0)
        for _ in range(a):attach(attach(h))
    return g

def polynomial(g,t=1):
    def rec(v,p):
        a,b=[1],[t,1]
        for u in g[v]:
            if u==p: continue
            c,d=rec(u,v)
            a,b=mul(a,add(c,d)),mul(b,c)
        return a,b
    return add(*rec(0,-1))

def check_family():
    for k in range(1,21):
        d=2*k+6
        a1=2**(k+1)+2*k+11
        a2=9*4**k+11*2**(k+1)+3*k*2**k+2*k*k+21*k+15
        for t in (0,1,2,7):
            g=tree([3,k,k]); p=polynomial(g,t)
            assert p==hub_formula([3,k,k],t)
            b1=a1+d*t;b2=a2+(d-1)*t*a1+comb(d,2)*t*t
            assert p[-3:]==[b2,b1,1]
            assert b2-b1*b1==a2-a1*a1-(d+1)*t*a1-d*(d+1)//2*t*t
            if t==1:
                assert b2-b1*b1==5*4**k-(9*k+36)*2**k-8*k*k-72*k-204
                assert (k<5 or b2>b1*b1)
                if k==5: print('order',len(g),'degree',len(p)-1,'top coefficients',p[-3:],'deficit',b2-b1*b1)
    for h in range(3,10):
        for t in (0,1,2,7):
            k=20; g=tree([k]*h); p=polynomial(g,t)
            assert p==hub_formula([k]*h,t)
            assert p[-h+1]**2 < p[-h+2]*p[-h]
    print('Exact family checks PASS')

def all_trees(nmax):
    import networkx as nx
    for n in range(2,nmax+1):
        count=lc_fail=unimodal_fail=0
        for G in nx.nonisomorphic_trees(n):
            p=polynomial(G); count+=1
            lc_fail+=any(p[i]**2<p[i-1]*p[i+1] for i in range(1,len(p)-1))
            descending=False
            for a,b in zip(p,p[1:]):
                if b<a:descending=True
                if descending and b>a:
                    unimodal_fail+=1;break
        print(n,count,lc_fail,unimodal_fail,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--all-trees',type=int,default=0)
    args=parser.parse_args();check_family()
    if args.all_trees:all_trees(args.all_trees)
