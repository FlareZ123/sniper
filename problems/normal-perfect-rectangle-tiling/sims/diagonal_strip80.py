"""Integer certificates for equal-diagonal half-strip, W in [0.99999,1].
All endpoints / D.  h(x)=sqrt(1-x*x), g(x)=x/h(x).
"""
from math import isqrt
D=100000
W0,D1=D-1,D
BS=[(12500,12535),(1310,1350),(4230,4280),(3260,3320),(3550,3630),(3440,3560)]

def B(i):return BS[min(i,5)]
def H(x):
    assert 0<x<D
    l=isqrt(D*D-x*x);u=l+1
    assert 0<l and l*l<=D*D-x*x<u*u
    return l,u

def G(x):
    l,u=H(x)
    a=D*x//u;b=(D*x+l-1)//l
    assert a*u<=D*x<=b*l
    return a,b

def root_sign(l,u,neighbors):
    assert H(l)[0] > H(W0-l)[1]+sum(H(W0-l-B(j)[1])[1] for j in neighbors)
    assert H(u)[1] < H(D1-u)[0]+sum(H(D1-u-B(j)[0])[0] for j in neighbors)

for i in range(7):
    root_sign(*B(i),[j for j in (i-1,i+1) if j>=0])
for x,W,sgn in [(3500,W0,1),(3560,D1,-1)]:
    if sgn==1:assert H(x)[0]>H(W-x)[1]+2*H(W-2*x)[1]
    else:assert H(x)[1]<H(W-x)[0]+2*H(W-2*x)[0]

# Coefficients of the finite-difference equation (a+beta+sum c)t_i
# = a + sum c(1-t_j), scaled by D. They are secants of g over
# the indicated full interval, not derivative estimates at an orbit.
def Grange(l,u):return G(l)[0],G(u)[1]
def coefs(i):
    l,u=B(i);js=[j for j in (i-1,i+1) if j>=0]
    a=Grange(W0-u,D1-l);beta=Grange(l,u)
    c=[Grange(W0-u-B(j)[1],D1-l-B(j)[0]) for j in js]
    return a,beta,c,js

T=[(0,D)]*7
for k in range(8):
    nextT=[]
    for i,(l,u) in enumerate(T):
        a,b,c,js=coefs(i)
        def nb(j):
            if i==6 and j==5: return min(T[5][0],T[6][0]),max(T[5][1],T[6][1])
            return T[min(j,6)]
        botN=D*a[0]+sum(ci[0]*(D-nb(j)[1]) for ci,j in zip(c,js))
        topN=D*a[1]+sum(ci[1]*(D-nb(j)[0]) for ci,j in zip(c,js))
        botD=a[1]+b[1]+sum(ci[1] for ci in c)
        topD=a[0]+b[0]+sum(ci[0] for ci in c)
        assert min(botD,topD)>0
        lb=botN//botD;ub=(topN+topD-1)//topD
        nextT.append((max(l,lb),min(u,ub)))
    T=nextT
    assert all(0<=l<=u<=D for l,u in T)
print('PASS 14 root signs plus two reference signs')
print('Derivative quotient bounds /100000:',T)
assert all(D//2<l<=u<D for l,u in T)
# Uniform no-swap bounds: max b = .12535; max a/c = .9869;
# min a/c = .86114. All h(a/c) are between .16 and .51.
assert H(12535)[0]>98690
assert H(98690)[0]>16000>12535
assert H(86114)[1]<51000<86114
# Areas > .01, using b>=.0131 and h(b)>.9869, or a/c>=.86114 and h>.16.
assert 1310*98690>D*D//100 and 86114*16000>D*D//100
print('PASS all secant quotients strictly within (1/2,1); all areas > 1/100')
