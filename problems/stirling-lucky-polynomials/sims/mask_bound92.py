"""Exterior-mask grammar and punctured one-event skeleton capacity.
Pure ternary entry states.  Exact integer upper bounds, not history counters.
Agent 92, issue #4168.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from math import factorial, comb
from itertools import product
import argparse
import random


def carries(c):
    q=0; a=[]
    for x in c:
        q=max(0,q+x-1); a.append(q)
    while q:
        q-=1; a.append(q)
    return a


def initial(c):
    n=len(c); q=carries(c)
    e=q[n-1] if n else 0
    O={j for j in range(len(q)) if (q[j-1] if j else 0)+(c[j] if j<n else 0)>0}
    D={j for j,x in enumerate(c) if x==2}
    cap={j:min(n-1,next(i for i in range(j,len(q)) if q[i]==0))-j for j in D}
    # For an initially root double, its even event is necessarily zero.
    caps=({j:0 if q[j]==1 else cap[j] for j in D},cap)
    return e,O,D,caps


def blocks(w):
    """Unique candidate primitive exterior-only block ending at b for each a.
    H=d+t; higher nested labels correspond to strictly smaller H.
    Check the complete relative doubled word, not just endpoint equality.
    """
    N=len(w); H=[d+i for i,d in enumerate(w)]
    next_ge=[N]*N; stack=[]
    for a in range(N-1,-1,-1):
        while stack and H[stack[-1]]<H[a]:stack.pop()
        if stack:next_ge[a]=stack[-1]
        stack.append(a)
    out={}
    for a,b in enumerate(next_ge):
        if b==N or H[b]!=H[a] or (b-a)%2!=1:continue
        seen={}; pending=[]; ok=True
        for i in range(a,b+1):
            v=H[i]
            if w[i]<=0:ok=False;break
            k=seen.get(v,0)
            if k==0:
                if pending and v>=pending[-1]:ok=False;break
                pending.append(v)
            elif k==1:
                if not pending or pending[-1]!=v:ok=False;break
                pending.pop()
            else:ok=False;break
            seen[v]=k+1
        if ok and not pending:
            out[a]=(b,tuple(sorted(seen)))
    return out


def grammar(c,w):
    """Return relaxed tiling counts keyed by (mixed-even, mixed-odd).
    Necessary tests include valid initial labels, internal endpoint eligibility,
    and existence of a later potential close for each mixed opening.
    Cross-block distinctness is deliberately relaxed.
    """
    n=len(c); t=c.count(2); N=len(w)
    assert all(x in (0,2) for x in c)
    if N!=2*t or sum(d%2 for d in w)!=t or min(w,default=0)<0:return {}
    e,O,D,caps=initial(c)
    p=2*t-e; H=[d+i for i,d in enumerate(w)]; B=blocks(w)
    # Internal event must have an initially occupied endpoint and a permissible
    # initial label and maximum displacement.  This test does not use a mask.
    internal=[any(j+d<n and j+d in O and d<=caps[d%2][j] for j in D) for d in w]
    # For a mixed exterior opening at a label j, its later internal event
    # has the opposite parity.  Necessity only; that time may not actually be internal.
    minlater=[[None,None] for _ in range(N+1)]
    for i in range(N-1,-1,-1):
        minlater[i]=minlater[i+1].copy(); pi=w[i]%2
        v=minlater[i][pi]
        if v is None or w[i]<v:minlater[i][pi]=w[i]
    layers=[defaultdict(int) for _ in range(N+1)]
    layers[0][(0,0,0)]=1
    for i in range(N):
        for (r,a,b),f in layers[i].items():
            x=a+b
            if internal[i] and i-r<p:
                layers[i+1][(r,a,b)]+=f
            if r>=e or w[i]<=0:continue
            j=n+e-1-r-w[i]
            if x<min(p,e) and j in D:
                pi=1-w[i]%2; d=minlater[i+1][pi]
                if d is not None and d<=caps[pi][j]:
                    aa=a+(w[i]%2==0);bb=b+(w[i]%2==1)
                    layers[i+1][(r+1,aa,bb)]+=f
            if i in B:
                end,hs=B[i]; ell=end-i+1
                if r+ell<=e and all(n+e-1-r+i-v in D for v in hs):
                    layers[end+1][(r+ell,a,b)]+=f
        layers[i].clear()
    return {(a,b):f for (r,a,b),f in layers[N].items()
            if r==e and a+b<=min(p,e) and (p-a-b)%2==0}


def falling(n,k):
    if k<0 or n<k:return 0
    return factorial(n)//factorial(n-k)


def erased_capacity(p,a,b):
    x=a+b
    if x>p or (p-x)%2:return 0
    h=(p-x)//2; u=min(a,b)
    return falling(h+u,h)


def grammar_bound(c,w,minimum_mixed=0):
    e,_,_,_=initial(c); p=sum(c)-e
    return sum(f*erased_capacity(p,a,b) for (a,b),f in grammar(c,w).items() if a+b>=minimum_mixed)


def projection_count(values, selected_caps, other_caps):
    """Exact number of injective assignments of the selected labeled rows
    to distinct positions, extendable to all rows in a Ferrers graph.
    Each label accepts precisely positions with displacement <= its cap.
    Unselected rows are existential, never counted multiply.
    """
    vals=sorted(values,reverse=True); S=sorted(selected_caps,reverse=True); U=sorted(other_caps,reverse=True)
    m=len(vals); s=len(S); u=len(U)
    if s+u!=m:return 0
    dp=[0]*(s+1);dp[0]=1
    ns=nu=0
    for k,d in enumerate(vals):
        while ns<s and S[ns]>=d:ns+=1
        while nu<u and U[nu]>=d:nu+=1
        out=[0]*(s+1)
        for i,f in enumerate(dp):
            if not f:continue
            if i<ns:out[i+1]+=f*(ns-i)
            if k-i<nu:out[i]+=f
        dp=out
    return dp[s]


def mixed_assignment(values, T, caps):
    """Optimal unrestricted partial matching bound under the common cap,
    then evaluate the chosen partition using both refined caps and Ferrers
    extendability (outside this routine).  Roots' stricter even cap handled
    exactly by fixing the number of roots assigned to the even skeleton.
    Return count and chosen even subset.
    """
    from bisect import bisect_right
    V=[sorted(v) for v in values]
    roots={j for j in T if caps[0][j]==0 and caps[1][j]>0}
    labels=sorted(T,key=lambda j:(caps[1][j],j))
    best=None; bestS=None
    for R in range(len(roots)+1):
        z=bisect_right(V[0],0)
        fac=falling(z,R)
        if not fac and R:continue
        dp={(0,0):(fac,0)} # (root even, other even) -> (product, chosen bitmask)
        for k,j in enumerate(labels):
            nd={}
            root=j in roots
            aa=[bisect_right(V[pi],caps[pi][j]) for pi in range(2)]
            def upd(key,value,mask):
                if key not in nd or value<nd[key][0]:nd[key]=(value,mask)
            for (r,s),(f,mask) in dp.items():
                # odd choice; prior odd count k-r-s
                a=aa[1]-(k-r-s)
                if a>0:upd((r,s),f*a,mask)
                if root:
                    if r<R:upd((r+1,s),f,mask | (1<<k))
                else:
                    a=aa[0]-R-s
                    if a>0:upd((r,s+1),f*a,mask | (1<<k))
            dp=nd
        for (r,s),(f,mask) in dp.items():
            if r==R and (best is None or f<best):
                best=f;bestS={j for k,j in enumerate(labels) if mask>>k&1}
    return (0,set()) if best is None else (best,bestS)


def mask_data(c,w,mask):
    """Necessary label/mask checks.  Return T, internal parity labels, values.
    Exterior events forced by descending exterior endpoints.  No literal
    history search and no independent suffix optimization.
    """
    n=len(c); e,O,D,caps=initial(c)
    r=0; ext=defaultdict(list); V=[[],[]]
    for i,d in enumerate(w):
        if mask>>i&1:
            if r>=e or d<=0:return None
            j=n+e-1-r-d; r+=1
            if j not in D:return None
            ext[j].append(i)
            if len(ext[j])>2:return None
        else:V[d%2].append(d)
    if r!=e:return None
    U=[set(),set()]
    for j,I in ext.items():
        if len(I)==2:
            a,b=I
            if (w[a]-w[b])%2!=1 or w[a]<=w[b]:return None
            if any(not (mask>>i&1) for i in range(a,b+1)):return None
            if any(n+e-1-sum((mask>>q)&1 for q in range(i))-w[i]<=j for i in range(a+1,b)):return None
        else:U[1-w[I[0]]%2].add(j)
    T=D-set(ext)
    L=[T|U[pi] for pi in range(2)]
    if any(len(L[pi])!=len(V[pi]) for pi in range(2)):return None
    return T,U,V,caps


def mask_capacity(c,w,mask,mixed=True):
    data=mask_data(c,w,mask)
    if data is None:return (0,0,0,0)
    T,U,V,caps=data
    erased=min(falling(len(T)+len(U[pi]),len(T)) for pi in range(2))
    old=min(factorial(len(T)+len(U[pi])) for pi in range(2))
    def project(S0):
        S=[S0,T-S0]; f=1
        for pi in range(2):
            f*=projection_count(V[pi],[caps[pi][j] for j in S[pi]],
                                [caps[pi][j] for j in ((T|U[pi])-S[pi])])
        return f
    pure=min(project(T),project(set()))
    # For the parity recording no labels, a feasible perfect matching gives 1.
    if not mixed or pure==0:return old,erased,pure,pure
    raw,S=mixed_assignment(V,T,caps)
    joint=min(pure,raw,project(S))
    return old,erased,pure,joint


def masks(c,w):
    """Enumerate relaxed exterior-block tilings with cross-block label
    distinctness (so masks deduplicate).  Expensive; for certificates only.
    Grammar() is the polynomial bound.
    """
    n=len(c);e,O,D,caps=initial(c);p=sum(c)-e;N=len(w);B=blocks(w)
    def go(i,r,used,mask):
        if i==N:
            if r==e:yield mask
            return
        d=w[i]
        if i-r<p and any(j+d<n and j+d in O and d<=caps[d%2][j] for j in D):
            yield from go(i+1,r,used,mask)
        if r>=e or d<=0:return
        j=n+e-1-r-d
        if j in D and j not in used:
            yield from go(i+1,r+1,used|{j},mask|(1<<i))
        if i in B:
            end,hs=B[i];ell=end-i+1
            js={n+e-1-r+i-v for v in hs}
            if r+ell<=e and js<=D and not js&used:
                yield from go(end+1,r+ell,used|js,mask|(((1<<ell)-1)<<i))
    yield from go(0,0,set(),0)


def total_capacity(c,w):
    sm=[0]*4
    for mask in set(masks(c,w)):
        a=mask_capacity(c,w,mask)
        for i,v in enumerate(a):sm[i]+=v
    return tuple(sm)


def combinatorial_mask_count(k,e,x):
    """Unconditional count of tiling type strings, with forced zeros omitted."""
    if not 0<=x<=e or (e-x)%2:return 0
    R=(e-x)//2
    return comb(k+x,x)*comb(k+x+R+1,R)


def mixed_tail_bound(n,k,x0):
    """Full-state exact upper on #histories with at least x0 mixed labels."""
    h=n//2
    return sum(combinatorial_mask_count(k,n,x)*factorial(h)//factorial(x//2)
               for x in range(x0,n+1) if (n-x)%2==0)


