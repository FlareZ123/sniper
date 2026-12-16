#!/usr/bin/env python3
"""Literal saturated event enumeration and exact regular endpoint-stratum recurrences."""
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, prod
from random import Random


def ordered_partitions(xs):
    if not xs:
        yield (); return
    for s in range(1,len(xs)+1):
        for A in combinations(xs,s):
            rest=tuple(x for x in xs if x not in A)
            for B in ordered_partitions(rest):
                yield (A,)+B


def positive_binom(n,r):
    return comb(n,r) if 0<=r<=n else 0


@lru_cache(None)
def hetero(ms):
    if not ms: return 0
    if len(ms)==1:return 1
    ans=0
    for P in ordered_partitions(tuple(range(len(ms)-1))):
        d=len(P); t=positive_binom(ms[-1]-d-1,d)
        if not t:continue
        for A in P:
            sub=tuple(ms[a] for a in A)
            t*= (sum(sub)-4*len(sub)+3)*hetero(sub)
        ans+=t
    return ans


def homogeneous(m,K):
    d=(m-1)//2
    B=[0]*(K+1);B[1]=1
    C=[[0]*(d+1) for _ in range(K)];C[0][0]=1
    for n in range(1,K):
        for j in range(1,min(d,n)+1):
            C[n][j]=sum(comb(n,s)*((m-4)*s+3)*B[s]*C[n-s][j-1] for s in range(1,n+1))
        B[n+1]=sum(comb(m-j-1,j)*C[n][j] for j in range(d+1))
    return B


def literal(k,target=0):
    if k==1:return [((1,),(0,))] if target==0 else []
    L=3*(k-1)+2
    ans=[]
    def walk(a,free,triples):
        if a==k:
            F=[0]*k;M=[0]*k;R=[0]*k
            for b,(f,m,r) in enumerate(triples):F[b],M[b],R[b]=f,m,r
            F[k-1],R[k-1]=0,L-1
            # Test all endpoint constraints literally, independent of ordered-tree recurrence.
            flags=sum(any(F[b]<p<R[b] for b in range(a)) for a in range(k) for p in (F[a],R[a]))
            if flags!=target:return
            par=[min(b for b in range(k) if F[b]<F[a] and R[a]<R[b]) for a in range(k-1)]
            ew=[None]*L
            for a in range(k):ew[F[a]]=ew[R[a]]=a
            for a in range(k-1):ew[M[a]]=par[a]
            pos=[[] for _ in range(k)]
            for i,b in enumerate(ew):pos[b].append(i)
            if any(sum(F[a]<p<R[a] for p in pos[b])>1 for a in range(k) for b in range(a+1,k)):return
            for a in range(k-1):
                p=par[a]; wit=[b for b in range(p) if F[b]<M[a]<R[b]]
                if not wit or max(wit,key=lambda b:R[b])!=a:return
            w=[ew[0]]
            for i in range(L-1):
                b=min(a for a in range(k) if F[a]<=i<R[a])
                if ew[i]!=b and ew[i+1]!=b:w.append(b)
                w.append(ew[i+1])
            assert all(a!=b for a,b in zip(w,w[1:]))
            ff=[w.index(a) for a in range(k)];rr=[len(w)-1-w[::-1].index(a) for a in range(k)]
            f=[0]*k;c=[0]*k
            for i,a in enumerate(w):
                is_c=any(ff[b]<i<rr[b] for b in range(a))
                (c if is_c else f)[a]+=1
            assert sum(f)==3*k-2 and sum(c)==k-1+target
            ans.append((tuple(f),tuple(c)));return
        for t in combinations(free,3):
            walk(a+1,tuple(i for i in free if i not in t),triples+(t,))
    walk(1,tuple(range(1,L-1)),())
    return ans


def inflate(skeletons,ms):
    return sum(prod(positive_binom(m-c-1,f-1) for m,f,c in zip(ms,F,C)) for F,C in skeletons)


def egf_powers(A,d,K):
    P=[[0]*(K+1) for _ in range(d+1)];P[0][0]=1
    for j in range(1,d+1):
        for n in range(1,K+1):
            P[j][n]=sum(comb(n,s)*A[s]*P[j-1][n-s] for s in range(1,n+1))
    return P


