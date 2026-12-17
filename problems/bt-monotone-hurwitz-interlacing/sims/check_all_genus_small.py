"""Exact all-genus certificates for Coulter--Do sizes 2..5.
No sampling or LP solver. Requires sympy==1.14.0.
The rational identities and cone tests imply every genus coefficient inequality.
"""
from functools import lru_cache
import sympy as sp

z,u,t=sp.symbols('z u t')
K=sp.QQ.frac_field(z,u,t)
Z,U,T=map(K.from_sympy,(z,u,t))
O=1-Z
L={j:1-sp.Rational(j,2)*Z for j in range(1,5)}
D={j:L[j]**2-sp.Rational(j*j,4)*U*Z**2 for j in L}

# Term: (positive coefficient, z exponent, u exponent, O exponent,
# tuple of (j,D_j exponent,L_j exponent)).
def c(a,x=0,y=0,o=0,f=()):return (a,x,y,o,f)

def cert(o,ds,terms,strict=False):
    ds=dict(ds);den=O**o
    for j,e in ds.items():den*=D[j]**e
    num=K.zero;witnessed=False
    for a,x,y,r,f in terms:
        a=sp.Rational(a);assert a>0 and min(x,y,r)>=0 and r<=o
        p=a*Z**x*U**y*O**r;counts={}
        for j,k,l in f:
            assert j in ds and j not in counts and min(k,l)>=0
            assert k<=ds[j] and l<=2*(ds[j]-k)
            counts[j]=(k,l);p*=D[j]**k*L[j]**l
        num+=p
        # A constant-prefactor summand with an uncancelled linear
        # denominator at u=0 gives every z coefficient strictly positive.
        if x==0 and y==0 and (r<o or any(2*(e-counts.get(j,(0,0))[0])-counts.get(j,(0,0))[1]>0 for j,e in ds.items())):
            witnessed=True
    if strict:assert witnessed
    return num/den

def C(d,terms,extra=0,strict=False):
    return cert(1,[(j,1+(extra if j==1 else 0)) for j in range(1,d+1)],terms,strict)

F={(1,):K.one}
A2=cert(0,[(1,1)],[c(1)],True)
F[(2,)]=F[(1,1)]=T*A2
A3=cert(0,[(1,1),(2,1)],[c(1)],True)
for mu,s in [((3,),1),((1,2),2),((1,1,1),4)]:F[mu]=s*A3*T*(1+T)

# Size 4: certificates for A, E=2B-5A, H=3A-B.
rows4={
(4,):(
 C(3,[c('2/9'),c('1/4',2,1),c('7/9',f=((3,0,1),)),c('1/6',1,f=((3,0,1),))],strict=True),
 C(2,[c(1)]),
 C(3,[c('5/4',2,1),c('3/4',1,f=((3,0,1),)),c('1/4',1,f=((1,0,1),))])),
(1,1,2):(
 C(3,[c(7,f=((3,0,1),)),c(3,f=((1,0,1),))],strict=True),
 C(2,[c(2),c(4,f=((2,0,1),))],extra=1),
 C(3,[c('4/3',f=((3,0,1),)),c('13/18',1,f=((3,0,2),)),c('1/9',1,f=((3,1,0),)),c('2/3',f=((1,0,1),)),c('11/2',2,1,f=((1,0,1),)),c('3/2',1,f=((1,0,1),(3,0,1)))],extra=1)),
(2,2):(
 C(3,[c('2/3'),c('8/3',f=((3,0,1),)),c('2/3',f=((3,1,0),))],strict=True),
 C(2,[c('1/2',1),c('3/2',2,1),c('3/2',1,f=((2,0,1),))],extra=1),
 C(3,[c('3/5',2,1),c('3/40',4,2),c('28/75',f=((3,0,1),)),c('1/15',2,f=((3,1,0),)),c('1/45',1,f=((2,0,1),(3,0,2))),c('148/225',f=((2,0,2),)),c('4/5',f=((2,1,0),(3,1,0))),c('1/45',1,f=((1,0,1),(3,0,2))),c('38/225',f=((1,0,2),))],extra=1))}
