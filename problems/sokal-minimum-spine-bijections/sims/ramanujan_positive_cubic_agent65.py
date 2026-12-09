#!/usr/bin/env python3
"""Exact finite certificate for positive-minimum f mixed x^2 z^3 band."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations

Z=(0,0,0,0)
ONE=(1,0,0,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def sc(a,c):return tuple(x*c for x in a)
def mul(a,b):return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(4))
def inv(a):
    c=[F(1)/a[0]]
    for j in range(1,4):c.append(-sum(a[i]*c[j-i] for i in range(1,j+1))/a[0])
    return tuple(c)
def pdiv(a,b):return mul(a,inv(b))
def alphas(B):
    u=[F(1),F(1,2),F(0),F(0)]
    out=[tuple(u)];om=F(1)
    for i in range(1,(B+2)//2+1):
        old=om;om*=F(2*i,2*i+1);delta=1/om-1/old
        lam=[F(1),F(2,3),F(1,6),F(16-32*delta,1080)]
        v=[F(1)]
        for j in range(1,4):v.append(lam[j]-sum(u[k]*v[j-k] for k in range(1,j+1)))
        beta=[F(4*i+3),F(4*i+3,3),F(i,9),(12*(1/om-1)-i)/135]
        u=[(beta[j]-(2*i+1)*v[j])/(2*i+2) for j in range(4)]
        out.extend([tuple(v),tuple(u)])
    return out[:B]
def logs(a):
    _,A,B,C=a
    assert a[0]==1
    return A,B-A*A/2,C-A*B+A**3/3

def trivariate(n):
    old=[ONE,Z,Z];cur=[(F(2),F(1),0,0),sc(ONE,-1),Z]
    out=[old,cur];om=F(1)
    for i in range(1,n):
        prev=om;om*=F(2*i,2*i+1);delta=1/om-1/prev
        beta=(4*i+3,F(4*i+3,3),F(i,9),(12*(1/om-1)-i)/135)
        lam=sc((1,F(2,3),F(1,6),(16-32*delta)/1080),2*i*(2*i+1))
        nex=[sub(sub(mul(beta,cur[j]),cur[j-1] if j else Z),mul(lam,old[j])) for j in range(3)]
        old,cur=cur,nex;out.append(cur)
    return [(sc(pdiv(d1,p0),-1),pdiv(d2,p0)) for p0,d1,d2 in out]

def deficit(r):
    om=F(1);S=F(0)
    for i in range(r):S+=om;om*=F(2*i+2,2*i+3)
    return max(F(0),F(2,3)*S-F(5*r+21,24))
def negretreat(r):
    om=F(1);K=K2=F(0)
    for i in range(r):
        t=1/om-1;K+=om*t;K2+=om*t*t;om*=F(2*i+2,2*i+3)
    return r*K,r*K2/3

def g2(r,h,de,charge=True):
    d,e=de[h];b1=(0,F(1,2),F(1,4),F(1,12));b2=(F(1,3),F(r+1,4),F(r+1,8),F(r+1,24));C=F(3*r*r+r,24)
    g=add(sub((C,0,0,0),mul(b2,d)),mul(mul(b1,b1),e))
    if charge:
        q0,q1=negretreat(r);q0+=comb(r,2)
        g=sub(g,(0,0,F(2,3)*q0,F(5*r+21,24)*q0+F(2,3)*q1+deficit(r)*comb(2*r,2)))
    return g

def baseline(r,h):
    K=[k for k in range(r+1) if k!=h]
    return [sum(2*k>=j for k in K)+int(j%2==1 and j<=2*h-1) for j in range(1,max(2*K[-1],2*h-1)+1)]

def shifted(p,s):return [sum(p[j]*comb(j,i)*s**(j-i) for j in range(i,len(p))) for i in range(len(p))]
def check_tail():
    # Exact expanded differences of the upper-bound polynomials and the
    # logarithmic tail inequalities displayed in section 4, ascending powers.
    ps=[
        ([0,-F(13,36),F(1,18)],32),
        ([0,F(7,72),-F(151,108),F(13,216)],32),
        ([0,F(53,162),-F(101,64),-F(1235,2592),F(263,14400)],32),
        ([0,-F(1,54),-F(1,24),F(47,3024)],32),
        ([-8,F(1,4)],32),
        ([-F(64,3),-4,F(13,50)],32),
        ([-F(173,48),-F(173,192),F(1,2)],100),
        ([-F(188,3),-F(1501,48),-F(749,192),F(1,6)],100),
        ([-10,-F(2,3),F(1,2)],30),
        ([-125,-F(86,3),-F(11,3),F(1,6)],30)]
    for p,s in ps:assert min(shifted(p,s))>=0
    print('analytic polynomial margins PASS')

def finite(limit=198):
    a=alphas(limit);l=[logs(x) for x in a];de=trivariate(31)
    pref=[]
    for H in range(1,limit+1):
        v=l[H-1];t=(v[0],v[1]/v[0],v[2]/v[0]);pref.append(t if H==1 else tuple(min(x,y) for x,y in zip(pref[-1],t)))
    count=0
    for r in range(3,32):
        for h in range(r+1):
            g=g2(r,h,de);assert g[0]>0
            x,y,z=logs(sc(g,1/g[0]));assert abs(x)<=3 and abs(y)<=8 and abs(z)<=96,(r,h,x,y,z)
            assert all(isinstance(v,F) for v in (x,y,z))
            count+=1
    assert count==522
    print(count,'local log margins PASS')
    resid={};count=0
    for r in range(3,32):
        M=r*r
        if M>=limit:break
        for h in range(r+1):
            g=g2(r,h,de);lg=logs(sc(g,1/g[0]));bs=baseline(r,h);B=len(bs);n0=sum(bs)
            assert n0==r*(r+1)-h
            x0,y0,z0=(sum(bs[j]*l[j][k] for j in range(B))+lg[k] for k in range(3))
            for H in range(B,B+limit-n0):
                if H>B:
                    x,y,z=l[H-1];x0+=x;y0+=y;z0+=z
                a,b,c=pref[H-1];base=n0+H-B;N=max(M,base);Nstart=N
                if N>=limit:break
                while N<limit:
                    X=x0+(N-base)*a;Y=y0+b*(X-x0);Z=z0+c*(X-x0)
                    if min(X,X*X/2+Y,X**3/6+X*Y+Z,X+b,X**2/2+Y+X*b+c,X+2*b)>=0:break
                    N+=1
                count+=1
                if N>Nstart:resid[r]=max(resid.get(r,0),N)
        print('r',r,'cutoff',resid.get(r,0),'patterns',count,flush=True)
    assert count==10068 and resid=={3:59,4:48,5:36}
    print('residual cutoffs',resid,'patterns',count,flush=True)
    return resid

# Independent literal polynomial recurrence and subset-DP determinants.
ZERO12=(0,)*12;ONE12=(1,)+(0,)*11
def poly(*terms):
    p=[0]*12
    for i,j,c in terms:p[4*i+j]=c
    return tuple(p)
def mul12(a,b):
    p=[0]*12
    for i in range(3):
        for j in range(4):
            x=a[4*i+j]
            if x:
                for k in range(3-i):
                    for l in range(4-j):
                        y=b[4*k+l]
                        if y:p[4*(i+k)+j+l]+=x*y
    return tuple(p)
def det(A):
    r=len(A);dp={0:ONE12}
    for i in range(r):
        nx={}
        for mask,p in dp.items():
            for j in range(r):
                if mask>>j&1:continue
                key=mask|1<<j;nx[key]=add(nx.get(key,ZERO12),sc(mul12(p,A[i][j]),(-1)**((mask>>(j+1)).bit_count())))
        dp=nx
    return dp[(1<<r)-1]
def moments(nmax):
    p={(0,0):1};seq=[ONE12];fac=[factorial(i) for i in range(nmax+3)]
    for n in range(1,nmax+1):
        q={}
        for (i,j),c in p.items():
            for k in range(min(3-j,i+1)+1):
                d=i+1-k;w=c*comb(i+1,k)
                for l in range(d+1):q[(l,j+k)]=q.get((l,j+k),0)+w*(fac[d+1]//fac[l+1])
        p=q
        seq.append(tuple(p.get((i,j),0) for i in range(3) for j in range(4)))
    return seq
def check_residual(cutoffs):
    count=0;observed={}
    for r,cut in cutoffs.items():
        max_sum=cut-1-r*(r-1)//2;seq=moments(max_sum+r);least=None;n=0
        for ns in combinations(range(1,max_sum+1),r):
            if sum(ns)>max_sum:continue
            d=det([[seq[i+j] for j in ns] for i in range(r)])
            assert min(d)>=0,(r,ns,d)
            n+=1;least=d[-1] if least is None else min(least,d[-1])
        observed[r]=(n,least)
        print('literal residual rank',r,'count',n,'min x2z3',least,flush=True);count+=n
    assert observed=={3:(4014,60078),4:(3045,36913415040),5:(113,958304021713920000)}
    assert count==7172
    print('literal residual count',count)
def check_identity(nmax=40):
    seq=moments(nmax)
    A=poly((0,0,1),(1,0,F(1,2)),(2,0,F(1,6)))
    B=poly((1,1,F(1,2)),(1,2,F(1,4)),(1,3,F(1,12)),(2,0,F(1,3)),(2,1,F(1,2)),(2,2,F(1,4)),(2,3,F(1,12)))
    C=poly((1,3,F(5,12)),(2,2,F(2,3)),(2,3,F(13,12)))
    E=poly((1,2,F(1,4)),(1,3,F(1,12)),(2,1,F(1,3)),(2,2,F(1,4)),(2,3,F(1,12)))
    L=poly((2,3,-F(2,3)))
    m=[p[:4]+(0,)*8 for p in seq]
    for n in range(nmax+1):
        p=mul12(A,m[n]);p=sub(p,mul12(B,m[n-1])) if n>=1 else add(p,sub(ONE12,A))
        if n>=2:p=add(p,mul12(C,m[n-2]))
        if n==1:p=add(p,E)
        if n==2:p=add(p,L)
        assert p==seq[n],(n,p,seq[n])
    print('literal low-root cubic identities',nmax+1,'PASS')
if __name__=='__main__':
    check_tail()
    check_identity()
    check_residual(finite())
