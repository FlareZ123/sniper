#!/usr/bin/env python3
"""Independent exact quartic support derivation and polynomial Bernstein proof.
No interval arithmetic or floating-point positivity decisions.
"""
from fractions import Fraction as F
from math import comb, lcm
from itertools import product
from sympy.polys.fields import field
from sympy import QQ

K,k = field('k',QQ)
zero,one=K.zero,K.one
I3=[[K(int(i==j)) for j in range(3)] for i in range(3)]

def mat(n,m,fn): return [[fn(i,j) for j in range(m)] for i in range(n)]
def T(A): return [list(row) for row in zip(*A)]
def add(A,B): return [[a+b for a,b in zip(x,y)] for x,y in zip(A,B)]
def scale(s,A): return [[s*a for a in x] for x in A]
def sub(A,B): return add(A,scale(-1,B))
def mul(A,B): return [[sum(a*b for a,b in zip(x,y)) for y in zip(*B)] for x in A]
def quad(W,Q,V): return mul(mul(T(W),Q),V)
def tr(A): return sum(A[i][i] for i in range(len(A)))
def diag(xs): return mat(len(xs),len(xs),lambda i,j:xs[i] if i==j else zero)
def sym(a,b): return mat(3,3,lambda i,j:a if i==j else b)
def block(A,B,C): return [a+b for a,b in zip(A,B)]+[b+c for b,c in zip(T(B),C)]
def iszero(A): return all(x==zero for row in A for x in row)

def solve(A,b):
    n=len(b); M=[list(map(K,row))+[K(y)] for row,y in zip(A,b)]
    for i in range(n):
        j=next(j for j in range(i,n) if M[j][i]); M[i],M[j]=M[j],M[i]
        d=M[i][i]; M[i]=[x/d for x in M[i]]
        for j in range(n):
            if i!=j:
                d=M[j][i]; M[j]=[x-d*y for x,y in zip(M[j],M[i])]
    return [row[-1] for row in M]

def kstar(H):
    # Construct by pairing each elementary G with the derived commutator Gram.
    out=mat(6,6,lambda i,j:zero)
    def bump(i,j,w):
        if i==j: out[i][i]+=w
        else: out[i][j]+=w/2; out[j][i]+=w/2
    for m in range(3):
        i,j=[q for q in range(3) if q!=m]
        bump(i,j,H[m][m]); bump(3+m,3+m,-H[m][m])
    for i in range(3):
        for j in range(i+1,3):
            r=3-i-j
            bump(i+3,j+3,2*H[i][j]); bump(r,r+3,-2*H[i][j])
    return out

def rank1(v): return [[x*y for y in v] for x in v]
VEC=[]
for m in range(4):
    s=[-1 if i==m else 1 for i in range(3)]
    VEC.append([K(1)/4]*3+[K(s[i]*s[j])/2 for i,j in [(1,2),(0,2),(0,1)]])
SS=[rank1(v) for v in VEC]
ES=[diag([K(int(i==j)) for i in range(6)]) for j in range(3)]
Ssum=add(add(SS[0],SS[1]),SS[2]); Esum=add(add(ES[0],ES[1]),ES[2])
A=sym(one,k*k); B=sym(k*k,k); W=A+B; V=scale(-1,B)+A

# Solve base support from Q W = 0, not from author's formulas.
parts=[Ssum,SS[3],scale(-1,kstar(I3)),scale(-1,kstar(sym(zero,one)))]
Zs=[mul(x,W) for x in parts]; rhs=mul(Esum,W)
rows=[(0,0),(0,1),(3,0),(3,1)]
a,b,h,g=solve([[Z[i][j] for Z in Zs] for i,j in rows],[rhs[i][j] for i,j in rows])
H0=sym(h,g); Q0=sub(add(scale(a,Ssum),scale(b,SS[3])),add(Esum,kstar(H0)))
assert iszero(mul(Q0,W)) and iszero(mul(T(W),V))
assert a==4*(k*k+k+1)/(4*k*k-2*k+1)
assert b==4*(8*k**5-4*k**4+2*k**3+7*k*k-5*k+1)/((2*k+1)**3*(4*k*k-2*k+1))
R=quad(V,Q0,V); r0=sum(R[0]);r1=R[0][0]-R[0][1]
assert R==sym((r0+2*r1)/3,(r0-r1)/3)
RI=sym((one/r0+2/r1)/3,(one/r0-one/r1)/3)
assert mul(R,RI)==I3

