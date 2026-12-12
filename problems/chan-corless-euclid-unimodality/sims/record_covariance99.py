"""Exact finite checks for boundary-record covariance identities and constants.
No external dependencies. These checks supplement, not replace, the proof.
"""
from fractions import Fraction as Q
from math import comb, factorial
from collections import Counter
from itertools import product

def stirling(n,k):
    row=[1]
    for i in range(1,n+1):
        row=[0]+[(j*(row[j] if j<len(row) else 0)+row[j-1]) for j in range(1,i+1)]
    return row[k] if k<len(row) else 0

def valid(w):
    for i,a in enumerate(w):
        for b in w[i+1:]:
            if b<a: break
            if b==a: return False
    return True

def records(w):
    m=float('inf'); r=0
    for a in w:
        if a<m: m=a; r+=1
    return r

def profiles(n):
    if n==0:
        yield ()
    else:
        for q in profiles(n-1):
            yield q+(1,)
            if q and q[-1]<n-q[-1]:
                yield q[:-1]+(q[-1]+1,)

def prof_moments(t,n):
    N=U=V=M=0
    W=Q(0); X=Q(0)
    ages=[Q(0)]*n
    for r in profiles(n):
        k=len(r)
        if k>t: continue
        z=1; v=comb(t,k); s=c=Q(0)
        age=[]
        for a in r:
            assert a<=z
            v*=comb(z,a)
            s+=Q(a,z)
            if z>1: c+=Q(a*(z-a),z*z*(z-1))
            age.extend(range(a)); z+=a
        N+=v; U+=v*s; V+=v*(s*s-c); M+=v*Q(t-k,k+1)
        W+=v*s*s; X+=v*c
        for i,a in enumerate(age): ages[i]+=v*a*a
    return N,U,V,M,W,X,ages

def coeffs(t):
    # G_t=F_t/x, from G_{t+1}=G_t+xG_t^2
    b=[1]
    for _ in range(t):
        c=b+[0]*len(b)
        for i,x in enumerate(b):
            for j,y in enumerate(b): c[i+j+1]+=x*y
        b=c
    return b

def constants():
    q=Q(3,2)
    vals=[]
    for a in range(1,8):
        U=sum(Q(factorial(b)*stirling(a+1,b),1)/q**(b-1) for b in range(1,a+2))
        vals.append(Q(2*a-1,1)/U)
    assert vals==[Q(3,7),Q(9,23),Q(45,301),Q(189,4927),Q(243,32263),Q(891,739421),Q(3159,19367327)]
    tail=Q(4,3)*15*q**8/factorial(9)
    assert sum(vals)+tail<Q(51,50)
    assert 4*Q(51,50)*Q(2,5)**2<Q(2,3)
    assert 4*Q(13,10)*Q(2,5)**2==Q(104,125)
    # e>27/10 from first six Taylor terms.
    assert sum(Q(1,factorial(i)) for i in range(6))>Q(27,10)
    print('Exact scalar margins pass:',sum(vals)+tail)

def literal():
    count=0
    for t in range(1,6):
        b=coeffs(t)
        for n in range(1,min(7,len(b)-2)):
            words=[w for w in product(range(1,t+1),repeat=n) if valid(w)]
            N=len(words); U=sum(records(w) for w in words)
            V=sum(records(w)*records(w[::-1]) for w in words)
            M=sum(min(w)-1 for w in words)
            assert (N,U,V,M)==prof_moments(t,n)[:4]
            assert b[n]==N
            assert b[n+1]==t*N-U
            assert b[n+2]==t*t*N-2*t*U+V-M
            assert b[n+1]**2-b[n]*b[n+2]==U**2-N*V+N*M
            for w in words:
                left=[x for x in range(1,t+1) if valid((x,)+w)]
                right=[y for y in range(1,t+1) if valid(w+(y,))]
                bad=[(x,y) for x in left for y in right if not valid((x,)+w+(y,))]
                assert bad==[(x,x) for x in range(1,min(w))]
                count+=1
    print('Literal words and both-end extensions checked:',count)

def quantitative():
    count=0
    for t in range(2,33):
        for n in range(1,min(13,(3*t)//5+1)):
            N,U,V,M,W,X,ages=prof_moments(t,n)
            mu=U/N; cov=V/N-mu*mu
            assert cov==W/N-mu*mu-X/N
            assert all(a/N<Q(51,50) for a in ages)
            assert M/N-cov>0
            gap=(M/N-cov)/(t-mu)
            if t>=2*n:
                q=Q(n,t-n+1)
                lo=1-Q(n,t)-Q(104,125)*q*Q(n,t)
                hi=Q(t+1,t-n)/(1-q/2)
                assert lo<=(n+1)*gap<=hi
                assert all(a/N<=Q(13,10)*q for a in ages)
            assert X/N<Q(2,3)
            count+=1
    print('Exact profile/curvature bounds checked:',count)

if __name__=='__main__':
    constants(); literal(); quantitative()
