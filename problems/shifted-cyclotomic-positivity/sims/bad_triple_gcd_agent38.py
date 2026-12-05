"""Exact arithmetic witnesses for the bad-triple-gcd short-span theorem.
Run Python 3.9+. Only examples, not a bounded proof of the theorem.
"""
from fractions import Fraction as F
from math import gcd,lcm,prod
from itertools import product

def rep(N,a,b):
    g=gcd(a,b)
    if N%g:return False
    a,b,N=a//g,b//g,N//g
    t=N*pow(a,-1,b)%b if b>1 else 0
    return t*a<=N

def check(C,d,a,V):
    T=C-d;n=T//d;g=gcd(*a);x=[T//w for w in a]
    assert C%d==0 and lcm(*a)==T and C%g and all(2*w<C for w in (d,*a,*V))
    G=[gcd(*(a[j] for j in range(3) if j!=i)) for i in range(3)]
    assert all(C%v==0 and (C-v)%g==0 for v in V)
    assert all((C-w)%z!=0 for w in (*a,*V) for z in a)
    ass=next(ass for ass in product(range(len(V)),repeat=3) if all((C-V[j])%G[i]==0 for i,j in enumerate(ass)))
    s=n//gcd(n,lcm(*x));r=[n//gcd(n,lcm(*(x[j] for j in range(3) if j!=i))) for i in range(3)]
    R=[lcm(s,*(r[i] for i,j in enumerate(ass) if j==k)) for k in range(len(V))]
    assert all((C//v-1)%rr==0 for v,rr in zip(V,R))
    B2=sum((rr-1)*v for rr,v in zip(R,V));assert B2<2*T
    deficient=[i for i in range(3) if sum(rep(C-w,*(a[j] for j in range(3) if j!=i)) for w in (d,*a,*V))<2]
    assert deficient
    den=[d,*a,*V];num=[T,*[C-w for w in a],*[rr*v for rr,v in zip(R,V)]]
    assert all(sum(z%t==0 for z in num)>=sum(z%t==0 for z in den) for t in range(1,max(den)+1))
    M=(sum(num)-sum(den))//2;f=[1]+[0]*M
    for w in den:
        for k in range(w,M+1):f[k]+=f[k-w]
    for w in num:
        for k in range(M,w-1,-1):f[k]-=f[k-w]
    assert min(f)>=0
    print('PASS',C,d,a,V,'g=',g,'r=',r,'R=',R,'B/T=',F(B2,2*T),'deficient',deficient,'midpoint coefficients',M+1)
    return M+1

def obstruction():
    n=8398;x=(35585,153,169);m=(39,647,495);r=(38,646,494);N=(1,17,13);s=38
    U=lcm(*x);a=[U//z for z in x];d=F(1,n);v=[F(n+1,n*m0) for m0 in m];b=sum((rr-1)*vv/2 for rr,vv in zip(r,v))
    assert n==s*prod(N) and 1<b<F(3,2)
    for i in range(3):
        assert n//gcd(n,lcm(*(x[j] for j in range(3) if j!=i)))==r[i]
        assert (m[i]-1)%r[i]==0
        assert all(((1+d-v[i])*z).denominator>1 for z in x)
    def coords(p,i):
        j,k=[j for j in range(3) if j!=i];g=gcd(a[j],a[k]);P=p*U
        assert P.denominator==1 and P%g==0;P=int(P)
        mod=a[k]//g;t=(P//g*pow(a[j]//g,-1,mod))%mod if mod>1 else 0
        A=[F(0)]*3;A[j]=F(t*a[j],U);A[k]=F(((P-t*a[j])//a[k])%x[k],x[k]);H=sum(A)-p
        assert H.denominator==1;return A,int(H)
    P=[coords(d-w,i) for i,w in enumerate(v)]
    assert [H for A,H in P]==[2,1,1]
    for J,u in [(1,(F(0),F(47,153),F(168,169))),(2,(F(0),F(50,51),F(4,13)))]:
        assert sum(u)+sum(v)<=d+b
        h=[H-sum(z<t for z,t in zip(u,A)) for A,H in P]
        A=[(z+t)%1 for z,t in zip(P[0][0],P[J][0])];H=sum(A)-(2*d-v[0]-v[J]);hij=int(H)-sum(z<t for z,t in zip(u,A))
        K=-max(h[0],0)-max(h[J],0)+max(hij,0)
        pairs=sum(z>0 and hh<0 for z,hh in zip(u,h))
        Z=sum(all(z!=t for z,t in zip(u,rho)) and sum(z<t for z,t in zip(u,rho))-sum(rho).__floor__()==2 for rho in product(*(tuple(F(j,nn) for j in range(nn)) for nn in N)))
        assert (K,pairs,Z)==(-1,0,0)
        print('LOCAL OBSTRUCTION',J,'u',u,'h',h,'hIJ',hij,'K,A,Z',K,pairs,Z)

if __name__=='__main__':
    cases=[(1305,45,(20,36,210),(1,435)),(1515,3,(28,42,216),(101,303)),(1575,15,(24,40,390),(7,525)),(435,15,(60,70,84),(1,3,145))]
    print('total midpoint coefficients',sum(check(*c) for c in cases));obstruction()