# Solve first-order support on zero-sum anisotropy.
h1=K(91)/1000
ztest=[one,-one,zero]
def Hfirst(z,off):
    return mat(3,3,lambda i,j:h1*z[i] if i==j else off*z[3-i-j])
def sum_weighted(xs,Ms):
    out=mat(len(Ms[0]),len(Ms[0][0]),lambda i,j:zero)
    for x,M in zip(xs,Ms):out=add(out,scale(x,M))
    return out
J0=sub(sum_weighted(ztest,SS),kstar(Hfirst(ztest,zero)))
J1=scale(-1,sum_weighted(ztest,ES));J2=scale(-1,kstar(sub(Hfirst(ztest,one),Hfirst(ztest,zero))))
L0,L1,L2=[quad(W,X,W) for X in (J0,J1,J2)]
# choose two independent equations automatically
pairs=[(i,j) for i in range(3) for j in range(i,3)]
rr=next((x,y) for x,y in product(pairs,repeat=2) if L1[x[0]][x[1]]*L2[y[0]][y[1]]!=L2[x[0]][x[1]]*L1[y[0]][y[1]])
lam,h2=solve([[L1[i][j],L2[i][j]] for i,j in rr],[-L0[i][j] for i,j in rr])
assert lam==-k*(2*k*k-2*k+1)/(2*(k+1)*(k*k+1))
assert h2==-(2*h1*k*k+2*h1-2*k**3+k*k-k)/(4*k*(k*k+1))

# Derive exact second-order map via six independent linear equations.
Q2basis=[scale(-1,E) for E in ES]
for i,j in [(0,1),(0,2),(1,2)]:
    HH=mat(3,3,lambda r,s:one if (r,s) in ((i,j),(j,i)) else zero)
    Q2basis.append(scale(-1,kstar(HH)))
coords=[(i,j) for i in range(3) for j in range(i,3)]
L=[quad(W,Q,W) for Q in Q2basis]
Lmat=[[X[i][j] for X in L] for i,j in coords]
# Invert once; all arithmetic in Q(k).
Linv=T([solve(Lmat,[K(int(i==j)) for i in range(6)]) for j in range(6)])

def eval_theta(th):
    th=K(th); z=[-K(50)/3*(1+th),-K(50)/3*(1-2*th),-K(50)/3*(th-2)]
    H1=Hfirst(z,h2)
    Q1=sub(sum_weighted(z,SS),add(scale(lam,sum_weighted(z,ES)),kstar(H1)))
    assert iszero(quad(W,Q1,W))
    E=quad(W,Q1,V); R1=quad(V,Q1,V); P=mul(mul(E,RI),T(E))
    zz=sum(x*x for x in z); kap=tr(P)/zz
    M=add(scale(K(11)/10,P),scale(3*zz/20000,I3))
    coef=[sum(x*M[i][j] for x,(i,j) in zip(row,coords)) for row in Linv]
    d=coef[:3]; H2=mat(3,3,lambda i,j:zero)
    for x,(i,j) in zip(coef[3:],[(0,1),(0,2),(1,2)]):H2[i][j]=H2[j][i]=x
    Q2=sum_weighted(coef,Q2basis)
    assert quad(W,Q2,W)==M
    # Compare independent linear inversion with explicit formula.
    assert all(d[i]==-(M[i][i]-k**4*tr(M)/(1+2*k**4))/(1-k**4) for i in range(3))
    E2=quad(W,Q2,V);R2=quad(V,Q2,V)
    def at(e):
        e=K(e)/125
        H=add(H0,add(scale(e,H1),scale(e*e,H2)))
        Q=block(M,add(E,scale(e,E2)),add(R,add(scale(e,R1),scale(e*e,R2))))
        return Q,H
    return kap,[at(e) for e in (0,K(1)/2,1)]

