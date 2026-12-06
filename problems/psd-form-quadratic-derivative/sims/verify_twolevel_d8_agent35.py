"""Exact rational two-magnitude proof in the first residual signed D8 class.
SciPy proposes supports; every accepted identity is exact Fraction arithmetic."""
from itertools import combinations_with_replacement, product
from collections import Counter
from fractions import Fraction as F
from math import comb
import numpy as np
from scipy.optimize import linprog

def mul(p,q): return tuple(p[i] for i in q)
def act(p,w): return sum(1<<p[i] for i in range(8) if w>>i&1)
def group(gens):
    G=[tuple(range(8))]; seen=set(G)
    for p in G:
        for q in gens:
            h=mul(p,q)
            if h not in seen: seen.add(h); G.append(h)
    return sorted(G)
def basis(xs):
    B={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i in B: x^=B[i]
            else: B[i]=x; break
    return list(B.values())
def span(B):
    A=[0]
    for x in B: A += [x^y for y in A]
    return A
G=group([tuple(map(int,s)) for s in ('10325476','23016745','45760132')])
assert len(G)==8
C=[0,15,86,89,166,169,240,255]
ep=2785960
def character(cb,ep,g,w):
    return ((ep>>(g*len(cb)))&span(cb).index(w)).bit_count()%2
def parity(m):
    w=0
    for i in m: w^=1<<i
    return w
def orbit_basis(C,ep,k):
    cb=basis(sorted(C)); M={m for m in combinations_with_replacement(range(8),k) if parity(m) in C}; B=[]
    while M:
        m=min(M); w=parity(m); O={}; ok=True
        for g,p in enumerate(G):
            t=tuple(sorted(p.index(i) for i in m)); s=character(cb,ep,g,w)
            if t in O and O[t]!=s: ok=False
            O[t]=s
        M-=O.keys()
        if ok: B.append({m:(-1)**s for m,s in O.items()})
    return B
def Lap(B):
    L=[]
    for b in B:
        c=Counter()
        for m,v in b.items():
            for i,n in Counter(m).items():
                if n>=2:
                    t=list(m); t.remove(i); t.remove(i); c[tuple(t)]+=n*(n-1)*v
        L.append({m:v for m,v in c.items() if v})
    return L
def checkdelta(Q,L):
    D=np.array([[l.get(min(q),0) for q in Q] for l in L],dtype=np.int64)
    for i,l in enumerate(L):
        c=Counter()
        for j,q in enumerate(Q):
            for m,v in q.items(): c[m]+=int(D[i,j])*v
        assert {m:v for m,v in c.items() if v}==l
    return D
def evalbasis(B,X):
    X=np.array(X,dtype=np.int64); A=np.zeros((len(B),len(X)),dtype=np.int64)
    for i,b in enumerate(B):
        for m,v in b.items(): A[i]+=v*np.prod(X[:,m],axis=1)
    return A
def atomgen(B,m=2):
    vals=np.array(list(product(range(-m,m+1),repeat=8)),dtype=np.int8)
    vals=vals[np.any(vals!=0,axis=1)]
    vals=vals[vals[np.arange(len(vals)),np.argmax(vals!=0,axis=1)]>0]
    X=vals.astype(np.int64); A=evalbasis(B,X)
    g=np.gcd.reduce(abs(A),axis=0); _,idx=np.unique((A//g).T,axis=0,return_index=True)
    return X[idx],A[:,idx]
def profiles(C,ep,Q):
    cb=basis(sorted(C)); Sg=[]; seen=set()
    for s in range(256):
        key=tuple((s&w).bit_count()%2 for w in cb)
        if key not in seen: seen.add(key); Sg.append(s)
    out={}
    for S in range(1,256):
        for s in Sg:
            T=np.zeros((len(Q),5),dtype=np.int64)
            for j,q in enumerate(Q):
                for m,c in q.items():
                    h=sum(not(S>>i&1) for i in m)
                    sg=(-1)**sum(s>>i&1 for i in m); T[j,h]+=c*sg
            out.setdefault(tuple(T.ravel()),(S,s))
    return [(np.array(k,dtype=np.int64).reshape(len(Q),5),v) for k,v in out.items()]
def to_bern(T):
    return np.column_stack([sum(T[:,i]*(12*comb(j,i)//comb(4,i)) for i in range(j+1)) for j in range(5)])
def bisect(T):
    T=T.copy(); L=[T[:,0]*16]; R=[T[:,-1]*16]
    for k in range(1,5):
        T=T[:,:-1]+T[:,1:]
        L.append(T[:,0]*(1<<(4-k))); R.append(T[:,-1]*(1<<(4-k)))
    return np.column_stack(L),np.column_stack(R[::-1])
def normalize(t):
    g=np.gcd.reduce(abs(t))
    return tuple(t//g) if g else tuple(t)
def exact_solve(A,b,inds):
    M=[[F(int(A[j,i])) for i in inds]+[F(int(t))] for j,t in enumerate(b)]
    n=len(inds); r=0
    for k in range(n):
        p=next((i for i in range(r,len(M)) if M[i][k]),None)
        if p is None: raise ArithmeticError('dependent LP support')
        M[r],M[p]=M[p],M[r]; a=M[r][k]; M[r]=[v/a for v in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][k]:
                z=M[i][k]; M[i]=[u-z*v for u,v in zip(M[i],M[r])]
        r+=1
    if any(row[-1] for row in M[n:]): raise ArithmeticError('nonzero exact residual')
    x=[row[-1] for row in M[:n]]
    if any(w<0 for w in x): raise ArithmeticError('negative rational weight')
    assert all(sum(w*int(A[j,i]) for i,w in zip(inds,x))==int(t) for j,t in enumerate(b))
    return [(i,w) for i,w in zip(inds,x) if w]
class Cert:
    def __init__(self,A):
        self.A=A; self.An=A/A[0]; self.cache={}
    def test(self,t):
        k=normalize(t)
        if k not in self.cache:
            if k[0]==0:
                self.cache[k]=[] if all(v==0 for v in k) else None
            else:
                res=linprog(np.zeros(self.A.shape[1]),A_eq=self.An,b_eq=np.array(k)/k[0],bounds=(0,None),method='highs')
                if not res.success: self.cache[k]=None
                else:
                    inds=list(map(int,np.flatnonzero(res.x>1e-10)))
                    try: self.cache[k]=exact_solve(self.A,k,inds)
                    except ArithmeticError: self.cache[k]=None
        return self.cache[k] is not None
    def prove(self,T,depth=0,maxdepth=3):
        if all(self.test(T[:,i]) for i in range(5)): return [()]
        if depth==maxdepth: return None
        L,R=bisect(T); a=self.prove(L,depth+1,maxdepth)
        if a is None: return None
        b=self.prove(R,depth+1,maxdepth)
        return None if b is None else [(0,)+s for s in a]+[(1,)+s for s in b]
def verify():
    B=orbit_basis(C,ep,6); Q=orbit_basis(C,ep,4); D=checkdelta(Q,Lap(B))
    assert (len(B),len(Q))==(21,8)
    X,A=atomgen(B,2)
    assert len(X)==1827
    ds=(15,51,86)
    assert all((d&w).bit_count()%2==0 for d in ds for w in C)
    assert len(set(tuple(d>>i&1 for d in ds) for i in range(8)))==8
    ps=profiles(C,ep,Q); assert len(ps)==180
    cert=Cert(A); bal=0; deep=0; count=0
    for T,(S,s) in ps:
        if any(act(g,S)==255^S for g in G):
            bal+=1; continue
        ans=cert.prove(to_bern(D@T))
        assert ans is not None, (S,s)
        count+=1; deep=max(deep,max(map(len,ans)))
    assert (count,bal)==(140,40)
    print('PASS: all 180 profiles; exact',count,'balanced',bal,'max depth',deep,
          'successful controls',sum(x is not None for x in cert.cache.values()),
          'atoms used',len({j for v in cert.cache.values() if v for j,w in v}))
if __name__=='__main__': verify()
