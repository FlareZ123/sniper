"""Exact reproducibility checks for the palindromic transfer; not a tail proof."""
from itertools import groupby
from math import isqrt

I = (1, 0, 0, 1)
L = (1, 1, 0, 1)
R = (1, 0, 1, 1)
A = (2, 0, 0, 1)
B = (1, 0, 0, 2)
C = (1, 1, 0, 2)
D = (2, 0, 1, 1)
TABLE = {
    (A, 'L'): ('LL', A), (A, 'R'): ('', D),
    (B, 'L'): ('', C), (B, 'R'): ('RR', B),
    (C, 'L'): ('L', B), (C, 'R'): ('RL', A),
    (D, 'L'): ('LR', B), (D, 'R'): ('R', A),
}

def mul(x, y):
    a,b,c,d=x; e,f,g,h=y
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h

def mat(w):
    m=I
    for s, g in groupby(w):
        n=sum(1 for _ in g)
        m=mul(m,(1,n,0,1) if s=='L' else (1,0,n,1))
    return m

def factor(m):
    a,b,c,d=m; out=[]
    while (a,b,c,d)!=I:
        if a>=c and b>=d:
            q=min([x//y for x,y in [(a,c),(b,d)] if y]); assert q>0
            out.append('L'*q); a-=q*c; b-=q*d
        elif c>=a and d>=b:
            q=min([x//y for x,y in [(c,a),(d,b)] if y]); assert q>0
            out.append('R'*q); c-=q*a; d-=q*b
        else:
            raise AssertionError((a,b,c,d))
    return ''.join(out)

def transfer(w):
    state=A; out=[]
    for s in w:
        v,state=TABLE[state,s]; out.append(v)
    return ''.join(out),state

def even_runs(w):
    a,b,e=1,0,0
    for s,g in groupby(w):
        n=sum(1 for _ in g)
        if s=='L': e+=1-a; b^=a*(n%2)
        else: e+=1-b; a^=b*(n%2)
    assert (a,b)==(1,0)
    return e

def cf_even(N):
    x=isqrt(N); p,q,a=x,N-x*x,0; count=0
    while True:
        a=(x+p)//q; count+=int(q%2==0)
        p=a*q-p; q=(N-p*p)//q
        if q==1: return count

def conj(m, h):
    a,b,c,d=m; assert c%h==0
    return a,b*h,c//h,d

def check():
    for (s,l),(w,t) in TABLE.items():
        assert mul(s,mat(l))==mul(mat(w),t)
    w='LLRLL'; alpha,beta=3,2
    for k in range(1,13):
        m=(alpha, (2**(k+1))*beta, beta//(2**k), alpha)
        assert mat(w)==m and w==w[::-1] and factor(m)==w
        e=even_runs(w)
        assert e==cf_even(2**(2*k+1)) and e%2==1
        p,s=transfer(w); assert s==C
        w=p+'L'+p[::-1]
        alpha,beta=alpha*alpha+2*beta*beta,2*alpha*beta
        print(k,e)
    for v in range(2,10):
        b=2**v; m=mat('L'+'R'*b+'L')
        for h in range(1,v+1):
            assert even_runs(factor(conj(m,2**h)))==1
        m2=mul(m,m); m3=mul(m2,m); m4=mul(m2,m2)
        assert all(z[2]%(4*b)!=0 for z in [m,m2,m3])
        expected='L'*(4*b+3)+'R'+'L'*(b//2-1)+'RR'+'L'*(2*b+1)+'RR'+'L'*(b//2-1)+'R'+'L'*(4*b+3)
        assert factor(conj(m4,4*b))==expected
        assert even_runs(expected)==3
    print('PASS: determinant-two transitions, Pell loops and uniform-summary obstruction')

if __name__=='__main__': check()
