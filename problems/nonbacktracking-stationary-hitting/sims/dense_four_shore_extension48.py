"""Exact dense-four extension to t=10,11,12. Fraction-only."""
from fractions import Fraction as F
from itertools import combinations
def inverse(M):
    n=len(M)
    X=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(k for k in range(i,n) if X[k][i])
        X[i],X[k]=X[k],X[i]
        p=X[i][i];X[i]=[x/p for x in X[i]]
        for j in range(n):
            if j!=i:
                p=X[j][i];X[j]=[x-p*y for x,y in zip(X[j],X[i])]
    return [row[n:] for row in X]
def ten_cases():
    for pat,cyc in [((4,0,0),0),((3,1,0),0),((2,2,0),0),
                    ((2,1,1),0),((1,0,0),3),((0,0,0),4)]:
        miss=set();ix=0
        for j,k in enumerate(pat):
            path=[4+2*j]+list(range(ix,ix+k))+[5+2*j];ix+=k
            miss.update(tuple(sorted(e)) for e in zip(path,path[1:]))
        if cyc:
            cc=list(range(ix,ix+cyc))
            miss.update(tuple(sorted(e)) for e in zip(cc,cc[1:]+cc[:1]))
        E=[e for e in combinations(range(10),2) if e not in miss]
        assert [sum(v in e for e in E) for v in range(10)]==[7]*4+[8]*6
        K=[[F(8*(i==j)) for j in range(10)] for i in range(10)]
        for i,j in E:K[i][j]=K[j][i]=-1
        U=inverse(K)
        assert all(sum(K[i][h]*U[h][j] for h in range(10))==int(i==j)
                   for i in range(10) for j in range(10))
        u=min(U[i][j] for i,j in E)
        J=sum((U[i][i]-U[i][j])**2+(U[j][j]-U[i][j])**2 for i,j in E)+sum(U[i][i]**2 for i in range(4))
        assert u>=F(7,32) and J<=F(59,40)
        print("ten type",pat,cyc,"min Green",u,"score",J)
def dense_bound(t):
    # A97's first J0 bound at n=t+1,k=4 (see manuscript).
    n=t+1;N=t;k=4;l=18-n
    a=F(n*k,N);V=F(n,N)*(k-F(k*k,N));z=a-V/l
    mu=(8*N-F(k,N))/(N-1)
    VC=72*N-k-F(2*k,N)+F(k*k,N*N)-(N-1)*mu**2
    assert min(l,z,mu)>0 and VC>=0
    return (F(1,k+1)+F(N,9)+(1+V/l**2)**2/z**2
            +2*V/(l**3*z)+(N-1)/mu**2
            +VC*(2*l+mu)/(mu**3*l**2)
            -(k+1)*max(0,F(N,n)/a-F(1,k+1))**2)
def saving(a,u):
    p=a/(1-a);q=3*p/4
    ca=2*u-a*p/2;cb=F(1,32)-p/2
    assert a<=F(1,3) and ca>=0>=cb
    assert (1+a)/8+F(1,32)<=1-a
    return F(1,4)+min(0,-F(1,2)+(1-a)*ca+cb)*3*p-4*(1-a)*q*q
def main():
    ten_cases()
    A=F(1674427,8769900);M=-F(4172173,26309700)
    expected={10:F(597889717,20626804800),
              11:F(102312637512622044334294901,7429505144025530978752204800),
              12:F(19517991231002323411,1430013951654394579200)}
    for t in (10,11,12):
        if t==10:a=F(1,7);u=F(7,32);J=F(59,40)
        else:
            rho=F(t-9,9);lam=6-rho*(t-10)
            a=1/(1+lam);u=F(1,4)-a/2+F(1,4*(t+1));J=dense_bound(t)
        L=saving(a,u);need=J-(t-1)*A-2*M
        assert L-need==expected[t]>0
        print("order",t,"a",a,"u",u,"score bound",J,"saving",L,"slack",L-need)
    print("PASS dense 10/11/12 composition certificate")
if __name__=="__main__":main()
