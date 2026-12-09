"""Exact backward Newton first-zero spectrum solver for r>=3.
No polynomial degree/coeff bound; factorization inputs at most 2r+1.
The normalized depth bound uses A65's Jacobsthal theorem and A59 residue rigidity.
"""
from functools import lru_cache
from math import isqrt,prod
import sys

@lru_cache(maxsize=200000)
def divisors(n):
    ds=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            ds.append(i)
            if i*i!=n:ds.append(n//i)
    return tuple(sorted(ds))

def value(xs,cs,x):
    a=0
    for root,c in zip(reversed(xs),reversed(cs)):
        a=c+(x-root)*a
    return a

def backward(r,all_nonconstant=False,stats=None):
    assert r>=3
    S=set(divisors(r))|{2};hits=[];nodes=0;last_count=0
    for D in divisors(r):
        R=r//D
        if R<3:continue
        limit=min(R,max(4,(3*R+1).bit_length()-1))
        for e in (-1,1):
            for u in divisors(R+e):
                for sign in (-1,1):
                    x=R+sign*u
                    if x<=0 or x in (R,R+e) or x%R==0:continue
                    last_count+=1
                    todo=[((x,),(0,))]
                    while todo:
                        xs,cs=todo.pop();nodes+=1
                        k=len(xs);a=xs[-1];b=xs[-2] if k>=2 else 0
                        if k>=limit:continue
                        if a==R+e:
                            ds=(e,)
                        else:
                            ds=(s*d for d in divisors(abs(b-a)) for s in (-1,1))
                        for d in ds:
                            y=a-d
                            if y<=0 or y in xs or any((y-z)%R==0 for z in xs):continue
                            if y==R:
                                if a!=R+e or k+1<3:continue
                            elif y%R==0:continue
                            if y==R+e and k+2>limit:continue
                            Q=value(xs,cs,y);M=prod(y-z for z in xs)
                            if (a-Q)%(M*D**(k-1)):continue
                            c=(a-Q)//M
                            nz=xs+(y,);nc=cs+(c,)
                            if y==R:
                                traj=tuple(reversed(nz))+(0,)
                                m=k+1
                                steps=[v-u for u,v in zip(traj,traj[1:])]
                                if len(set(steps))==1:continue
                                assert [value(nz,nc,z) for z in nz]==[0,*nz[:-1]]
                                if all_nonconstant or m not in S:
                                    hits.append((D,tuple(D*z for z in traj),nz,nc))
                                S.add(m)
                            else:
                                todo.append((nz,nc))
    if stats is not None:stats.extend((nodes,last_count))
    return sorted(S),hits

if __name__=='__main__':
    for r in map(int,sys.argv[1:]):
        st=[];S,h=backward(r,False,st)
        print(r,S,st,[(D,traj) for D,traj,_,_ in h],flush=True)
