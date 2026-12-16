#!/usr/bin/env python3
"""Exact diagnostics for girth-transfer-agent70.md; standard library only."""
from fractions import Fraction as F
from itertools import product

def groups():
    for mod in [(4,), (2,2), (5,), (6,), (8,), (4,2), (2,2,2), (9,), (3,3)]:
        H=list(product(*(range(m) for m in mod)))
        def add(a,b): return tuple((x+y)%m for x,y,m in zip(a,b,mod))
        yield mod,H,add

def mm(A,B):
    n=len(A); C=[[0]*n for _ in range(n)]
    for i,row in enumerate(A):
        for k,a in enumerate(row):
            if a:
                for j,b in enumerate(B[k]):
                    if b: C[i][j]+=a*b
    return C

def scale(A,a): return [[a*x for x in row] for row in A]
def plus(A,B): return [[x+y for x,y in zip(r,s)] for r,s in zip(A,B)]
def minus(A,B): return plus(A,scale(B,-1))
def ident(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def iszero(A): return all(x==0 for r in A for x in r)

def pw(A,k):
    B=ident(len(A))
    while k:
        if k&1: B=mm(B,A)
        k//=2
        if k: A=mm(A,A)
    return B

def mv(A,v): return [sum(x*y for x,y in zip(row,v)) for row in A]

def interp(xs,x):
    return [prod(F(x-y,z-y) for y in xs if y!=z) for z in xs]

def prod(xs):
    ans=F(1)
    for x in xs: ans*=x
    return ans

def projection_weights(R,s):
    # x^s times a quadratic, agreeing with 1 on R^2,-R,1
    xs=(R*R,-R,1)
    result=[F(0)]*3
    for i,x in enumerate(xs):
        y,z=[t for t in xs if t!=x]
        f=F(1,x**s*(x-y)*(x-z))
        for k,c in enumerate((y*z,-y-z,1)): result[k]+=f*c
    return result

def test_group(mod,H,add):
    zero=H[0]; S=H[1:]; Q=len(S); R=Q-1
    states=[(a,b) for a in S for b in H]; n=len(states)
    I=ident(n)
    E=[[int(a==c and b!=d) for c,d in states] for a,b in states]
    A=[[int(b!=zero and c==b and d==a) for c,d in states] for a,b in states]
    J=[[int(add(a,b)==add(c,d)) for c,d in states] for a,b in states]
    T=mm(A,E); Fop=mm(J,E); T2=mm(T,T)
    C=[[((R if b==zero else -1) if c==a and d==zero else 0) for c,d in states] for a,b in states]
    P=minus(scale(I,R),C)
    assert mm(C,C)==scale(C,R)
    assert iszero(mm(T,C)) and iszero(mm(C,T))
    # T^2 spectral polynomial on image of P.
    pol=mm(mm(minus(T2,scale(I,R*R)),plus(T2,scale(I,R))),minus(T2,I))
    assert iszero(mm(pol,P))
    # D is scaled by R^3; its two eigenvalues by the same factor.
    D=mm(mm(mm(mm(C,Fop),P),Fop),C)
    alpha=R*Q*Q*(R-1); gamma=-R*Q*Q*(R*R+1)
    assert iszero(plus(scale(minus(mm(D,D),scale(D,alpha+gamma)),R),scale(C,alpha*gamma)))
    # Independent boundary formula, column by column.
    for j,(a,b) in enumerate(states):
        for i,(c,d) in enumerate(states):
            if b==zero and d==zero:
                assert D[i][j]==R*Q*Q*((R-1)*int(c==a)-R)
            if b!=zero: assert D[i][j]==0
    for s in (1,2,5,13):
        coeff=projection_weights(R,s)
        for x in (R*R,-R,1): assert sum(c*x**(s+i) for i,c in enumerate(coeff))==1
        if s<=2:
            proj=[[F(0)]*n for _ in range(n)]
            for i,c in enumerate(coeff): proj=plus(proj,scale(pw(T2,s+i),c))
            assert scale(proj,R)==P
    # Verify optional degree-nine annihilator of (A+J)E.
    B=plus(A,J); U=mm(B,E)
    # p4(t)=t^4+(Q+1)t^3+Q*t^2+(Q^2-2)t+Q
    # p3(t)=t^3+(2-Q^2)t^2+(2-Q^3-2Q^2-Q)t-Q(Q+1)
    def poly(coeff):
        V=scale(I,0)
        for c in reversed(coeff): V=plus(mm(V,U),scale(I,c))
        return V
    assert iszero(mm(mm(poly([Q,Q*Q-2,Q,Q+1,1]),poly([-Q*(Q+1),2-Q**3-2*Q*Q-Q,2-Q*Q,1])),minus(mm(U,U),I)))
    # Cap formula: exact finite-state walk, compared with direct enumeration below.
    def cap(nwalk):
        a=(R**(nwalk+1)+(-1)**nwalk)//Q
        b=(R**nwalk-(-1)**nwalk)//Q
        out=[]
        for x,t in states:
            U=add(x,t); m0=R+int(t==zero); m1=2*int(U!=zero); m2=int(add(x,U)==zero)
            got=0
            for y,z in product(S,repeat=2):
                if add(y,z)!=t: continue
                def ways(y):
                    forbidden=add(x,y)
                    return R**nwalk if forbidden==zero else R**nwalk-(R**nwalk-(-1)**nwalk)//Q
                got+=ways(y)*ways(z)
            assert got==a*a*m0+a*b*m1+b*b*m2
            out.append(got)
        return a,b,out
    caps=[cap(nw) for nw in (2,4,6)]
    ratios=[F(b,a) for a,b,v in caps]; coeff=interp(ratios,0)
    M0=[sum(c*F(v[i],a*a) for c,(a,b,v) in zip(coeff,caps)) for i in range(n)]
    assert M0==[R+int(b==zero) for a,b in states]
    AM0=mv(T,M0)
    assert AM0==[(Q*R+1)*int(b!=zero) for a,b in states]
    assert [(m-F(R,Q*R+1)*v)/Q for m,v in zip(M0,AM0)]==[int(b==zero) for a,b in states]
    # Literal cycle of length six with fixed incoming edge at vertex 0.
    literal=0
    if Q<=4:
        got={st:0 for st in states}
        for a in S:
            for ts in product(S,repeat=6):
                s=add(ts[0],ts[-1]); weights=[add(a,s)]+[add(ts[i-1],ts[i]) for i in range(1,6)]
                if all(weights[i]!=weights[(i+1)%6] for i in range(6)): got[a,s]+=1
                literal+=1
        assert [got[st] for st in states]==caps[0][2]
    print(mod,'states',n,'literal cap cases',literal,'PASS')
    return n,literal

if __name__=='__main__':
    r=[test_group(*g) for g in groups()]
    print('PASS',len(r),'groups;',sum(x for x,y in r),'states;',sum(y for x,y in r),'literal cap labellings')
