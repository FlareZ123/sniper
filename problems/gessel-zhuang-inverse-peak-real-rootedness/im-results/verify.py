"""Exact coefficient evaluator and sign witnesses for GZ 7.1 partial theorem."""
from fractions import Fraction
from math import comb
from itertools import permutations

def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,c in enumerate(a): out[i]+=c
    for i,c in enumerate(b): out[i]+=c
    while len(out)>1 and out[-1]==0: out.pop()
    return out

def scale(a,c): return [c*x for x in a]
def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b): out[i+j]+=c*d
    return add(out,[])
def C(n,k): return comb(n,k) if 0<=k<=n else 0
def om(k): return [(-1)**j*comb(k,j) for j in range(k+1)]

def weighted(m,B,N):
    den=[scale(om(j//2),(-1)**j*comb(m,j)) for j in range(m+1)]
    num=[scale(om(j//2), (comb(m,j) if B=='P' else (-1)**(j//2)*C(m//2,j//2))) if j%2==0 else [0] for j in range(m+1)]
    w=[[1]]
    for n in range(1,N+1):
        p=num[n] if n<=m else [0]
        for j in range(1,min(n,m)+1): p=add(p,scale(mul(den[j],w[n-j]),-1))
        w.append(p)
    return w

def rows(A,B,n):
    result=[]
    for k in range((n-1)//2+1 if A=='P' else n//2+1):
        m=2*k+(2 if A=='P' else 1)
        p=weighted(m,B,n)[n]
        for l,row in enumerate(result):
            top=n-2*l-(A=='P')
            c=sum(C(top,j)*C(n+k-l-j,n) for j in range(k-l+1))
            p=add(p,scale(row,-(2 if A=='P' else 1)*4**l*c))
        d=(2 if A=='P' else 1)*4**k
        assert all(x%d==0 and x>=0 for x in p)
        result.append([x//d for x in p])
    return result

def brute(A,B,n):
    def stat(p,K):
        return sum(p[i-1]<p[i]>p[i+1] for i in range(1,n-1))+(K=='L' and n>1 and p[0]>p[1])
    out=[[0]*((n-1)//2+1 if B=='P' else n//2+1) for _ in range((n-1)//2+1 if A=='P' else n//2+1)]
    for p in permutations(range(n)):
        inv=[0]*n
        for i,v in enumerate(p): inv[v]=i
        out[stat(p,A)][stat(inv,B)]+=1
    return [add(r,[]) for r in out]

def evaluate(p,x):
    ans=0
    for a in reversed(p): ans=ans*x+a
    return ans
def diff(p): return [i*p[i] for i in range(1,len(p))]

samples={
 'PP': {3:[0,-2],4:[0,-1],5:[0,-1,-6],6:[0,-1,-2],7:[0,Fraction(-1,2),-2,-20]},
 'LP': {2:[0],3:[0,-2],4:[0,-1],5:[0,-1,-8],6:[0,-1,-3],7:[0,Fraction(-1,2),-2,-15]},
 'PL': {3:[0],4:[0,-4],5:[0,-1],6:[0,-1,-10],7:[0,-1,-3]},
 'LL': {2:[0],3:[0],4:[0,-6],5:[0,-2],6:[0,-1,-12],7:[0,-1,-4]}}

def verify():
    brutechecks=0
    signchecks=0
    for A in 'PL':
        for B in 'PL':
            for n in range(1,8):
                r=rows(A,B,n)
                assert r==brute(A,B,n),(A,B,n,r,brute(A,B,n))
                brutechecks+=1
                if n in samples[A+B]:
                    p=r[1]
                    if B=='L': assert p[0]==0; p=p[1:]
                    points=samples[A+B][n]
                    assert len(points)==len(p)
                    assert all((-1)**i*evaluate(p,x)>0 for i,x in enumerate(points))
                    signchecks+=len(points)
                    print(A+B,n,p,points)
    a,b,*_=rows('P','P',14)
    f=add(scale(a,7241),scale(b,6)); x=Fraction(-1,5)
    determinant=evaluate(diff(f),x)**2-evaluate(f,x)*evaluate(diff(diff(f)),x)
    assert determinant==Fraction(-289220374886260736,9765625)
    from math import factorial
    assert sum(Fraction(42,25)**j/factorial(j) for j in range(7))>Fraction(16,3)
    assert Fraction(217,240)*Fraction(7,5)>Fraction(63,50)
    assert Fraction(5,3)*(1+Fraction(7,2)+Fraction(7,2)**2/2+Fraction(5,32)*Fraction(7,2)**3)>25
    assert Fraction(9,5)**8>33
    assert 2*Fraction(63,50)+4*Fraction(63,50)**3/3>4
    print('brute distributions:',brutechecks,'small sign checks:',signchecks,'Laguerre determinant:',determinant)
if __name__=='__main__': verify()
