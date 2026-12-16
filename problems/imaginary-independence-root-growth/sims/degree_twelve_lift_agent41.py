"""Exact degree-twelve lower witness and all-rank lift diagnostic, stdlib only."""
from fractions import Fraction as F
from math import comb
from collections import Counter

L=F(268)
T=F(1207,500)
Y=F(31,4)
Z=F(33,10)

def elementary(weights):
    p=[F(1)]+[F(0)]*len(weights)
    for w in weights:
        for j in range(len(weights),0,-1):
            p[j]+=w*p[j-1]
    return p

def counts(components,cap=12):
    p=[F(1)]+[F(0)]*cap
    for ws in components:
        es=elementary(ws)
        for j in range(1,len(es)):
            p[j]+=es[j]
    return p

def weighted(eta):
    components=[[F(1)]*9,[T]*6]
    D=counts(components)
    R=[F(0)]*13
    for j in range(2,10): R[j]=comb(10,j+1)*eta**j
    S6,S7,S8,S9=(D[j]+R[j] for j in range(6,10))
    q=S9/S8
    C=(S7-q*S6)/(L-q)
    U=S8/C; V=S9/C; B=(S6-C)/U
    X=(D[5]+R[5]-(L-q)*B)/q-D[4]-R[4]
    components.append([Y,Y,Y,X/Y**3])
    D=counts(components)
    A=(D[4]+R[4]-B)/U
    z3=(L*A+V-D[3]-R[3])/Z**2
    components.append([Z,Z,z3])
    D=counts(components)
    e=A+U-D[2]-R[2]
    components.append([F(1),e])
    D=counts(components)
    assert min(A,B,C,U,V,X,z3,e)>0
    assert D[1]+44*eta<L
    expected=[None,None,A+U,L*A+V,B+U*A,L*B+V*A,C+U*B,L*C+V*B,U*C,V*C]
    assert all(D[j]+R[j]==expected[j] for j in range(2,10))
    return components,(A,B,C,U,V),D[1],R

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return r

def iroot(n,r):
    if n<2:return n
    lo=0;hi=1<<((n.bit_length()+r-1)//r)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**r<=n:lo=m
        else:hi=m
    return hi if hi**r<=n else lo

def integer_lift(n,eta):
    comp,(A,B,C,U,V),_,_=weighted(eta)
    k=n*L.denominator//L.numerator
    floor=lambda x:x.numerator//x.denominator
    target=mul([1,0,floor(A*k**2),0,floor(B*k**4),0,floor(C*k**6),0,1],
               [1,n,floor(U*k**2),floor(V*k**3),k])
    cur=list(map(int,counts([[floor(w*k) for w in ws] for ws in comp])))
    blocks=Counter()
    for j in range(12,1,-1):
        residual=target[j]-cur[j]
        assert residual>=0,(j,residual)
        while residual:
            a=iroot(residual,j)
            assert a**j<=residual<(a+1)**j
            blocks[j]+=1
            for i in range(1,j+1):cur[i]+=comb(j,i)*a**i
            residual=target[j]-cur[j]
    assert cur[1]<=n
    cur[1]=n
    assert cur==target
    top=target[0] # constant term is 1
    aa=floor(A*k**2);bb=floor(B*k**4);cc=floor(C*k**6)
    def f(t):return 1+aa*t+bb*t*t+cc*t**3+t**4
    assert f(-cc*F(1001,1000))>0>f(-cc*F(999,1000))
    print('PASS n=10^%d blocks=%d by_rank=%s'%(len(str(n))-1,sum(blocks.values()),dict(sorted(blocks.items()))))

if __name__=='__main__':
    comp,coeff,mass,_=weighted(F(0))
    obj=coeff[2]/L**6
    assert obj==F(657970557937271951,13958090202205376000000000000000000)
    assert obj>F(686,10**11)**2>F(6,10**9)**2
    print('exact squared lower',obj,'mass',float(mass))
    for p in (40,60,90):integer_lift(10**p,F(1,1000))
