"""Exact rational and integer diagnostics for Agent41's B review and degree-nine lift.
No graph of astronomical order is expanded: clique counts of disjoint multipartite
blocks and finite weighted blow-ups are evaluated symbolically with integers.
The universal statements are proved analytically in the accompanying manuscripts.
"""
from fractions import Fraction as F
from math import comb
from itertools import combinations

R=lambda q:3*q*q-F(2,3)*q-q**3/341-F(24,341)/q**2
q=F(4479,1000); s=F(341)
assert q**3<90-36/s
assert s/6-3*q*q+2*q/3+q**3/s+24/(s*q*q)<0
assert F(89)*10/9>F(231,50)**3
assert R(F(231,50))>F(9,10)*379/6
assert R(F(24,5))>F(379,6)
assert F(216,5)/ (F(9,10)*341**2)<F(1,846)
assert F(216,5)/379**2>F(1,4000)
assert F(1,4000)>F(3,425)**2 and F(1,4000)>F(1,64)**2
assert F(1,8)/(F(425,2)-1)**2<F(1,4000*64)
assert 64*F(251,423)**3/125<6
bound=F(125**3,160)*F(216,5)*7*(1/(6*F(94,100)*341**2)+F(111)/(F(9,10)*F(94,100)*341**4))
assert bound<6
assert F(9,10)**2*341**2/216-F(111,36)>425
assert F(36)/(F(9,10)*341**3)+F(1,6)<F(1,5)
assert F(341,5)-F(128,341)>60
print('good edge bound:',float(bound), 'exact:',bound)

def rootfloor(x,d):
    if x<2:return x
    a=1<<((x.bit_length()+d-1)//d)
    while True:
        b=((d-1)*a+x//a**(d-1))//d
        if b>=a: return a
        a=b

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def realize(target,initial=None):
    r=len(target)-1
    c=[0]*(r+1) if initial is None else list(initial)
    c[0]=1
    for j in range(r,1,-1):
        residual=target[j]-c[j]
        assert residual>=0,(r,j,'negative residual')
        while residual:
            h=rootfloor(residual,j)
            assert h**j<=residual<(h+1)**j
            for i in range(1,j+1): c[i]+=comb(j,i)*h**i
            residual-=h**j
    assert c[1]<=target[1],(r,'vertex budget')
    c[1]=target[1]
    assert c==target

def bracket(f):
    a=f[-2]; d=len(f)-1
    def numerator(q):
        return sum(f[j]*(-a*q)**j*1000**(d-j) for j in range(d+1))
    assert numerator(999)*numerator(1001)<0

for d in range(2,7):
    # A finite threshold matters: n=M**(5*(d+1)) fails already at d=2.
    # This larger exact scale passes; the proof works for all sufficiently large n.
    M=10**(2*d+8); U=F(1,M**(d+1)); n=M**(20*(d+1))
    f=[1]+[int(M**(d-j)*U**(2*j+1)*n**(2*j)) for j in range(1,d)]+[1]
    even=[0]*(2*d+1);even[::2]=f
    realize(mul(even,[1,n,int(U*n*n),1]));bracket(f)
    print('order d',d,'PASS')
for r in (7,8):
    n=10**60
    if r==7:
        lam=F(1715,10000); eps=F(1,10**6); L=4/lam+eps;k=int(n/L)
        a=int(lam*k*k);u=int(k*k/lam);quot=[1,n,u,1]
    else:
        lam=F(5278,10000);tau=sigma=F(1,1000);g=1/lam;eta=(5+tau**4)/lam;L=(10+4*tau**3+sigma**3-g)/lam;k=int(n/L)
        a=int(lam*k*k);u=int(eta*k*k);quot=[1,n,u,int(g*k**3),k]
    realize(mul([1,0,a,0,1],quot));bracket([1,a,1]);print('sharp',r,'PASS')

s=F(379);y=F(41389,10000);T=90-36/s;E=T/s+s/6
D=T-(19+y**3);Z=E-(12+3*y*y)-2*D
assert D>0 and Z>0 and 3+3*y+D+Z<s
weights=[F(1)]*6+[y-1]*3+[D,Z]
edges=set(combinations(range(6),2))
for i in range(3):
    for j in range(3):
        if i!=j: edges.add((j,i+6))
edges.update(combinations(range(6,9),2));edges.update([(0,9),(1,9),(0,10)])
def counts(ws):
    out=[1]+[0]*9
    for j in range(1,7):
        for C in combinations(range(len(ws)),j):
            if all(e in edges for e in combinations(C,2)):
                x=1
                for i in C:x*=ws[i]
                out[j]+=x
    return out
assert counts(weights)[2:7]==[E,T,15,6,1]
L=s+F(1,1000);h=F(1,10**7);B6=1+h**6;B5=6+7*h**5;B4=15+21*h**4;B3=(B4-B5/L)*B5/B6;B2=B3/L+B6*L/B5
w=B3-T-35*h**3;z=B2-E-2*w-35*h**2
assert w>0 and z>0 and sum(weights)+w+z+20*h<L
weights.extend([w,z]);edges.update([(0,11),(1,11),(0,12)])
assert counts(weights)[2:7]==[B2-35*h**2,B3-35*h**3,B4-21*h**4,B5-7*h**5,B6-h**6]
for power in (40,60,90):
    n=10**power;k=int(n/L);a1=int(B3/L*k*k);a2=int(B5/L*k**4);u=int(B6*L/B5*k*k)
    realize(mul([1,0,a1,0,a2,0,1],[1,n,u,1]),counts([int(k*w) for w in weights]));bracket([1,a1,a2,1]);print('degree nine exact lift n=10^'+str(power),'PASS')