# Independent literal diagnostics below.
@lru_cache(maxsize=200000)
def moves(c):
    q=carries(c); s=max((j for j,x in enumerate(c) if x==1),default=-1)
    out=[]
    for j,x in enumerate(c):
        if x==1 and j==s or x==2 and j>s:
            b=next(i for i in range(j,len(q)) if q[i]==0)
            out.append((j,b-j,b,c[:j]+(x-1,)+c[j+1:]))
    return out


def histories(c):
    if not any(c):yield ();return
    for j,d,b,nc in moves(c):
        for sub in histories(nc):yield ((j,d,b),)+sub


def audit(N,wide):
    ct=words=masked=improved=jointgain=cert=0; examples=[]
    for n in range(1,N+1):
        for c in product((0,2),repeat=n):
            if c[0]==0 or c[-1]==0:continue
            q=carries(c)
            if any(x==0 and (i==0 or q[i-1]==0) for i,x in enumerate(c)):continue
            e=q[n-1];p=sum(c)-e;target=factorial((p+1)//2)
            F=defaultdict(Counter)
            for h in histories(c):
                w=tuple(d for j,d,b in h);mask=sum((1<<i) for i,(j,d,b) in enumerate(h) if b>=n)
                F[w][mask]+=1;ct+=1
            for w,actual in F.items():
                words+=1;G=grammar(c,w); am=Counter()
                for mask,f in actual.items():
                    data=mask_data(c,w,mask);assert data is not None,(c,w,mask)
                    T,U,V,caps=data;am[len(U[1]),len(U[0])]+=1
                    a=mask_capacity(c,w,mask)
                    assert f<=a[3]<=a[2]<=a[1]<=a[0],(c,w,mask,f,a)
                    masked+=1
                assert all(G.get(x,0)>=v for x,v in am.items()),(c,w,G,am)
                count=sum(actual.values()); g=grammar_bound(c,w)
                assert count<=g,(c,w,count,g)
                upper=total_capacity(c,w)
                assert count<=upper[-1],(c,w,count,upper)
                improved+=upper[-1]<upper[0];jointgain+=upper[-1]<upper[2]
                cert+=upper[-1]<=target<upper[0]
                if upper[-1]<upper[2] and len(examples)<10:examples.append((c,w,count,upper,g))
        print('n',n,'histories',ct,'words',words,'masks',masked,'improved',improved,'jointgain',jointgain,'cert',cert,flush=True)
    rng=random.Random(9204168)
    for _ in range(wide):
        n=rng.randrange(2,31);c=tuple(2*rng.randrange(2) for _ in range(n));
        if not any(c):continue
        nc=c;h=[]
        while any(nc):
            j,d,b,nc=rng.choice(moves(nc));h.append((j,d,b))
        w=tuple(d for j,d,b in h);mask=sum(1<<i for i,(j,d,b) in enumerate(h) if b>=n)
        data=mask_data(c,w,mask);assert data is not None
        T,U,V,caps=data;G=grammar(c,w)
        assert G.get((len(U[1]),len(U[0])),0)>0,(c,w,mask,G)
        assert mask_capacity(c,w,mask)[-1]>=1
    print('wide',wide,'examples',examples,'PASS',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--n',type=int,default=6);parser.add_argument('--wide',type=int,default=200)
    args=parser.parse_args();audit(args.n,args.wide)
