"""D=5 cactus reserve and joint-layer aggregate, exact standard-library replay.

The large finite cluster certificate is nb_d5_joint_layers71.cpp.
Run both programs. No floating-point LP is required.
"""
from fractions import Fraction as F

S=10**9
C=F(10,9); RHO=F(572127,3070210); LAM=F(1884041,9210630)
BETA=F(10,63); M=F(59,105); K0=F(149,200); K1=F(1,4)
DC=1+BETA-F(49,48)*K0
S0=(M-BETA+(BETA-3*K0/4)/5)/5+K1/125
ROWS={
 (2,3):[-109592361,3232072,493447,27371048,65875045,346399109,32523834],
 (2,4):[-112287975,4424470,0,47489303,44854964,653600891,28123350,44142980],
 (4,4):[-14247526,433698,0,5383972,7563974,346399109,1535093,3070185],
 (5,5):[-13122303,0,0,3080375,13124304,1000000000,0,11662,3092036],
 (6,6):[-9362139,0,0,2192279,9364140,1000000000,0,8028,2200307,4392586],
}

def cactus():
    a,b,d=F(169,1000),F(323,1000),F(69,1000)
    H0,H1=F(180,169),F(125,338)
    # Large j, large cactus degree, and singleton.
    assert 7*a-d>H0 and 2*a+11*d>H0
    assert a+3*b-d>=H0
    count=0;worst=F(100)
    for j in range(2,7):
        for c in range(1,13):
            for z in range(max(0,5*j-j*(j-1)-2*c),3*j+1):
                DX=j*(j-1)+2*c+z
                Dsum=min(2*max(5,j-1+c),DX-5*(j-2))
                if Dsum<10:continue
                val=a*j+b*z+d*(c-2)+H1*F(4*c,Dsum)-H0
                assert val>=0,(j,c,z,val)
                count+=1;worst=min(worst,val)
    assert count==736 and worst==F(111,42250)
    # Tangent to (1-m)/(1-11*m/20) at m=2/5.
    # Cross-multiplied tangent excess is 11*(5*m-2)^2/676.
    for m in (F(0),F(1,10),F(2,5)):
        assert (F(180,169)-F(125,169)*m)*(1-F(11,20)*m)-(1-m)==F(11,676)*(5*m-2)**2
    print("PASS cactus",count,"profiles; minimum margin",worst)

def root_constant(p):
    # external p>=5 encoded by 5; low p is exact.
    if p==5:return 1+LAM+F(1,30)+C/16-M
    assert p in (2,3,4)
    return 1+2*LAM+C*F(p,80)-M

def aggregate(p):
    alpha0=F(13,100)
    Q=BETA-RHO+K1*alpha0**2; B=root_constant(p)
    co=[-DC-2*K1*alpha0,S0-LAM]+[C/F(r*(r+1)) for r in range(2,7)]
    coverage={r:F(0) for r in range(2,7)}
    for (L,R),nums in ROWS.items():
        a,b,d,z,u,th,*ls=map(lambda x:F(x,S),nums)
        assert min(b,d,z,u,th,*ls)>=0
        assert a+20*b-2*d+u>=0
        for r in range(L,R+1):coverage[r]+=th
        Q+=b;B+=a-2*d;co[0]+=u;co[1]+=z;co[R]+=a
        for k,l in zip(range(3,R+1),ls):
            co[k]+=2*l;co[k-1]-=2*l
    assert all(v==1 for v in coverage.values())
    # Subtract valid inequalities with nonnegative multipliers.
    for r,num in ((5,4271724),(6,8625352)):
        y=F(num,S)
        for i in range(2,r):co[i]-=y
        co[r]-=(9-r)*y;co[0]+=25*y;co[1]+=y;B-=9*y
    y=F(47923557,S)
    co[2]-=y;co[1]+=F(323,1000)*y
    Q+=F(169,1000)*y;B+=(-F(138,1000)-F(180,169))*y
    y=F(24023235,S)
    co[1]+=y;B+=y*(p-5 if p in (2,3,4) else 0)
    # All A,k,N nonnegative; A<=q/5,k<=3q,N<=q.
    Q+=max(co[0],0)/5+3*max(co[1],0)+sum(max(x,0) for x in co[2:])
    assert Q==F(-679770865363,94500000000000)
    expected={5:(F(39238119789488799833,125725099500000000000),44),
              2:(F(46464926144928152333,125725099500000000000),52),
              3:(F(17077143897705011611,41908366500000000000),57),
              4:(F(55997937241301917333,125725099500000000000),62)}
    B0,q0=expected[p]
    assert B==B0 and Q*q0+B<0 and Q*(q0-1)+B>=0
    print("PASS entrance",p,"Q",Q,"constant",B,"minimum sufficient q",q0)

if __name__=="__main__":
    cactus()
    for p in (5,2,3,4):aggregate(p)
