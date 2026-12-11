from math import gcd
from random import Random

def ceildiv(x,y): return -((-x)//y)
def dist(u,v): return max(sum(u),sum(v))-sum(min(x,y) for x,y in zip(u,v))
def add(*v): return tuple(map(sum,zip(*v)))
def scale(v,t): return tuple(t*x for x in v)
def primitive_data(a,B,E,g,r):
    y=(-r*a*pow(B,-1,E))%E
    w=(B*(E-y)-r*a)//E
    x=E+r*g-y-w
    assert B*y+E*w==B*E-r*a
    return x,y,w

def predicted(a,B,E,g,r,t,c,strict=False):
    assert r>0
    d=E-B;G=r*g
    x,y,w=primitive_data(a,B,E,g,r)
    R=t*E-int(strict)
    lo=max(0,ceildiv(G-w-t*d+int(strict),B),ceildiv(-c[2]-w,B))
    hi=min(t-1,(R-E-G+y)//E,(R-x)//d)
    J=list(range(lo,hi+1))
    if not strict and y==0 and c[2]>=B-w and x<=(t+1)*d:
        J.insert(0,-1)
    return {add(c,(x+j*d,(t-1-j)*E+y,w+j*B)) for j in J}

def brute(a,B,E,g,r,t,c):
    d=E-B
    z=add(c,scale((d,0,B),t));zp=add(c,scale((0,E,0),t))
    L=sum(z)+r*g
    if L<0:return z,zp,[]
    # Normalized value after imposing the length. Enumerate last coordinate;
    # solve the middle and first, independent of the family formula.
    rhs=B*z[1]+E*z[2]-a*r
    res=[]
    for w in range(L+1):
        num=rhs-E*w
        if num<0:break
        if num%B:continue
        y=num//B;x=L-y-w
        if x>=0:res.append((x,y,w))
    return z,zp,res

def universal(a,B,E,g,r,strict=False):
    x,y,w=primitive_data(a,B,E,g,r)
    if r>0:
        return w>=0 and r*g+int(strict)<=min(y,E-B+w)
    if r<0:
        # For primitive pair, shorter factorization is unique because 0<=y<E.
        return x>=0 and w>=0 and (not strict or (y>0 and (x>0 or w>0)))
    raise ValueError

rng=Random(5603);tests=0;uni=0;exception=0;positive=negative=0
for _ in range(60000):
    a=rng.randrange(2,20);g=rng.randrange(1,9);B=rng.randrange(1,22);E=rng.randrange(B+1,31)
    if gcd(B,E)!=1 or gcd(a,g)!=1:continue
    r=rng.choice([i for i in range(-8,9) if i]);t=rng.randrange(1,8);c=tuple(rng.randrange(0,12) for _ in range(3))
    z,zp,F=brute(a,B,E,g,r,t,c)
    x,y,w=primitive_data(a,B,E,g,r)
    L=sum(z)+r*g
    # full integer family, including negative j and shorter gaps
    jl=max(ceildiv(-c[0]-x,E-B),ceildiv(-c[2]-w,B));ju=(c[1]+(t-1)*E+y)//E
    pred={add(c,(x+j*(E-B),(t-1-j)*E+y,w+j*B)) for j in range(jl,ju+1)}
    assert pred==set(F),(a,B,E,g,r,t,c,pred,F)
    tests+=1
    if r>0:
        for strict in (False,True):
            target={f for f in F if max(dist(f,z),dist(f,zp))<=t*E-int(strict)}
            P=predicted(a,B,E,g,r,t,c,strict)
            assert P==target,(a,B,E,g,r,t,c,strict,P,target)
            if not strict and add(c,(x-(E-B),t*E+y,w-B)) in P:exception+=1
            positive+=1
    else:negative+=1
    for strict in (False,True):
        p,q,F0=brute(a,B,E,g,r,1,(0,0,0))
        target0=any(max(dist(f,p),dist(f,q))<=E-int(strict) for f in F0)
        assert universal(a,B,E,g,r,strict)==target0,(a,B,E,g,r,strict,x,y,w)
        if target0:
            assert any(max(dist(f,z),dist(f,zp))<=t*E-int(strict) for f in F)
        uni+=1
print(dict(family_checks=tests,positive_interval_checks=positive,negative_cases=negative,universal_checks=uni,exceptional_minus_one=exception))
