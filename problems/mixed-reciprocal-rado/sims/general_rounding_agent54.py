"""General exact two-denominator harmonic rounding, including nonunit residues."""
from rounding_mitm_agent54 import factor,divisors,amhm_cap
from math import gcd,prod
from bisect import bisect_right
from collections import defaultdict
from fractions import Fraction as F


def pair_opt_general(m,n,r,D):
    M=m*n*D*D
    a,b=[],[]; na=nb=1
    for p,e in sorted(factor(M),key=lambda x:-x[1]):
        if na<=nb:a.append((p,e));na*=e+1
        else:b.append((p,e));nb*=e+1
    A=prod(p**e for p,e in a);B=M//A
    bs=divisors(b);cache={};best=None
    for u in divisors(a):
        w=A//u
        g1=gcd(u,r);g2=gcd(w,r)
        if m*D%g1 or n*D%g2:continue
        q1=r//g1;q2=r//g2
        key=q1,q2
        if key not in cache:
            G=defaultdict(list)
            for v in bs:G[v%q1,(B//v)%q2].append(v)
            for vs in G.values():vs.sort()
            cache[key]=G
        c1=(-m*D//g1*pow(u//g1,-1,q1))%q1
        c2=(-n*D//g2*pow(w//g2,-1,q2))%q2
        V=cache[key].get((c1,c2),())
        idx=bisect_right(V,n*D//u)
        for j in (idx-1,idx):
            if not 0<=j<len(V):continue
            d=u*V[j];e=M//d
            assert d*e==M and (d+m*D)%r==0 and (e+n*D)%r==0
            x=(d+m*D)//r;y=(e+n*D)//r
            assert F(m,x)+F(n,y)==F(r,D)
            z=min(x,y),-max(x,y),m,x,n,y
            if best is None or z>best:best=z
    return best


def optimum(t,r,D):
    H=F(t*D,r)
    if H.denominator==1:return int(H),int(H),((t,int(H)),)
    best=max((z for m in range(1,t//2+1) if (z:=pair_opt_general(m,t-m,r,D)) is not None),default=None)
    if best is None:return None
    X,Y,m,x,n,y=best
    return X,-Y,((m,x),(n,y))


def small_test():
    count=0
    for t in range(2,10):
      for D in range(1,30):
        for r in range(1,20):
          for m in range(1,t):
            n=t-m;M=m*n*D*D
            want=[]
            for d in divisors(factor(M)):
                e=M//d
                if (d+m*D)%r or (e+n*D)%r:continue
                x=(d+m*D)//r;y=(e+n*D)//r
                want.append((min(x,y),-max(x,y),m,x,n,y))
            got=pair_opt_general(m,n,r,D)
            assert got==max(want,default=None),(t,r,D,m,got,want)
            count+=1
    print('general pair exhaustive comparisons',count,'PASS')


def three_witness():
    t,r,D=15,131,58075341924600
    z=((8,6649809234300),(3,6649865803152),(4,6649913350080))
    assert sum(m for m,x in z)==t
    assert sum(F(m,x) for m,x in z)==F(r,D)
    X=min(x for m,x in z)
    assert X>optimum(t,r,D)[0]
    assert X//39==170507929084 and t-F(X*r,D)==F(3,34034)
    print('three-denominator witness',z,'K=',X//39,'PASS')

if __name__=='__main__':
    small_test()
    three_witness()
    for t,r,D in [(14,131,58075341924600),(15,131,58075341924600),(14,227,381637961218800)]:print(t,r,D,optimum(t,r,D))
