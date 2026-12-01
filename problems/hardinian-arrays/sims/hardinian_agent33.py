"""Independent exact checks for Agent 33's Hardinian-array review/refinement."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod

@lru_cache(None)
def H(n,k,r):
    if n<k: return H(k,n,r)
    if n<=r: return 0
    states={():1}
    for i in range(1,n+1):
        nxt=defaultdict(int)
        for prev,count in states.items():
            def rec(row):
                j=len(row)+1
                if j>k:
                    nxt[row]+=count; return
                lo=max(0,max(i,j)-r-1); hi=max(i,j)-1
                if i==j==1: lo=hi=0
                if j>1: lo=max(lo,row[-1]); hi=min(hi,row[-1]+1)
                if i>1:
                    lo=max(lo,prev[j-1]); hi=min(hi,prev[j-1]+1)
                    if j>1: lo=max(lo,prev[j-2]); hi=min(hi,prev[j-2]+1)
                if i==n and j==k: lo=max(lo,n-r-1); hi=min(hi,n-r-1)
                for x in range(lo,hi+1): rec(row+(x,))
            rec(())
        states=nxt
    return sum(states.values())

def poly_value(vals,x):
    vals=list(vals); res=0; C=1
    for i in range(len(vals)):
        res+=vals[0]*C
        vals=[b-a for a,b in zip(vals,vals[1:])]
        C=C*(x-i)//(i+1)
    return res

def choose(n,k): return comb(n,k) if 0<=k<=n else 0

def diagonal_counts(n):
    # B = P K P^T, formed directly; Newton identities for det(I+zB).
    d=n-1
    P=[[choose(i,j) for j in range(d)] for i in range(d)]
    B=[[sum(P[i][a]*P[j][b]*(1 if a==b else 2) for a in range(d) for b in range(a,d)) for j in range(d)] for i in range(d)]
    def matmul(A,C):
        return [[sum(A[i][k]*C[k][j] for k in range(d)) for j in range(d)] for i in range(d)]
    power=[[int(i==j) for j in range(d)] for i in range(d)]
    traces=[0]; e=[1]
    for r in range(1,d+1):
        power=matmul(power,B)
        traces.append(sum(power[i][i] for i in range(d)))
        t=sum((-1)**(j-1)*e[r-j]*traces[j] for j in range(1,r+1))
        assert t%r==0; e.append(t//r)
    return e

def mul(a,b,J):
    c=[F(0)]*(J+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:J+1-i]):
                if y: c[i+j]+=x*y
    return c

def ratio(a,b,l,J):
    c=[F(1)]+[F(0)]*J
    for t in list(range(a-l))+list(range(b+l)):
        for j in range(J,0,-1): c[j]-=t*c[j-1]
    for t in range(a+b):
        for j in range(1,J+1): c[j]+=F(t,2)*c[j-1]
    return c

def g(a,b,J):
    if a<b: return [-x for x in g(b,a,J)]
    if a==b: return [F(0)]*(J+1)
    out=[F(0)]*(J+1)
    for l in range(a-b+1):
        c=ratio(a,b,l,J)
        fac=F(1,2) if l==0 or l==a-b else F(1)
        for j in range(J+1): out[j]+=fac*c[j]
    return out

def pf_series(s,J):
    r=len(s); size=r+r%2
    mat={(i,j):g(s[i],s[j],J) if j<r else [F(1)]+[F(0)]*J for i in range(size) for j in range(i+1,size)}
    @lru_cache(None)
    def pf(inds):
        if not inds: return [F(1)]+[F(0)]*J
        out=[F(0)]*(J+1); i=inds[0]
        for z,j in enumerate(inds[1:]):
            x=mul(mat[i,j],pf(inds[1:z+1]+inds[z+2:]),J)
            for h in range(J+1): out[h]+=(-1)**z*x[h]
        return out
    return pf(tuple(range(size)))

def lead_I_times_pi(r):
    # I_r * pi^(floor(r/2)/2), a rational number.
    m=r//2
    a=F(prod(factorial(2*k) for k in range(1,m)),2**(m*(m-1)))
    if r%2: a*=F(factorial(2*m),2**(2*m)*factorial(m))
    return a

def check_gap(s):
    r=len(s); m=r//2; R=r*(r-1)//2; E=(R-m)//2
    p=pf_series(s,E+1)
    assert all(x==0 for x in p[:E])
    delta=prod(s[i]-s[j] for i in range(r) for j in range(i+1,r))
    assert p[E]==lead_I_times_pi(r)*delta/prod(factorial(i) for i in range(r))
    actual=p[E+1]/p[E]-F(m,8)
    S=sum(s); V=F(sum(x*x for x in s))-F(S*S,r)
    expected=F(r*(r-1)*(r-9),48)+F(r-1,4)*S-F(r,4*(r+1))*V
    assert actual==expected,(s,actual,expected)

if __name__=='__main__':
    diagonal=0
    for n in range(1,9):
        for r,v in enumerate(diagonal_counts(n)):
            assert H(n,n,r)==v,(n,r)
            diagonal+=1
    print('direct array DP vs all-defect determinant:',diagonal)
    cases=0
    for k in range(2,8):
        for r in range(1,10):
            T=k+(k-1)*(r//2)
            v=[H(n,k,r) for n in range(T,T+r+1)]
            for n in range(T+r+1,T+r+4):
                assert H(n,k,r)==poly_value(v,n-T),(n,k,r)
            if r>=2: assert H(T-1,k,r)!=poly_value(v,-1),(k,r)
            cases+=1
    print('fixed-width cutoff cases:',cases,'(odd sharpness only computational)')
    gaps=0
    for r in range(1,13):
        s=tuple(range(r-1,-1,-1)); check_gap(s); gaps+=1
        if 2<=r<=8:
            for t in [tuple(2*x for x in s),tuple(x+3 for x in s),tuple(x+(2 if x==s[0] else 0) for x in s)]:
                check_gap(t); gaps+=1
    print('exact Pfaffian Laurent coefficients:',gaps)
    for r in range(1,15):
        q=F(1,4); R=r*(r-1)//2
        p1=R+r*r*q/(1-q); v1=r*r*q/(1-q)**2
        a=lambda j: ((1+q)*j+q)/(1-q)
        b=lambda j: q*j*j/(1-q)**2
        p2=sum(a(j)**2+b(j)+b(j+1) for j in range(r))
        V=p2-(p1*p1+v1)/r
        w1=F(r*(r-1)*(r-9),48)+F(r-1,4)*p1-F(r,4*(r+1))*V
        assert 2*R+2*w1==F(r*(r-1)*(14*r+27),72)
    print('all checks passed')
