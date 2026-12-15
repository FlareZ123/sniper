#!/usr/bin/env python3
"""Independent exact composition/series verification of stable phases 1,2,d-1."""
from math import comb
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def comps(r,l):
    if l==1:return ((r,),)
    return tuple((k,)+t for k in range(r+1) for t in comps(r-k,l-1))

def mul(A,B):
    return [sum(A[j]*B[i-j] for j in range(i+1)) for i in range(len(A))]

def neglog(F):
    n=len(F)-1; v=[Fraction(0)]*(n+1); p=[Fraction(1)]+[Fraction(0)]*n
    for k in range(1,n+1):
        p=mul(p,F)
        for i in range(n+1):v[i]+=p[i]/k
    return v

def run(N=10):
    E=[0,0]+[comb(2*(i-1),i-1)//i for i in range(2,N+1)]
    Y=[0,1]+[0]*(N-1); E2=mul(E,[1,2,1]+[0]*(N-2)); Es=neglog(E); E2s=neglog(E2)
    A=[a+b for a,b in zip(Y,E)]; B=[a+b+c for a,b,c in zip(Y,mul(Y,E),mul(E,E))]
    L=[a-b for a,b in zip(neglog(A),neglog(B))]
    for d in range(2,N+1):
        total=[Fraction(0)]*3; threshold=[Fraction(0)]*2
        for l in range(1,d):
            r=d-l; sub=[0]*3; th=[0]*2
            for g in comps(r,l):
                c1=[int(x>0) for x in g]
                c2=[min(2,x) if x else int(g[(j+1)%l]>0) for j,x in enumerate(g)]
                for t in comps(r,l):
                    u=[0]
                    for a,b in zip(g[:-1],t[:-1]):u.append(u[-1]+a-b)
                    m=min(u);u=[x-m for x in u]
                    v1=min(x+y for x,y in zip(u,c1)); v2=min(x+y for x,y in zip(u,c2))
                    b1=all(x>0 or g[j]>0 or g[(j+1)%l]>0 for j,x in enumerate(u))
                    b2=all((x!=0 or g[j]>=2) and (x!=1 or g[j]>0 or g[(j+1)%l]>0) for j,x in enumerate(u))
                    assert (v2>=1)==b1 and (v2>=2)==b2
                    sub[0]+=v1;sub[1]+=v2
                    sub[2]+=any(x==0 and g[(j-1)%l]>0 for j,x in enumerate(u))
                    th[0]+=b1;th[1]+=b2
            for j in range(3):total[j]+=Fraction(d*sub[j],l)
            for j in range(2):threshold[j]+=Fraction(d*th[j],l)
        assert total==[d*Es[d],d*E2s[d],d*L[d]],(d,total)
        assert sum(threshold)==total[1]
        print(d,'phase1',total[0],'phase2 cumulative',total[1],'second increment',total[1]-total[0], 'last increment',total[2], 'threshold split',threshold)
    print('PASS: exact composition phases and local threshold classification')

if __name__=='__main__':run()
