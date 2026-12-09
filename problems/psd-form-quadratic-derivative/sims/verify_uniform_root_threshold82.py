"""Exact replay of uniform K_n moment threshold. Python stdlib only."""
from fractions import Fraction as F
from math import comb, prod
from itertools import permutations

# Full-space sign-subset mixtures for 2 <= n <= 45.
def sign_lift(n):
    m3=F(n+3); m21=F(n+9,15); m111=F(1,5)
    mass=n*m3+3*n*(n-1)*m21+n*(n-1)*(n-2)*m111
    u=(n*m3+n*(n-1)*m21)/mass; v=n*m3/mass
    assert mass==F(2*n*(n+1)*(n+4),5)
    assert u==F(n*n+23*n+36,6*(n+1)*(n+4))
    assert v==F(5*(n+3),2*(n+1)*(n+4))
    k=next(k for k in range(1,n) if F(1,k+1)<=u<=F(1,k))
    a,b=F(1,k+1),F(1,k); low=(a+b)*u-a*b
    high=(1+F(1,n))*u-F(1,n)
    assert low<=v<=high
    t=(u-a)/(b-a); h=(u-F(1,n))/(1-F(1,n))
    eta=(v-low)/(high-low) if high>low else F(0)
    weights=[(k,(1-eta)*t),(k+1,(1-eta)*(1-t)),(1,eta*h),(n,eta*(1-h))]
    assert all(w>=0 for _,w in weights) and sum(w for _,w in weights)==1
    # Direct normalized pure, ordered-pair and triple coefficients.
    assert mass*sum(w*F(1,n*j*j) for j,w in weights)==m3
    assert mass*sum(w*F(j-1,n*(n-1)*j*j) for j,w in weights)==m21
    if n>=3:
        assert mass*sum(w*F((j-1)*(j-2),n*(n-1)*(n-2)*j*j) for j,w in weights)==m111

# At 46 vertices: four exact orbit-average identities on H_46.
X=[(1,-1),(1,1,-2),(1,1,-1,-1),(1,1,1,-1,-1,-1)]
def basis(x):
    p=lambda j:sum(a**j for a in x)
    return (p(6),p(4)*p(2),p(3)**2,p(2)**3)
def det(M):
    return sum((-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))*prod(M[i][p[i]] for i in range(len(p))) for p in permutations(range(len(M))))
def ev(counts,values,x):
    n=sum(counts);cs=list(counts);acc=0
    def go(i,s,m):
        nonlocal acc
        if i==len(x):acc+=m*s**6;return
        for j,v in enumerate(values):
            if cs[j]:
                z=cs[j];cs[j]-=1;go(i+1,s+x[i]*v,m*z);cs[j]+=1
    go(0,0,1)
    return F(acc,prod(range(n-len(x)+1,n+1)))
def orbit46():
    data=[((2,2,42),F(95836462123,355187084)),((3,2,41),F(10718513360,88796771)),((3,3,40),F(3859735777,355187084)),((4,0,42),F(6316032001,50741012))]
    assert det([basis(x) for x in X])!=0
    for x in X:
        assert sum(w*ev(c,(1,-1,0),x) for c,w in data)==46*basis(x)[1]+3*basis(x)[3]
    assert all(w>0 for _,w in data)

# 47-vertex PD obstruction, using A61's three-value principle.
N=47; D,B,C,A=100000,-44667,-1411,4922
def mul(u,v):
    w=[0]*(len(u)+len(v)-1)
    for i,x in enumerate(u):
        for j,y in enumerate(v):w[i+j]+=x*y
    return w
def power(u,k):
    w=[1]
    for _ in range(k):w=mul(w,u)
    return w
def m(k,a,b,c,lin):
    return [sum(r*comb(k,i)*x**i*y**(k-i) for r,(x,y) in zip((a,b,c),lin)) for i in range(k+1)]
def coeff(a,b,c,Q,l):
    ss=(l+1,l);tt=(Q-l-1,Q-l)
    lin=[tuple(-((b+c)*s+c*t) for s,t in zip(ss,tt)),tuple(a*s-c*t for s,t in zip(ss,tt)),tuple(a*s+(a+b)*t for s,t in zip(ss,tt))]
    p2,p3,p4,p6=(m(k,a,b,c,lin) for k in (2,3,4,6))
    return [D*w+B*x+C*y+A*z for w,x,y,z in zip(p6,mul(p4,p2),mul(p3,p3),power(p2,3))]
def rec(a,b,c,dep=0,l=0):
    v=coeff(a,b,c,1<<dep,l)
    if min(v)>0:return 1,dep
    assert dep<16,(a,b,c,dep,l,v)
    u,k=rec(a,b,c,dep+1,2*l);v,j=rec(a,b,c,dep+1,2*l+1)
    return u+v,max(k,j)
def positive47():
    cnt=leaves=depth=0
    for a in range(1,N-1):
        for b in range(1,N-a):
            c=N-a-b
            if a>c:continue
            l,d=rec(a,b,c);cnt+=1;leaves+=l;depth=max(depth,d)
    delta=D*60*(N-1)+B*(4*N*N+76*N-48)+C*(36*N-72)+A*24*N*(N+3)
    assert (cnt,leaves,depth,delta)==(529,619,5,-769140)
    print('n47',cnt,'charts',leaves,'leaves','depth',depth,'N Delta=',delta)
if __name__=='__main__':
    for n in range(2,46):sign_lift(n)
    orbit46();positive47()
    print('PASS 44 sign mixtures, four n46 orbit identities; exact n47 positivity and negative action')