for mu,(A,E,H) in rows4.items():
    B=(5*A+E)/2;assert 3*A-B==H
    F[mu]=T*(A+B*T+A*T*T)
F[(1,3)]=3*F[(4,)];F[(1,1,1,1)]=3*F[(1,1,2)]

# Size 5: certificates for A and E=B-4A, both strict.
rows5={
(5,):(
 C(4,[c('5/4',2,1),c('5/8',f=((4,0,1),)),c('5/8',1,f=((4,0,1),)),c('3/8',f=((2,0,1),))],strict=True),
 C(4,[c(1,f=((4,1,0),)),c(1,f=((3,1,0),))],strict=True)),
(1,1,1,2):(
 C(4,[c(12),c(72,f=((4,0,1),))],strict=True),
 C(4,[c('17/2',f=((4,0,1),)),c('21/4',f=((3,0,1),(4,1,0))),c(20,f=((3,1,0),(4,0,1))),c('249/4',f=((1,0,1),(4,1,0))),c(12,f=((1,0,1),(2,1,0)))],extra=1,strict=True)),
(1,1,3):(
 C(4,[c(12,2,1),c(12,f=((4,0,1),)),c(6,1,f=((4,0,1),)),c(6,f=((2,0,1),))],strict=True),
 C(4,[c('449/48',f=((4,1,0),)),c('26/3',f=((3,0,1),(4,1,0))),c('5/3',f=((3,1,0),(4,1,0))),c('21/4',f=((2,0,1),(3,1,0))),c('15/8',f=((1,0,1),(4,0,1))),c('51/16',o=1,f=((2,1,0),))],extra=1,strict=True)),
(2,3):(
 C(4,[c(2,f=((4,0,1),)),c('8/3',f=((3,0,1),)),c('4/3',f=((3,1,0),))],strict=True),
 C(4,[c('385/192',f=((4,1,0),)),c('15/16',2,1,f=((4,1,0),)),c('17/12',f=((3,0,1),(4,1,0))),c('5/8',1,f=((3,0,1),(4,1,0))),c('21/16',f=((2,0,1),(3,1,0))),c('15/32',f=((1,0,1),(4,0,1))),c('51/64',o=1,f=((2,1,0),))],extra=1,strict=True))}
for mu,(A,E) in rows5.items():
    B=4*A+E;F[mu]=T*(A+B*T+B*T*T+A*T**3)
F[(1,4)]=4*F[(5,)];F[(1,2,2)]=4*F[(2,3)];F[(1,1,1,1,1)]=4*F[(1,1,1,2)]

@lru_cache(None)
def partitions(n,m=1):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(m,n+1) for p in partitions(n-i,i))

# Literal indexed subsets and every distinguished part, independent
# of the largest-part Gaussian-elimination discovery method.
def recurrence(mu,mindex):
    m=mu[mindex];S=mu[:mindex]+mu[mindex+1:]
    result=(m-1)*Z*F[mu]
    for i,s in enumerate(S):
        result+=s*F[tuple(sorted((m+s,)+S[:i]+S[i+1:]))]
    for a in range(1,m):
        b=m-a;result+=(U-1)*Z**2/4*F[tuple(sorted((a,b)+S))]
        for mask in range(1<<len(S)):
            P=tuple(s for i,s in enumerate(S) if mask>>i&1)
            Q=tuple(s for i,s in enumerate(S) if not(mask>>i&1))
            result+=F[tuple(sorted((a,)+P))]*F[tuple(sorted((b,)+Q))]
    if m>1:result+=(T-1)*F[tuple(sorted((m-1,)+S))]
    return result

def main():
    count=0
    for d in range(2,6):
        for mu in partitions(d):
            for i in range(len(mu)):
                assert F[mu]==recurrence(mu,i),(mu,i)
                count+=1
    assert set(F)=={mu for d in range(1,6) for mu in partitions(d)}
    print('PASS: all-genus exact rational identities,',len(F)-1,'profiles,',count,'distinguished-part recurrences; coefficientwise cone certificates verified.')
if __name__=='__main__':main()
