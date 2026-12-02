from itertools import permutations
from fractions import Fraction
from math import isqrt

def distance(rows):
    d=9
    for mask in range(1,16):
        x=0
        for i in range(4):
            if mask>>i&1: x^=rows[i]
        d=min(d,mask.bit_count()+x.bit_count())
    return d

def rows(b):
    return [sum(int(b[5*i+j])<<j for j in range(5)) for i in range(4)]

def prog(A,v,M):
    return rows([b for j in range(10) for b in (((A-j*v)%M)&1,1)])

def class_witness(p,r):
    M=p**r
    ans={}
    for v in range(1,M):
        if v%p==0: continue
        char=pow(v%p,(p-1)//2,p)
        if char in ans: continue
        for A in range(M):
            if distance(prog(A,v,M))==4:
                ans[char]=(A,v)
                break
        if len(ans)==2: break
    return ans

ps=[p for p in range(3,1000,2) if all(p%d for d in range(2,isqrt(p)+1))]
assert len(ps)==167
nchecks=0
for p in ps:
    a=class_witness(p,1)
    if p==5: assert not a
    else: assert len(a)==2,(p,a); nchecks+=2
for p in (3,5,7):
    assert len(class_witness(p,2))==2; nchecks+=2
assert len(class_witness(5,3))==2; nchecks+=2
assert nchecks==340
print('class checks',nchecks)
for p in permutations(range(4)):
    for w in range(16):
        assert distance([(15^(1<<p[i]))|((w>>i&1)<<4) for i in range(4)])==4

def walsh(W):
    h=1
    while h<len(W):
        for i in range(0,len(W),2*h):
            for j in range(i,i+h):
                a,b=W[j],W[j+h];W[j]=a+b;W[j+h]=a-b
        h*=2
    return list(map(abs,W))

N=16
W=[0]*(1<<N)
for p in permutations(range(4)):
    W[sum((15^(1<<j))<<(4*i) for i,j in enumerate(p))]=1
W=walsh(W);assert W[0]==24 and sum(W)==239616
F={}
for a in range(N):
    for b in range(a,N):
        n=b-a+1;c=[0]*(N+1)
        for u in range(1<<n):
            j=u.bit_count();c[j]+=W[u<<a]<<(n-j)
        F[a,b]=c
empty=[24]+[0]*N
B=[0]*(N+1)
for a in range(N):
    for b in range(a+1,N):
        x=[u-v-w+z for u,v,w,z in zip(F[a,b],F[a+1,b],F[a,b-1],F.get((a+1,b-1),empty))]
        assert all(t>=0 for t in x)
        span=(b//4*5+b%4)-(a//4*5+a%4)
        D=(1<<(span//2))-1
        for j,t in enumerate(x):B[j]+=D*t
q=Fraction(7,4); R=sum(t*q**j for j,t in enumerate(F[0,15]))/24; S=sum(t*q**j for j,t in enumerate(B))/24
assert R<233000000 and S<89500000000
assert 97000000000**2<2**73 and 97000000000<2**37
assert Fraction(895,970)+Fraction(192,2**74)<1
print('Walsh',sum(W),'R<233000000, B<89500000000')

# Six 18-bit prefixes, the 3x3 permutation variables and nine fixed ones.
V=[0]*(1<<9)
for p in permutations(range(3)):
    V[sum(1<<(3*i+p[i]) for i in range(3))]=1
    for a in range(4):
        r=[(1<<p[i])|24 for i in range(3)]+[7|(a<<3)]
        assert distance(r)==4
V=walsh(V)
R18=sum(w*2**(9-j.bit_count())*q**j.bit_count() for j,w in enumerate(V))/6*(2+q)**9
assert R18==Fraction(554220434797119140625,68719476736)
assert R18<2**33 and Fraction(216,1024)<Fraction(1,4)
print('R18',R18)

# Literal small residual original multiplier, independent of orbit optimization.
residual=[1,3,5,7,9,11,13,15,17,19,21,25,29,31,35]
bad=[]
for n in residual:
    found=False
    for a in range(n):
        for b in range(n):
            x=[a,b]
            for t in range(2,20):x.append((x[-2]-x[-1]**2)%n)
            if distance(rows([u&1 for u in x]))==4:
                found=True;break
        if found:break
    if not found:bad.append(n)
assert bad==[1,3,5,7,9,15,17,25]
print('small residual exceptions',bad)
print('PASS')
