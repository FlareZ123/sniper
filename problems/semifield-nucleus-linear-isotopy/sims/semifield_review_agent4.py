#!/usr/bin/env python3
"""Independent split-tensor counterexample certificate (Agent 4).

Pure finite-field arithmetic by powers of t; direct balance-algebra rank
computed over F_3, without unital normalization or F_9 coordinates.
Requires numpy only for modular row elimination.
"""
from math import gcd
import numpy as np

p, d = 3, 6
q = p**d
powers = [p**i for i in range(d)]
digits = [tuple(x//b % p for b in powers) for x in range(q)]

def encode(ds):
    return sum((int(x) % p)*b for x,b in zip(ds,powers))

def plus(x,y):
    return encode(a+b for a,b in zip(digits[x],digits[y]))

def neg(x):
    return encode(-a for a in digits[x])

def minus(x,y):
    return plus(x,neg(y))

def by_t(x):
    # t^6 = 1+2t in the quotient by t^6+t+2.
    a = digits[x]
    return encode([a[-1],a[0]+2*a[-1],*a[1:-1]])

exp = [1]
for _ in range(q-1):
    exp.append(by_t(exp[-1]))
assert exp[-1]==1 and set(exp[:-1])==set(range(1,q))
# Every nonzero class is a power of the unit t, so the quotient is a field.
exp.pop()
log = {x:i for i,x in enumerate(exp)}

def mul(x,y):
    return exp[(log[x]+log[y])%(q-1)] if x and y else 0

def power(x,n):
    if n==0: return 1
    if x==0: return 0
    return exp[(log[x]*n)%(q-1)]

def sumf(xs):
    out=0
    for x in xs: out=plus(out,x)
    return out

def cross(x,y):
    return tuple(minus(mul(x[(i+1)%3],y[(i+2)%3]),mul(x[(i+2)%3],y[(i+1)%3])) for i in range(3))

def Pmul(u,a,b,c):
    x,y,z=u
    return mul(a,z),neg(sumf([x,mul(b,y),mul(c,z)])),mul(a,y)

def polar(u,v,abc):
    x=cross(tuple(power(t,9) for t in u),Pmul(v,*abc))
    y=cross(tuple(power(t,9) for t in v),Pmul(u,*abc))
    return tuple(plus(a,b) for a,b in zip(x,y))

def flat(u):
    return [t for x in u for t in digits[x]]

basis=[tuple(b if k==i else 0 for k in range(3)) for i in range(3) for b in powers]
D=len(basis)

def rank3(a):
    a=np.asarray(a,dtype=np.int16).copy()%3
    rank=0
    for j in range(a.shape[1]):
        indices=np.flatnonzero(a[rank:,j])
        if not len(indices): continue
        i=rank+int(indices[0]); a[[rank,i]]=a[[i,rank]]
        a[rank]=(a[rank]*a[rank,j])%3  # inverse of 1 or 2 mod 3
        inds=np.flatnonzero(a[rank+1:,j])+rank+1
        a[inds]=(a[inds]-a[inds,j,None]*a[rank])%3
        rank+=1
    return rank

def balance_rank(abc):
    tensor=np.array([[flat(polar(u,v,abc)) for v in basis] for u in basis],dtype=np.int16)
    assert np.array_equal(tensor,tensor.transpose(1,0,2))
    rows=[]
    for i in range(D):
        for j in range(i+1,D):
            # Columns of the unknown D-operator: B(D e_i,e_j)=B(e_i,D e_j).
            block=np.zeros((D,D*D),dtype=np.int16)
            block[:,i*D:(i+1)*D]=tensor[:,j,:].T
            block[:,j*D:(j+1)*D]=-tensor[i,:,:].T
            rows.append(block)
    mat=np.vstack(rows)
    r=rank3(mat)
    assert r==D*D-2
    return mat.shape,r

rho=exp[2]
assert (q-1)//gcd(log[rho],q-1)==364
roots=[power(rho,i) for i in (1,9,81)]
assert roots==[9,55,149]
a,b,c=131,231,231
assert all(power(x,9)==x for x in (a,b,c))
assert neg(sumf(roots))==b
assert sumf(mul(roots[i],roots[j]) for i in range(3) for j in range(i+1,3))==mul(a,c)
assert neg(mul(mul(*roots[:2]),roots[2]))==mul(a,a)
for r in roots:
    assert sumf([power(r,3),mul(b,power(r,2)),mul(mul(a,c),r),mul(a,a)])==0
abc2=tuple(power(x,3) for x in (a,b,c))
assert abc2==(233,129,129)
E={3,27,243}; Ep={3*x%364 for x in E}
diffs=lambda x:{(a-b)%364 for a in x for b in x if a!=b}
assert not diffs(E)&diffs(Ep)
print('field primitive orbit',len(exp),'roots',roots,'coefficients',(a,b,c),abc2,'projective spectra',sorted(diffs(E)),sorted(diffs(Ep)))
for abc in [(a,b,c),abc2,(exp[1],0,0),(exp[3],0,0)]:
    shape,rank=balance_rank(abc)
    print('balance algebra',abc,'matrix',shape,'rank',rank,'dimension',D*D-rank)

# Orbit counts for the monomial examples and uniform classification.
for s,p0,k in [(3,3,1),(5,5,1),(7,7,1),(9,3,2),(25,5,2),(27,3,3),(81,3,4)]:
    v=s*s+s+1
    def census(e):
        todo=set(range(1,v)); result=[]
        while todo:
            x=min(todo); orbit={x}; y=x*e%v
            while y not in orbit:
                orbit.add(y); y=y*e%v
            assert orbit<=todo
            todo-=orbit; result.append(orbit)
        return result
    F,P=census(s),census(p0)
    assert len(F)==(v-1+2*(gcd(v,s-1)-1))//3
    assert len(P)==sum(gcd(v,pow(p0,j,v)-1)-1 for j in range(3*k))//(3*k)
    if k>1: assert p0 not in next(a for a in F if 1 in a)
    print('orbits s=',s,'center=',len(F),'prime=',len(P))
