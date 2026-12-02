"""Exact simplex contour check in Q(i sqrt(3)); no third-party deps."""
from fractions import Fraction as F
from math import factorial
from itertools import product

def q(a=0,b=0): return (F(a),F(b))
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def sub(x,y): return add(x,neg(y))
def mul(x,y): return (x[0]*y[0]-3*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def div(x,y):
    n=y[0]*y[0]+3*y[1]*y[1]
    return mul(x,(y[0]/n,-y[1]/n))
O=q(); I=q(1)
W=(I,q(F(-1,2),F(1,2)),q(F(-1,2),F(-1,2)))

def padd(p,r):
    z=p.copy()
    for k,v in r.items():
        z[k]=add(z.get(k,O),v)
        if z[k]==O: del z[k]
    return z

def pmul(p,r):
    z={}
    for k,v in p.items():
        for l,w in r.items():
            j=tuple(a+b for a,b in zip(k,l));z[j]=add(z.get(j,O),mul(v,w))
    return {k:v for k,v in z.items() if v!=O}

def linear(row):
    return {tuple(int(j==i) for j in range(len(row))):v for i,v in enumerate(row) if v!=O}
def const(n,c=I):return {(0,)*n:c}
def simplex(p,n):
    z=O
    for k,v in p.items():
        a=F(1,factorial(sum(k)+n-1))
        for d in k:a*=factorial(d)
        z=add(z,mul(v,q(a)))
    return z

def evaluate(A,vel,N):
    n=len(vel)
    p=const(n);s={}
    for row in A[:-1]:
        s=padd(s,linear(row));p=pmul(p,padd(padd(const(n),s),pmul(s,s)))
    h=linear(vel)
    for _ in range(N):p=pmul(p,h)
    return simplex(p,n)

def star(A,vel):
    n=len(vel); active=[i for i in range(n) if vel[i]!=O]
    pair=next(((i,j) for i in active for j in active if i<j and vel[i]!=vel[j]),None)
    if pair is None:yield A,vel,I;return
    i,j=pair;C=div(vel[j],sub(vel[j],vel[i]));D=sub(I,C)
    for take_i,jac in [(False,C),(True,D)]:
        B=[]
        for row in A:
            rr=row.copy();rr[i]=row[i] if take_i else row[j];rr[j]=add(mul(row[i],C),mul(row[j],D));B.append(rr)
        new=vel.copy();new[i]=vel[i] if take_i else vel[j];new[j]=O
        for AA,V,w in star(B,new):yield AA,V,mul(jac,w)

if __name__=='__main__':
    count=0
    for m in range(1,4):
        n=m+1; A=[[q(int(i==j)) for j in range(n)] for i in range(n)]
        for labels in product(range(3),repeat=n):
            if any(a==b for a,b in zip(labels,labels[1:])):continue
            v=[W[j] for j in labels];parts=list(star(A,v))
            for N in range(6):
                lhs=evaluate(A,v,N);rhs=O
                for B,V,w in parts:rhs=add(rhs,mul(w,evaluate(B,V,N)))
                assert lhs==rhs,(labels,N,lhs,rhs)
                count+=1
    print('Exact weighted-simplex contour identities:',count,'PASS')
