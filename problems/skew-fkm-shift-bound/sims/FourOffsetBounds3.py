"""Sparse exact all-parameter certificates for the four-offset ribbon.
Uses the standard-library sparse Poly/cleared implementation in ThreeOffsetBounds3.py.
"""
from ThreeOffsetBounds3 import Poly,term,cleared,scale
from fractions import Fraction as F
from math import comb

def qnumerators(n,p):
    return [24*n**4+24*n**3*p+144*n**3+18*n*n*p*p+108*n*n*p+264*n*n+7*n*p**3+63*n*p*p+132*n*p+144*n+p**4+14*p**3+49*p*p+36*p,
            -(50*n**3+26*n*n*p+300*n*n+8*n*p*p+99*n*p+550*n+p**3+16*p*p+85*p+300),
            35*n*n+9*n*p+175*n+p*p+21*p+210,-(10*n+p+30),1]

def recurrence_check():
    n=Poly(2)+Poly({(1,0):1});p=Poly(1)+Poly({(0,1):1});q=qnumerators(n,p)
    factors={'n0':n}; factors.update({f'n{i}':n+i for i in range(1,5)})
    rhs=[0,0,-6,11,-6,1]
    def C(i,j):return comb(i,j) if 0<=j<=i else 0
    for k in range(1,6):
        ts=[term(-rhs[k])]
        for i in range(5):
            coef=C(i,k-2)+n*C(i,k-1)+p*C(i,k)-int(k==i+2)
            ts.append(term(coef*q[i],' '.join(f'n{j}' for j in range(i,5))))
        assert not cleared(ts,factors).d,(k,cleared(ts,factors).d)
    print('PASS 5 exact triangular recurrence identities')

def expressions(r,s):
    n,p=r+s,r*s
    q=qnumerators(n,p)
    A=[0,6,11,6,1]
    B=[-r*(r+1)*(r+2),r**3-4*r-2,3*r*r+3*r-1,3*r+2,1]
    CC=[-144,-2*(s**3+12*s*s+65*s-18),-(s-6)*(s+11)*(s+1),2*(s+9)*(s+1)*(s+2),(s+1)*(s+2)*(s+3)]
    D0=r*r*s*s+7*r*r*s+18*r*r+r*s*s+11*r*s+54*r+36
    D1=-r*r*s-8*r*r+2*r*s*s+9*r*s-16*r+s*s+11*s-6
    D2=r*r-r*s+2*r+s*s+2*s+3
    D=[D0,D1-2*D0,D2-2*D1+D0,D1-2*D2,D2]
    P=[]
    for i in range(5):
        P.append([term(A[i],scalar=F(1,24)),term(-B[i],'r1 r2 r3 r4'),term(-CC[i],'s1 s2 s3 s4',F(1,6)),term(D[i],'r1 r2 r3 s1 s2 s3'),term(-q[i],' '.join([f'n{j}' for j in range(i,5)]+['s1','s2','s3']))])
    Tmean=[term((r+1)*(r+2)*(r+3)*p*p*(n-2),'rm sm nm n0 n1 n2 n3 n4')]
    factors={'rm':r-1,'sm':s-1,'nm':n-1,'n0':n}
    for i in range(1,5):factors.update({f'r{i}':r+i,f's{i}':s+i,f'n{i}':n+i})
    return P,Tmean,factors

def check(name,a,b,j,lo=None,hi=None,fixr=False,fixs=False,margin=False):
    r=Poly(a)+Poly({(1,0):1} if not fixr else 0);s=Poly(b)+Poly({(0,1):1} if not fixs else 0)
    P,T,fac=expressions(r,s);ts=P[j]
    if margin:ts=ts+T+[term(-1,'n0',F(1,2))]
    elif lo is not None:ts=ts+[term(-lo)]
    elif hi is not None:ts=scale(ts,-1)+[term(hi)]
    q=cleared(ts,fac);assert q.d and all(v>=0 for v in q.d.values()),(name,q.d)
    print(name,len(q.d),'nonzero nonnegative coefficients')

if __name__=='__main__':
    recurrence_check()
    for j in range(5):check(f'P{j} upper',1,1,j,hi=1)
    for j,den in [(1,6),(2,6),(3,12),(4,100)]:check(f'P{j} both >=2',2,2,j,lo=F(1,den))
    for a,b in [(256,1),(1,256)]:
        for j,den in [(1,8),(2,8),(3,16),(4,160)]:check(f'P{j} at {a},{b}',a,b,j,lo=F(1,den))
    for a in [1,2]:
        check(f'P0 r={a}',a,256,0,lo=F(1,24),fixr=True)
        check(f'P0 s={a}',256,a,0,lo=F(1,24),fixs=True)
    check('P0 plus Tmean margin',2,2,0,margin=True)
    print('PASS 22 exact symbolic inequalities')
