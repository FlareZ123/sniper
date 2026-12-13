#!/usr/bin/env python3
"""Exact replay of uniform root reserve and weighted full-K8 box (A109).
No optimization, random input, tolerance, or third-party dependency.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd


def moments(v):
    p2, p3, p4, p6 = (sum(x**k for x in v) for k in (2, 3, 4, 6))
    return (p6, p4*p2, p3*p3, p2**3)


def mul(a,b):
    out = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j] += x*y
    return out


def add(a,b):
    out = [0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return out


def scale(a,s): return [s*x for x in a]


def mixed(v,w):
    # t^4*s^2 coefficient of each of the four invariant sextics.
    a = {k:[comb(k,j)*sum(x**(k-j)*y**j for x,y in zip(v,w))
            for j in range(k+1)] for k in (2,3,4,6)}
    return (a[6][2],mul(a[4],a[2])[2],mul(a[3],a[3])[2],
            mul(mul(a[2],a[2]),a[2])[2])


def targets(n):
    roots=[tuple(int(k==i)-int(k==j) for k in range(n))
           for i,j in combinations(range(n),2)]
    N=len(roots)
    T=[0]*4; S=[0]*4
    for v in roots:
        S=add(S,moments(v))
        for w in roots: T=add(T,mixed(v,w))
    assert T==[30*N*(n-1),N*(2*n*n+38*n-24),18*N*(n-2),12*N*n*(n+3)]
    assert S==[2*N,4*N,0,8*N]
    return T,S


def two_value(n,k):
    g=gcd(n,k)
    return (-k//g,)*(n-k)+((n-k)//g,)*k


def find_mixture(v,mu,nu):
    # All coefficients are literal probability weights on the finite parabola.
    for k,x in v:
        if x==mu and x*x==nu: return [(k,F(1))]
    for (i,x),(j,y) in combinations(v,2):
        a=(y-mu)/(y-x); b=1-a
        if min(a,b)>=0 and a*x*x+b*y*y==nu:
            return [(k,c) for k,c in ((i,a),(j,b)) if c]
    for triple in combinations(v,3):
        weights=[]
        for i,(k,x) in enumerate(triple):
            y,z=[p[1] for j,p in enumerate(triple) if j!=i]
            weights.append((k,(nu-(y+z)*mu+y*z)/((x-y)*(x-z))))
        if min(c for _,c in weights)>=0:
            return [(k,c) for k,c in weights if c]
    raise AssertionError('no mixture')


def verify_uniform():
    for n in range(3,18):
        T,S=targets(n)
        N=comb(n,2); r=F(n*(n+6),2); X=[a-r*b for a,b in zip(T,S)]
        mass=4*N*n*(2*n+3)
        mu=F(9*(n-2),2*n*(2*n+3))
        nu=F(-(n-2)*(n*n-22*n+48),4*n*n*(2*n+3))
        assert X[-1]==mass and X[2]==mass*mu and X[1]==mass*(mu+F(1,n))
        assert X[0]==mass*(nu+3*mu/n+F(1,n*n))
        v=[(k,F((n-2*k)**2,n*k*(n-k))) for k in range(1,n//2+1)]
        if n==8:
            co=[(1,F(1,64)),(2,F(35,64)),(4,F(105,8))]
            mix=[(k,c*moments(two_value(n,k))[-1]/mass) for k,c in co]
        else:
            mix=find_mixture(v,mu,nu)
            co=[(k,c*mass/moments(two_value(n,k))[-1]) for k,c in mix]
        vv=dict(v)
        assert sum(c for k,c in mix)==1
        assert sum(c*vv[k] for k,c in mix)==mu
        assert sum(c*vv[k]**2 for k,c in mix)==nu
        assert all(c>0 for _,c in co)
        assert [sum(c*moments(two_value(n,k))[j] for k,c in co) for j in range(4)]==X
        # Sharpness against the nonnegative Gram determinant P_n.
        assert S[1]-S[2]-F(S[3],n)>0
        assert T[1]-T[2]-F(T[3],n)==r*(S[1]-S[2]-F(S[3],n))
        print('uniform',n,'r=',r,'orbits=',','.join(f'{k}:{c}' for k,c in co))


def mono(d): return [0]*d+[1]


def bernstein(p,a,b):
    # p(a+(b-a)*x) in ordinary basis, then degree-preserving Bernstein.
    d=len(p)-1
    coeff=[sum(p[k]*comb(k,j)*a**(k-j)*(b-a)**j for k in range(j,d+1)) for j in range(d+1)]
    return [sum(coeff[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]


def verify_weight_box():
    T=F(117,100)
    assert T**7>3
    base=add(mono(0),scale(mono(11),15));base[0]=41
    P=add(mul(base,[1]*4),scale(mul([-1,1],mul([1]*7,[1]*7)),-27))
    Q=add(mul(base,add(scale(mono(4),T**7),[-1])),
          scale(mul(add(scale(mono(7),T**4),[-1]),add(scale(mono(7),T**4),[-1])),-27))
    for name,p in [('lower endpoint',P),('upper endpoint',Q)]:
        coeff=bernstein(p,F(1),T)
        assert min(coeff)>0
        print('weighted K8',name,'degree',len(p)-1,'all Bernstein coefficients positive')


if __name__=='__main__':
    verify_uniform();verify_weight_box()
    print('PASS 15 sharp uniform reserves, 31 strict Bernstein controls')
