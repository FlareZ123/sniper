"""Exact F2[y] module membership checks for the parity relaxation."""
from functools import lru_cache, reduce
from random import Random
from collections import Counter
from math import gcd,lcm

def mul(a,b):
    z=0
    while b:
        l=b&-b; z^=a<<(l.bit_length()-1);b^=l
    return z
def rem(a,b):
    assert b
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a
def pgcd(a,b):
    while b: a,b=b,rem(a,b)
    return a
def det(a,b): return mul(a[0],b[1])^mul(a[1],b[0])
@lru_cache(None)
def mon(k):
    if k==0:return (1,0)
    if k<0:
        a,b=mon(-k-1);return b,a
    a,b=mon(k-1);return ((a<<1)^b,a)
def poly(ls):
    a=b=0
    for L in ls:
        assert L%2
        x,y=mon((L-1)//2);a^=x;b^=y
    return a,b
def frames(v):
    a,b,c,d=v
    return [v,((-a-b+c-d)//2,(a-b+c+d)//2,(-a-b-c+d)//2,(a-b-c-d)//2),
            ((-a+b-c+d)//2,(-a-b-c-d)//2,(a+b-c-d)//2,(-a+b+c-d)//2)]
def tile(v,C):
    a,b,c,d=v
    return [C+a,C-a,C+b,C-b,-C+c,-C-c,-C+d,-C-d]
def gens(v,w):
    gs=[];u0=u1=0
    for f in frames(v)+frames(w):
        c=1-(f[0]%2)
        a,b=poly(tile(f,c));x,y=poly(tile(f,c+2))
        gs.extend([(a^x,b^y),(a<<1,b<<1)]);u0^=a;u1^=b
    return gs,(u0,u1)
def index(gs):
    d=0
    for i,g in enumerate(gs):
        for f in gs[:i]:
            d=pgcd(d,det(g,f))
            if d==1:return 1
    return d
def valid(gs,d,u,h):
    a,b=poly(range(-48*h+1,48*h,2));v=(a^u[0],b^u[1])
    return d!=0 and all(rem(det(v,g),d)==0 for g in gs)
def rndvec(r,p,D):
    while True:
        v=[4*r.randint(-D,D)+2*p,4*r.randint(-D,D)+2*p,4*r.randint(-D,D),4*r.randint(-D,D)+2]
        if r.randrange(2):v=v[2:]+v[:2]
        if all(len(set(map(abs,f)))==4 and all(f) for f in frames(v)):return tuple(v)
def obstruction(v,w):
    def extract(x):
        u=tuple(a//2 for a in x)
        if u[0]%2!=u[1]%2:u=u[2:]+u[:2]
        return u
    a,b,c,d=extract(v);e,f,g,h=extract(w)
    Q=1
    for s in [-1,1]:
        for t in [-1,1]:
            q=abs(reduce(gcd,[c,d,g,h,a+s*b,e+t*f]));q//=q&-q;Q=lcm(Q,q)
    return Q
def check():
    rng=Random(170);tested=Counter();decisions=0
    def audit(v,w):
        nonlocal decisions
        if reduce(gcd,[*v,*w])!=2:return
        if not all(all(f) and len(set(map(abs,f)))==4 for f in frames(v)+frames(w)):return
        gs,u=gens(v,w);d=index(gs);L=obstruction(v,w)
        assert d and (d & -d)==8,(v,w,d)
        for h in range(1,32,2):
            result=valid(gs,d,u,h);expected=3*h%L==0
            assert result==expected,(v,w,h,L,d,result)
            decisions+=1
        tested[L]+=1
    for i in range(5000):audit(rndvec(rng,0,20),rndvec(rng,1,20))
    for i in range(2000):
        m=rng.choice([3,5,7,9,11,15,21]);vs=[]
        for p in (0,1):
            while True:
                u=[x//2 for x in rndvec(rng,p,8)]
                ij=rng.sample(range(4),2);r=rng.randrange(1,m);rs=[0]*4
                rs[ij[0]]=r;rs[ij[1]]=r*rng.choice([-1,1])
                u=[x+(rs[j]-x)*pow(2,-1,m)%m*2 for j,x in enumerate(u)]
                v=tuple(2*x for x in u)
                if all(all(f) and len(set(map(abs,f)))==4 for f in frames(v)):break
            vs.append(v)
        audit(*vs)
    for m in range(3,32,2):
        v=tuple(2*x for x in (2,2+2*m,6*m,11*m));w=tuple(2*x for x in (1,1+4*m,8*m,15*m))
        assert obstruction(v,w)==m
        audit(v,w)
    assert (sum(tested.values()),decisions)==(6936,110976)
    print('PASS',sum(tested.values()),'primitive frame pairs,',decisions,'exact membership decisions; obstruction histogram',dict(sorted(tested.items())))
if __name__=='__main__':check()
