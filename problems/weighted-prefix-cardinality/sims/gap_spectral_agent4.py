"""Exact gap-source spectral constraints (Agent 4). Standard library only.
See ../im-results/gap-spectral-kraft-agent4.md. No numerical eigenvalue tests."""
from fractions import Fraction as F
from itertools import product, combinations
from functools import lru_cache

@lru_cache(None)
def data(w):
    p=w.split('a')
    assert len(p)>=2 and all(set(t)<={'b'} for t in p)
    return len(p[0]),tuple(map(len,p[1:-1])),len(p[-1])

def periodic_matrix(words, pattern, m=2):
    """Words are positive-a; m=0 means no pure-b marker."""
    assert pattern and all(j>=0 for j in pattern) and m>=0
    assert len(set(words))==len(words)
    D=list(map(data,words));P=len(pattern)
    states=list(product(sorted(set(r for l,g,r in D)),range(P)))
    idx={v:i for i,v in enumerate(states)}
    A=[[0]*len(states) for _ in states]
    for i,(r,p) in enumerate(states):
        for l,g,s in D:
            delta=pattern[p]-r-l
            if (delta<0 or (delta%m if m else delta)):continue
            if any(d!=pattern[(p+1+k)%P] for k,d in enumerate(g)):continue
            A[i][idx[s,(p+len(g)+1)%P]]+=1
    return A,states

def periodic_ok(words, pattern, m=2):
    """True iff every SCC has internal outdegree at most one (with multiplicity)."""
    A,S=periodic_matrix(words,pattern,m);n=len(S)
    reach=[sum(1<<j for j,x in enumerate(row) if x)|(1<<i) for i,row in enumerate(A)]
    for k in range(n):
        for i in range(n):
            if reach[i]>>k&1:reach[i]|=reach[k]
    return all(sum(x for j,x in enumerate(row) if (reach[j]>>i)&1)<=1
               for i,row in enumerate(A))

@lru_cache(None)
def info(w):
    l,g,r=data(w)
    return l%2,r%2,l//2+r//2+sum(d//2 for d in g),sum(d%2==0 for d in g),sum(d%2==1 for d in g)

def K2(e,t):
    e,t=F(e),F(t);assert 0<=e<=1 and 0<=t<1
    return ((e,1-e),(1-e,e*t))

def gamma(w,e,t):
    _,_,k,a,b=info(w);return t**k*((1-t)*e)**a*((1-t)*(1-e))**b

def phase_matrix(words,e,t):
    e,t=F(e),F(t);K=K2(e,t);M=[[F(0),F(0)] for _ in range(2)]
    for w in words:
        p,q,*_=info(w);a=gamma(w,e,t)
        for i in range(2):M[i][q]+=a*K[i][p]
    return M

def phase_ok(words,e,t):
    (a,b),(c,d)=phase_matrix(words,e,t)
    return a<=1 and d<=1 and b*c<=(1-a)*(1-d)

def spectral_rows(words,e,t,eta,scale=10**9):
    """At least one returned row holds for every UD selection, exact integer coefficients."""
    e,t,eta=F(e),F(t),F(eta);assert eta>0 and scale>0
    K=K2(e,t);v=(F(1),eta)
    return [([int(scale*gamma(w,e,t)*K[i][info(w)[0]]*v[info(w)[1]]/v[i])
              for w in words],scale) for i in range(2)]

def minorants(K):
    a,b=K[0];c,d=K[1]
    ans=[((F(1),F(0)),(a,b)),((F(0),F(1)),(c,d)),
         ((a,c),(F(1),F(0))),((b,d),(F(0),F(1)))]
    for u in (c/a if a else None,d/b if b else None):
        if u and u>0:ans.append(((F(1),u),(min(a,c/u),min(b,d/u))))
    seen=set()
    for u,v in ans:
        L=tuple(tuple(i*j for j in v) for i in u)
        assert all(0<=L[i][j]<=K[i][j] for i,j in product(range(2),repeat=2))
        if L not in seen and any(x for r in L for x in r):
            seen.add(L);yield u,v

def resolvent_rows(words,e,t,base=(),scale=10**9):
    """Each returned row holds for a UD extension of the fixed positive base."""
    e,t=F(e),F(t);K=K2(e,t)
    if base:
        (a,b),(c,d)=phase_matrix(base,e,t)
        delta=(1-a)*(1-d)-b*c
        if a>=1 or d>=1 or delta<=0:return []
        R=(((1-d)/delta,b/delta),(c/delta,(1-a)/delta))
        K=tuple(tuple(sum(R[i][k]*K[k][j] for k in range(2)) for j in range(2)) for i in range(2))
    ans=[]
    for u,v in minorants(K):
        row=[int(scale*gamma(w,e,t)*u[info(w)[1]]*v[info(w)[0]]) for w in words]
        if sum(row)>scale:ans.append((row,scale))
    return ans

def sp(words):
    seen=set();todo=[]
    for w,v in combinations(words,2):
        if w.startswith(v):todo.append(w[len(v):])
        if v.startswith(w):todo.append(v[len(w):])
    while todo:
        r=todo.pop()
        if not r:return False
        if r in seen:continue
        seen.add(r)
        for w in words:
            if r.startswith(w):todo.append(r[len(w):])
            if w.startswith(r):todo.append(w[len(r):])
    return True

if __name__=='__main__':
    W=['baba','bababab','aba']
    assert all(sp(['bb']+list(C)) for C in combinations(W,2))
    assert not sp(['bb']+W)
    assert 'baba'*5==('bababab'+'aba')*2
    assert periodic_matrix(W,[1])[0]==[[1,1],[1,0]]
    assert not periodic_ok(W,[1])
    assert not phase_ok(W,F(0),F(0))
    assert all(sum(r)>b for r,b in spectral_rows(W,F(0),F(0),F(1,2)))
    print('PASS: exact three-positive-word periodic-gap obstruction')
