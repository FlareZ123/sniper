"""Exact rational certificates for the six-shift theorem and its sharp limit.

Run with Python 3, no dependencies. The large-n analytic argument is separate.
"""
from fractions import Fraction as F
from math import comb, gcd as int_gcd, lcm

def trim(p):
    p=list(p)
    while p and p[-1]==0:p.pop()
    return p

def mul(p,q):
    if not p or not q:return []
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return trim(r)

def add(p,q):
    r=[F(0)]*max(len(p),len(q))
    for i,a in enumerate(p):r[i]+=a
    for i,b in enumerate(q):r[i]+=b
    return trim(r)

def sub(p,q):return add(p,scale(q,F(-1)))
def scale(p,a):return trim([x*a for x in p])
def monic(p):return scale(p,1/p[-1]) if p else []

def divrem(p,q):
    assert q
    r=list(p);a=[F(0)]*max(0,len(p)-len(q)+1)
    while len(r)>=len(q):
        k=len(r)-len(q);z=r[-1]/q[-1];a[k]=z
        for i,b in enumerate(q):r[i+k]-=z*b
        r=trim(r)
    return trim(a),r

def gcd(p,q):
    while q:p,q=q,divrem(p,q)[1]
    return monic(p)

def orthogonal(n,beta):
    p=[F(1)];q=[F(0),F(1)]
    if n==0:return p
    for i in range(1,n):p,q=q,sub([F(0)]+q,scale(p,beta(i)))
    return q

def gegen(n):return orthogonal(n,lambda i:F(i*(i+2),(2*i+1)*(2*i+3)))
def cheb(n):return orthogonal(n,lambda i:F(1,4))

def certificate(n,k):
    p=gegen(n+k);q=mul(gegen(n),cheb(k-1));g=gcd(p,q)
    p,r=divrem(p,g);assert not r
    q,r=divrem(q,g);assert not r
    assert p[-1]==q[-1]==1 and len(p)==len(q)+1
    steps=0
    while len(q)>1:
        _,r=divrem(p,q);r=scale(r,F(-1))
        assert len(r)==len(q)-1 and r[-1]>0,(n,k,steps)
        p,q=q,monic(r);steps+=1
    assert q==[F(1)]
    return len(g)-1,steps

def Q(n):
    return [F(comb(2*j,j)//(j+1)*comb(n,2*j)) for j in range(n//2+1)]

def primitive(p):
    den=lcm(*(x.denominator for x in p))
    ints=[int(x*den) for x in p]
    content=int_gcd(*ints)
    return [F(x//content) for x in ints]

def sharpness():
    p=add(Q(35),scale(mul(Q(7),Q(28)),F(400)))
    assert len(p)==18
    q=[i*p[i] for i in range(1,len(p))]
    seq=[primitive(p),primitive(q)]
    while len(seq[-1])>1:
        r=scale(divrem(seq[-2],seq[-1])[1],F(-1))
        assert r
        seq.append(primitive(r))
    assert [len(r)-1 for r in seq]==list(range(17,-1,-1))
    v=[]
    for inf in [-1,1]:
        signs=[(1 if r[-1]>0 else -1)*inf**(len(r)-1) for r in seq]
        word=''.join('+' if s>0 else '-' for s in signs)
        count=sum(a!=b for a,b in zip(signs,signs[1:]))
        v.append(count)
        print('Sturm at',inf,'infinity:',word,'variations',count)
    assert v==[16,1]
    print('PASS: weight-7 endpoint mixture has precisely 15 of 17 real gamma roots')

if __name__=='__main__':
    total=0;step_total=0
    for k in range(2,7):
        shared=0;steps=0
        for n in range(24):
            c,s=certificate(n,k);shared+=c;steps+=s;total+=1
        step_total+=steps
        print(f'k={k}: 24 exact pairs, gcd-degree total {shared}, positive PRS steps {steps}')
    print(f'PASS: {total} pairs; {step_total} positive PRS steps')
    sharpness()
