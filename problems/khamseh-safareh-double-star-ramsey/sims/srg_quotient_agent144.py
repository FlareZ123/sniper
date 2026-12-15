"""Exact scalar and matrix checks for a balanced SRG color quotient.

The polynomial tests are certificates on continuous domains, not random
sampling; the small matrix fixtures are independent regression tests.
"""
from fractions import Fraction as F
from itertools import combinations
from random import Random
from pathlib import Path
from runpy import run_path
_arith=run_path(str(Path(__file__).with_name("srg_factor_agent144.py")))
Poly,var=_arith["Poly"],_arith["var"]


def quadratics(a,b,c,H):
    A1=a*(b+c)
    B1=b*c*(a*(b+c-6*H)-H*(b+c))
    C1=b*c*(a*(b+c)-b*c)*H**2
    AU=a*b-a*c+b*c
    BU=2*a*c*(a*b-a*H+b*c-4*b*H-c*H)
    CU=-a*a*c*(b-H)*(b*c-b*H-2*c*H)
    return (A1,B1,C1),(AU,BU,CU)


def positive_coefficients(P,degree,count,minimum):
    assert len(P.c)==count and all(sum(k)==degree and v>0 for k,v in P.c.items())
    assert min(P.c.values())==minimum


def large_degree_certificates():
    p,q,r,w=map(var,range(4));H=p+q+r+w;b=2*H+F(2,3)*p
    for case in ('largest','middle'):
        if case=='largest': c=b+q;a=c+2*r
        else:a=b+F(2,3)*q+r;c=a+F(2,3)*q
        h=b+c;e=8*H-a-b-c;R=a*(b-2*H)*F(1,2)
        (A1,B1,C1),(AU,BU,CU)=quadratics(a,b,c,H)
        P=-(2*AU*R+BU)*(h+e)-2*a*c*e*(h*H+R)
        positive_coefficients(P,5,56,F(16384,243))
        print('HIGH_U_DERIVATIVE',case,len(P.c),min(P.c.values()))
        if case=='largest':
            T0=b*c-H*(b+c);T1=a*b-H*(a+b)
            k=F(1,3)*(a+b+c);target=a*b*c*k*(2*k-5*H)**2
            Q1=(A1,B1+a*b*c*(a-2*H),C1-a*b*c*(a-2*H)*T0)
            QU=(AU+2*a*c,BU+a*c*(a*(2*H-b)-2*T0),CU-a*c*a*(2*H-b)*T0)
            for name,(A,B,C) in [('one',Q1),('upper',QU)]:
                P=2*A*T0*T1+B*(T0+T1)+2*C-2*target
                positive_coefficients(P,6,77,F(5120,243))
                print('LONG_T_MIDDLE',name,len(P.c),min(P.c.values()))


def solve3(rows):
    A=[[F(v) for v in m]+[F(d)] for m,d in rows]
    for i in range(3):
        p=next((j for j in range(i,3) if A[j][i]),None)
        if p is None:return None
        A[i],A[p]=A[p],A[i];v=A[i][i];A[i]=[x/v for x in A[i]]
        for j in range(3):
            if i!=j:
                v=A[j][i];A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return tuple(A[i][-1] for i in range(3))


def low_b_certificates():
    # Closed polytope b in [1,2], a>=2, c>=b, 2a>=b+c, a+b+c<=8.
    ineq=[((0,1,0),1),((0,-1,0),-2),((1,0,0),2),((0,-1,1),0),((2,-1,-1),0),((-1,-1,-1),-8)]
    V=sorted(set(v for rows in combinations(ineq,3) if (v:=solve3(rows)) is not None
                 and all(sum(x*y for x,y in zip(v,m))>=d for m,d in ineq)))
    assert V==[(F(2),F(1),F(1)),(F(2),F(1),F(3)),(F(2),F(2),F(2)),
               (F(8,3),F(1),F(13,3)),(F(8,3),F(2),F(10,3)),
               (F(4),F(2),F(2)),(F(6),F(1),F(1))]
    seen=set();leaves=nodes=maxdepth=0
    def check(W,depth=0):
        nonlocal leaves,nodes,maxdepth
        key=tuple(sorted(W))
        if key in seen:return
        seen.add(key);nodes+=1;maxdepth=max(maxdepth,depth)
        p=tuple(map(var,range(4)));H=sum(p)
        a,b,c=[sum(v[j]*x for v,x in zip(W,p)) for j in range(3)]
        T=a*b-H*(a+b)
        (A1,B1,C1),(AU,BU,CU)=quadratics(a,b,c,H)
        E=A1*T*T+B1*T+C1-F(1,8)*a*b*c*H**3
        assert (AU*T*T+BU*T+CU-A1*T*T-B1*T-C1).c=={}
        ps=[E,B1*T+2*C1,BU*T+2*CU]
        if all(all(sum(m)==6 and v>=0 for m,v in P.c.items()) for P in ps):
            leaves+=1;return
        assert depth<14,(W,depth)
        i,j=max(combinations(range(4),2),key=lambda ij:sum((W[ij[0]][k]-W[ij[1]][k])**2 for k in range(3)))
        m=tuple((x+y)/2 for x,y in zip(W[i],W[j]))
        for k in (i,j):
            Z=list(W);Z[k]=m;check(tuple(Z),depth+1)
    for W in combinations(V,4):check(W)
    assert (nodes,leaves,maxdepth)==(393,212,7)
    print('LOW_B_COVER',len(V),nodes,leaves,maxdepth)


