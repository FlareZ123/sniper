"""Independent exact coconcavity checks; standard Python only."""
from math import comb
from fractions import Fraction as F

def mul(a,b,k=None):
    n=len(a)+len(b)-1 if k is None else min(k+1,len(a)+len(b)-1)
    c=[0]*n
    for i,x in enumerate(a[:n]):
        for j,y in enumerate(b[:n-i]):
            c[i+j]+=x*y
    return c

def power(a,m,k):
    r=[1]
    while m:
        if m&1:r=mul(r,a,k)
        m//=2
        if m:a=mul(a,a,k)
    return r

def cycle(l):
    return [comb(l,j) for j in range(l-1)]+[l-1]

def clique(k):
    a=[1]
    for j in range(1,k):a=mul(a,[1,j])
    return a

def check(b,A,N,mean,j,expected):
    p=mean/N;u,v=p.numerator,p.denominator
    M=[b[i]*v**N+comb(N,i)*u**(N-i)*(v-u)**i*A for i in range(j-1,j+2)]
    det=M[0]*M[2]-M[1]**2
    assert det>0 and det.bit_length()==expected
    print(N+1,N-j,p,[x.bit_length() for x in M],det.bit_length(),float(F(det,M[1]**2)))

def wedge(l,k,m,j,expected):
    a=mul(cycle(l),clique(k)); A=sum(a)
    check(power(a[::-1],m,j+1),A**m,(len(a)-1)*m,
          m*F(sum(i*x for i,x in enumerate(a)),A),j,expected)

def edge_sum(l,d,m,t,j,expected):
    a=[comb(l-1,k) for k in range(l-1)]
    b=power(a[::-1],m,j+1)
    b=mul(b,clique(d)[::-1],j+1)
    b=mul(b,power([d,1],t,j+1),j+1)
    A=sum(a)**m*sum(clique(d))*(d+1)**t
    N=(l-2)*m+(d-1)+t
    mean=m*F(sum(i*x for i,x in enumerate(a)),sum(a))
    mean+=sum((F(i,i+1) for i in range(1,d)),F(0))+F(t*d,d+1)
    check(b,A,N,mean,j,expected)

def cubic():
    a=mul(cycle(4),clique(3))
    assert a==[1,7,20,29,21,6]
    q=power([43,62],5,5)
    C=[-19719353,-54397341,-19141509,18012578]
    assert [105**5*x-84*y for x,y in zip(a,q)]==[-21*x for x in mul(C,[1,-2,1])]
    L,U=F(12,5),F(5,2)
    f=lambda a,z:sum(x*z**i for i,x in enumerate(a))
    lo=3*C[3]*L**2+2*C[2]*U+C[1]
    delta=21*L*(L-1)**2*lo/(105**5*f(a,U))
    assert f(C,L)<0<f(C,U) and lo>0 and delta>F(1,2000)
    print("cubic",f(C,L),f(C,U),lo,delta)

if __name__=="__main__":
    cubic()
    wedge(77,14,50,164,869190)
    wedge(57,16,41,61,443354)
    edge_sum(40,96,50,276,68,808513)
