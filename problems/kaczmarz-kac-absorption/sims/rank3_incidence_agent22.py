"""Exact rank-three five-row incidence bounds (stdlib only). Agent 22.
No random arithmetic or floating-point probability. See manuscript.
"""
from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache

# state = (multiplicities, orthogonal pair mask, dependent triple mask)
@lru_cache(None)
def pairs(n): return tuple(combinations(range(n),2))
@lru_cache(None)
def triples(n): return tuple(combinations(range(n),3))
@lru_cache(None)
def pdict(n): return {x:i for i,x in enumerate(pairs(n))}
@lru_cache(None)
def tdict(n): return {x:i for i,x in enumerate(triples(n))}

def code(n,edges,trs):
    p=pdict(n);t=tdict(n)
    return sum(1<<p[tuple(sorted(e))] for e in edges),sum(1<<t[tuple(sorted(a))] for a in trs)

def decode(s):
    w,p,t=s;n=len(w)
    E={q for k,q in enumerate(pairs(n)) if (p>>k)&1}
    D={q for k,q in enumerate(triples(n)) if (t>>k)&1}
    return w,E,D

@lru_cache(None)
def canonical(s):
    w,p,t=s;n=len(w)
    # sort weights; permute only within ties
    E=[q for k,q in enumerate(pairs(n)) if (p>>k)&1]
    D=[q for k,q in enumerate(triples(n)) if (t>>k)&1]
    w0=tuple(sorted(w));best=None
    for perm in permutations(range(n)):
        if tuple(w[i] for i in perm)!=w0:continue
        inv=[0]*n
        for i,j in enumerate(perm):inv[j]=i
        pp,tt=code(n,[tuple(inv[i] for i in e) for e in E],[tuple(inv[i] for i in a) for a in D])
        if best is None or (pp,tt)<best:best=(pp,tt)
    return (w0,*best)


def flat(a,b,D,n):
    return frozenset((a,b)) | frozenset(k for k in range(n) if k!=a and k!=b and tuple(sorted((a,b,k))) in D)

def valid(n,E,D):
    # rank 3 (only invoked on full state extensions)
    if n<3 or len(D)==len(triples(n)):return False
    F={flat(a,b,D,n) for a,b in pairs(n)}
    for f in F:
        for a,b in combinations(f,2):
            if flat(a,b,D,n)!=f:return False
    for a in range(n):
        ns={b for b in range(n) if b!=a and tuple(sorted((a,b))) in E}
        if len(ns)>=2 and frozenset(ns) not in F:return False
    for a,b in pairs(n):
        ns=[i for i in range(n) if i!=a and i!=b and tuple(sorted((a,i))) in E and tuple(sorted((b,i))) in E]
        if len(ns)>1:return False
    return True

def components(s):
    w,E,D=decode(s);n=len(w)
    rem=set(range(n));out=[]
    while rem:
        a=rem.pop();q=[a];c={a}
        while q:
            a=q.pop()
            new={b for b in rem if tuple(sorted((a,b))) not in E}
            rem-=new;c|=new;q.extend(new)
        out.append(c)
    return out

def signature(s):
    w,E,D=decode(s)
    cs=components(s)
    if len(cs)==1:return None
    if len(cs)==3:
        return ('terminal',tuple(sorted(w)))
    assert len(cs)==2
    c=next(c for c in cs if len(c)==1)
    a=w[next(iter(c))]
    other=next(d for d in cs if d is not c)
    labs=[];rem=set(other)
    while rem:
        v=rem.pop();ns={x for x in rem if tuple(sorted((v,x))) in E}
        assert len(ns)<=1
        if ns:
            u=ns.pop();rem.remove(u);labs.append(tuple(sorted((w[v],w[u]))))
        else:labs.append((0,w[v]))
    return (a,tuple(sorted(labs)))

def restrict(w,E,D):
    inds=[i for i,x in enumerate(w) if x>0]
    inv={a:i for i,a in enumerate(inds)}
    e=[tuple(inv[i] for i in q) for q in E if all(i in inv for i in q)]
    d=[tuple(inv[i] for i in q) for q in D if all(i in inv for i in q)]
    ww=tuple(w[i] for i in inds);p,t=code(len(ww),e,d)
    return canonical((ww,p,t))

