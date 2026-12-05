"""Rational certificate for the ellipse minimum-location bifurcation.
NumPy is used only to propose rational polynomials; every acceptance test
uses exact integers/Fractions. Python 3.11+, NumPy. Run without python -O.
"""
import time, math
from math import comb, lcm
from fractions import Fraction as F
import numpy as np
NN,JJ,DD,QQ,MM,SS=120,170,18,26,50,10**55
rr,rh,width=F(3,5),F(3,4),F(1,30)
uu,vv=rr/rh,rr*rh
WW=[F(1)]+[F(k,1000) for k in (1000,1692,2178,2422,2528,2561,2554,2519,2465,2396,2315,2226,2130,2031,1930,1828,1726,1626,1529,1434,1343,1257,1175,1101,1039,1000,1000,1000,1000,1000)]
bc=[F(0),F(1,2)]
for n in range(1,JJ+NN+2*MM+2):
    bc.append(bc[-1]*F(2*n-1,2*n+2))
delta=F(9,100)
def wt2(i):return WW[i] if i<len(WW) else F(1)

def ceildiv(n,d):return -((-n)//d)

def ceilf(x):return -((-x.numerator)//x.denominator)

assert all(1<=w<=3 for w in WW)
assert all(wt2(i)==1 for i in range(26,100))
for i in range(1,61):
    s=sum((F(16*i*i-1,4*(i+j)**2-1)*bc[abs(i-j)]*rr**abs(i-j)
          +F(16*i*i-1,4*(i-j)**2-1)*bc[i+j]*rr**(i+j))
          *rh**(j-i)*wt2(j)/wt2(i) for j in range(1,121) if j!=i)
    s+=F(1,2)/wt2(i)*rh**(-i)*(rr**(-i)+F(16*i*i,3)*rr**i)*vv**121/(1-vv)
    assert 1-s>delta
I,L=61,25
s=sum(F(16*I*I,4*(2*I-k)**2-1)*bc[k]*uu**k for k in range(1,L+1))
s+=12*bc[L+1]*uu**(L+1)/(1-uu)
s+=sum(bc[k]*vv**k for k in range(1,L+1))+bc[L+1]*vv**(L+1)/(1-vv)
s+=I*I*uu**I*vv/(1-vv)
assert F(I+1,I)**2*uu<1 and 1-s>delta
print("uniform row margin > 0.09")
M2=max(i*i*uu**i for i in range(1,30))
M3=max(i**3*uu**i for i in range(1,30))
assert F(30,29)**3*uu<1
def sumk(u):return 1/(1-u)**2-1
Ader=width/rr*(12*(1+sumk(uu)+sumk(vv))+48*((M3+M2)*vv/(1-vv)+M2*vv/(1-vv)**2))
S0w=3*rh/(1-rh)
S2w=3*rh*(1+rh)/(1-rh)**3
S4w=3*rh*(1+11*rh+11*rh*rh+rh**3)/(1-rh)**5
KK=64
T64=[[F(sum((-1)**(j-k)*comb(2*j,2*k)*comb(KK-j,l-k)
        for k in range(max(0,l-(KK-j)),min(j,l)+1)),comb(KK,l))
       for l in range(KK+1)] for j in range(KK+1)]
TT2=[]
for row in T64:
    d1=[F(KK,2)*(b-a) for a,b in zip(row,row[1:])]
    TT2.append([F(KK-1,2)*(b-a) for a,b in zip(d1,d1[1:])])
LCY=lcm(*(x.denominator for row in TT2 for x in row))
T2int=[[int(x*LCY) for x in row] for row in TT2]
LCX=lcm(*(comb(DD,k) for k in range(DD+1)))
BX=[[comb(a,k)*(LCX//comb(DD,k)) if k<=a else 0 for k in range(DD+1)] for a in range(DD+1)]
def local_q(m):
    t0=time.perf_counter(); maxp=JJ+NN+2*MM
    mp=[m**p for p in range(maxp+1)];dp=[30**p for p in range(maxp+1)]
    right=F(m+1,30)
    RP=[right**p for p in range(maxp+1)]
    P=[[SS*comb(p,d)*mp[p-d]//dp[p] if d<=p else 0 for d in range(QQ+1)] for p in range(maxp+1)]
    P0=[RP[p]-F(sum(P[p]),SS) for p in range(maxp+1)]
    P1=[(p*width*RP[p-1] if p else F(0))-F(sum(d*x for d,x in enumerate(P[p])),SS) for p in range(maxp+1)]
    assert min(P0)>=0 and min(P1)>=0
    Qs=[];E0=[];E1=[]
    for k in range(JJ+NN+1):
        row=[0]*(QQ+1); e0=F((MM+1)*(QQ+1),SS);e1=F((MM+1)*QQ*(QQ+1)//2,SS)
        for l in range(MM+1):
            c=(F(1) if k==0 else -bc[k]) if l==0 else bc[l]*bc[l+k]
            p=k+2*l
            e0+=abs(c)*P0[p];e1+=abs(c)*P1[p]
            cn,cd=c.numerator,c.denominator
            row=[a+cn*x//cd for a,x in zip(row,P[p])]
        p=k+2*(MM+1)
        tail=right**p/(4*(1-right**2))
        e0+=tail
        e1+=width/right*tail*(p+2*right**2/(1-right**2))
        Qs.append(row);E0.append(ceilf(e0*SS));E1.append(ceilf(e1*SS))
    print("q cell",m,"sec",round(time.perf_counter()-t0,2),"e0",float(F(max(E0),SS)),"e1",float(F(max(E1),SS)))
    return Qs,E0,E1

def local_H(Qs):
    t0=time.perf_counter()
    q=np.array([[float(F(c,SS)) for c in row[:DD+1]] for row in Qs]).T
    i=np.arange(1,NN+1)[:,None];j=i.T
    al=(16*i*i-1)/(4*(i+j)**2-1);be=(16*i*i-1)/(4*(i-j)**2-1)
    A=q[:,abs(i-j)]*al+q[:,i+j]*be
    B=-q[:,i[:,0]]*((16*i[:,0]**2-1)/(4*i[:,0]**2-1))
    Ai=np.linalg.inv(A[0])
    h=np.zeros((DD+1,NN))
    for d in range(DD+1):
        h[d]=Ai@(B[d]-sum((A[k]@h[d-k] for k in range(1,d+1)),np.zeros(NN)))
    Hs=[[0]*(DD+1)]+[[round(float(v)*SS) for v in row] for row in h.T]
    print("proposal sec",round(time.perf_counter()-t0,2),"H1 endpoint",sum(Hs[1])/SS)
    return Hs

def local_residual(Q,E0,E1,H):
    t0=time.perf_counter()
    L0=[sum(abs(x) for x in row) for row in H]
    L1=[sum(d*abs(x) for d,x in enumerate(row)) for row in H]
    QL=[sum(abs(x) for x in row) for row in Q]
    bits=400; half=1<<(bits-1); mask=(1<<bits)-1
    assert max(L0)*max(QL)<half
    def pack(row):return sum(v<<(bits*d) for d,v in enumerate(row))
    Qp=list(map(pack,Q));Hp=list(map(pack,H))
    deg=DD+QQ
    def accum(R,j,k,num,den):
        p=Hp[j]*Qp[k]
        for d in range(deg+1):
            v=((p+half)&mask)-half;p=(p-v)>>bits
            R[d]+=num*v//den
        assert p==0
    bounds0=[];bounds1=[]
    op0=(QQ+1)+2*NN*(deg+1)
    op1=QQ*(QQ+1)//2+2*NN*deg*(deg+1)//2
    for i in range(1,JJ+1):
        R=[0]*(deg+1)
        n=-(16*i*i-1);d=4*i*i-1
        e0=ceildiv(-n*E0[i]*SS,d)+op0
        e1=ceildiv(-n*E1[i]*SS,d)+op1
        for a,x in enumerate(Q[i]):R[a]+=n*x*SS//d
        for j in range(1,NN+1):
            for k,den in ((abs(i-j),4*(i+j)**2-1),(i+j,4*(i-j)**2-1)):
                nn=- (16*i*i-1)
                if den<0:nn=-nn;den=-den
                accum(R,j,k,nn,den)
                e0+=ceildiv(abs(nn)*L0[j]*E0[k],den)
                e1+=ceildiv(abs(nn)*(L1[j]*E0[k]+L0[j]*E1[k]),den)
        weight=rh**i*wt2(i)
        bounds0.append(F(sum(abs(x) for x in R)+e0,SS*SS)/weight)
        bounds1.append(F(sum(d*abs(x) for d,x in enumerate(R))+e1,SS*SS)/weight)
    L0r=[F(v,SS) for v in L0];L1r=[F(v,SS) for v in L1]
    a0=F(5,2)+2*sum(L0r[j]*rr**(-j) for j in range(1,NN+1))
    a2=F(8,3)*sum(L0r[j]*rr**j for j in range(1,NN+1))
    d0=2*sum(L1r[j]*rr**(-j) for j in range(1,NN+1))
    d2=F(8,3)*sum(L1r[j]*rr**j for j in range(1,NN+1))
    K=JJ+1
    assert F(K+1,K)**3*uu<1
    tail0=uu**K*(a0+a2*K*K)
    tail1=uu**K*(d0+d2*K*K+2*width/rr*(2*K+1)*(a0+a2*K*K))
    bounds0.append(tail0);bounds1.append(tail1)
    R0=max(bounds0);R1=max(bounds1)
    print("residual sec",round(time.perf_counter()-t0,2),"R0",float(R0),"row",bounds0.index(R0)+1,"R1",float(R1),"row",bounds1.index(R1)+1,"tail",float(tail0),float(tail1))
    return R0,R1,L0r,L1r

def errs(R0,R1):
    e=R0/delta;ep=(R1+Ader*e)/delta
    return (2*S0w*e,2*S2w*e,F(2,3)*(S4w-S2w)*e,2*S2w*ep)

def split_int(c,den):
    n=len(c)-1
    L=[c[0]<<n];R=[c[-1]<<n]
    for k in range(1,n+1):
        c=[x+y for x,y in zip(c,c[1:])]
        L.append(c[0]<<(n-k));R.append(c[-1]<<(n-k))
    return (L,den<<n),(R[::-1],den<<n)

def certify_row(c,den,thresh,depth=0):
    lo=F(min(c),den)
    if lo>thresh:return lo,1,depth
    if depth>=6:return lo,1,depth
    a,b=split_int(c,den)
    lo1,n1,d1=certify_row(*a,thresh,depth+1)
    lo2,n2,d2=certify_row(*b,thresh,depth+1)
    return min(lo1,lo2),n1+n2,max(d1,d2)

def convex_check(H,L0,R0,R1,threshold=F(1,10000)):
    t0=time.perf_counter()
    er=errs(R0,R1)[2]+F(2,3)*sum((j**4-j*j)*L0[j] for j in range(KK+1,NN+1))
    Y=[[2*sum(H[j][d]*T2int[j][l] for j in range(1,KK+1))
        for l in range(KK-1)] for d in range(DD+1)]
    C=[[sum(BX[a][d]*Y[d][l] for d in range(a+1)) for l in range(KK-1)] for a in range(DD+1)]
    den=SS*LCY*LCX
    out=[certify_row(c,den,er+threshold) for c in C]
    lo=min(x[0] for x in out);cells=sum(x[1] for x in out);dep=max(x[2] for x in out)
    print('convex sec',round(time.perf_counter()-t0,2),'lo',float(lo),'error',float(er),'cert',float(lo-er),'cells',cells,'depth',dep)
    assert lo-er>threshold
    return lo-er,cells,dep

def g_poly(H):
    return [F(2,SS)*sum((-1)**(j-1)*j*j*H[j][d] for j in range(1,NN+1)) for d in range(DD+1)]

def bern_poly(p):
    n=len(p)-1
    return [sum(F(comb(a,k),comb(n,k))*p[k] for k in range(a+1)) for a in range(n+1)]

def eval_poly(p,x):
    z=F(0)
    for c in reversed(p):z=z*x+c
    return z

def g_check(H,R0,R1):
    p=g_poly(H);b0=bern_poly(p);b1=bern_poly([d*p[d] for d in range(1,len(p))])
    e0=errs(R0,R1)[1]; e1=errs(R0,R1)[3]
    ret=(min(b0)-e0,max(b0)+e0,min(b1)-e1,max(b1)+e1)
    print('g range, derivative range:',*map(float,ret),'errors',float(e0),float(e1))
    return ret

def main():
    for m in range(10,18):
        Q,E0,E1=local_q(m)
        H=local_H(Q)
        R0,R1,L0,L1=local_residual(Q,E0,E1,H)
        convex_check(H,L0,R0,R1,F(1,1000))
        g0,g1,d0,d1=g_check(H,R0,R1)
        if m<=15: assert g0>0
        elif m==17: assert g1<0
        else:
            assert d1<0
            lo,hi=F(5433585,10**7),F(5433587,10**7)
            p=g_poly(H);e=errs(R0,R1)[1]
            assert eval_poly(p,30*lo-16)-e>0
            assert eval_poly(p,30*hi-16)+e<0
            assert (1+lo)/(1-lo)>F(3379803,10**6)
            assert (1+hi)/(1-hi)<F(3379806,10**6)
    print("PASS: h_zz>1/1000 for 1/3<=r<=3/5; unique r_b in (0.5433585,0.5433587).")
if __name__=="__main__":main()
