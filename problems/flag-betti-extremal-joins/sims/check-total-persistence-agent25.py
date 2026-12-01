#!/usr/bin/env python3
"""Exact replay of Beers--Botnan Conj.34 counterexample and polynomial certificate."""
from fractions import Fraction
from math import comb
from itertools import combinations
from functools import lru_cache

def pre(a,b):
    assert 1 <= a <= b
    return a*b*(a*b+1)//2-1-sum(4*k*k+3*k+1 for k in range(1,a))-sum(a*(a+j-1) for j in range(a+1,b+1))

def unbal(n):
    a=(4*n+4)//9; b=n-a
    return pre(a,b)+(a-1)*comb(b,3)+comb(a,3)

def S(p,d):
    return sum(i*(p-i-1) for i in range(1,d))

def balanced(n):
    p=n//2
    if n%2==0:
        d=(3*n-2)//8
        return pre(p,p)+(2*p-d-1)*S(p,d)+sum(t*(p-t-1)*(2*p-2*t-1) for t in range(d,p))
    d=(3*n+7)//8
    return pre(p,p+1)+(p-1)*S(p+1,d)+(p+1-d)*S(p,d-1)+sum(t*(p-t)*(p-t+1)+(t-1)*(p-t)**2 for t in range(d,p))

@lru_cache(None)
def smooth(c):
    w=[i*(c-i-1) for i in range(1,c)]
    if not w:return []
    r=max(1,(3*c-4)//4)
    m=Fraction(sum(w[:r]),r)
    W=[m]*r+w[r:]
    assert all(x>=y for x,y in zip(W,W[1:]))
    assert sum(W)==sum(w)
    for i in range(len(w)+1):assert sum(W[:i])>=sum(w[:i])
    return W

def exact(a,b):
    return pre(a,b)+sum(max(w,v) for w in smooth(a) for v in smooth(b))

def dp(a,b):
    V=[[0]*(b+1) for _ in range(a+1)]
    for i in range(a-1,0,-1):
        for j in range(b-1,0,-1):
            V[i][j]=max(i*(a-i-1)*(b-j)+V[i+1][j],j*(a-i)*(b-j-1)+V[i][j+1])
    return pre(a,b)+V[1][1]

def filtration(a,b,targets):
    n=a+b; order=[(0,a)]; L=R=1
    while (L,R)!=(a,b):
        if L<a and (L<=R or R==b):
            order.extend((L,a+j) for j in range(R));L+=1
        else:
            order.extend((i,a+R) for i in range(L));R+=1
    L=R=1
    for x,y in targets+[(a,b)]:
        while L<x:order.extend((i,L) for i in range(L));L+=1
        while R<y:order.extend((a+j,a+R) for j in range(R));R+=1
    assert len(order)==len(set(order))==comb(n,2)
    return order

def betti(n,order):
    idx={e:i for i,e in enumerate(combinations(range(n),2))}; G=set(); out=[]
    for e in order:
        assert e not in G;G.add(e)
        piv={}
        for x,y,z in combinations(range(n),3):
            T=[(x,y),(x,z),(y,z)]
            if not all(t in G for t in T):continue
            v=sum(1<<idx[t] for t in T)
            while v:
                i=v.bit_length()-1
                if i not in piv:piv[i]=v;break
                v^=piv[i]
        parent=list(range(n))
        def root(x):
            while parent[x]!=x:x=parent[x]
            return x
        for x,y in G:parent[root(x)]=root(y)
        out.append(len(G)-n+len({root(x) for x in range(n)})-len(piv))
    return out

def main():
    for a in range(1,31):
        for b in range(a,31):assert exact(a,b)==dp(a,b)
    x=betti(12,filtration(5,7,[(1,6),(5,6)]));y=betti(12,filtration(6,6,[(4,4),(5,5)]))
    assert sum(x[:35])==370 and sum(x[35:])==150 and sum(x)==520
    assert sum(y[:36])==395 and sum(y[36:])==124 and sum(y)==519
    print('n=12 explicit F2 witness:',sum(x), 'balanced:',sum(y))
    print('unbalanced Betti sequence:',x)
    for n,u,v in [(12,520,519),(14,1055,1046),(16,1918,1896),(18,3220,3184)]:
        assert unbal(n)==u and balanced(n)==v==exact(n//2,(n+1)//2) and u>v
    mins=[None]*5
    for n0 in range(20,92):
        vals=[]
        for z in range(5):
            n=n0+72*z; b=balanced(n); assert b==exact(n//2,(n+1)//2)
            vals.append(unbal(n)-b)
        for k in range(5):
            d=vals[0];assert d>0
            mins[k]=d if mins[k] is None else min(mins[k],d)
            vals=[y-x for x,y in zip(vals,vals[1:])]
    assert mins==[8,24611,223635,465408,270356]
    assert Fraction(850,19683)-Fraction(1051,24576)==Fraction(67589,161243136)
    print('465 chain DP comparisons; 364 exact balanced comparisons; 72 quartic residue classes')
    print('minimum forward differences:',mins)
if __name__=='__main__':main()
