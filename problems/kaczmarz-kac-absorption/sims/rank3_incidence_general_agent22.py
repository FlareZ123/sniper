"""Finite real-projective incidence outer chain in rank three, any m.
Agent 22. Exact arithmetic; no realizability or Markov-lumping assumption.
"""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction
from math import gcd, lcm
import sys, time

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
@lru_cache(None)
def decode(s):
    w,p,t=s;n=len(w)
    return w,frozenset(q for k,q in enumerate(pairs(n)) if (p>>k)&1),frozenset(q for k,q in enumerate(triples(n)) if (t>>k)&1)

@lru_cache(None)
def canonical(s):
    w,p,t=s;n=len(w); _,E,D=decode(s)
    # Partition by relabeling-invariant colors, then minimize within each color cell.
    colors=[(w[i],tuple(sorted(w[j if i==k else k] for k,j in E if i in (k,j))),tuple(sorted(tuple(sorted(w[j] for j in q if j!=i)) for q in D if i in q))) for i in range(n)]
    cells=defaultdict(list)
    for i,c in enumerate(colors):cells[c].append(i)
    groups=[cells[c] for c in sorted(cells)]
    w0=tuple(w[i] for g in groups for i in g);best=None
    for blocks in product(*(permutations(g) for g in groups)):
        perm=tuple(i for b in blocks for i in b);inv=[0]*n
        for i,j in enumerate(perm):inv[j]=i
        pp,tt=code(n,[tuple(inv[i] for i in e) for e in E],[tuple(inv[i] for i in a) for a in D])
        if best is None or (pp,tt)<best:best=(pp,tt)
    return (w0,*best)

@lru_cache(None)
def flats(n,D):
    F={}
    for a,b in pairs(n):
        F[a,b]=frozenset((a,b)) | frozenset(k for k in range(n) if k!=a and k!=b and tuple(sorted((a,b,k))) in D)
    return F

@lru_cache(None)
def valid(n,E,D):
    if n<3 or len(D)==len(triples(n)):return False
    F=flats(n,D);FF=set(F.values())
    for f in FF:
        for a,b in combinations(sorted(f),2):
            if F[a,b]!=f:return False
    NS=[frozenset(b if a==i else a for a,b in E if i in (a,b)) for i in range(n)]
    if any(len(ns)>=2 and ns not in FF for ns in NS):return False
    if any(len(NS[i]&NS[j])>1 for i,j in pairs(n)):return False
    return True

def components(s):
    w,E,D=decode(s);n=len(w);rem=set(range(n));out=[]
    while rem:
        a=rem.pop();q=[a];c={a}
        while q:
            a=q.pop();new={b for b in rem if tuple(sorted((a,b))) not in E}
            rem-=new;c|=new;q.extend(new)
        out.append(c)
    return out

def signature(s):
    w,E,D=decode(s);cs=components(s)
    if len(cs)==1:return None
    if len(cs)==3:
        assert len(w)==3
        return ('terminal',tuple(sorted(w)))
    assert len(cs)==2
    c=next(c for c in cs if len(c)==1);a=w[next(iter(c))]
    other=next(d for d in cs if d is not c);labs=[];rem=set(other)
    while rem:
        v=rem.pop();ns={x for x in rem if tuple(sorted((v,x))) in E};assert len(ns)<=1
        if ns:
            u=ns.pop();rem.remove(u);labs.append(tuple(sorted((w[v],w[u]))))
        else:labs.append((0,w[v]))
    return (a,tuple(sorted(labs)))

def restrict(w,E,D):
    inds=[i for i,x in enumerate(w) if x>0];inv={a:i for i,a in enumerate(inds)}
    e=[tuple(inv[i] for i in q) for q in E if all(i in inv for i in q)]
    d=[tuple(inv[i] for i in q) for q in D if all(i in inv for i in q)]
    ww=tuple(w[i] for i in inds);p,t=code(len(ww),e,d)
    return canonical((ww,p,t))

def disjoint_subfamilies(fs):
    def rec(k,used,chosen):
        if k==len(fs):yield tuple(chosen);return
        yield from rec(k+1,used,chosen)
        if not (fs[k]&used):
            chosen.append(fs[k]);yield from rec(k+1,used|fs[k],chosen);chosen.pop()
    return rec(0,frozenset(),[])

