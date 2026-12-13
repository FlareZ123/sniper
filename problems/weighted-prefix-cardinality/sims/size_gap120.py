"""Exact diagnostics for size-gap transfer and low-rank synchronized compression.
The manuscript's proof is independent of these finite tests. Python 3, stdlib.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random
from collections import Counter

p=Q(2,3)
q=1-p

def mu(w): return p**w.count('a')*q**w.count('b')
def sp(C):
    C=set(C); pending={v[len(u):] for u in C for v in C if v!=u and v.startswith(u)}; seen=set()
    while pending:
        r=pending.pop()
        if r in seen: continue
        if not r: return False
        seen.add(r)
        for w in C:
            if w.startswith(r): pending.add(w[len(r):])
            if r.startswith(w): pending.add(r[len(w):])
    return True

def ceil_log2(x): return (x-1).bit_length()
def gapbound(n):
    N=n+ceil_log2(112*n*n)
    return p**N/(768*N*4**n)

def entropy_transfer_check(C):
    n=len(C); K=max(map(len,C)); F=sum(map(mu,C)); Ft=sum(Q(1,2**len(w)) for w in C)
    assert (F==1)==(Ft==1)
    if F<1:
        assert 1-Ft>=Q(1,2**n)
        assert 1-F>=gapbound(n)
    theta={w:mu(w)/F for w in C}; ell=sum(theta[w]*len(w) for w in C)
    f=[Q(0)]*(K+1); U=f.copy(); V=f.copy(); W=f.copy()
    def lam(w): return Q(1,2**len(w))/mu(w)
    for w,x in theta.items():
        f[len(w)]+=x*lam(w)
        for i in range(1,len(w)+1):
            U[i]+=x*sum(lam(w[s:s+i]) for s in range(len(w)-i+1))/ell
            V[i]+=x*lam(w[-i:])/ell; W[i]+=x*lam(w[:i])
    assert sum(U[i]*2**i for i in range(1,K+1))<=9*n/(F*ell)
    assert sum(V[i]*2**i for i in range(1,K+1))<=3*n/(F*ell)
    assert sum(W[i]*2**i for i in range(1,K+1))<=3*n/F
    # Direct fresh-boundary prefix expectations, independent of polynomial U+VW/(1-f).
    M=2*K+2; B=[Q(1)]; Z=[Q(1)]
    for i in range(1,M+1):
        B.append(sum(x*(lam(w[:i]) if i<=len(w) else lam(w)*B[i-len(w)]) for w,x in theta.items()))
        Z.append(sum(x*(lam(w[s:s+i]) if i<=len(w)-s else lam(w[s:])*B[i-(len(w)-s)]) for w,x in theta.items() for s in range(len(w)))/ell)
    for i in range(1,M+1):
        h=(U[i] if i<=K else 0)+sum(V[j]*W[i-j]-f[j]*U[i-j] for j in range(max(1,i-K),min(i,K+1)))
        assert Z[i]-sum(f[j]*Z[i-j] for j in range(1,min(K,i-1)+1))==h
        assert 1-Ft/F==h-(Z[i]-1)+sum(f[j]*(Z[i-j]-1) for j in range(1,min(K,i-1)+1))-sum(f[i:])
    return M

def expand(c):
    d=[0]*(len(c)+1)
    for j,x in enumerate(c): d[j]+=x; d[j+1]+=x
    return d

def greedy(c,w):
    c=c.copy(); taken=0
    for a in range(len(c)-1,-1,-1):
        v=min(c[a],w>>a); c[a]-=v; w-=v<<a; taken+=v
    return (c,taken) if not w else (None,None)

def mass(c): return sum(x<<a for a,x in enumerate(c))
def lo(c): return next(a for a,x in enumerate(c) if x)
def hi(c): return max(a for a,x in enumerate(c) if x)
def contiguous(c): return all(c[lo(c):hi(c)+1])

def compress_check(terms):
    n=len(terms); levels=Counter(); source=Counter(terms)
    for k,a in terms: levels[k]+=1<<a
    t=len(levels); K=max(levels); delta=1-sum(Q(w,3**k) for k,w in levels.items())
    if delta<=0: return None
    # Only use feasible profiles, by exact greedy.
    full=[[1]]; Fcount=0
    for k in range(1,K+1):
        c,s=greedy(expand(full[-1]),levels[k]);
        if c is None: return None
        assert contiguous(c) and lo(c)<=min(k,t)
        assert lo(c)<=lo(full[-1])+(levels[k]>0)
        full.append(c); Fcount+=s
    L=0
    while 2**t*p**L>delta/4: L+=1
    h=max(1,ceil_log2(n)); A0=3*L+4*h
    if K<=L: return (False,False,Fcount)
    low=Counter(); high=[]
    for k,a in terms:
        if a>A0: high.append((k,a))
        else: low[k]+=1<<a
    c=full[L].copy(); r=hi(c)
    assert r>t; c[r]-=1
    zmu=Q(2**r,3**L); assert zmu<=delta/4
    assert contiguous(c) and c[:t+1]==full[L][:t+1]
    for k in range(L+1,K+1):
        c=expand(c); assert lo(c)==lo(expand(full[k-1]))
        c,s=greedy(c,low[k]); assert c is not None
        assert Q(mass(c),3**k)>=delta-zmu
        assert sum(comb(k,j)*2**j for j in range(min(t,k)+1))<=2**t*2**k
        assert hi(c)>t and hi(full[k])>t
        assert c[:t+1]==full[k][:t+1] and contiguous(c)
    # Distinct equal-length ab/ba headers; a count r+h, b count L-r+h.
    assert len(high)<=2**h
    for k,a in high:
        c0=r+h; u=k-L-2*h; d=max(0,a-c0-u)
        assert a>=c0 and u>=2*(L+h) and d<=L-r+h
        if d: assert 2**c0*8**d*2**(u-2*d)==2**a
        else: assert 0<=a-c0<=u
    return (True,bool(high),Fcount)

def main():
    rng=Random(120); pool=[''.join(w) for k in range(1,7) for w in product('ab',repeat=k)]
    found=eq=0
    while found<1000:
        C=rng.sample(pool,rng.randrange(1,10))
        if sp(C): eq+=entropy_transfer_check(C); found+=1
    trials=long=high=0
    # Include odd targets and non-UD but feasible profiles.
    for i in range(1800):
        n=rng.randrange(1,16); terms=[]
        for j in range(n):
            k=rng.choice([rng.randrange(1,12),rng.randrange(40,150),rng.randrange(180,300)])
            a=rng.choice([rng.randrange(k+1),0,min(k,rng.randrange(1,20)),k])
            terms.append((k,a))
        result=compress_check(terms)
        if result is not None: trials+=1; long+=result[0]; high+=result[1]
    print('PASS: UD dictionaries',found,'exact renewal identities',2*eq)
    print('PASS: feasible profiles',trials,'synchronized tails',long,'nonempty high tails',high)

if __name__=='__main__': main()
