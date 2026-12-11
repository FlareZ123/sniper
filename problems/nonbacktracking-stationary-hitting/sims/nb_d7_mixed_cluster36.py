from fractions import Fraction as F
from math import ceil, floor
rho=F(13127871,95851112); lam=F(13806045,95851112); R0=F(5,7); c=F(14,15);B=10;beta=c/B;M=F(3,7)+beta*R0;K0=F(43,50);K1=F(9,20);Dc=1+beta-K0*F(121,120);s0=(M-beta+(beta-F(5,6)*K0)/7)/7+K1/343
# c0,cj,cL,ck,cA rounded upward at mesh 10^-9. cI=14/(15 r(r+1)) exactly.
# Small positive allowance of 20 mesh units on c0,cj; more conservative than proposal.
rows={
2:(-105873898,10803682,0,14569599,0),
3:(-67264845,7192828,9792182,9792182,0),
4:(-51423429,5336091,5809010,9142343,2629372),
5:(-29502119,599152,3463727,5685949,18868144),
6:(-11394557,1077098,793651,3968254,0),
7:(-2543878,89784,0,7936,539995),
8:(-3207671,198413,231482,231482,0),
9:(-2566137,158731,185186,185186,0),
}
D=10**9
rows={r:tuple(F(v+(20 if i in (0,1) else 0),D) for i,v in enumerate(row)) for r,row in rows.items()}

def check_rows():
    nall=0;jall=0
    for r,(a,b,l,k,A) in rows.items():
        I=c/(r*(r+1));assert a<0 and b>0 and l>=0 and k>=0 and A>=0
        J=ceil(-a/b);jall=max(jall,J);count=0;worst=F(1);mmax=0;arg=None
        for j in range(1,J):
            v=a+b*j;assert v<0
            # If l>0 then the excess label s=L-2m need only be tested below -v/l.
            if l:
                Lmax=ceil(-v/l)-1
                slope=1;C=j+1+Lmax
            else:
                Lmax=None;slope=r-1;C=j+1
            # For m>=7, denominator max(7,j+1+m+s) <= slope*m+C.
            assert I+slope*v>0,(r,j,v,I,slope)
            MM=max(7,ceil(-v*C/(I+slope*v)))
            assert v+I*F(MM,slope*MM+C)>=0
            mmax=max(mmax,MM)
            for m in range(1,MM):
                for s in range(min((r-2)*m,Lmax if Lmax is not None else (r-2)*m)+1):
                    L=2*m+s
                    if j==1:
                        pm=s+2
                        if pm<max(2,m):continue
                        vals=[(max(0,7-p),F(1,max(7,p)),F(m,max(7,p))) for p in list(range(max(2,m),min(7,pm+1)))+([pm] if pm>=7 else [])]
                    else:
                        if j*(j-1)+L<2*j:continue
                        km=max(0,7*j-j*(j-1)-L)
                        if km>5*j:continue
                        kk=5*j if not k else min(5*j,ceil(-v/k)-1)
                        vals=[]
                        for z in range(km,kk+1):
                            ds=j*(j-1)+L+z
                            pm=min(max(7,j-1+L-m),ds-7*(j-1));assert pm>=7
                            vals.append((z,F(j*j,ds),F(m,pm)))
                    for z,aa,ii in vals:
                        score=v+l*s+k*z+A*aa+I*ii;count+=1
                        if score<worst:worst=score;arg=(j,m,s,z)
        print(r,'J',J,'Mmax',mmax,'checks',count,'least',float(worst),'arg',arg)
        assert worst>=0,(r,arg,worst)
        nall+=count
    print('all row checks',nall,'trivial quotient threshold',jall)
    return jall

if __name__=='__main__':check_rows()

def aggregate():
    a0=F(97,700)
    Q=beta-rho+K1*a0*a0
    C=1-M+2*lam+F(7,120)
    coeff={'A':-Dc-2*K1*a0,'k':s0-lam,**{r:F(0) for r in rows}}
    for r,(a,b,l,k,A) in rows.items():
        I=c/(r*(r+1));Q+=b;C+=a;coeff['A']+=A;coeff['k']+=k
        coeff[r]+=I+a+2*l*(r-2)
        for i in range(2,r):coeff[i]-=2*l
    multipliers=[
        (3941645,{5:F(11,4),'k':-F(21,4)},1,-8,'p5'),
        (3015033,{6:F(13,6),'k':-F(49,6)},1,-8,'p6'),
        (169944,{**{i:F(1) for i in range(2,6)},6:F(5),'A':-36,'k':-1},0,-11,'h6'),
        (4324211,{7:1,8:-1},0,0,'m7'),
        (7525664,{8:1,9:-1},0,0,'m8'),
        (8961245,{**{i:F(1) for i in range(2,9)},9:F(2),'A':-36,'k':-1},0,-11,'h9'),
    ]
    for num,row,b,d,name in multipliers:
        w=F(num,D);assert w>=0;Q+=w*b;C+=w*d
        for i,v in row.items():coeff[i]-=w*v
    print('residuals:',{str(i):float(v) for i,v in coeff.items()})
    Q+=max(F(0),coeff['A'])/7+5*max(F(0),coeff['k'])+sum(max(F(0),coeff[i]) for i in rows)
    print('G <=',Q,'*q +',C, 'approx',float(Q),float(C),'threshold',floor(-C/Q)+1)
    assert Q<0
    qmin=max(50,floor(-C/Q)+1)
    assert Q*qmin+C<0
    print('PASS all q >=',qmin)
    return Q,C,qmin

if __name__=='__main__':aggregate()