@lru_cache(None)
def extensions(s,a,b):
    w,E,D=decode(s);n=len(w)
    assert a!=b and tuple(sorted((a,b))) not in E
    P=flat(a,b,D,n)
    candidates=[c for c in P if c!=a and tuple(sorted((a,c))) in E]
    if candidates:
        assert len(candidates)==1
        c=candidates[0];ww=list(w);ww[b]-=1;ww[c]+=1
        return ((c,None,None,restrict(ww,E,D)),)
    fs={flat(i,j,D,n) for i,j in pairs(n)}
    extras=[None]+sorted((f for f in fs if not f&P),key=lambda f:tuple(sorted(f)))
    Ns=[frozenset((a,))]+sorted((f for f in fs if a in f and f&P==frozenset((a,))),key=lambda f:tuple(sorted(f)))
    out=[]
    for F in extras:
        DD=set(D)
        DD.update(tuple(sorted((i,j,n))) for i,j in combinations(P,2))
        if F:DD.update(tuple(sorted((i,j,n))) for i,j in combinations(F,2))
        for N in Ns:
            ok=True
            for k in range(n):
                if k in (a,b):continue
                pa=tuple(sorted((a,k))) in E;pb=tuple(sorted((b,k))) in E
                if pa and pb and k not in N:ok=False
                if pa!=pb and k in N:ok=False
            if not ok:continue
            EE=E|{(k,n) for k in N}
            if not valid(n+1,EE,DD):continue
            ww=list(w)+[1];ww[b]-=1
            out.append((n,F,N,restrict(ww,EE,DD)))
    assert out,(s,a,b)
    return tuple(out)

@lru_cache(None)
def joint(s,a,b):
    w,E,D=decode(s);n=len(w);P=flat(a,b,D,n)
    out=set()
    for c,F,N,t in extensions(s,a,b):
        for d,G,O,u in extensions(s,b,a):
            if c==n and d==n:
                DD=set(D);EE=set(E)
                for q,H,Z in [(n,F,N),(n+1,G,O)]:
                    DD.update(tuple(sorted((i,j,q))) for i,j in combinations(P,2))
                    if H:DD.update(tuple(sorted((i,j,q))) for i,j in combinations(H,2))
                    EE.update((k,q) for k in Z)
                DD.update((k,n,n+1) for k in P)
                if not valid(n+2,EE,DD):continue
            # If one output is already present, the other extension incorporates its incidences.
            out.add((t,u))
    assert out,(s,a,b)
    return tuple(sorted(out))
from fractions import Fraction

def planar_check():
    # g(k,d)=P(winning label, terminal imbalance 2), h=4.
    def g(k,d):
        if k==0:return Fraction(0)
        if k==4:return Fraction(abs(d)==2)
        if k==1:return Fraction(1,12)
        if k==2:return Fraction(1,6)
        if k==3:return Fraction(1,4) if abs(d)==1 else Fraction(7,12)
        raise ValueError(k)
    for k in (1,2,3):
        for d in range(-k,k+1,2):
            v=Fraction(0)
            for e in (-1,1):
                for a in (-1,1):
                    if k-a*d:v+=Fraction(k-a*d,4*k)*g(k+e,d+a)
            assert v==g(k,d)
    print('planar recurrence PASS')

def calc(m=5,rounds=300,S=3*10**12):
    assert m==5
    start=((1,)*m,0,0)
    states=[start];ix={start:0};trans=[];split=Counter()
    for s in states:
        sig=signature(s)
        if sig is not None:
            trans.append((sig,[]));split[sig]+=1;continue
        w,E,D=decode(s);T=[]
        for a,b in pairs(len(w)):
            if (a,b) in E:continue
            ts=joint(s,a,b);T.append((w[a]*w[b],ts))
            for t,u in ts:
                for v in (t,u):
                    if v not in ix:ix[v]=len(states);states.append(v)
        trans.append((None,T))
    assert len(states)==93 and sum(x[0] is None for x in trans)==81
    assert sum(split.values())==12
    print('states',len(states),'connected',81,'split signatures',12)
    lo=[0]*len(states);hi=[S]*len(states)
    active=[]
    for i,(sig,T) in enumerate(trans):
        if sig:
            if sig[0]=='terminal': v=3*int(sig[1]==(1,2,2))
            elif sig[0]==1:v=1 if (0,3) in sig[1] else 2
            elif sig[0]==2:v=3
            elif sig[0]==3:v=0
            else:raise ValueError(sig)
            lo[i]=hi[i]=v*S//3
        else:active.append((i,[(w,[(ix[t],ix[u]) for t,u in ts]) for w,ts in T],2*sum(w for w,ts in T)))
    for k in range(rounds):
        a=lo.copy();b=hi.copy()
        for i,T,tot in active:
            a[i]=sum(w*min(lo[j]+lo[k] for j,k in js) for w,js in T)//tot
            b[i]=(sum(w*max(hi[j]+hi[k] for j,k in js) for w,js in T)+tot-1)//tot
        lo,hi=a,b
    assert (lo[0],hi[0],S)==(2340356298745,2466485106824,3000000000000)
    print('bounds start',lo[0],hi[0],S)
    i=ix[((1,)*5,1,0)]
    assert (lo[i],hi[i])==(2340356298806,2461080456926)
    print('bounds after first generic draw',lo[i],hi[i],S)
    return states,ix,trans,lo,hi
if __name__=='__main__':
    planar_check()
    calc()
    print('EXACT INCIDENCE BOUNDS PASS')
