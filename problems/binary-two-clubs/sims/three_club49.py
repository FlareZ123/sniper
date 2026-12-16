"""Exact certificate for the A=1,B!=0 branch of the binary 3-club proof.
No dependencies, random tests, finite-field-size extrapolation or floating point.
The first identities hold in GF(2)[c,r]; the final table is in GF(32).
The analytic proof explains why every hypothetical solution reduces to these identities.
"""
from itertools import permutations

def pmul(p,q):
    out=set()
    for i,j in p:
        for k,l in q:
            out.symmetric_difference_update({(i+k,j+l)})
    return out

def ppow(p,n):
    out={(0,0)}
    while n:
        if n&1: out=pmul(out,p)
        n>>=1; p=pmul(p,p)
    return out

class Rat:
    def __init__(self,num,den=None):
        self.num=num; self.den={(0,0)} if den is None else den
        assert self.den
    def __add__(a,b):
        return Rat(pmul(a.num,b.den)^pmul(b.num,a.den),pmul(a.den,b.den))
    def __mul__(a,b):
        return Rat(pmul(a.num,b.num),pmul(a.den,b.den))
    def __truediv__(a,b):
        return Rat(pmul(a.num,b.den),pmul(a.den,b.num))
    def __pow__(a,n):
        return Rat(ppow(a.num,n),ppow(a.den,n))
    def __eq__(a,b):
        return pmul(a.num,b.den)==pmul(b.num,a.den)

c,r,one=Rat({(1,0)}),Rat({(0,1)}),Rat({(0,0)})
a=r/c; b=c*c/r; t=c+c*c*(r+one/r)
v=(c**3*r**4+c**2*r**3+c*r**2+r**3)/(c**5*(r**2+one))
w=(c**5+c**4*r+c**3*r**2+c**2*r)/(r**4+r**2)
P={(5,0),(6,1),(4,1),(1,2),(6,3),(4,3),(2,3),(0,3),(1,4),(6,5),(4,5),(5,6)}
Q={(6,0),(5,1),(3,1),(6,2),(4,2),(2,2),(3,3),(1,3),(6,4),(4,4),(2,4),(0,4),(3,5),(1,5),(6,6),(4,6),(2,6),(5,7),(3,7),(6,8)}
assert v*w+c**3+c+t==Rat(P,{(3,5),(3,1)})
assert c**7*v+c**4*a**2*b+c**2*t+c**2*a**3*w+c**2*v*w+c*a*b**2+c+t+a**3*b**3+v*b**3+w==Rat(Q,{(1,6),(1,2)})
p1=set()
for i,j in P:p1.symmetric_difference_update({(0,j)})
assert p1==ppow({(0,1),(0,0)},6)
U=[0xa2aaa0,0x1414544,0x2aa08,0x1554541,0x822222,0x50544,0xa0a828,0x1141440]
V=[0x1541110,0xaa2800,0x415101,0xa2a882,0x1550110,0x8a0a20]
def unpack(xs):
    return {(i,j) for j,a in enumerate(xs) for i in range(a.bit_length()) if (a>>i)&1}
assert pmul(unpack(U),P)^pmul(unpack(V),Q)==pmul(pmul({(12,0)},ppow({(1,0),(0,0)},8)),ppow({(5,0),(2,0),(0,0)},2))
print('Bivariate rational reductions and Bezout identity: PASS')
MOD=37
def bitrem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a
assert all(bitrem(MOD,d) for d in range(2,8))
def mul(a,b):
    out=0
    while b:
        if b&1:out^=a
        b>>=1; a<<=1
        if a&32:a^=MOD
    return out
def pw(a,n):
    out=1
    while n:
        if n&1:out=mul(out,a)
        n>>=1; a=mul(a,a)
    return out
def inv(a):
    assert a
    return pw(a,30)
def product(xs):
    out=1
    for a in xs:out=mul(out,a)
    return out
def plus(xs):
    out=0
    for a in xs:out^=a
    return out
def trim(p):
    while p and not p[-1]:p.pop()
    return p
def div(p,q):
    p=p[:]; z=[0]*max(0,len(p)-len(q)+1)
    while p and len(p)>=len(q):
        d=len(p)-len(q); a=mul(p[-1],inv(q[-1]));z[d]=a
        for i,b in enumerate(q):p[i+d]^=mul(a,b)
        trim(p)
    return trim(z),p
def evalc(terms):
    out=[0]*(max(j for i,j in terms)+1)
    for i,j in terms:out[j]^=pw(2,i)
    return trim(out)
p,q=evalc(P),evalc(Q)
while q:p,q=q,div(p,q)[1]
g=[mul(x,inv(p[-1])) for x in p]
assert g==[1,8,1] and 6^14==8 and mul(6,14)==1
print('GF32 gcd:',g,'roots: 6,14')
def coefficients(B,C):
    h=[]
    for i in range(32):
        x=1 if i in (0,2,4,6) else 0
        for j,k in [(2,1),(3,B),(4,1),(6,1),(7,B^C)]:
            if i>=j:x^=mul(k,h[i-j])
        h.append(x)
    return h
def det(M):
    return plus(product(M[i][j] for i,j in enumerate(p)) for p in permutations(range(len(M))))
B=2
for R in (6,14):
    a=mul(R,inv(B)); b=mul(pw(B,2),inv(R)); C=B^mul(pw(B,2),R^inv(R))
    v=mul(plus([product([pw(B,3),pw(R,4)]),product([pw(B,2),pw(R,3)]),mul(B,pw(R,2)),pw(R,3)]),inv(mul(pw(B,5),pw(R^1,2))))
    w=mul(plus([pw(B,5),mul(pw(B,4),R),mul(pw(B,3),pw(R,2)),mul(pw(B,2),R)]),inv(pw(R,4)^pw(R,2)))
    h=coefficients(B,C)
    a11=mul(B,pw(w,2));a12=pw(v,2);a21=pw(b,5);a22=pw(a,5)
    delta=mul(a11,a22)^mul(a12,a21);assert delta
    x=mul(mul(h[19],a22)^mul(a12,h[21]),inv(delta))
    y=mul(mul(a11,h[21])^mul(h[19],a21),inv(delta))
    d=[0,1,a,v,x];e=[0,B,b,w,y]
    M=[[0 if i==j else pw(d[j-i],1<<i) if i<j else pw(e[i-j],1<<j) for j in range(5)] for i in range(5)]
    for k in range(1,31):
        J=[i for i in range(5) if (k>>i)&1]
        assert det([[M[i][j] for j in J] for i in J])==h[k]
    assert h[31]==1 and det(M)==0
    print('r,a,b,v,w,C,delta,d4,e4,det,h31 =',R,a,b,v,w,C,delta,x,y,det(M),h[31])
print('PASS: all algebraic cases of the finite residual branch excluded')
