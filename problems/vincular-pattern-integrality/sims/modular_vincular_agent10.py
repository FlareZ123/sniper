"""Exact diagnostics for prescribed-denominator quartic vincular family."""
from itertools import product
from math import isqrt
from random import Random

def params(m):
    s=isqrt(m-1)+1;return s,2*m+3*s

def f(m,x):a,b=x;return (a,b,(-a-b)%m)
def h(m,x):a,b=x;return (0,a,(a+b)%m)
def L(m,i,x):return i*m+x
def R(m,i,c):s,_=params(m);return 2*m+i*s+c

def left(m,v):
    return divmod(v,m) if 0<=v<2*m else None

def right(m,v):
    s,K=params(m);return divmod(v-2*m,s) if 2*m<=v<K else None

def phi(m,e,v):
    a,b=map(lambda x:left(m,x),e);r=right(m,v)
    if a is None or b is None or r is None or a[0]==b[0]:return 0
    x=(a[1],b[1])if a[0]==0 else (b[1],a[1]);return (1 if a[0]==0 else -1)*h(m,x)[r[0]]

def psi(m,p,v):
    a,b=map(lambda x:right(m,x),p);l=left(m,v);s,_=params(m)
    if a is None or b is None or l is None or l[0]!=1 or (a[0]+1)%3!=b[0]:return 0
    return -(a[1]*s+b[1])%m

def W(m,e,p):
    return (phi(m,e,p[1])-phi(m,e,p[0])+psi(m,p,e[1])-psi(m,p,e[0]))%m

def numerator(m,w):
    ed=list(zip(w,w[1:]));return sum(W(m,e,p)for i,e in enumerate(ed)for p in ed[i+1:])

def left_zone(m,x,rev):
    a,b=x;z=[L(m,0,0),L(m,0,a),L(m,1,b),L(m,1,0)];return z[::-1]if rev else z

def right_zone(m,j,y):
    s,_=params(m);a,b=divmod(y,s);k=(j+1)%3;return [R(m,j,0),R(m,j,a),R(m,k,b),R(m,k,0)]

def cross(m,l,r):return sum(W(m,e,p)for e in zip(l,l[1:])for p in zip(r,r[1:]))

def wanted(m,x,z,y):return sum((a-b)%m+(b-c)%m for a,b,c in zip(f(m,x),y,f(m,z)))

def left_period(m,x,z,H):
    u=left_zone(m,x,False);v=left_zone(m,z,True);return [u[0]]*H+u[1:-1]+[u[-1]]*H+v[1:-1]+[v[-1]]*H

def right_period(m,y,H):
    p=[R(m,0,0)]*H
    for j in range(3):
        u=right_zone(m,j,y[j]);assert p[-1]==u[0];p+=u[1:-1]+[u[-1]]*H
    return p

def main():
    rng=Random(10);npar=nzone=nperiod=0
    for m in (2,3,4,5,7,11,16,23):
        s,K=params(m)
        for _ in range(1000):
            w=[-1]+[rng.randrange(K)for i in range(rng.randrange(35))]+[-2]
            assert numerator(m,w)%m==0,(m,w);npar+=1
        for x,j,y,rev in product(product(range(m),repeat=2),range(3),range(m),(False,True)):
            h=cross(m,left_zone(m,x,rev),right_zone(m,j,y));d=(y-f(m,x)[j])%m if rev else (f(m,x)[j]-y)%m
            assert h==d,(m,x,j,y,rev,h,d);nzone+=1
        for _ in range(1000):
            x,z=[tuple(rng.randrange(m)for i in range(2))for j in range(2)];y=tuple(rng.randrange(m)for i in range(3));H=rng.randrange(1,9)
            h=cross(m,left_period(m,x,z,H),right_period(m,y,H));d=wanted(m,x,z,y)
            assert h==d and d%m==0,(m,x,z,y,H,h,d);nperiod+=1
    print('PASS arbitrary category-word parity',npar,'zone costs',nzone,'period cross identities',nperiod)
if __name__=='__main__':main()
