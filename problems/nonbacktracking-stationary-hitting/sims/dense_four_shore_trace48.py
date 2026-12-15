"""Exact trace-coupled dense-four composition, t=13,14."""
from fractions import Fraction as F
from itertools import combinations
from dense_four_shore_extension48 import inverse,dense_bound
def mm(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def schur_bounds(t):
    dn=t-9;dp=t-8;rho=F(min(dn,4),9-dn+min(dn,4))
    P=[[F(i==j)-F(1,4) for j in range(4)] for i in range(4)]
    pairs=list(combinations(range(4),2));z=F(0);d=F(0)
    for mask in range(64):
        X=[[0]*4 for _ in range(4)]
        for bit,(i,j) in enumerate(pairs):
            if mask>>bit&1:X[i][j]=X[j][i]=1
        K=[[F(X[i][j])+(8-rho*dp+rho*sum(X[i]))*(i==j)
            for j in range(4)] for i in range(4)]
        R=mm(mm(P,inverse(K)),P)
        z=max(z,sum(R[i][i] for i in range(4)))
        d=max(d,max(R[i][i] for i in range(4)))
    a=1/(1+6-rho*(t-10));u=F(1,4)-a/2+F(1,4*(t+1))
    return a,u,z,d
def improved_cap(t,H):
    N=t;n=N+1;k=4
    ar=F(n*k,N);V=F(n,N)*(k-F(k*k,N))
    mu=(8*N-F(k,N))/(N-1)
    VC=72*N-k-F(2*k,N)+F(k*k,N*N)-(N-1)*mu**2
    dp=t-8;dn=t-9;h=min(dp,3,H);l=min(dn,4)
    rho=min(max(h+F(dp-h)/r,dn-l+l*r) for r in (F(i,100) for i in range(100,201)))
    ell=9-rho;upper=min(n,9+rho)
    muv=(8*k-k*(k-1)+2*H-F(2*k*k,N)+F(k**3,N*N))/(k-F(k*k,N))
    assert 0<ell<=muv<=upper and ell<upper and VC>=0
    W=[V*((upper-muv)/ell**j+(muv-ell)/upper**j)/(upper-ell) for j in (1,2,3)]
    z=ar-W[0];assert z>0
    Uc=(N-1)/mu**2+VC*(2*ell+mu)/(mu**3*ell**2)
    U=Uc+(1+W[1])**2/z**2+2*W[2]/z
    return F(1,k+1)+F(N,9)+U-(k+1)*max(0,F(N,n)/ar-F(1,k+1))**2
def saving(a,u,z,d,qq):
    p=a/(1-a);q=3*p/4
    assert 2*qq-d>=0 and (2*qq-d)**2>=a*d*(F(3,4)+d)
    g=1/d+1/(F(3,4)+d);x=min(qq,F(4,3)/g)
    B=max(2*x*x-g*x**3,((1+a)/8+F(1,32))*q*q)
    ca=(1-a)*(2*u-a*p/2);cb=F(1,32)-p/2
    assert ca>=0>cb
    c=max(0,min(z,(-F(1,2)+ca+cb)*z/(2*cb)))
    assert c==z
    return F(1,4)+(-F(1,2)+ca+cb)*c-cb*c*c/z-4*B
def main():
    A=F(1674427,8769900);M=-F(4172173,26309700)
    exp={13:(F(3,17),F(171,952),F(1593,3055),F(297,2056)),
         14:(F(1,5),F(1,6),F(3,5),F(87,524))}
    for t in (13,14):
        a,u,z,d=schur_bounds(t);assert (a,u,z,d)==exp[t]
        L=saving(a,u,z,d,F(37,250) if t==13 else F(7,40))
        J=dense_bound(t) if t==13 else max(improved_cap(t,H) for H in range(7))
        need=J-(t-1)*A-2*M
        assert L>0 and L>need
        if t==14:
            assert all(improved_cap(t,H)-(t-1)*A-2*M<-F(1,100) for H in range(7))
        print("order",t,"a,u,z,d",a,u,z,d,"saving",L,"need",need,"slack",L-need)
    print("PASS trace-coupled composition through order fourteen")
if __name__=="__main__":main()
