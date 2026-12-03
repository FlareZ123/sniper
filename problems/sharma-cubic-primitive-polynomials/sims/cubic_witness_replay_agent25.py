"""Independent exact witness search for the full-order primitive cubic test.
Input q p pairs; output q p lambda, using a lexicographic primitive modulus
for extension fields. The cubic multiplication uses X^4=lambda+(1-lambda)X.
"""
import sys
from functools import lru_cache

def factors(n):
    out=[]; d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0: n//=d
        d=3 if d==2 else d+2
    if n>1: out.append(n)
    return out

def powm(a,k,mul,one):
    b=one
    while k:
        if k&1: b=mul(b,a)
        k//=2
        if k: a=mul(a,a)
    return b

def digits(a,p,e):
    out=[]
    for _ in range(e): out.append(a%p);a//=p
    return tuple(out)

def encode(a,p):
    v=0
    for x in reversed(a):v=v*p+x
    return v

def field(q,p):
    e=0;t=q
    while t%p==0:t//=p;e+=1
    assert t==1 and e
    if e==1:
        return (lambda a,b:(a+b)%p),(lambda a,b:(a-b)%p),(lambda a,b:a*b%p)
    one=(1,)+(0,)*(e-1); x=(0,1)+(0,)*(e-2)
    divs=factors(q-1)
    def make(c):
        def mul(a,b):
            v=[0]*(2*e-1)
            for i,ai in enumerate(a):
                for j,bj in enumerate(b):v[i+j]+=ai*bj
            for i in range(2*e-2,e-1,-1):
                z=v[i]%p
                for j,cj in enumerate(c):v[i-e+j]-=z*cj
            return tuple(z%p for z in v[:e])
        return mul
    for i in range(1,q):
        if not i%p:continue
        mul=make(digits(i,p,e))
        if powm(x,q-1,mul,one)==one and all(powm(x,(q-1)//d,mul,one)!=one for d in divs):break
    else: raise AssertionError((q,p,'base'))
    @lru_cache(maxsize=8192)
    def D(a):return digits(a,p,e)
    def add(a,b):return encode(tuple((x+y)%p for x,y in zip(D(a),D(b))),p)
    def sub(a,b):return encode(tuple((x-y)%p for x,y in zip(D(a),D(b))),p)
    def product(a,b):return encode(mul(D(a),D(b)),p)
    return add,sub,product

def solve(q,p):
    add,sub,mul=field(q,p)
    B=q-1; M=q**3-1; divs=sorted(set(factors(B)+factors(q*q+q+1)))
    # Full order of X is checked independently of lambda's primitivity.
    # Primitive-lambda filtering only saves work.
    bdiv=factors(B)
    X=(0,1,0); one=(1,0,0)
    for lam in range(1,q):
        if any(powm(lam,B//d,mul,1)==1 for d in bdiv):continue
        def cubic(a,b):
            a0,a1,a2=a;b0,b1,b2=b
            c0=mul(a0,b0); c1=add(mul(a0,b1),mul(a1,b0))
            c2=add(add(mul(a0,b2),mul(a1,b1)),mul(a2,b0))
            c3=add(mul(a1,b2),mul(a2,b1));c4=mul(a2,b2)
            return (add(c0,mul(lam,sub(c4,c3))),add(sub(c1,c3),mul(sub(1,lam),c4)),sub(c2,c3))
        if powm(X,M,cubic,one)!=one:continue
        if any(powm(X,M//d,cubic,one)==one for d in divs):continue
        assert powm(lam,B,mul,1)==1
        return lam
    raise AssertionError((q,p,'no witness'))

if __name__=='__main__':
    count=0;maximum=0
    for line in sys.stdin:
        q,p=map(int,line.split());lam=solve(q,p)
        print(q,p,lam);count+=1;maximum=max(maximum,lam)
    print('PASS',count,'witnesses; maximum encoded lambda',maximum,file=sys.stderr)
