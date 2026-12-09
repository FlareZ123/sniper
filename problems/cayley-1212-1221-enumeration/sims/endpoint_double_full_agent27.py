"""Exact rational EGF + literal root component classification (A27)."""
from fractions import Fraction as F
from math import comb, factorial
from collections import Counter
from endpoint_double_same_agent27 import endpoints, constrained

N=20

def poly(x):return [F(x)]+[F(0)]*N
def add(*xs):return [sum(a) for a in zip(*xs)]
def scale(a,c):return [c*x for x in a]
def mul(a,b):return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(N+1)]
def power(a,k):
    x=poly(1)
    for _ in range(k):x=mul(x,a)
    return x
def der(a):return [(i+1)*a[i+1] if i<N else F(0) for i in range(N+1)]
def integ(a):return [F(0)]+[a[i-1]/i for i in range(1,N+1)]
def op(a,alpha,beta):return [(alpha*i+beta)*x for i,x in enumerate(a)]

def formula():
    H=[F(comb(3*i,i),2*i+1) for i in range(N+1)]
    U=integ(H);T=op(U,3,-2);Tp=der(T)
    D=scale(op(op(U,3,-2),3,-1),F(1,2))
    L=op(D,1,0);V=scale(op(op(H,3,1),3,2),F(1,2))
    A1=[F(0)]+[F(sum(F(2**(j-1),j)*comb(3*(k-1),k-1-j)
                      for j in range(2,k)),k) for k in range(1,N+1)]
    D1=scale(op(op(A1,3,-2),3,-1),F(1,2))
    T1=op(A1,3,-2);T1p=der(T1)
    P1=scale(integ(mul(D,Tp)),2)
    a=scale(integ(add(mul(D1,Tp),mul(D,T1p))),2)
    b=scale(integ(add(scale(mul(integ(mul(L,V)),H),2),
                      mul(integ(mul(L,Tp)),Tp))),2)
    c=scale(integ(add(scale(mul(integ(mul(L,V)),H),2),
                      mul(integ(mul(D,V)),Tp))),2)
    d=integ(mul(power(D,2),Tp))
    e=scale(integ(mul(integ(mul(D,V)),Tp)),2)
    f=scale(integ(mul(integ(mul(L,Tp)),Tp)),2)
    P2=add(a,b,c,d,e,f);H2=power(H,2);H3=power(H,3)
    K1=add(T1,P1)
    assert der(A1)[:-1]==mul(H2,K1)[:-1]
    rhs=add(mul(H2,P2),mul(H3,power(K1,2)))
    A2=poly(0)
    for i in range(N):
        A2[i+1]=(mul(H2,op(A2,3,-2))[i]+rhs[i])/(i+1)
    return A2,{'simple':a,'Z>X':b,'Z<X':c,'same':d,'mono':e,'min':f}

def Jcoef(j):
    if j<2:return F(0)
    h=sum(F(1,i) for i in range(1,j+1))
    h2=sum(F(1,i*i) for i in range(1,j+1))
    return (2**j*(F(3*j,8)*(h*h-h2-2*h+2)-h/4+F(j,8)-F(5,72))
            +F(10,27)*F(2**j+(-1)**(j-1),j)
            +F(2,27)*F(2**(j-1)+(-1)**(j-2),j-1))

def classify(w):
    f,l=endpoints(w);k=max(f)
    maxima=sorted((a for a in f if a!=k and
                   not any(b!=k and f[b]<f[a]<l[a]<l[b] for b in f)),
                  key=lambda a:f[a])
    if len(maxima)<2:return 'isolated'
    if any(l[a]<f[b] for a,b in zip(maxima,maxima[1:])):return 'split'
    if len(maxima)==2:
        x,y=maxima
        if x>y:
            w=w[::-1];f,l=endpoints(w);x,y=y,x
        assert x<y and f[x]<f[y]<l[x]<l[y]
        Z=[z for z in f if z not in (x,y,k) and f[x]<f[z]<l[x]<l[z]]
        if not Z:return 'simple'
        assert all(f[y]<f[z]<l[z]<l[y] for z in Z)
        if max(Z)>x:
            assert len(Z)==1
            return 'Z>X'
        return 'Z<X'
    assert len(maxima)==3,maxima
    a,b,c=maxima
    assert f[a]<f[b]<l[a]<f[c]<l[b]<l[c]
    return 'same' if b>max(a,c) else ('min' if b<min(a,c) else 'mono')

def generate(N):
    words={(1,1)}
    yield 1,words
    for k in range(2,N+1):
        out=set()
        for w in words:
            L=len(w); f,l=endpoints(w)
            for i in range(1,L):
                p=min(a for a in f if f[a]<i<=l[a]);S=set()
                for lo in range(i,0,-1):
                    if lo<i:
                        c=w[lo]
                        if c==p or c in S:break
                        S.add(c)
                    T=set(S)
                    for hi in range(i,L):
                        if hi>i:
                            c=w[hi-1]
                            if c==p or c in T:break
                            T.add(c)
                        v=w[:lo]+(0,)+w[lo:i]+(p,)+w[i:hi]+(0,)+w[hi:]
                        ff,ll=endpoints(v)
                        if len(constrained(v,ff,ll))<=2:out.add(tuple(a+1 for a in v))
        words=out
        yield k,words

if __name__=='__main__':
    import sys
    A2,forms=formula()
    for k in range(1,N+1):
        n=k-1
        target=factorial(n)*sum(Jcoef(j)*comb(3*n,n-j) for j in range(2,n+1))
        assert target==A2[k]*factorial(k),(k,target,A2[k]*factorial(k))
    print('Closed-sum and EGF agreement k<=',N)
    print('R_1..11:',[int(A2[k]*factorial(k)) for k in range(1,12)])
    total=0
    for k,words in generate(int(sys.argv[1]) if len(sys.argv)>1 else 6):
        ct=Counter();total+=len(words)
        for w in words:
            f,l=endpoints(w)
            assert all(sum(x==b for x in w[f[a]+1:l[a]])<=1
                       for a in f for b in f if a<b)
            assert all(j in (f[b],l[b]) or any(a<b and f[a]<j<l[a] for a in f)
                       for j,b in enumerate(w))
            if len(constrained(w,f,l))==2:ct[classify(w)]+=1
        assert sum(ct.values())==A2[k]*factorial(k)
        assert all(ct[t]==forms[t][k-1]*factorial(k-1) for t in forms), (k,ct)
        print(k,len(words),ct,flush=True)
    print('CLASSIFICATION PASS',total,'events')
