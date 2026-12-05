import ramanujan_original_corner_agent65 as c
from fractions import Fraction as F
from itertools import combinations
from math import factorial, comb
from random import Random
def zs(a,b,d): return c.poly((0,0,a),(0,1,b),(0,2,d))
def output(B,T):
    v=[c.ONE]+[c.ZERO]*(B-1); o=[v]
    for t in range(1,T+1):
        u=[]
        for i in range(B):
            diag=zs(2,F(1,3),-F(1,6)) if i==0 else zs(4*i+3,0,-F(1,12))
            a=c.mul(diag,v[i])
            if i:a=c.add(a,c.sc(v[i-1],2*i*(2*i+1)))
            if i+1<B:a=c.add(a,v[i+1])
            u.append(a)
        v=u;o.append(v)
    return o
def detout(o,K,T):return c.detpoly([[o[t][k] for t in T] for k in K])
def scaling(M):return zs(1,F(M,3),F(M*(2*M-1),36))
def base_corner_retreat(seq,ts,k):
    R=len(ts);T=[t+1-2*(j==k) for j,t in enumerate(ts)]
    return c.detpoly([[c.poly((0,0,seq[i+t][0])) for t in T] for i in range(R)])[0]
def check(js,seq,arrays,den,output_cache):
    R=len(js)-1; r=R+1
    ts=[j-1 for j in js[1:]]
    kind=1 if ts[0]>0 else 2
    T=[t-1 for t in ts if t>=1]; M=R*(R+1)//2+sum(js)-R
    P,V,W=arrays
    Lsum=c.ZERO;base=0;charge=0
    o=output_cache
    for inds in combinations(range(r+1),kind+1):
        K=tuple(k for k in range(r+1) if k not in inds)
        z=c.pattern(P,V,W,inds)
        scale=F(1,den**(3 if kind==1 else 5))
        for h in inds:scale*=2**h*factorial(h)
        z=c.sc(z,scale)
        z=c.mul(z,c.poly((0,0,1),(1,0,F(R,2)),(2,0,F(3*R*R+R,24))))
        O=detout(o,K,T)
        Lsum=c.add(Lsum,c.mul(z,O))
        base+=z[0]*O[0]
    for k,t in enumerate(ts):
        if t>=1:charge+=F(5,12)*base_corner_retreat(seq,ts,k) if t==1 else F(2,3)*base_corner_retreat(seq,ts,k)
    result=c.mul(c.add(Lsum,c.poly((2,2,charge))),scaling(M))
    actual=c.literal_corner(seq,js)
    assert result==actual,(js,result,actual,tuple(a-b for a,b in zip(result,actual)))
    assert charge>=-F(2,3)*comb(R,2)*base,(js,charge,base)
    low=c.mul(c.sub(Lsum,c.poly((2,2,F(2,3)*comb(R,2)*base))),scaling(M))
    assert all(a>=b for a,b in zip(actual,low))
rng=Random(513);count=0
arrays,den=c.precompute(10);seq=c.literal_moments(40);o=output(20,25)
for R in range(2,7):
    alljs=list(combinations(range(1,12),R))
    chosen=rng.sample(alljs,min(25,len(alljs)))
    chosen+=[tuple(range(1,R+1)),tuple(range(2,R+2)),tuple(range(3,R+3))]
    for tail in chosen:
        check((0,)+tail,seq,arrays,den,o);count+=1
print('exact formula and lower-bound checks',count)