def mm(A,B):
    bt=list(zip(*B));return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in A]


def inner(A,B):return sum(x*y for row,r2 in zip(A,B) for x,y in zip(row,r2))


def sym(A,B):return [[F(x+y,2) for x,y in zip(r,s)] for r,s in zip(mm(A,B),mm(B,A))]


def fixture(quotient,s,seed,clebsch=False):
    k=len(quotient);n=k*s;rng=Random(seed)
    D=[[None]*n for _ in range(n)]
    K=[[int(i//s==j//s) for j in range(n)] for i in range(n)]
    A=[[int(quotient[i//s][j//s]) for j in range(n)] for i in range(n)]
    B=[[0]*n for _ in range(n)];C=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if K[i][j]:color=rng.randrange(3)
            elif A[i][j]:color=0
            else:
                color=(1 if (i//s)^(j//s) in {3,5,7,10,11} else 2) if clebsch else rng.randrange(1,3)
                (B if color==1 else C)[i][j]=(B if color==1 else C)[j][i]=1
            D[i][j]=D[j][i]=color
    a=sum(A[0]);dsB=list(map(sum,B));dsC=list(map(sum,C));b=F(sum(dsB),n);c=F(sum(dsC),n)
    if not b or not c:return False
    assert all(sum(row)==a for row in A) and a+b+c==n-s
    V=sum((d-b)**2 for d in dsB)/n
    AA,BB,CC=mm(A,A),mm(B,B),mm(C,C);AB=sym(A,B);AC=sym(A,C);BC=sym(B,C)
    mu={AA[i][j] for i in range(n) for j in range(n) if not K[i][j] and not A[i][j]};assert len(mu)==1;mu=mu.pop()
    nuB=F(inner(K,BB),n*s);nuC=F(inner(K,CC),n*s);L=F(inner(K,BC),n*s)
    assert nuB+L==b and nuC+L==c and 0<=L<=(b*c-V)/(b+c)
    T=F(inner(C,AB),n);xp=F(inner(A,BB),n*a);z=F(inner(A,CC),n*a)
    y=F(inner(C,BB),n*c);yp=F(inner(B,CC),n*b)
    assert b*mu+a*xp+T==a*b and c*mu+a*z+T==a*c
    assert c*y+b*yp+T+s*L==b*c-V
    E=(1/b+1/c)*T*T+T*(-a-s+mu-(b+c)*mu/a)+b*c*mu-b*c*mu*mu/a
    projAB2=n*(b*b*mu*mu/a+a*a*xp*xp/b+T*T/c)
    assert inner(AA,BB)-projAB2==n*(-E+mu*V-s*(a-mu)*L)>=0
    full=[[[int(D[i][j]==color) for j in range(n)] for i in range(n)] for color in range(3)]
    squares=[mm(M,M) for M in full]
    m=min(squares[color][i][j] for i in range(n) for j in range(i+1,n) for color in range(3) if D[i][j]!=color)
    iB=F(inner(C,squares[1])-inner(C,BB),n)
    iC=F(inner(B,squares[2])-inner(B,CC),n)
    assert 0<=iB+iC<=2*s*L
    assert V<=b*c-m*(b+c)-T+s*L
    if clebsch:assert m==2*s and V==L==E==0
    return True


def matrix_regression():
    graphs=[[[int((i-j)%5 in (1,4)) for j in range(5)] for i in range(5)],
            [[int((i-j)%13 in {1,3,4,9,10,12}) for j in range(13)] for i in range(13)],
            [[int(i!=j and (i//3==j//3 or i%3==j%3)) for j in range(9)] for i in range(9)],
            [[int(i^j in {1,2,4,8,15}) for j in range(16)] for i in range(16)]]
    count=0
    for Q in graphs:
        for s in (1,2,3):
            for seed in range(3):count+=fixture(Q,s,seed)
    for s in (1,2,3):assert fixture(graphs[-1],s,57,clebsch=True);count+=1
    assert count==39
    print('MATRIX_FIXTURES',count)


if __name__=='__main__':
    large_degree_certificates()
    low_b_certificates()
    matrix_regression()
