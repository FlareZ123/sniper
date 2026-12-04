from fractions import Fraction as F
from math import comb
from itertools import combinations

# Exact rational checks for the box used by the repair certificate.
k0=F(75,10**6)
assert F(3,7)*F(3,2)**2<1
assert F(1,10)>F(5,63)*F(11,10)**2
assert 1-2*F(5,63)*F(3,2)>0
assert 7*F(11,210)**3<F(1,900)
assert F(1,25)**6*7**7>F(1,900)
assert k0**2*F(3,2)**4>F(1,10**8)
assert k0**2*22**4>F(1,900)

def rootfloor(x,d):
    if x<2:return x
    a=1<<((x.bit_length()+d-1)//d)
    while True:
        b=((d-1)*a+x//a**(d-1))//d
        if b>=a:return a
        a=b

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def realize(target,initial):
    c=list(initial);r=len(c)-1
    for j in range(r,1,-1):
        residual=target[j]-c[j]
        assert residual>=0,(j,'negative residual')
        while residual:
            h=rootfloor(residual,j)
            assert h**j<=residual<(h+1)**j
            for i in range(1,j+1):c[i]+=comb(j,i)*h**i
            residual-=h**j
    assert c[1]<=target[1], 'vertex budget'
    c[1]=target[1];assert c==target

def bracket(f):
    a=f[-2]; d=len(f)-1
    def numerator(q):return sum(f[j]*(-a*q)**j*1000**(d-j) for j in range(d+1))
    assert numerator(999)*numerator(1001)<0

# Four enlarged shared classes, three unit unshared classes.
a0=F(13,10);y=F(3221,1000);L=F(781,10)
weights=[a0]*4+[F(1)]*3+[y-a0]*4
edges=set(combinations(range(7),2))
for i in range(4):
    for j in range(4):
        if i!=j:edges.add((j,i+7))
edges.update(combinations(range(7,11),2))
def counts(ws):
    out=[1]+[0]*10
    for j in range(1,8):
        for C in combinations(range(len(ws)),j):
            if all(e in edges for e in combinations(C,2)):
                x=1
                for i in C:x*=ws[i]
                out[j]+=x
    return out
C=counts(weights)
for j in range(1,8):
    assert C[j]==sum(comb(4,i)*comb(3,j-i)*a0**i for i in range(5) if 0<=j-i<=3)+(comb(4,j)*(y**j-a0**j) if j<=4 else 0)

def coeff(H4,H5,H6,H7):
    q=H7/H6; B=(H5-q*H4)/(L-q);A=(H4-B)*B/H6
    return A,B,H6/B,H7/B
A,B,U,V=coeff(*C[4:8]); T=L*A+V; E=A+U
w=(T-C[3])/y**2;z=(E-C[2]-2*y*w)/y
assert min(A,B,U,V,w,z)>0 and sum(weights)+w+z<L
assert B/L**4>k0**2
print('degree ten rational construction exact squared constant:',B/L**4)
print('approximate constant:',float(B/L**4)**.5)

eta=F(1,10**3)
H=[C[j]+comb(8,j+1)*eta**j for j in range(8)]
A,B,U,V=coeff(*H[4:8]);T=L*A+V;E=A+U
w=(T-C[3]-70*eta**3)/y**2;z=(E-C[2]-2*y*w-56*eta**2)/y
assert min(A,B,U,V,w,z)>0 and sum(weights)+w+z+27*eta<L
weights.extend([w,z]); edges.update([(0,11),(1,11),(7,11),(8,11),(0,12),(7,12)])
D=counts(weights); assert D[2]+56*eta**2==E and D[3]+70*eta**3==T
assert all(D[j]+comb(8,j+1)*eta**j==H[j] for j in range(4,8))
for power in (40,60,90):
    n=10**power;k=int(n/L);a=int(A*k*k);b=int(B*k**4);u=int(U*k*k);v=int(V*k**3)
    realize(mul([1,0,a,0,b,0,1],[1,n,u,v,k]),counts([int(k*w) for w in weights]));bracket([1,a,b,1])
    print('degree ten exact lift n=10^'+str(power),'PASS')
