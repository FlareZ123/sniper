"""Exact scalar and local-support checks for the edge-forced pole lemma."""
from fractions import Fraction as F
from itertools import combinations

def val(x,p):
    if not x: return float('inf')
    a,b=x.numerator,x.denominator; v=0
    while a%p==0: a//=p; v+=1
    while b%p==0: b//=p; v-=1
    return v

def red(x,p):
    assert val(x,p)>=0
    return x.numerator*pow(x.denominator,-1,p)%p

def params(s,k,l,nL,nH,a,b):
    N=[nL,nH]; n=[[k-a,a],[b,l-b]];q=[F(1,k+1),F(1,l+1)];t=F(1,s)
    h=2*t/(F(k*nL+l*nH,s)+2)
    c=[[1/(1-x-y) for y in q] for x in q];cs=[1/(1-t-x) for x in q]
    B=[cs[i]+sum(n[i][j]*c[i][j] for j in range(2)) for i in range(2)]
    D=[(1-t-x)*(x+t-h) for x in q];U=[(1-2*t)*(t-h/2)+(x-t)**2 for x in q]
    m00=cs[0]+a*c[0][1];m11=cs[1]+b*c[0][1];det=m00*m11-a*b*c[0][1]**2
    QHH=m00/det
    return B,c,D,U,QHH,nL,nH-1-n[1][1]

def rank(M,p,n):
    M=[list(row) for row in M];i=0
    for j in range(n):
        r=next((k for k in range(i,len(M)) if M[k][j]%p),None)
        if r is None:continue
        M[i],M[r]=M[r],M[i];M[i]=[x*pow(M[i][j]%p,-1,p)%p for x in M[i]]
        for k in range(i+1,len(M)):
            v=M[k][j]%p;M[k]=[(x-v*y)%p for x,y in zip(M[k],M[i])]
        i+=1
    return i

profiles=[((40,19,24,18,22,11,9),37,0,6),((40,19,23,22,18,9,11),37,1,5),((30,9,13,18,12,4,6),13,6,4)]
for prof,p,beta,d in profiles:
    B,c,D,U,QHH,nL,m=params(*prof)
    assert val(B[0],p)==-1 and val(B[1],p)>=0
    assert all(val(c[i][j],p)==0 for i in range(2) for j in range(2))
    assert val(U[0],p)==0 and min(val(D[1],p),val(U[1],p),val(QHH,p))>=0
    assert red(-(B[1]+c[1][1])/c[1][1],p)==beta and m==d
    print(prof,'prime',p,'beta',beta,'support bound',d)

count=0
for n in range(1,5):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        A=[[0]*n for _ in range(n)]
        for i in range(n): A[i][i]=-6
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:A[i][j]=A[j][i]=1
        assert rank(A+[[1]*n],13,n)==n
        count+=1
assert count==75
print('all',count,'augmented matrices have full column rank')
