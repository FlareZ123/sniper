"""Exact terminal-anchored forward Newton spectrum, r>=3.
All divisor/factorization inputs are <=2r+1. Uses A59 residue rigidity
and A65's nonconstant Jacobsthal bound; constant hits handled directly.
"""
from backward_orbit import divisors,value
from math import gcd,isqrt,prod
import sys

def anchored(r,all_nonconstant=False,stats=None):
    assert r>=3
    S=set(divisors(r))|{2};hits=[];nodes=0;last_count=0;max_factor=r
    for D in divisors(r):
        R=r//D
        if R<3:continue
        limit=min(R,max(4,(3*R+1).bit_length()-1))
        for e in (-1,1):
            a1=R+e
            for u in divisors(a1):
                for sign in (-1,1):
                    x=R+sign*u
                    if x<=0 or x in (R,a1) or x%R==0 or (x-a1)%R==0:continue
                    last_count+=1
                    todo=[((R,a1),(0,a1//(R-x)))]
                    while todo:
                        xs,cs=todo.pop();nodes+=1
                        k=len(xs);a=xs[-1]
                        if k+1>limit:continue
                        roots=(x,)+xs[:-1]
                        Q=value(roots,cs,a);M=prod(a-z for z in roots);step=abs(M)*D**(k-1)
                        lo=Q%step
                        if (2*a-lo)//step+1<=2*isqrt(gcd(a,x)):
                            ds=(y-a for y in range(lo,2*a+1,step))
                        else:
                            g=gcd(a,x);max_factor=max(max_factor,g)
                            ds=(s*d for d in divisors(g) for s in (-1,1))
                        for d in ds:
                            y=a+d
                            if not d or y<=0 or y>2*a or x%d or a%d or d%(a-xs[-2]):continue
                            if y in xs or (y-Q)%step or any((y-z)%R==0 for z in xs):continue
                            if y!=x and (y-x)%R==0:continue
                            c=(y-Q)//M
                            nz=xs+(y,);nc=cs+(c,)
                            if y==x:
                                traj=nz+(0,);m=k+1
                                steps=[v-u for u,v in zip(traj,traj[1:])]
                                if len(set(steps))==1:continue
                                rt=(x,)+nz[:-1]
                                assert len(rt)==len(nc) and [value(rt,nc,z) for z in rt]==[0,*nz[1:]]
                                if all_nonconstant or m not in S:
                                    hits.append((D,tuple(D*z for z in traj),rt,nc))
                                S.add(m)
                            else:
                                todo.append((nz,nc))
    if stats is not None:stats.extend((nodes,last_count,max_factor))
    return sorted(S),hits

if __name__=='__main__':
    for r in map(int,sys.argv[1:]):
        st=[];S,h=anchored(r,False,st)
        print(r,S,st,[(D,t) for D,t,_,_ in h],flush=True)
