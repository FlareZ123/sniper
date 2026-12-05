"""Independent exact state-language certificate; Python 3 + SymPy.
Run: python forest_signature_agent81.py
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import sympy as sp
from sympy.polys.matrices import DomainMatrix

START=(0,1)

def feasible(l,p,r,L,R):
    if l+p+r==0: return True
    return (p>=3 or p==2 and l+r>0 or p==1 and l>0 and r>0
            or l>=2 and L or r>=2 and R)

def end(s,p):
    z,m=s
    return (z+p)%3==0 and any(feasible(b//2,min(3,p),0,b%2,0)
        for b in range(6) if m>>b&1)

@lru_cache(None)
def step(s,p,o):
    z,m=s; a=(-(z+p))%3; out=0
    for x in range(a,o+1,3):
        r,y=min(2,x),min(2,o-x)
        for d in (0,1):
            if any(feasible(b//2,min(3,p),r,b%2,d) for b in range(6) if m>>b&1):
                out|=1<<(2*y+1-d)
    return ((z+p+o)%3,out) if out else None

def states():
    q=[START]
    for s in q:
        for p in range(6):
            for o in range(9):
                t=step(s,p,o)
                if t is not None and t not in q:q.append(t)
    return q

def rational():
    z=sp.symbols('z'); Q=states(); n=len(Q); D=(1-z)**2
    T=sp.zeros(n); E=sp.zeros(n,1)
    for i,s in enumerate(Q):
        res=s[0]
        for p in range(6):
            if end(s,p): E[i]+=z**(1+(res+p)//3)*(1-z)**(2-(p>=3))
            for o in range(9):
                t=step(s,p,o)
                if t is not None:
                    T[i,Q.index(t)]+=z**(1+(res+p+o)//3)*(1-z)**(2-(p>=3)-(o>=6))
    M=(D*sp.eye(n)-T).applyfunc(sp.expand); E=E.applyfunc(sp.expand)
    DM=DomainMatrix.from_Matrix(M).convert_to(sp.QQ.poly_ring(z)); DE=DomainMatrix.from_Matrix(E).convert_to(sp.QQ.poly_ring(z))
    X,den=DM.solve_den(DE); X=X.to_Matrix(); den=DM.domain.to_sympy(den)
    assert all(sp.expand(a)==0 for a in M*X-E*den)
    F=sp.cancel(1/(1-X[0]/den))
    N=1-4*z-3*z**2+3*z**3+11*z**4+14*z**6-4*z**7
    P=1-5*z-z**2+5*z**3+11*z**4-5*z**5+14*z**6-17*z**7
    assert sp.cancel(F-N/P)==0
    assert P.subs(z,sp.Rational(2037,10000))>0>P.subs(z,sp.Rational(2038,10000))
    assert sum(abs(P.coeff(z,i))*sp.Rational(1,4)**i for i in range(2,8))<sp.Rational(1,4)
    print('12-state exact rational certificate PASS:',Q,F)
    return N,P,z

def counts(N):
    D=3*N; dp=[defaultdict(int) for _ in range(D+1)];dp[0][START]=1
    f=[0]*(D+1);f[0]=1
    for n in range(D):
        for s,w in dp[n].items():
            for p in range(D-n-2):
                nn=n+3+p
                if end(s,p):f[nn]+=w;dp[nn][START]+=w
                for o in range(D-nn+1):
                    t=step(s,p,o)
                    if t is not None:dp[nn+o][t]+=w
    assert all(f[i]==0 for i in range(D+1) if i%3)
    return f[::3]

def intervals(w):
    return [(w.index(i),len(w)-1-w[::-1].index(i)) for i in range(1,max(w,default=0)+1)]

def avoiding(w):
    I=intervals(w)
    return all(all(sum(w[j]==b for j in range(l+1,r))<=1 for b in range(i+2,len(I)+1)) for i,(l,r) in enumerate(I))

def valid_event(w):
    I=intervals(w)
    return avoiding(w) and all(j in I[b-1] or any(l<j<r for l,r in I[:b-1]) for j,b in enumerate(w))

def signature(w):
    I=intervals(w);s=['o']*len(w)
    for l,r in I:
        if l<r and not any(a<l and r<b for a,b in I):s[l]='+';s[r]='-'
    return ''.join(s)

def good(w):
    if any(w.count(i)<2 for i in set(w)):return False
    s=signature(w);r=s.count('+')
    if len(w)!=3*len(set(w))-r:return False
    ints=[]; op=[]
    for i,c in enumerate(s):
        if c=='+':op.append(i)
        elif c=='-':ints.append((op.pop(0),i))
    return all(any(sum(a<=j<b for a,b in ints)==1 for j in range(l,r)) for l,r in ints)

def inserts(old,k):
    I=intervals(old);L=len(old)
    for i in range(L+1):yield old[:i]+(k,)+old[i:]
    for i in range(L+1):
        for j in range(i,L+1):
            H=[h for h in range(i+1,j) if any(l<h<=r for l,r in I)]
            for m in range(1<<len(H)):
                P=[i]+[h for b,h in enumerate(H) if m>>b&1]+[j]
                if any(sum(l<h<=r for h in P)>1 for l,r in I):continue
                w=[];p=0
                for h in P:w.extend(old[p:h]);w.append(k);p=h
                w.extend(old[p:]);yield tuple(w)

def recognized(s):
    i=0
    while i<len(s):
        assert s[i]=='+';i+=1;st=START
        while True:
            j=i
            while s[i]=='o':i+=1
            p=i-j
            if s[i]=='-':
                if not end(st,p):return False
                i+=1;break
            assert s[i]=='+';i+=1;j=i
            while s[i]=='o':i+=1
            o=i-j;assert s[i]=='-';i+=1;st=step(st,p,o)
            if st is None:return False
    return True

def comps(n,k):
    if k==1:yield (n,);return
    for x in range(n+1):
        for rest in comps(n-x,k-1):yield (x,)+rest

def syntactic(m):
    for r in range(1,m+1):
        for edges in product((False,True),repeat=r-1):
            for vals in comps(3*(m-r),r+sum(edges)):
                it=iter(vals);s='+'+'o'*next(it)
                for e in edges:
                    s+=('+'+'o'*next(it)+'-' if e else '-+')+'o'*next(it)
                yield s+'-'

if __name__=='__main__':
    N,P,z=rational(); f=counts(30)
    assert f[:11]==[1,1,3,14,68,333,1635,8028,39407,193420,949333]
    assert all(sum(P.coeff(z,j)*f[i-j] for j in range(min(i,7)+1))==N.coeff(z,i) for i in range(len(f)))
    print('exact coefficients through 30 PASS',f)
    ev=[()]
    for k in range(1,5):
        ev=[x for w in ev for x in inserts(w,k)]
        assert len(set(ev))==len(ev) and all(valid_event(w) for w in ev)
        gs={signature(w) for w in ev if good(w)}
        assert gs=={s for s in syntactic(k) if recognized(s)}
        assert len(gs)==f[k]
        # full OGF coefficient replay against literal packed words
        for n in range(k,8):
            count=0
            for w in ev:
                L=len(w)
                if L>n:continue
                g=sum(any(l<=i<r for l,r in intervals(w)) for i in range(L-1))
                if g:count+=int(sp.binomial(n-L+g-1,g-1))
                elif n==L:count+=1
            assert count==sum(avoiding(w) for w in product(range(1,k+1),repeat=n) if len(set(w))==k)
        print('literal event/packed word PASS',k,len(ev),len(gs))
