"""Exact certificates for the sharp two-point E comparison.
Uses only standard-library sparse integer/rational arithmetic. No rank sample
is used as a substitute for the analytic all-rank proof.
"""
from fractions import Fraction as F
from math import comb
from random import Random
from discrete_e46 import Poly
from parametric46 import poly

TABLE=[(0,0,0,0),(500,2000,1000,2000),(500,1334,0,1334),
       (749,1334,666,1667),(803,1144,475,1287),(903,1110,779,1344),
       (933,1051,766,1156),(967,1035,895,1148),(978,1017,907,1069),
       (989,1012,956,1058),(993,1006,964,1028),(996,1004,982,1022),
       (997,1003,986,1011)]


def interval_step(j,row):
    l,u,v,w=map(lambda x:F(x,1000),row)
    G=lambda r,L:(1+r*(1-L)/2)/(F(1,2)+r/2)
    return ((1-F(1,2)**j)/max(1,(1+u)/2),1/min(1,(1+l)/2),
            max(0,min(1,G(u,w))),min(2,max(1,G(l,v))))


def constants():
    for j in range(1,13):
        a,b,c,d=interval_step(j,TABLE[j-1]);l,u,v,w=map(lambda x:F(x,1000),TABLE[j])
        assert l<=a<=b<=u and v<=c<=d<=w
    for j in (10,12):
        a,b,c,d=interval_step(j+1,TABLE[j]);l,u,v,w=map(lambda x:F(x,1000),TABLE[j])
        assert l<=a<=b<=u and v<=c<=d<=w
    l,u,v,w=map(lambda x:F(x,1000),TABLE[10]);assert u*w/l<F(21,20)
    l,u,v,w=map(lambda x:F(x,1000),TABLE[12]);assert l*v/u>F(49,50)
    U=F(21,20);rho10=F(1006,1000);rho12=F(1003,1000)
    B1=U*rho12**2*4*F(25,144)
    B2=U*rho10**4*F(16,9)*F(25,144)*F(19,36)
    B3=10*F(4,3)**3/F(441)/(1-F(28,3375))
    assert B1+B2+B3==F(7675068940104662819,7970545800000000000)<F(49,50)
    print('PASS 12 interval steps, 2 invariant rows, exact normalized difference budget')


def reciprocal_transform(p,t):
    return Poly({(i,t-j):c*2**j for (i,j),c in p.d.items()})


def divide_2_minus_x2(H):
    # Exact long division in x, with coefficients in Z[u].
    h=H.d.copy();out={}
    for j in range(max((j for i,j in h),default=0),1,-1):
        for (i,k),c in list(h.items()):
            if k!=j or not c:continue
            out[i,j-2]=-c
            h[i,j]=0
            h[i,j-2]=h.get((i,j-2),0)+2*c
    assert not any(h.values())
    return Poly(out)


def shift_x(p):
    out={}
    for (i,j),c in p.d.items():
        for k in range(j+1):out[i,k]=out.get((i,k),0)+c*comb(j,k)
    return Poly(out)


def symbolic():
    u=Poly({(1,0):1});x=Poly({(0,1):1});q=u+2;E=x+1
    p,h=[Poly(1)],[];f,g=Poly(1),Poly(0)
    expected=[(1,1),(0,0),(25,125),(60,2772),(153,7088004),
        (260,9251476320),(481,162526418189120),(700,6073760420075400192),
        (1105,1314753146905699541684224),(1476,959349920934250484430921400320),
        (2121,3093229375627870427286010141810360320),
        (2684,38180376441261246449132212615699228608430080)]
    total=0
    for t in range(1,13):
        a=x*q**(t-1);b=(q**(t-1)-1)*(1+E*q**(t-2)) if t>1 else Poly(0)
        r=[Poly(0) for _ in range(2*t+1)]
        for i,v in enumerate(p):r[i]+=v;r[i+1]+=a*v;r[i+2]+=v
        for i,v in enumerate(h):r[i+2]+=b*v
        p,h=r,p;m=p[t]
        H=f*reciprocal_transform(m,t)-reciprocal_transform(f,t)*m
        W=divide_2_minus_x2(H)
        assert W*(2-x*x)==H
        V=shift_x(W)
        assert (len(V.d),V.d.get((0,0),0))==expected[t-1]
        neg={ij:c for ij,c in V.d.items() if c<0}
        assert neg==({(0,5):-64} if t==4 else {})
        if t==4:assert V.d[0,0]>64 # v=x-1 lies in [0,1)
        if t!=2:assert V.d[0,0]>0
        total+=len(V.d)
        f,g=a*f+(E*q**(t-2)*(q**(t-1)-1)*g if t>1 else 0),f
        print('finite',t,len(V.d),'constant',V.d.get((0,0),0),flush=True)
    print('PASS 12 exact finite factor/sign certificates;',total,'nonzero coefficients')


def diagnostics():
    count=equal=0;rng=Random(464646)
    for q in [F(2),F(201,100),F(9,4),F(5,2),F(299,100),F(3),F(10),F(100),F(1000)]:
        for x in [F(1),F(11,10),F(6,5),F(13,10),F(7,5),F(1414,1000)]:
            E=1+x;Ep=1+2/x
            for D in range(1,23):
                p=poly(q,E,D)[D:];r=poly(q,Ep,D)[D:]
                for k in range(D):
                    det=p[k+1]*r[k]-p[k]*r[k+1]
                    assert det>=0 and (det==0)==(D==2 and k==0)
                    count+=1;equal+=det==0
    print('PASS',count,'exact adjacent determinants;',equal,'predicted equalities')


if __name__=='__main__':
    constants();symbolic();diagnostics()