def one(m,K):
    c=m-4; B=homogeneous(m,K);A=[(c*n+3)*B[n] for n in range(K+1)]
    h=[comb(m-j-1,j) for j in range((m-1)//2+1)]
    j=[comb(m-j-2,j) for j in range((m-2)//2+1)]
    P=egf_powers(A,len(h)-1,K)
    Hprime=[sum(i*h[i]*P[i-1][n] for i in range(1,len(h))) for n in range(K+1)]
    J=[sum(j[i]*P[i][n] for i in range(len(j))) for n in range(K+1)]
    Jprime=[sum(i*j[i]*P[i-1][n] for i in range(1,len(j))) for n in range(K+1)]
    D=[(c*n+2)*A[n]//2 for n in range(K+1)]
    E=[(c*n+m-2)*J[n] for n in range(K+1)]
    W=[0]*(K+1);V=[0]*(K+1)
    for n in range(K):
        W[n+1]=sum(comb(n,s)*D[s]*E[n-s] for s in range(n+1))
        V[n+1]=sum(comb(n,s)*(Hprime[n-s]*(c*s+2)*V[s]+Jprime[n-s]*W[s]) for s in range(n+1))
    return [2*x for x in V]


def polynomial_tests():
    import sympy as sp
    m=sp.Symbol('m')
    @lru_cache(None)
    def hpoly(ms):
        if len(ms)==1:return sp.Integer(1)
        ans=0
        for P in ordered_partitions(tuple(range(len(ms)-1))):
            d=len(P)
            t=prod(ms[-1]-j for j in range(d+1,2*d+1))/sp.factorial(d)
            for A in P:
                sub=tuple(ms[a] for a in A)
                t*= (sum(sub)-4*len(sub)+3)*hpoly(sub)
            ans+=t
        return sp.expand(ans)
    for k in range(1,8):
        P=sp.Poly(hpoly((m,)*k),m)
        assert P.degree()==2*k-2 and P.LC()==sp.Integer(k)**(k-2)
        if k>=2:assert P.nth(2*k-3)==-6*(k-1)**2*sp.Integer(k)**(k-3)
        for q in range(max(4,k),max(4,k)+4):assert P.eval(q)==homogeneous(q,k)[k]
        if k>=5:assert P.eval(k-1)-homogeneous(k-1,k)[k]==(-1)**(k-1)*factorial(k-1)*(k-2)**(k-1)
        print('poly',k,P.as_expr())
    for k in range(2,6):
        ms=sp.symbols('m1:'+str(k+1));P=sp.Poly(hpoly(ms),*ms)
        top=sum(c*prod(m**a for m,a in zip(ms,p)) for p,c in P.terms() if sum(p)==2*k-2)
        assert sp.expand(top-prod(ms)*sum(ms)**(k-2))==0
    # Formal large-m corrections of the zero-endpoint series, through order 3.
    t=sp.Symbol('t')
    p=[t-t*t/2,-t*t*(t+sp.Rational(3,2)),
       t*t*(25*t**3+183*t*t+200*t+24)/(24*(1-t)),
       t**3*(-9*t**5-134*t**4-434*t**3+168*t*t+683*t+158)/(12*(t-1)**3)]
    for k in range(1,8):
        P=sp.Poly(hpoly((m,)*k),m)
        for j in range(min(3,2*k-2)+1):
            c=sp.series(sp.diff(p[j],t)*sp.exp(k*t),t,0,k).removeO().expand().coeff(t,k-1)*sp.factorial(k-1)
            assert c==P.nth(2*k-2-j),(k,j,c,P.nth(2*k-2-j))
    # Check the e=1 leading coefficient from exact integer interpolation in the stable range.
    for k in range(3,8):
        deg=2*k-2; vals=[one(q,k)[k] for q in range(k,k+deg+1)]
        for _ in range(deg):vals=[b-a for a,b in zip(vals,vals[1:])]
        expected=sum(sp.factorial(k-1)*sp.Integer(k)**(k-j)/(sp.factorial(k-j)*(j-1)) for j in range(3,k+1))
        assert sp.Rational(vals[0],factorial(deg))==expected
    print('PASS exact diagonal coefficients, multivariate top forms and e=1 leading coefficients')


def main():
    rng=Random(107);tests=0;tests1=0
    for k in range(1,6):
        S=literal(k,0);R=literal(k,1)
        assert len(S)==factorial(k-1)*comb(3*(k-1),k-1)//(2*k-1)
        assert len(R)==[0,0,2,62,2016][k-1]
        for m in range(4,15):
            assert inflate(S,(m,)*k)==homogeneous(m,k)[k]==hetero((m,)*k);tests+=1
            assert inflate(R,(m,)*k)==one(m,k)[k];tests1+=1
        for _ in range(40):
            ms=tuple(rng.randrange(4,15) for _ in range(k))
            assert inflate(S,ms)==hetero(ms);tests+=1
        print('literal',k,len(S),len(R),'U5',inflate(S,(5,)*k),inflate(R,(5,)*k))
    b=one(4,35)
    for k in range(3,36):assert b[k]==3*(12**(k-2)-4**(k-2))//2
    print('PASS',tests,'zero-endpoint regular comparisons;',tests1,'one-endpoint comparisons; m4 formula through k=35')
    polynomial_tests()
    for m in range(4,9):print('B,C',m,homogeneous(m,10)[1:],one(m,10)[1:])

if __name__=='__main__':main()
