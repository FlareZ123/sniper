from fractions import Fraction as F
from math import comb

def T12(z):
    p=F(1);t=p
    for k in range(1,13):p*=z/k;t+=p
    return t

def Fbound(A,B,b,d):
    lam=1-(A*B+A)/2
    z=2+(lam-d)/b
    assert z>=0
    return 4*b*b*B/(A*(1-B)*T12(z))
orig=one=two=0
cap=[0,49,45,41,38,34,30,27,23,23,19,16]
worst=[F(0)]*3
for n in range(10,400):
    for j in range(max(2,3*(n+2)//11-1),(n-5)//2+1):
        A=F((j+1)*(n-j-1),(j+2)*(n-j))
        B=F((j+2)*(n-j-2),(j+3)*(n-j-1));C=1+F(7,3)*A*B;b0=2*C/(j-1)
        if n>=75:
            v=Fbound(A,B,b0*F(j+1,j+2),C/(j+2));assert v<1
            orig+=1;worst[0]=max(worst[0],v)
        else:
            v=Fbound(A,B,b0,0)**2
            for h in range(1,n-j+1):
                if h<=11 and n<=cap[h]:continue
                w=v*F(comb(n-h,j),comb(n,j));assert w<1
                one+=1;worst[1]=max(worst[1],w)
            for r in range(3,n//2+1):
                if n<=(60 if r==3 else 56):continue
                delta=F(1,2**r);w=Fbound(A,B,(1-delta)*b0,delta);assert w<1
                two+=1;worst[2]=max(worst[2],w)
assert (orig,one,two)==(17232,17752,7722)
print(orig,one,two,'worst',[float(v) for v in worst])
