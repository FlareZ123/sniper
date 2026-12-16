"""Independent logarithmic-derivative recurrence and rational margins/tail/radius.
The C++ companion computes via the Euler product instead. No float decisions.
"""
from fractions import Fraction as Q
from math import factorial

N=2000

def count(N):
    f=[1]+[0]*N;t=[0]*(N+1);d=[0]*(N+1)
    for n in range(1,N+1):
        s=sum(f[j]*f[n-1-j] for j in range(n))+(f[(n-1)//2] if n%2 else 0)
        t[n],r=divmod(s,2);assert r==0
        for k in range(n,N+1,n):d[k]+=n*t[n]
        f[n],r=divmod(sum(f[n-k]*d[k] for k in range(1,n+1)),n);assert r==0
    return f,t

def finite(f,t):
    a=b=bad=0; feq=[];teq=[]
    for n in range(1,N):
        D=f[n-1]*f[n+1]-f[n]**2
        lhs,rhs=25*n*n*D,9*f[n]**2
        assert lhs>=rhs
        if lhs==rhs:feq.append(n)
        a+=1
        if n>=2:
            D=t[n-1]*t[n+1]-t[n]**2
            if n in (3,5,7):assert D==(-2 if n==3 else -21);bad+=1
            else:
                lhs,rhs=3794704*n*n*D,3727701*t[n]**2
                assert lhs>=rhs
                if lhs==rhs:teq.append(n)
                b+=1
    assert feq==[3] and teq==[9]
    h=0
    for a0,b0 in zip(f,t):
        h=(h*1000003+a0)%1000000007;h=(h*1000003+b0)%1000000007
    assert h==269171311
    print(a,b,bad,'exact independent margins/exceptions; fingerprint',h)

def scalars():
    # The original analytic proof's derivative and cutoff.
    R=Q(1,3);z=4*R*R;J=6
    ff=[1,1,2,5,13,37,111];tt=[0,1,1,3,7,21,60]
    S=z**(J+1)/(1-z);L=S*(J+1+z/(1-z))
    g1=sum((2*n+1)*ff[n]*R**(2*n+1) for n in range(J+1))
    g2=2*sum(n*tt[n]*R**(2*n)/(1-R**n) for n in range(1,J+1))
    assert g1+g2+R*(2*L+S)/4+L/(2*(1-R**(J+1)))==Q(465990040533833,479692849360725)<Q(972,1000)
    r=Q(27,100);assert r*sum((1+r+r*r)**j/factorial(j) for j in range(5))>1
    assert 2**32*300**5*81**299<100**299
    assert 81*301**5<100*300**5
    # New density bounds.
    assert Q(81,98)<Q(5,6)
    assert all(j*Q(5,6)**(j+1)<2 for j in range(1,7))
    assert Q(5,6)*Q(7,6)<1
    assert 2*Q(1,50)*Q(2550,2401)<Q(1,23)
    assert Q(199,200)**2*(1+Q(2,207))<1
    assert Q(2550,2401)<Q(33,32)**2
    assert Q(199,200)*Q(202,205)*Q(275,276)>Q(19,20)
    assert Q(33,32)*Q(50,49)*Q(98,97)<Q(27,25)
    assert Q(3*N,2*N+5)>Q(149,100)
    assert 4800*N**3*49**N<50**N and 49*(N+1)**3<50*N**3
    assert 72000*N**2*49**N<50**N and 49*(N+1)**2<50*N**2
    assert 77760000*N**6*81**(N-1)<100**(N-1) and 81*(N+1)**6<100*N**6
    assert Q(19,20)**2*(Q(149,100)-Q(1,100))-Q(1,100)>Q(109,100)**2
    print('original and sharpened scalar inequalities PASS')

# Finite bounds on g and exp using exact rational outward rounding.
UNIT=10**30
J=32;K=32

def fl(q):return q.numerator*UNIT//q.denominator

def ce(q):return -fl(-q)

def g_bounds(s,f,t):
    terms=[s*f[n]*s**(2*n) for n in range(J+1)]
    terms += [2*t[n]*s**(n*j)/j for n in range(1,J+1) for j in range(2,K+1)]
    lo=sum(map(fl,terms));hi=sum(map(ce,terms))
    z=4*s*s
    tail1=s*z**(J+1)/(4*(1-z))
    tail2=z**(J+1)/(4*(1-z)*(1-s**(J+1)))
    tail3=2*s**(K+1)/((K+1)*(1-s)*(1-4*s**(K+1)))
    hi+=ce(tail1)+ce(tail2)+ce(tail3)
    return Q(lo,UNIT),Q(hi,UNIT)

def exp_bounds(l,h):
    assert 0<l<=h<2
    L=sum(l**j/factorial(j) for j in range(33))
    H=sum(h**j/factorial(j) for j in range(33))+h**33/factorial(33)/(1-h/34)
    return L,H

def radius(f,t):
    # lambda=1/rho, v(rho)=1/e. Increasing v in s => test s=1/lambda.
    for lam,sgn in [(Q(390053254788,10**11),1),(Q(390053254790,10**11),-1)]:
        s=1/lam;l,h=g_bounds(s,f,t);l,h=exp_bounds(1+l,1+h)
        l,h=s*l-1,s*h-1
        assert (l>0 if sgn>0 else h<0)
        print('lambda endpoint',lam,'sign',sgn,'scaled interval',fl(l),ce(h))
    print('3.90053254788 < growth constant < 3.90053254790 PASS')

if __name__=='__main__':
    f,t=count(N);finite(f,t);scalars();radius(f,t)
