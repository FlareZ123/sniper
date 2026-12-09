#!/usr/bin/env python3
"""Exact integer DP checks for the two-deletion elementary binary theorem."""
from math import comb

def polycoef(m,d):
    # (1-z)(1-z^2)^m.
    if d < 0 or d > 2*m+1:
        return 0
    j,r=divmod(d,2)
    return (-1)**(j+r)*comb(m,j)

def counts(n,points):
    f=[[0]*n for _ in range(len(points)+1)];f[0][0]=1
    for i,y in enumerate(points):
        for k in range(i+1,0,-1):
            prev=f[k-1];row=f[k]
            for x in range(n):row[x]+=prev[x^y]
    return f

def remove(f,y):
    n=len(f[0]);g=[f[0][:]]
    for k in range(1,len(f)-1):
        prev=g[-1];g.append([v-prev[x^y] for x,v in enumerate(f[k])])
    return g

def run(D):
    n=2**D;m=n//2;U=list(range(2,n));f=counts(n,U)
    single={y:remove(f,y) for y in U}
    pair12=remove(single[2],3);pair13=remove(single[2],4)
    profiles=0;single_checks=0;pair_checks=0;positive=0
    for k in range(2,n-3):
        for x in range(n):
            vals=[single[y][k-1][x^y] for y in U]
            uniform=len(set(vals))==1
            assert uniform==(x<2),(D,k,x,vals)
            pred=x<2 and not(k==2 and x==0) and not(k==n-4 and x==1)
            assert (uniform and f[k][x]>0)==pred
            profiles+=1;positive+=pred
            if x>=2:
                base=next(y for y in U if y not in [x,x^1]);ref=vals[base-2]
                for y,a in zip(U,vals):
                    ex=(polycoef(m-3,k-1) if y==x else -polycoef(m-3,k-2) if y==(x^1) else 0)
                    assert a-ref==ex,(D,k,x,y,a-ref,ex)
                    single_checks+=1
            else:
                v=pair12[k-2][x^1]-pair13[k-2][x^6]
                expected=-polycoef(m-4,k-3) if x==0 else polycoef(m-4,k-2)
                assert v==expected,(D,k,x,v,expected)
                assert (v!=0)==pred
                pair_checks+=1
    return profiles,single_checks,pair_checks,positive
if __name__=='__main__':
    tot=[0]*4
    for D in range(3,8):
        v=run(D);tot=[a+b for a,b in zip(tot,v)];print(D,*v,flush=True)
    print('PASS',*tot)
