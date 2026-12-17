from fractions import Fraction as F

def residual(d,ms):
    b=[F(1)]
    last=-1
    for k,m in enumerate(ms,1):
        D=d-k+1
        M=m-k+1
        g=m-last
        a=[F(0)]*(M+1)
        for i in range(M,-1,-1):
            a[i]=((i+1)*(a[i+1] if i<M else 0)+(b[i-g+1] if i>=g-1 else 0))/(D-i)
        a=[v/a[-1] for v in a]
        b=a
        last=m
    return a
n=0
for d in range(3,61):
    for r in range(d-1):
        for ell in range(1,d-r-1):
            i=r+ell
            D=d-i+1
            C=F(2*d-r,d*(d-r-1))
            K=F(1,d*(d-r-1))
            A=2-C*(D-2)
            B=1-C*(D-2)+K*(D-1)*(D-2)
            res=residual(d,list(range(1,r+1))+list(range(r+2,r+ell+2)))
            assert res==[B,A,F(1)], (d,r,ell,res,[B,A,1])
            assert (A*A==4*B)==(r*r*(d-r-1)==ell*(r*r+4*d))
            n+=1
assert n==34220
print("width-two exact formulas checked",n)
