"""Exact arithmetic for A141's boundary transfer and prefactor enclosure.

No floating-point number enters an assertion. Analytic review proves the
profile enclosures, transfer majorant and prefix expansion; finite checks
verify their numerical parameters and independent small regressions.
"""
from fractions import Fraction as Q
from math import factorial, isqrt
from itertools import product
from collections import defaultdict

# 1. Enclose the actual fixed-point profiles using monotone step envelopes.
# Inputs: A85/A108 coarse bounds, A108's rigorous C* bracket.
N = 1024
scale = 10**8
p0 = Q(618033988749894848, 10**18)
p1 = p0 + Q(1, 10**18)
assert p0*p0+p0 < 1 < p1*p1+p1
q0,q1 = 1-p1,1-p0
C0,C1 = Q(6188000,10**7),Q(6188003,10**7)
lam0,lam1 = Q(382,1000),Q(410,1000)
assert 4*lam0**2*Q(522179,800000) < C0**2

def elo(x):
    assert 0 <= x <= 1
    term=s=Q(1)
    for i in range(1,11):
        term=term*x/i
        s+=term
    return s

def eup(x):
    return elo(x)+x**11/Q(factorial(11))/(1-x/12)

def rd(x,up):
    a=x.numerator*scale
    d=x.denominator
    return Q((a+d-1)//d if up else a//d,scale)

def logistic(p,x,up):
    e=eup(x) if up else elo(x)
    return rd(p*e/(1-p+p*e),up)

def enc(l0,l1,n,steps=6):
    ulo=[rd(q0,False)]*n
    uhi=[Q(468,1000)]*n
    vlo=[rd(p0,False)]*(n//2)
    vhi=[Q(688,1000)]*(n//2)
    def aw(u,v):
        b=[Q(1)]*(n//2)+v
        A=[Q(0)]*(n+1)
        w=[Q(1)]
        for i in range(n-1,-1,-1):
            A[i]=A[i+1]+b[i]/n
        for x in u:
            w.append(w[-1]+(x-1)/n)
        return b,A,w
    for _ in range(steps):
        b0,A0,w0=aw(ulo,vlo)
        b1,A1,w1=aw(uhi,vhi)
        ulo=[max(ulo[i],logistic(q0,l0*A0[i+1],False)) for i in range(n)]
        uhi=[min(uhi[i],logistic(q1,l1*A1[i],True)) for i in range(n)]
        vlo=[max(vlo[i-n//2],logistic(p0,l0*w0[i+1],False)) for i in range(n//2,n)]
        vhi=[min(vhi[i-n//2],logistic(p1,l1*w1[i],True)) for i in range(n//2,n)]
        assert all(a<=b for a,b in zip(ulo,uhi))
        assert all(a<=b for a,b in zip(vlo,vhi))
    b0,A0,w0=aw(ulo,vlo)
    b1,A1,w1=aw(uhi,vhi)
    F0=sum(b0[i]*(w0[i]+w0[i+1])/(2*n) for i in range(n))
    F1=sum(b1[i]*(w1[i]+w1[i+1])/(2*n) for i in range(n))
    U0,U1=sum(ulo)/n,sum(uhi)/n
    P0=sum(a*b for a,b in zip(ulo,b0))/n
    P1=sum(a*b for a,b in zip(uhi,b1))/n
    x0=logistic(q0,l0*A0[0],False)
    x1=logistic(q1,l1*A1[0],True)
    y0=logistic(p0,l0*w0[n//2],False)
    y1=logistic(p1,l1*w1[n//2],True)
    zm0,zm1=elo(l0*P0),eup(l1*P1)
    zn0=1+p0*(elo(l0*U0)-1)
    zn1=1+p1*(eup(l1*U1)-1)
    return F0,F1,x0,x1,y0,y1,zm0,zm1,zn0,zn1

def sqrt_floor(x,sc):
    return isqrt(x.numerator*sc*sc//x.denominator)

for i in range(4):
    result=enc(lam0,lam1,N)
    F0,F1=result[:2]
    lam0=max(lam0,Q(sqrt_floor(C0*C0/(4*F1),scale),scale))
    lam1=min(lam1,Q(sqrt_floor(C1*C1/(4*F0),scale)+1,scale))
    assert lam0<lam1
F0,F1,x0,x1,y0,y1,zm0,zm1,zn0,zn1=result
assert Q(39244,100000)<lam0<lam1<Q(39247,100000)
lo=(4616,6180,6820,11480,11100)
hi=(4617,6181,6821,11481,11101)
for a,b,L,H in zip((x0,p0,y0,zm0,zn0),(x1,p1,y1,zm1,zn1),lo,hi):
    assert Q(L,10000)<a<=b<Q(H,10000)
print("EXACT PROFILE ENCLOSURE PASS",lo,hi,"lambda",lam0,lam1)

# 2. First occupied X index: reflection chains and a positive transfer.
u,p,v,m,n=map(lambda z:Q(z,10000),hi)
umin=Q(lo[0],10000)
P=1-umin
cells=list(product((0,1),repeat=2)) # entries indicate ZERO, not occupancy

def prob(s):
    x,y=s
    return (u if x else 1-u)*(v if y else 1-v)

def w(s):
    x,y=s
    return m**x*n**(x*y)

def r(prev,cur):
    x,y=cur
    z,t=prev
    return m**(x*z)*n**(x*y*t)

def ok(s,t,ty):
    x,y=s
    z,b=t
    return bool((x or z) if ty=="X" else (x or b) and (z or y))

W=sum(prob(s)*w(s) for s in cells)
A=sum(prob(s)*w(s) for s in cells if s[0])
Ecross=prob((1,1))*w((1,1))
assert W==1-u+A
certs={}
for ty,rho,K in [("X",Q(929,1000),Q(4)),("V",Q(908,1000),Q(245,100))]:
    states=[(s,t) for s,t in product(cells,repeat=2) if ok(s,t,ty)]
    pi=lambda s:prob(s[0])*prob(s[1])
    a=[pi(s)*w(s[0]) for s in states]
    b=[w(s[1]) for s in states]
    T=[[pi(t)*r(s[0],t[0])*r(t[1],s[1]) for t in states] for s in states]
    mv=lambda b:[sum(x*y for x,y in zip(row,b)) for row in T]
    dot=lambda a,b:sum(x*y for x,y in zip(a,b))
    D=dot(a,b)
    Tb=mv(b)
    T2b=mv(Tb)
    sig=rho*rho
    assert len(states)==(12 if ty=="X" else 9)
    assert D>sig>0
    assert dot(a,Tb)<=sig*D
    assert all(x<=sig*y for x,y in zip(T2b,Tb))
    # Independent literal path check: all allowable 2- and 3-pair chains.
    for L,vec in [(2,Tb),(3,T2b)]:
        literal=Q(0)
        for word in product(states,repeat=L):
            term=w(word[0][0])*w(word[-1][1])
            for s in word:
                term*=pi(s)
            for s,t in zip(word,word[1:]):
                term*=r(s[0],t[0])*r(t[1],s[1])
            literal+=term
        assert literal==dot(a,vec)
    R=A*W*D/sig**2
    assert A*W<=sig and R<1
    end,mid,z=(A,A,m) if ty=="X" else (Ecross,W-prob((0,0)),n)
    C=end*(1+P*W*D/(sig**2*(1-R)))
    factor=max(1+mid,mid/rho+rho)
    cutoff=(1-1/z)*C*factor/(1-sig)
    assert cutoff<K
    certs[ty]=rho,K
    print("REFLECTION CHAIN EXACT PASS",ty,len(states),"all row inequalities", "cutoff <",K)

# 3. Exact prefix expectation by positive inclusion expansion.
# Each (X prefix, selected candidate cross-missing subset) gives one leaf,
# so there are exactly 3^H leaves rather than 4^H pairs of bit arrays.
def table(H):
    mask=(1<<(H+1))-2
    C=defaultdict(int)
    odd=sum(1<<j for j in range(1,H+1,2))
    for X in range(1<<H):
        x=(X<<1)|1
        occupied=[j for j in range(H+1) if x>>j&1]
        sums=0
        for j in occupied:
            sums|=x<<j
        m=(mask&~sums).bit_count()
        a=H-X.bit_count()
        needs=[]
        for h in range(1,H+1):
            if x>>h&1:
                continue
            needs.append(sum(1<<(h-j) for j in occupied if j<h))
        def visit(i,k,U):
            if i==len(needs):
                b=(U&odd).bit_count()
                c=U.bit_count()-b
                C[a,m,k,b,c]+=1
            else:
                visit(i+1,k,U)
                visit(i+1,k+1,U|needs[i])
        visit(0,0,0)
    assert sum(C.values())==3**H
    return C

def eval_table(C,H,params,ep):
    u,p,v,zm,zn=params
    ans=0
    d=10000
    for (a,m,k,b,c),cnt in C.items():
        if ep:
            b,c=c,b
        ans+=cnt*u**a*(d-u)**(H-a)*zm**m*d**(H-m)*(zn-d)**k*v**b*p**c*d**(2*H-k-b-c)
    return Q(ans,d**(4*H))

# Check the expansion against literal missing-sum definitions, both parities.
def literal(H,params,ep):
    u,p,v,zm,zn=map(lambda z:Q(z,10000),params)
    ans=Q(0)
    for X,V in product(range(1<<H),repeat=2):
        X=[1]+[(X>>j)&1 for j in range(H)]
        V=[1]+[(V>>j)&1 for j in range(H)]
        M=sum(not any(X[i] and X[h-i] for i in range(h+1)) for h in range(1,H+1))
        N=sum(not any(X[i] and V[h-i] for i in range(h+1)) for h in range(1,H+1))
        weight=zm**M*zn**N
        for j in range(1,H+1):
            z=v if j%2==1-ep else p
            weight*=(1-u if X[j] else u)*(1-z if V[j] else z)
        ans+=weight
    return ans
for H in range(1,5):
    C=table(H)
    for ep in range(2):
        for par in (lo,hi):
            assert eval_table(C,H,par,ep)==literal(H,par,ep)
H=14
C=table(H)
assert len(C)==14930
for ep in range(2):
    L=eval_table(C,H,lo,ep)
    U=eval_table(C,H,hi,ep)
    assert Q(175,100)<L<=U<Q(177,100)
    tail=sum(K*rho**H for rho,K in certs.values())
    assert U+tail<Q(384,100)
    print("PREFIX EXACT PASS",ep,"1.75 < L_14 < 1.77; full L < 3.84")
print("ALL EXACT A141 CERTIFICATES PASS",3**H,"prefix leaves",len(C),"classes")
