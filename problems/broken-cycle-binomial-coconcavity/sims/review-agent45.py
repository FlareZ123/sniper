"""Independent exact review B and smaller finite witness, Agent45, issue 1453."""
from math import comb
from fractions import Fraction as F

def mul(a,b,J):
    c=[0]*(min(J,len(a)+len(b)-2)+1)
    for i,x in enumerate(a):
        if i>J: break
        for j,y in enumerate(b[:J+1-i]): c[i+j]+=x*y
    return c

def powpoly(a,m,J):
    b=[1]
    while m:
        if m&1: b=mul(a,b,J)
        m//=2
        if m: a=mul(a,a,J)
    return b

def val(a,x): return sum(c*x**i for i,c in enumerate(a))
A=mul([1,4,6,3],[1,3,2],5)
assert A==[1,7,20,29,21,6] and sum(A)==84
assert sum(i*a for i,a in enumerate(A))==248
C=[-19719353,-54397341,-19141509,18012578]
D=[105**5*a-84*comb(5,i)*43**(5-i)*62**i for i,a in enumerate(A)]
assert D==[-21*c for c in mul(C,[1,-2,1],5)]
L=F(12,5); U=F(5,2)
assert val(C,L)==-F(1440273121,125)
assert val(C,U)==F(12198789,2)
d=3*C[3]*L**2+2*C[2]*U+C[1]
assert d==F(4028811546,25)>0
gap=21*L*(L-1)**2*d/(105**5*val(A,U))
assert gap==F(42973989824,69005302734375)>F(1,2000)
assert F(96,100)*(F(5000000,2)-1)/(5000000+2)>F(47,100)
print("exact cubic, transverse gap, and m>=10^10 window bound PASS")

def cycle(l,edge):
    if edge: return [comb(l-1,j+1) for j in range(l-1)]
    return [l-1]+[comb(l,j+1) for j in range(1,l)]

def check(l,k,m,a,edge,j,bits):
    C=cycle(l,edge); r=len(C)-1
    K=[1]
    for h in range(2 if edge else 1,k): K=mul(K,[h,1],k)
    N=m*r+a*(len(K)-1)+edge
    H=sum(C)**m*sum(K)**a*2**edge
    q=(m*F(sum(i*x for i,x in enumerate(C)),sum(C))+
       a*F(sum(i*x for i,x in enumerate(K)),sum(K))+F(edge,2))/N
    v=q.denominator; u=q.numerator
    P=mul(powpoly(C,m,j+1),powpoly(K,a,j+1),j+1)
    if edge: P=mul(P,[1,1],j+1)
    vN=v**N
    M=[P[d]*vN+comb(N,d)*u**d*(v-u)**(N-d)*H for d in [j-1,j,j+1]]
    diff=M[0]*M[2]-M[1]**2
    assert diff>0 and diff.bit_length()==bits
    print("order",N+1,"deficiency",j,"positive difference bits",bits)
    return N
assert check(77,14,50,50,False,164,869190)==4450
assert check(48,178,42,2,True,49,1410891)==2285
assert check(42,363,47,1,True,56,2567383)==2242
print("PASS independent exact finite coconcavity witnesses")
