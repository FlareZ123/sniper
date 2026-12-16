"""Exact diagnostics for the binary inverse-gap trace lemma; not proof premises."""
from random import Random

def poly(d,S):
    p=[0]*d
    for k in S:
        q,r=divmod(k,d); p[r]+=1<<q
    return p

def add(a,b): return [x+y for x,y in zip(a,b)]
def mul(d,a,b):
    c=[0]*d
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            q,r=divmod(i+j,d); c[r]+=(x*y)<<q
    return c

def val(d,p):
    return min((i+d*((abs(x)&-abs(x)).bit_length()-1) for i,x in enumerate(p) if x), default=10**100)

def check_pair(d,U,V,N):
    A,B=poly(d,U),poly(d,V)
    A2,B2=poly(d,[2*u for u in U]),poly(d,[2*v for v in V])
    T=add(mul(d,B,A2),mul(d,A,B2))
    assert val(d,T)==val(d,add(A,B))<2*d,(d,U,V,N,T)

rng=Random(3210); square=0; pairs=0; critical_half=0
for d in range(1,14):
    for mask in range(1<<(d-1)):
        U=[0]+[j for j in range(1,d) if mask>>(j-1)&1]
        a=poly(d,U); sq=mul(d,a,a); sq[0]+=1
        assert val(d,sq)<2*d
        square+=1
for _ in range(8000):
    d=rng.randrange(2,40)
    u=rng.randrange(1,3*d)
    U=[0]+[j for j in range(1,u) if rng.random()<rng.random()]+[u]
    A=poly(d,U); V=[0]; F=A[:]; F[0]-=1
    while True:
        N=val(d,F)
        if N>5*d: break
        if len(V)>1 and N>u+max(V)+1 and N>d:
            check_pair(d,U,V,N); pairs+=1
            critical_half+=2*U[1]==d
        q,r=divmod(N,d)
        inc=mul(d,A,poly(d,[N]))
        F=add(F,inc); V.append(N)
print(f'PASS {square} exact square obstructions; {pairs} inverse-gap trace checks ({critical_half} half-d first gaps)')