@lru_cache(None)
def extensions(s,a,b):
    w,E,D=decode(s);n=len(w);P=flats(n,D)[tuple(sorted((a,b)))]
    candidates=[c for c in P if c!=a and tuple(sorted((a,c))) in E]
    if candidates:
        assert len(candidates)==1
        c=candidates[0];ww=list(w);ww[b]-=1;ww[c]+=1
        return ((c,(),None,restrict(ww,E,D)),)
    fs=set(flats(n,D).values());extras=sorted((f for f in fs if not f&P),key=lambda f:tuple(sorted(f)))
    Ns=[frozenset((a,))]+sorted((f for f in fs if a in f and f&P==frozenset((a,))),key=lambda f:tuple(sorted(f)))
    out=[]
    for Fs in disjoint_subfamilies(extras):
        DD=set(D)
        for F in (P,*Fs): DD.update(tuple(sorted((i,j,n))) for i,j in combinations(F,2))
        DD=frozenset(DD)
        for N in Ns:
            ok=True
            for k in range(n):
                if k in (a,b):continue
                pa=tuple(sorted((a,k))) in E;pb=tuple(sorted((b,k))) in E
                if pa and pb and k not in N:ok=False
                if pa!=pb and k in N:ok=False
            if not ok:continue
            EE=E|frozenset((k,n) for k in N)
            if not valid(n+1,EE,DD):continue
            ww=list(w)+[1];ww[b]-=1
            out.append((n,Fs,N,restrict(ww,EE,DD)))
    assert out,(s,a,b)
    return tuple(out)

@lru_cache(None)
def joint(s,a,b):
    w,E,D=decode(s);n=len(w);P=flats(n,D)[tuple(sorted((a,b)))];out=set()
    for c,Fs,N,t in extensions(s,a,b):
        for d,Gs,O,u in extensions(s,b,a):
            if c==n and d==n:
                DD=set(D);EE=set(E)
                for q,Hs,Z in [(n,Fs,N),(n+1,Gs,O)]:
                    for F in (P,*Hs):DD.update(tuple(sorted((i,j,q))) for i,j in combinations(F,2))
                    EE.update((k,q) for k in Z)
                DD.update((k,n,n+1) for k in P)
                if not valid(n+2,frozenset(EE),frozenset(DD)):continue
            out.add((t,u))
    assert out,(s,a,b)
    return tuple(sorted(out))

def graph(m):
    start=canonical(((1,)*m,0,0));states=[start];ix={start:0};trans=[];split=Counter();tt=time.monotonic()
    for i,s in enumerate(states):
        sig=signature(s)
        if sig is not None:
            trans.append((sig,[]));split[sig]+=1;continue
        w,E,D=decode(s);T=[]
        for a,b in pairs(len(w)):
            if (a,b) in E:continue
            ts=joint(s,a,b);pairsidx=set()
            for t,u in ts:
                for v in (t,u):
                    if v not in ix:ix[v]=len(states);states.append(v)
                pairsidx.add(tuple(sorted((ix[t],ix[u]))))
            T.append((w[a]*w[b],tuple(sorted(pairsidx))))
        trans.append((None,T))
        if i%100==0:print('graph progress',i,len(states),time.monotonic()-tt,file=sys.stderr,flush=True)
    print('states',len(states),'connected',sum(s is None for s,_ in trans),'split',sum(split.values()),'unique signatures',len(split),'seconds',time.monotonic()-tt,flush=True)
    return states,ix,trans

@lru_cache(None)
def planar(h,dterminal):
    """Probability a distinguished axis pair wins with absolute line-count difference dterminal."""
    keys=[(k,d) for k in range(1,h) for d in range(-k,k+1,2)];ix={q:i for i,q in enumerate(keys)};n=len(keys)
    A=[[Fraction(0) for _ in range(n+1)] for _ in range(n)]
    for i,(k,d) in enumerate(keys):
        A[i][i]=1
        for e,a in product((-1,1),repeat=2):
            w=Fraction(k-a*d,4*k);q=(k+e,d+a)
            if not w:continue
            if q[0]==h:A[i][-1]+=w*int(abs(q[1])==dterminal)
            elif q[0]!=0:A[i][ix[q]]-=w
    for j in range(n):
        i=next(i for i in range(j,n) if A[i][j]);A[i],A[j]=A[j],A[i]
        v=A[j][j];A[j]=[x/v for x in A[j]]
        for i in range(n):
            if i==j or not A[i][j]:continue
            v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    g={q:A[i][-1] for i,q in enumerate(keys)}
    for k,d in keys:
        v=Fraction(0)
        for e,a in product((-1,1),repeat=2):
            w=Fraction(k-a*d,4*k);q=(k+e,d+a)
            if not w:continue
            v+=w*(int(abs(q[1])==dterminal) if q[0]==h else 0 if q[0]==0 else g[q])
        assert v==g[k,d]
    return g

@lru_cache(None)
def terminal_dist(sig):
    if sig[0]=='terminal':return {sig[1]:Fraction(1)}
    a,labs=sig;h=sum(x+y for x,y in labs);out=defaultdict(Fraction)
    for d in range(h%2,h+1,2):
        g=planar(h,d);q=sum(g[x+y,y-x] for x,y in labs)
        if q:out[tuple(sorted((a,(h-d)//2,(h+d)//2)))]+=q
    assert sum(out.values())==1,(sig,out)
    assert all(min(p)>0 for p in out),(sig,out)
    return dict(out)
