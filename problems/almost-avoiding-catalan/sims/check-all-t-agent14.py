"""Exact regression checks for all-t almost-avoidance candidate.
Python 3 + sympy. These checks are finite; see proof for universality.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, combinations
from math import factorial, comb
import sympy as S
n=S.symbols('n',integer=True)
x=S.symbols('x')

def parts(m, upper=None):
    if m==0:
        yield ()
    else:
        for a in range(min(m, m if upper is None else upper),0,-1):
            for b in parts(m-a,a): yield (a,)+b

def dim(lam):
    N=sum(lam); r=len(lam); l=[v+r-i-1 for i,v in enumerate(lam)]
    z=factorial(N)
    for i,j in combinations(range(r),2): z*=l[i]-l[j]
    den=1
    for a in l: den*=factorial(a)
    assert z%den==0
    return z//den

def tail_count(N,mu):
    m=sum(mu); s=mu[0] if mu else 0
    return sum(dim((N-m-b,b)+mu)**2 for b in range(s,(N-m)//2+1))

def invfact(a): return S.Rational(1,factorial(a)) if a>=0 else S.Integer(0)

def factorial_shift(z,k):
    if k>=0: return S.prod(z+j for j in range(1,k+1))
    return 1/S.prod(z-j for j in range(0,-k))

@lru_cache(None)
def fixed_tail(mu):
    m=sum(mu); r=2+len(mu)
    c=[v-i-3 for i,v in enumerate(mu)]
    A={}
    for i in range(1,r+1):
        for j in range(1,r+1):
            if i==j: continue
            cols=[k for k in range(1,r+1) if k not in (i,j)]
            sign=(-1)**(i+j+3+(i>j))
            minor=S.Matrix([[invfact(v+k) for k in cols] for v in c]).det() if c else S.Integer(1)
            A[i,j]=sign*minor
    terms=Counter()
    for (i,j),a in A.items():
        for (ip,jp),b in A.items():
            if a==0 or b==0: continue
            N=-m-3+i+j; M=-m-3+ip+jp; d=ip-i
            shifts=tuple(sorted((N,M,M-d,N+d)))
            terms[(N+M,shifts)]+=a*b/2
    R=S.cancel(sum(coef*factorial_shift(2*n,k)/S.prod(factorial_shift(n,z) for z in shifts) for (k,shifts),coef in terms.items() if coef))
    Q=0; s=mu[0] if mu else 0
    for v in range(-r,s-2):
        tail=sorted([v]+c,reverse=True)
        if len(set(tail))!=len(tail): continue
        lam_tail=tuple(z+i+2 for i,z in enumerate(tail))
        assert min(lam_tail)>=0
        lam_tail=tuple(z for z in lam_tail if z)
        K=sum(lam_tail); rr=1+len(lam_tail)
        for j in range(1,rr+1):
            cols=[i for i in range(1,rr+1) if i!=j]
            minor=S.Matrix([[invfact(z-i-2+k) for k in cols] for i,z in enumerate(lam_tail)]).det() if lam_tail else S.Integer(1)
            assert K+1-j>=0
            if j==1: f=0
            f+=(-1)**(1+j)*minor*S.prod(n-l for l in range(K+1-j))
        Q+=S.expand(f*f)
    Q=S.expand(Q)
    for root,mult in S.roots(S.denom(R),n).items():
        assert mult==1 and ((root.is_integer and root<0) or (root>0 and (2*root).is_integer and not root.is_integer)),(mu,root,mult,R)
    return R,Q

def brute_distance(p,beta):
    bad=[]
    for i,j,k in combinations(range(len(p)),3):
        a,b,c=p[i],p[j],p[k]
        if (c<a<b if beta==231 else a>b>c): bad.append((1<<i)|(1<<j)|(1<<k))
    if not bad:return 0
    def go(E):
        if not E:return 0
        v=E[0]
        return 1+min(go([e for e in E if not e & (1<<i)]) for i in range(len(p)) if v&(1<<i))
    return go(bad)

def certificate(p,t):
    bad=[ijk for ijk in combinations(range(len(p)),3) if p[ijk[2]]<p[ijk[0]]<p[ijk[1]]]
    marks=set()
    def go(D):
        edge=next((e for e in bad if not D.intersection(e)),None)
        if edge is None:return True
        marks.update(edge)
        if len(D)==t:return False
        z=[go(D|{i}) for i in edge]
        return any(z)
    ok=go(set())
    if ok: assert all(marks.intersection(e) for e in bad)
    return ok,marks

def profile(p,marks):
    marks=sorted(marks); vals=sorted(p[i] for i in marks)
    cells={i:(sum(j<i for j in marks),sum(v<p[i] for v in vals)) for i in range(len(p)) if i not in marks}
    singles=set(cells.values()); pairs={(cells[i],cells[j],p[i]<p[j]) for i,j in combinations(cells,2)}
    return singles,pairs

def profile_tree(p,marks):
    marks=sorted(marks); vals=sorted(p[i] for i in marks)
    cells={i:(sum(j<i for j in marks),sum(v<p[i] for v in vals)) for i in range(len(p)) if i not in marks}
    def span(s):
        return sum(max(c[i] for c in s)-min(c[i] for c in s) for i in (0,1)) if s else 0
    def go(ids):
        if not ids:return set(),set()
        j=max(range(len(ids)),key=lambda k:p[ids[k]]); i=ids[j]; c=cells[i]
        L,R=ids[:j],ids[j+1:]
        assert not L or not R or max(p[k] for k in L)<min(p[k] for k in R)
        s,a=go(L); v,b=go(R)
        u=s|v|{c}
        assert span(s)+span(v)<=span(u)
        return u,a|b|{(l,c,True) for l in s}|{(c,r,False) for r in v}|{(l,r,True) for l in s for r in v}
    return go(list(cells))

if __name__=='__main__':
    checks=0
    for m in range(6):
        for mu in parts(m):
            R,Q=fixed_tail(mu)
            for N in range(24,61):
                assert R.subs(n,N)*comb(2*N,N)-Q.subs(n,N)==tail_count(N,mu),(mu,N,R,Q)
                checks+=1
    print('fixed-tail reflection/pole checks:',checks)
    F=(1-8*x+13*x*x+24*x**3-48*x**4-(1-6*x+x*x+34*x**3-26*x**4-4*x**5)*S.sqrt(1-4*x))/(2*x*x*(1-x)*(1-4*x)**2)
    seq=S.series(F,x,0,25).removeO().expand()
    for N in range(25):
        assert seq.coeff(x,N)==sum(tail_count(N,mu) for mu in [(),(1,)])
    print('source t=1 coefficients:',25)
    c=0; B={231:[],321:[]}
    for N in range(8):
        counts={231:Counter(),321:Counter()}
        for p in permutations(range(N)):
            for beta in (231,321):counts[beta][brute_distance(p,beta)]+=1
            for t in range(3):
                ok,marks=certificate(p,t)
                assert ok==(brute_distance(p,231)<=t)
                if ok:assert profile(p,marks)==profile_tree(p,marks)
                c+=1
        for beta in (231,321):B[beta].append([sum(v for k,v in counts[beta].items() if k<=t) for t in range(3)])
        for t in range(3):
            assert B[321][-1][t]==sum(tail_count(N,mu) for m in range(t+1) for mu in parts(m))
    print('231 search certificate and colored-tree checks:',c)
    print('231 n=0..7, t=0,1,2:',B[231]); print('321 n=0..7, t=0,1,2:',B[321])