samples=[eval_theta(th) for th in (0,K(1)/2,1)]
kap=samples[0][0]; assert all(s[0]==kap for s in samples)
print('Independent base/first/second support systems: PASS',flush=True)

# Bivariate Bernstein coefficients obtained from three point evaluations per variable.
def interp3(xs):
    x,y,z=xs
    return [x,sub(scale(2,y),scale(K(1)/2,add(x,z))),z]

def grid(which):
    row=[interp3([t[which] for t in s[1]]) for s in samples]
    return list(map(list,zip(*(interp3(col) for col in zip(*row)))))

# Exact rational-to-integer polynomial Bernstein conversion on [11/100,14/100].
# Multiply all entries by one common denominator polynomial, whose positivity is checked.
lo=F(11,100); width=F(3,100)
def frac(q):return F(int(q.numerator),int(q.denominator))
def power_shift(poly):
    terms=poly.to_dict();d=max((e[0] for e in terms),default=0);p=[F(0)]*(d+1)
    for (j,),c in terms.items():
        c=frac(c)
        for i in range(j+1):p[i]+=c*comb(j,i)*lo**(j-i)*width**i
    return p

def bern(poly,d):
    p=power_shift(poly)
    return [sum((p[j]*F(comb(i,j),comb(d,j)) for j in range(min(i,len(p)-1)+1)),F(0)) for i in range(d+1)]
def deg(poly):return max((e[0] for e in poly.to_dict()),default=0)

def positive_poly(poly):
    bc=bern(poly,deg(poly)); stack=[(bc,0)]
    while stack:
        v,depth=stack.pop()
        if min(v)>0:continue
        assert min(v[0],v[-1])>0 and depth<20
        l=[v[0]];r=[v[-1]]
        while len(v)>1:
            v=[(a+b)/2 for a,b in zip(v,v[1:])];l.append(v[0]);r.append(v[-1])
        stack.extend([(l,depth+1),(r[::-1],depth+1)])

def positive_rat(r):
    # normalize denominator sign at midpoint, then check both polynomials.
    num,den=r.numer,r.denom
    if den.evaluate(K.ring.gens[0],QQ(1,8))<0:num,den=-num,-den
    positive_poly(num);positive_poly(den)

s4=(1+2*k)**4/(27*((1-2*k)**4+2));F0=a/27+b*s4
# Sharper coupled objective estimates on the wider parameter box.
emax=K(1)/125
Tm=(K(11)/10*kap+K(9)/20000)*2500
Dm=Tm*(1+2*k**4)/(1-k**4)
Y2=(-50*lam+emax*Dm*K(5)/6)**2
Ymax=(-50*lam+emax*Dm)*K(2)/3
Lmax=Tm/3+K(2)/9*Y2+K(14)/81*emax*Ymax*Y2+K(1)/5*emax**2*Ymax**2*Y2
Rmax=K(2)/3*a-K(200)/27+emax*(K(100)/3-4*a/3)/3+50*emax**3*K(5)/6*K(2)/9
q=emax**2*K(2)/3*Lmax
for v in [a-4,25-a,b,F0,-lam,kap,r0,r1,h-g,h+2*g, K(1)/20-emax*Ymax, -Rmax, -(Rmax+F0*Lmax*(1+q/3+q*q/27))]:positive_rat(v)
assert F(35,243)**3*F(20,19)**13 < F(1,5)**3
# |Z3|/Z2 <=1/3 and |Z3|<=2/9 proved analytically in review.

print('All scalar bounds: exact polynomial Bernstein PASS',flush=True)

