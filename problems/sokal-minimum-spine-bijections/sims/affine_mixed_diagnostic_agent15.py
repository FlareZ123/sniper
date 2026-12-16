"""Independent exact kernel determinants; requires sympy."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
import sympy as sp
from affine_mixed_certificate_agent15 import evaluate,L,t,d,u2,S,K,K2,D,KD,US
from math import factorial

def detcoef(cols,xdeg=2,zdeg=1):
    n=len(cols);ans=0
    def loop(j,x,z,L):
        nonlocal ans
        if j==n:
            if x==z==0:ans+=sp.Matrix.hstack(*L).det(method='domain-ge')
            return
        for (i,k),v in cols[j].items():
            if i<=x and k<=z and any(v):loop(j+1,x-i,z-k,L+[v])
    loop(0,xdeg,zdeg,[]);return F(ans)

def mat(n):
    J=sp.zeros(n);J1=sp.zeros(n)
    for i in range(n):
        b=(2*i+1 if i else 0)+2*i+2
        J[i,i]=b;J1[i,i]=sp.Rational(b+(i==0),3)
        if i+1<n:
            J[i,i+1]=1;lam=(2*i+3)*(2*i+2);J[i+1,i]=lam;J1[i+1,i]=sp.Rational(2*lam,3)
    return J,J1

def special(n,J,J1):
    y,z=sp.symbols('y z');Jz=J+z*J1
    p=[1];q=[0]
    for k in range(1,n):
        p.append(sp.expand((y-Jz[k-1,k-1])*p[-1]-(Jz[k-1,k-2]*p[-2] if k>=2 else 0)))
        q.append(sp.expand((y-Jz[k-1,k-1])*q[-1]-(Jz[k-1,k-2]*q[-2] if k>=2 else 0)) if k>=2 else 1)
    def v(P,j):return {(0,k):sp.Matrix([sp.expand(a).coeff(y,j).coeff(z,k) for a in P]) for k in (0,1)}
    return v(p,0),v(p,1),v(q,0),v(q,1)

def add(dst,v,fac=1,shift=(0,0)):
    for k,w in v.items():
        h=(k[0]+shift[0],k[1]+shift[1])
        if h[0]<=2 and h[1]<=1:dst[h]=dst.get(h,sp.zeros(w.rows,1))+fac*w

def combine(*terms):
    v={}
    for vec,coeff,shift in terms:add(v,vec,coeff,shift)
    return v

def col(n,J,J1,k):
    v={(0,0):J[:n,k],(0,1):J1[:n,k]};e={(0,0):sp.eye(n+1)[:n,k]}
    return combine((v,1,(0,0)),(v,F(1,2),(1,0)),(v,F(1,6),(2,0)),(e,-F(1,3),(2,0)),(e,-F(1,2),(1,1)),(e,-F(1,2),(2,1)))

def expect(which,rank,miss):
    X,Y,W=evaluate(which,miss)[:3]
    if which>=2:v=F(X*rank*rank+Y*rank+W,24*L**4)
    else:v=F((3*rank*rank+rank)*X+6*(rank+1)*Y+4*W,24*L**(5 if which==1 else 4))
    p=1
    for k in miss:p*=2**k*factorial(k)
    return p*v/3

rng=Random(15);count=0
for n in range(2,7):
    J,J1=mat(n+1);p,pp,q,q2=special(n,J,J1);e={(0,0):sp.eye(n)[:,0]}
    v=combine((e,1,(0,0)),(e,F(1,2),(1,0)),(e,F(1,6),(2,0)),(p,-F(1,2),(1,0)),(p,-F(1,6),(2,0)),(q,-F(1,3),(2,0)),(q,-F(1,2),(1,1)),(q,-F(1,2),(2,1)),(pp,F(1,3),(2,1)))
    a=combine((p,1,(0,0)),(q,1,(1,0)),(q,F(1,2),(2,0)),(pp,-F(1,2),(2,0)),(q2,-F(1,2),(2,1)))
    b=combine((e,1,(0,0)),(e,F(1,2),(1,0)),(e,F(1,6),(2,0)),(q,F(1,6),(2,0)),(q,-F(1,2),(1,1)),(q,-F(1,2),(2,1)),(pp,F(1,3),(2,1)))
    sets=list(combinations(range(n+1),2));rng.shuffle(sets)
    for h,l in sets[:10]:
        cols=[col(n,J,J1,k) for k in range(n+1) if k not in (h,l)]
        val=detcoef([v]+cols);ex=expect(2,n,(h,l));assert val==ex,('norm',n,h,l,val,ex);count+=1
        val=detcoef([a]+cols);ex=expect(0,n-1,(h,l));assert val==ex,('corner1',n,h,l,val,ex);count+=1
        if h:
            cc=[dict(x) for x in cols];add(cc[0],p,F(1,3),(2,1));val=detcoef([v]+cc);ex=expect(3,n,(h,l));assert val==ex,('normdelta',n,h,l,val,ex);count+=1
    sets=list(combinations(range(n+1),3));rng.shuffle(sets)
    for miss in sets[:10]:
        cols=[col(n,J,J1,k) for k in range(n+1) if k not in miss]
        val=detcoef([a,b]+cols);ex=expect(1,n-1,miss);assert val==ex,('corner2',n,miss,val,ex);count+=1
    print('rank',n,'cumulative checks',count,flush=True)
print('PASS independent kernel determinant comparisons',count)
