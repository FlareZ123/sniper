"""Exact regressions for the homogeneous cumulant-multiplier theorem (Agent73)."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations
import random

def plus(a,b,scale=1):
    for k,v in b.items():
        a[k]=a.get(k,0)+scale*v
        if not a[k]: del a[k]
    return a
def mul(a,b):
    c={}
    for (i,j),v in a.items():
        for (h,k),w in b.items():
            s=(i+h,j+k); c[s]=c.get(s,0)+v*w
    return {s:v for s,v in c.items() if v}
ONE={(0,0):1}
def prod(fs):
    a=ONE
    for f in fs: a=mul(a,f)
    return a
def scale(a,s): return {k:v*s for k,v in a.items() if v*s}
def nonneg(a): return all(v>=0 for v in a.values())
def mask_sum(mask,ns): return sum(x for i,x in enumerate(ns) if mask>>i&1)

def cumulative_multipliers(d,i,m,A):
    beta=F(i,d+1)
    f=lambda s:{(0,0):F(i,d)+s, (1,0):F(1,d)-(F(i,d)+s)/A} if A else {(0,0):F(i,d)+s,(1,0):F(1,d)}
    f0=lambda s:scale(f(s),1/(beta+s))
    ms=[ONE]
    for j in range(m): ms.append(mul(ms[-1],f0(j)))
    return ms,f0

def mixed_g(f,n,parents,ns,s=0):
    out={}
    for mask in range(1<<len(parents)):
        shift=s+sum(ns[j] for i,j in enumerate(parents) if mask>>i&1)
        plus(out,prod(f(shift+r) for r in range(n)),(-1)**mask.bit_count())
    assert nonneg(out)
    return out

def cumulant(ns,ms):
    k=len(ns); C={}
    for mask in range(1,1<<k):
        a=dict(ms[mask_sum(mask,ns)]); low=mask&-mask
        sub=(mask-1)&mask
        while sub:
            if sub&low: plus(a,mul(C[sub],ms[mask_sum(mask^sub,ns)]),-1)
            sub=(sub-1)&mask
        C[mask]=a
        assert nonneg(scale(a,(-1)**(mask.bit_count()-1)))
    return C[(1<<k)-1]

def graph_replay(ns,ms,f):
    k=len(ns); es=list(combinations(range(k),2)); full={}
    tree_groups={}
    for mask in range(1<<len(es)):
        parent=list(range(k))
        def find(a):
            while parent[a]!=a: a=parent[a]
            return a
        tree=[]
        for j,(a,b) in enumerate(es):
            if mask>>j&1 and find(a)!=find(b):
                parent[find(a)]=find(b); tree.append(j)
        if len(tree)!=k-1: continue
        inc=[[] for _ in ns]
        for j,(a,b) in enumerate(es):
            if mask>>j&1: inc[b].append(a)
        term=prod(mixed_g(f,n,inc[i],ns) for i,n in enumerate(ns))
        plus(full,term,(-1)**mask.bit_count())
        plus(tree_groups.setdefault(tuple(tree),{}),term,(-1)**(mask.bit_count()-k+1))
    assert full==cumulant(ns,ms)
    for tree,a in tree_groups.items():
        adj=[[] for _ in ns]; inc=[[] for _ in ns]; opt=[[] for _ in ns]
        for e in tree:
            u,v=es[e]; adj[u].append((v,e)); adj[v].append((u,e)); inc[v].append(u)
        def max_path(u,v,prev=-1):
            if u==v:return -1
            for w,e in adj[u]:
                if w!=prev:
                    p=max_path(w,v,u)
                    if p is not None:return max(e,p)
            return None
        for e,(u,v) in enumerate(es):
            if e not in tree and e>max_path(u,v): opt[v].append(u)
        expected=prod(mixed_g(f,n,inc[i],ns,sum(ns[j] for j in opt[i])) for i,n in enumerate(ns))
        assert a==expected
    return len(tree_groups)

def check(d,m,A,B):
    a=1 if A is None else A; b=1 if B is None else B
    hor=lambda j:{(0,0):j*a,(1,0):1 if A is None else A-j}
    ver=lambda j:{(0,0):j*b,(0,1):-1 if B is None else -(B+j)}
    H=[ONE]; V=[ONE]; D=[ONE]; P=[ONE]; inv=[ONE]
    for k in range(1,m+1):
        H.append(mul(H[-1],prod(hor(j) for j in range(d*(k-1)+1,d*k+1))))
        V.append(mul(V[-1],ver(k-1)))
        D.append(mul(H[k],V[k]))
        f={}; ell={}
        for i in range(1,k+1):
            v=scale(mul(D[i],inv[k-i]),-comb((d+1)*k,(d+1)*i))
            plus(f,v); plus(ell,v,i)
        assert nonneg(f) and nonneg(ell),(d,m,A,B,k)
        inv.append(f)
        # independent interval recurrence: prefix followed by final block
        p={}
        for i in range(1,k+1):
            interval=mul(H[i],prod(ver(j) for j in range(1,i)))
            term=mul(P[k-i],interval)
            if i<k: term=mul(term,{(0,1):b})
            plus(p,term,comb((d+1)*k,(d+1)*i))
        P.append(p)
        assert inv[k]==mul(p,{(0,1):b}),(d,m,A,B,k)
    if m<=5:
        direct={}
        for mask in range(1<<(m-1)):
            ends=[i for i in range(1,m) if mask>>(i-1)&1]+[m]; start=0
            terms=[]; den=1
            for end in ends:
                k=end-start; start=end
                den*=factorial((d+1)*k)
                terms.append(mul(H[k],prod(ver(j) for j in range(1,k))))
            plus(direct,mul(prod(terms),{(0,len(ends)-1):b**(len(ends)-1)}),factorial((d+1)*m)//den)
        assert direct==P[m]
    assert nonneg(P[m])
    if A is None and B is None:
        assert all(P[m].get((i,j),0)>0 for i in range(d*m+1) for j in range(m))
    return len(P[m])

if __name__=="__main__":
    rng=random.Random(731215)
    cumulants=trees=0
    for d in (1,2,3,5):
        for i in range(1,d+1):
            for A in (None,8*d):
                ms,f=cumulative_multipliers(d,i,8,A)
                for _ in range(12):
                    k=rng.randint(1,5); ns=[1]*k
                    for _ in range(rng.randint(0,8-k)): ns[rng.randrange(k)]+=1
                    cumulant(ns,ms); cumulants+=1
                trees+=graph_replay([1,1,2,1],ms,f)
    # This false stronger invariant must stay false.
    r=[F(factorial(k)**2,factorial(2*k)) for k in range(14)]
    z=[F(1)]
    for n in range(1,14): z.append(sum((-1)**(j-1)*r[j]*z[n-j] for j in range(1,n+1)))
    assert all(v>=0 for v in z[:13]) and z[13]<0
    cases=coordinates=0
    for d in range(1,7):
        for m in range(1,10):
            for A,B in ((None,None),(d*m,d*m),(None,d*m),(d*m,None)):
                coordinates+=check(d,m,A,B); cases+=1
    print("PASS homogeneous separated cone",cases,"cap/profile pairs;",coordinates,"nonzero final coordinates;",cumulants,"signed cumulants;",trees,"Kruskal groups")
