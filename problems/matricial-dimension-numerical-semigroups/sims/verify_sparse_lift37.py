#!/usr/bin/env python3
"""Exact standard-library replay of the squarefree certificate and lift criterion."""
from math import gcd

def trim(a):
    a=list(a)
    while a and a[-1]==0:a.pop()
    return a

def add(a,b,m=None):
    c=[(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
    return trim([v%m for v in c] if m else c)

def scl(a,s,m=None):return trim([x*s%m if m else x*s for x in a])
def mul(a,b,m=None):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim([v%m for v in c] if m else c)

def mon(i,c):return [0]*i+[c] if c else []

def divmodp(a,b,m):
    a=trim([x%m for x in a]);b=trim([x%m for x in b]);assert b
    q=[0]*max(0,len(a)-len(b)+1);iv=pow(b[-1],-1,m)
    while len(a)>=len(b):
        j=len(a)-len(b);c=a[-1]*iv%m;q[j]=c
        a=add(a,scl([0]*j+b,-c,m),m)
    return trim(q),a

def rem(a,r,p):return divmodp(a,r,p)[1]
def mulr(a,b,r,p):return rem(mul(a,b,p),r,p)
def powr(a,n,r,p):
    y=[1]
    while n:
        if n&1:y=mulr(y,a,r,p)
        a=mulr(a,a,r,p);n//=2
    return y

def invr(a,r,p):
    u,v=trim([x%p for x in r]),rem(a,r,p);s,t=[],[1]
    while v:
        q,w=divmodp(u,v,p);u,v=v,w;s,t=t,add(s,scl(mul(q,t,p),-1,p),p)
    assert len(u)==1 and u[0]
    return rem(scl(s,pow(u[0],-1,p),p),r,p)

def derivative(a):return trim([i*a[i] for i in range(1,len(a))])
def vec(a,k):return [a[i] if i<len(a) else 0 for i in range(k)]

def solve(cols,target,p):
    """Return particular solution and kernel basis, or None, over F_p."""
    n=len(cols);m=len(target);a=[[c[i]%p for c in cols]+[target[i]%p] for i in range(m)];piv=[];r=0
    for j in range(n):
        i=next((i for i in range(r,m) if a[i][j]),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r];z=pow(a[r][j],-1,p);a[r]=[x*z%p for x in a[r]]
        for i in range(m):
            if i!=r and a[i][j]:
                z=a[i][j];a[i]=[(x-z*y)%p for x,y in zip(a[i],a[r])]
        piv.append(j);r+=1
    if any(not any(row[:-1]) and row[-1] for row in a):return None
    u=[0]*n
    for i,j in enumerate(piv):u[j]=a[i][-1]
    basis=[]
    for j in range(n):
        if j in piv:continue
        z=[0]*n;z[j]=1
        for i,k in enumerate(piv):z[k]=-a[i][j]%p
        basis.append(z)
    return u,basis

def certificate():
    D=[1,-2,1];F=list(range(1,40));G=[32*(i+1)-39*max(i-6,0) for i in range(38)];H=list(range(33,40))
    assert mul(D,F)==add(add([1],mon(39,-40)),mon(40,39))
    assert mul(D,G)==add(add([32],mon(7,-39)),mon(39,7))
    assert add(scl(F,7),mul([40,-39],G))==scl(H,39)
    Q=[];r=G[:]
    for j in reversed(range(32)):
        c=r[j+6] if j+6<len(r) else 0
        Q=add(scl(Q,39),mon(j,c));r=add(scl(r,39),scl([0]*j+H,-c))
    assert len(r)<=6 and all(x%32==0 for x in r)
    M=[x//32 for x in r];assert scl(G,39**32)==add(mul(Q,H),scl(M,32))
    A=[-398860101315417964649812845856537174405045860115738520780147537544954316227358710707090277184876,314431031910815449465649730496048934045770934282176422225661750411883892708396400000614819803805,212617067793921266257750976650129554725818916494671056252330011255996273705893199201733160513690,161194983710775061548747025182105742439410181223635004714642772538507038174797929429427298952832]
    B=[91369932510856490622242534382998615901339957760,87174828458069945483946224183308597198080853920,83159107837587152649371339991570981439889151120,-146081889940774817123065067641714768392606362175,488884775939134296898504515613571559324133873728]
    L=add(mul(A,H),mul(B,M));assert len(L)==2
    assert -48477539731416868431040191228266582111465256*L[0]+154104657498890085882253471384276957657240379*L[1]==7*39**32
    return L

def polynomials(a,b,e):return add(add([1],mon(39,-a)),mon(40,-b)),add(add([1],mon(7,1)),mon(39,e))

def lift_test(p,h,a,b,e,R):
    """Return compatible parameter affine space, and reconstruction closure.
    R is monic, degree >=4, dividing the sparse P,N mod p**h. The closure
    reconstructs the unique lifted R for a supplied compatible increment."""
    assert R[-1]==1 and len(R)>=5 and b%p
    z=p**h;m=z*p;k=len(R)-1;r=[x%p for x in R];P,N=polynomials(a,b,e)
    qp,rp=divmodp(P,R,m);qn,rn=divmodp(N,R,m)
    assert all(x%z==0 for x in rp+rn)
    rp=[x//z for x in rp];rn=[x//z for x in rn];dp=rem(derivative(P),r,p);dn=rem(derivative(N),r,p)
    invx38=invr(powr([0,1],38,r,p),r,p)
    T=mulr(mulr([a,b],invx38,r,p),add(mulr(dn,rp,r,p),scl(mulr(dp,rn,r,p),-1,p),p),r,p)
    L=[32*e-7*a,-7*b];J=[-39*a,-40*b]
    cols=[vec(rem(q,r,p),k) for q in (L,[0]+L,J)]
    sol=solve(cols,vec(T,k),p)
    if p!=7 and (7*a-1280*e)%p:
        assert (sol is not None)==(len(T)<=3)
        if sol:assert not sol[1]
    if sol is None:return None
    qp=rem(qp,r,p);qn=rem(qn,r,p);x39=powr([0,1],39,r,p);x40=mulr(x39,[0,1],r,p)
    def reconstruct(inc):
        da,db,de=inc
        U=add(add(rp,scl(x39,-da,p),p),scl(x40,-db,p),p)
        V=add(rn,scl(x39,de,p),p)
        colsD=[vec(mulr(mon(i,1),qp,r,p),k)+vec(mulr(mon(i,1),qn,r,p),k) for i in range(k)]
        ds=solve(colsD,vec(U,k)+vec(V,k),p);assert ds is not None and not ds[1]
        D=ds[0];aa=(a+z*da)%m;bb=(b+z*db)%m;ee=(e+z*de)%m;RR=[(R[i]+z*D[i])%m for i in range(k)]+[1]
        P1,N1=polynomials(aa,bb,ee)
        assert not rem(P1,RR,m) and not rem(N1,RR,m)
        return aa,bb,ee,RR
    return sol,reconstruct

if __name__=='__main__':
    certificate()
    # Known prior p=41 branch is included only as a regression of the new general test.
    R=[23,20,4,36,1]
    assert lift_test(41,1,0,1,8,R) is None
    print('Exact integer squarefree certificate and known first-order regression: PASS')
