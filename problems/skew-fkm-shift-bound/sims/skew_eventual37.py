from itertools import permutations
from fractions import Fraction
from math import prod, gcd
from functools import reduce

N=6
ONE=[1]+[0]*N
ZERO=[0]*(N+1)

def linear(p,a,inv):
    if inv:
        q=[p[0]]
        for b in p[1:]: q.append(b-a*q[-1])
        return q
    return [p[0]]+[p[i]+a*p[i-1] for i in range(1,N+1)]

def signed(p,a,k,inv=False):
    if k>=0:
        for h in range(k): p=linear(p,a*h,inv)
    else:
        for h in range(k,0): p=linear(p,a*h,not inv)
    return p

def mul(p,q):
    return [sum(p[j]*q[i-j] for j in range(i+1)) for i in range(N+1)]

def det4(A,mul,add,zero,one):
    ans=zero
    for p in permutations(range(4)):
        term=one
        for i,j in enumerate(p): term=mul(term,A[i][j])
        sign=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
        ans=add(ans,term,sign)
    return ans

def J(d,w):
    return 2*d**3*(d*d-1)+(15*d**4+6*d**3+3*d*d)*w+(40*d**3+8*d)*w*w+(60*d*d-12*d)*w**3+48*d*w**4+12*w**5

def bulk(d,w):
    q=[2*d,d,d,0]; s=w-1
    A=[]
    for i in range(4):
        row=[]
        for j in range(4):
            D=q[i]-q[j]; ell=i-j
            row.append(signed(signed(signed(ONE,s,D),s*w,ell,True),w,D-ell+1,True))
        A.append(row)
    return det4(A,mul,lambda p,q,sgn:[a+sgn*b for a,b in zip(p,q)],ZERO,ONE)

# Dense integer polynomial coefficients, constant-first.
def trim(p):
    while p and p[-1]==0:p.pop()
    return p

def add(p,q,sign=1):
    r=[0]*max(len(p),len(q))
    for i,a in enumerate(p):r[i]+=a
    for i,a in enumerate(q):r[i]+=sign*a
    return trim(r)

def pmul(p,q):
    if not p or not q:return []
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return trim(r)

def factors(a,b):
    p=[1]
    for k in range(a,b+1):p=pmul(p,[k,1])
    return p

def divmonic(p,q):
    p=p[:];r=[0]*max(0,len(p)-len(q)+1)
    assert q[-1]==1
    while len(p)>=len(q):
        k=len(p)-len(q);a=p[-1];r[k]=a
        for i,b in enumerate(q):p[i+k]-=a*b
        trim(p)
    assert not p
    return trim(r)

def q_direct(d):
    rows=[2*d,d+1,d,0];cols=[2*d,d,d-1,0]
    A=[[factors(c-r+1,2*d-r) for c in cols] for r in rows]
    p=det4(A,pmul,add,[],[1]);return divmonic(p,factors(0,d-1))

def peval(p,x):
    v=0
    for a in reversed(p):v=v*x+a
    return v

def q_formula(d,u):
    X=prod(u-j for j in range(d));Z=prod(u-j for j in range(2*d));P=prod(u+j for j in range(1,d+1));R=prod(u+j for j in range(d+1,2*d+1))
    a=X/P; b=Z/(P*R); c=Z/P**2;e=X**2/(P*R);lam=Fraction(d*d,1)/u
    return P*P*R*(1-2*(1+lam)*a+4*lam*a*a-b-(lam-1)*(c+e))

# Exact sign-preserving primitive pseudo-remainders: independent Sturm replay.
def primitive(p):
    p=trim(p)
    if not p:return p
    g=reduce(gcd,p,0)
    return [a//g for a in p]

def prem(p,q):
    p=p[:]
    while p and len(p)>=len(q):
        a=p[-1];b=q[-1];k=len(p)-len(q)
        p=[abs(b)*x for x in p]
        for i,v in enumerate(q):p[i+k]-=(a if b>0 else -a)*v
        p=primitive(p)
    return p

def sturm(p):
    s=[primitive(p[:]),primitive([i*a for i,a in enumerate(p) if i])]
    while s[-1]:
        r=prem(s[-2],s[-1]);s.append([-a for a in r])
    return s[:-1]

def variations(s):
    a=[1 if x>0 else -1 for x in s if x]
    return sum(x!=y for x,y in zip(a,a[1:]))

def cap_from_sturm(d):
    Q=q_direct(d);S=sturm(Q);v=variations(p[-1] for p in S)
    for c in range(2*d):
        assert peval(Q,c)>0
        if variations(peval(p,c) for p in S)==v:return c
    raise AssertionError(d)

def main():
    for d in range(13):
        for w in range(13):
            a=bulk(d,w)
            assert a[:6]==[0]*6 and 12*a[6]==w*w*J(d,w)**2,(d,w,a)
    print('PASS: 169 exact direct-product formal determinant grid checks, degree <= 12 in each variable')

    for d in range(2,31):
        Q=q_direct(d)
        assert len(Q)==3*d-4 and Q[-1]==J(d,0)**2//12
        assert Q[0]>0
        assert all(peval(Q,k)>0 for k in range(2*d+1))
        for u in [Fraction(1,3),Fraction(6,5),Fraction(d,2)+Fraction(1,7),Fraction(2*d-1)]:
            assert peval(Q,u)==q_formula(d,u),(d,u)
    print('PASS: 29 direct factorial-minor polynomials, degree/leading term and exact Schur comparisons')

    caps=[cap_from_sturm(d) for d in range(2,31)]
    assert caps==[0]*6+[2]*13+[4]*10,caps
    print('PASS: independent integer pseudo-remainder Sturm caps d=2..30')

    A7=prod(Fraction(13-j,14+j) for j in range(7))
    assert (6*7+2)*A7<1
    assert 2**(8//2)>=2*8 and 2**(10//2)>=2*10 and 2**(11//2)>=2*11
    assert Fraction(17,8)**4>18
    print('PASS: rational base inequalities for the uniform parity theorem')

if __name__ == '__main__':
    main()