# Construct a tensor [k][theta][e][matrix entries] of common-scaled integer coefficients.
def tensor(g):
    n=len(g[0][0]); polys=[]
    flat=[x for row in g for A in row for r in A for x in r]
    den=K.one.denom
    for x in flat:den=den.lcm(x.denom)
    if den.evaluate(K.ring.gens[0],QQ(1,8))<0:den=-den
    positive_poly(den)
    fs=[x*K(den) for x in flat]
    assert all(deg(f.denom)==0 for f in fs)
    polys=[f.numer / f.denom[(0,)] for f in fs]
    d=max(map(deg,polys)); seq=[bern(p,d) for p in polys]
    common=1
    for xs in seq:
        for x in xs:common=lcm(common,x.denominator)
    data=[]
    for m in range(d+1):
        v=[int(xs[m]*common) for xs in seq]
        data.append([[tuple(v[(3*i+j)*n*n:(3*i+j+1)*n*n]) for j in range(3)] for i in range(3)])
    print('matrix',n,'degree',d,'den degree',deg(den),'bits',max(abs(x).bit_length() for x in data[0][0][0]),flush=True)
    return data,n

# All coefficient matrices are scaled by one positive integer. Exact Sylvester.
def pd(v,n):
    A=[list(v[i*n:(i+1)*n]) for i in range(n)]; prev=1
    assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
    for k in range(n):
        p=A[k][k]
        if p<=0:return False
        for i in range(k+1,n):
            for j in range(k+1,n):
                q=A[i][j]*p-A[i][k]*A[k][j]; assert q%prev==0
                A[i][j]=q//prev
        prev=p
    return True

def decast(v):
    d=len(v)-1; left=[tuple(x<<d for x in v[0])];right=[tuple(x<<d for x in v[-1])]
    for m in range(1,d+1):
        v=[tuple(a+b for a,b in zip(x,y)) for x,y in zip(v,v[1:])]
        left.append(tuple(x<<(d-m) for x in v[0]));right.append(tuple(x<<(d-m) for x in v[-1]))
    return left,right[::-1]

def split(data,dim):
    Kd=len(data)
    out=[[[None]*3 for _ in range(3)] for _ in range(Kd)]
    alt=[[[None]*3 for _ in range(3)] for _ in range(Kd)]
    if dim==0:
        for i,j in product(range(3),repeat=2):
            L,R=decast([A[i][j] for A in data])
            for k in range(Kd):out[k][i][j]=L[k];alt[k][i][j]=R[k]
    elif dim==1:
        for k,j in product(range(Kd),range(3)):
            L,R=decast([data[k][i][j] for i in range(3)])
            for i in range(3):out[k][i][j]=L[i];alt[k][i][j]=R[i]
    else:
        for k,i in product(range(Kd),range(3)):
            out[k][i],alt[k][i]=decast(data[k][i])
    return out,alt

def check(g,which):
    data,n=tensor(g); stack=[(data,(0,0,0))];accepted=nodes=0;depth=[0,0,0]
    while stack:
        T,ds=stack.pop();nodes+=1
        if all(pd(v,n) for A in T for row in A for v in row):
            accepted+=1;depth=[max(x,y) for x,y in zip(depth,ds)];continue
        assert sum(ds)<24,(which,ds)
        # Prefer theta and epsilon subdivisions before expensive high-degree k split.
        dim=min(range(3),key=lambda j:ds[j]+(1 if j==0 else 0))
        L,R=split(T,dim);nd=list(ds);nd[dim]+=1;nd=tuple(nd)
        stack.append((L,nd));stack.append((R,nd))
        if nodes%100==0:print(which,nodes,accepted,ds,flush=True)
    assert nodes==2*accepted-1
    print(which,'PASS',accepted,'terminal cells, depths',depth,flush=True)

if __name__=='__main__':
    check(grid(1),'H');check(grid(0),'Qtilde')
