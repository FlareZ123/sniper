from math import gcd
from random import Random

def move(n,B,M,t,l,divide=False):
    p=B**t
    x=n//p%B**l
    if divide:
        assert x%M==0
        return n-(M-1)*(x//M)*p
    return n+(M-1)*x*p

def prefix(n,B,M,t,divide=False):
    p=B**t; a,c=divmod(n,p)
    if divide:
        assert a%M==0
        return (a//M)*p+c
    return (a*M)*p+c

def bezout(b,k):
    for q in range(b):
        if (1+k*q)%b==0:return (1+k*q)//b,q
    raise AssertionError

def sim(n,C,b,k,t,l=None,divide=False):
    B,M=C**b,C**k
    L,q=bezout(b,k)
    r=next(r for r in range(b) if (t+k*r)%b==0)
    p=(t+k*r)//b
    a=n*M**r;steps=r
    if l is None:
        a=prefix(a,B,M,p,divide);steps+=1
    else:
        for _ in range(q*l):a=prefix(a,B,M,p);steps+=1
        a=move(a,B,M,p,L*l,divide);steps+=1
        for _ in range(q*l):a=prefix(a,B,M,p,True);steps+=1
    for _ in range(r):
        assert a%M==0;a//=M;steps+=1
    expected=prefix(n,C,M,t,divide) if l is None else move(n,C,M,t,l,divide)
    assert a==expected,(n,C,b,k,t,l,divide,a,expected)
    assert steps<=2*(b-1)+1+(0 if l is None else 2*q*l)
    return a,steps

def encode(word,C):return sum(x*C**(2*i) for i,x in enumerate(word))

def sparse_merge(word,C,b,i):
    n=encode(word,C);steps=0;j=2*i+2
    for p in (j-2,j-1):
        n,c=sim(n,C,b,1,p,1);steps+=c
    v=word[i]+word[i+1];rem=v%C;carry=v//C
    def shift(p,delta):
        nonlocal n,steps
        if delta>0:
            for _ in range(delta):
                n,c=sim(n,C,b,1,p,None);steps+=c;p+=1
        else:
            for _ in range(-delta):
                assert p>=1 and n//C**(p-1)%C==0
                n,c=sim(n,C,b,1,p-1,None,True);steps+=c;p-=1
    later=i+2<len(word)
    if not carry:shift(j,-2)
    elif rem:
        shift(j,-2);shift(j-1,1)
        if later:shift(j+1,1)
    else:
        shift(j+1,-3)
        if later:shift(j-1,1)
    target=word[:i]+([rem] if rem else [])+([1] if carry else [])+word[i+2:]
    assert n==encode(target,C),(word,C,b,i,n,encode(target,C))
    return steps

if __name__=='__main__':
    rng=Random(170415);checks=0;maxsteps=0;prefixchecks=0;mergechecks=0
    for _ in range(30000):
        C=rng.randrange(2,9);b=rng.randrange(1,8);k=rng.randrange(1,8)
        if gcd(b,k)>1:continue
        n=rng.randrange(1,C**rng.randrange(1,14));t=rng.randrange(0,14);l=rng.randrange(1,5)
        x=n//C**t%C**l;div=x%C**k==0 and bool(rng.randrange(2))
        _,c=sim(n,C,b,k,t,l,div);checks+=1;maxsteps=max(maxsteps,c)
        a=n//C**t;div=a%C**k==0 and bool(rng.randrange(2))
        sim(n,C,b,k,t,None,div);prefixchecks+=1
    for _ in range(15000):
        C=rng.randrange(2,10);b=rng.randrange(1,8)
        w=[rng.randrange(1,C) for _ in range(rng.randrange(2,16))]
        sparse_merge(w,C,b,rng.randrange(len(w)-1));mergechecks+=1
    print('bounded alignment block checks:',checks,'prefix checks:',prefixchecks,'maximum steps:',maxsteps,'sparse rewrites:',mergechecks,'PASS')
