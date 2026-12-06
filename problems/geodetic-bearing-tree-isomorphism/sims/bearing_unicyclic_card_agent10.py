"""One-card certificate for subcubic odd unicyclic graphs (A10).
Uses only the degree multiset, cycle length and distance-to-cycle profile,
not any comparisons of complete rooted decks.
"""
import collections as co, functools as fu, itertools as it

@fu.cache
def btrees(n):
    if n==0: return (None,)
    if n==1: return ((),)
    out=[(c,) for c in btrees(n-1)]
    for i in range(1,(n-1)//2+1):
        j=n-1-i
        for a in btrees(i):
            for b in btrees(j):
                if i<j or a<=b: out.append(tuple(sorted((a,b))))
    return tuple(out)

@fu.cache
def seq(L,t):
    if L==0: return ((),) if t==0 else ()
    return tuple((a,)+b for s in range(t+1) for a in btrees(s) for b in seq(L-1,t-s))

def rk(a): return (0,) if a is None else (1,a)
def canonseq(s):
    s=tuple(map(rk,s));L=len(s);return min(a[i:]+a[:i] for a in (s,s[::-1]) for i in range(L))

def necklaces(L,t):
    for s in seq(L,t):
        if tuple(map(rk,s))==canonseq(s): yield s

def make(s):
    L=len(s);g=[{(i-1)%L,(i+1)%L} for i in range(L)]
    def add(a,p):
        v=len(g);g.append({p});g[p].add(v)
        for b in a: add(b,v)
    for i,a in enumerate(s):
        if a is not None: add(a,i)
    return g

def bfs(g,r):
    p=[-1]*len(g);d=[-1]*len(g);d[r]=0;q=[r]
    for v in q:
        for w in g[v]:
            if d[w]<0: d[w]=d[v]+1;p[w]=v;q.append(w)
    return p,d

def armcode(g,p,prev,cycle):
    return tuple(sorted(armcode(g,c,p,cycle) for c in g[p] if c!=prev and c not in cycle))

def unicyclic_info(g,cyc):
    C=set(cyc)
    dist=[-1]*len(g);q=list(cyc)
    for v in q:dist[v]=0
    for v in q:
        for w in g[v]:
            if dist[w]<0:dist[w]=dist[v]+1;q.append(w)
    s=[]
    for v in cyc:
        a=[w for w in g[v] if w not in C]
        assert len(a)<=1
        s.append(armcode(g,a[0],v,C) if a else None)
    return canonseq(tuple(s)),tuple(sorted(co.Counter(dist).items()))

def inv(g,L):
    return tuple(sorted(co.Counter(map(len,g)).items())), unicyclic_info(g,list(range(L)))[1]

def path(p,a,b):
    A=[];B=[]
    while a>=0:A.append(a);a=p[a]
    while b>=0:B.append(b);b=p[b]
    while len(A)>1 and len(B)>1 and A[-2]==B[-2]:A.pop();B.pop()
    return A[:-1]+B[::-1]

def card_candidates(g,r,L,I):
    p,d=bfs(g,r);T=[set() for _ in g]
    for v,u in enumerate(p):
        if u>=0:T[v].add(u);T[u].add(v)
    cands=[set() for _ in range(2)]
    for a,b in it.combinations(range(len(g)),2):
        if d[a]!=d[b] or len(T[a])>=3 or len(T[b])>=3:continue
        cyc=path(p,a,b)
        if len(cyc)!=L:continue
        T[a].add(b);T[b].add(a)
        dgh=tuple(sorted(co.Counter(map(len,T)).items()))
        if dgh==I[0]:
            code,prof=unicyclic_info(T,cyc);cands[0].add(code)
            if prof==I[1]: cands[1].add(code)
        T[a].remove(b);T[b].remove(a)
    original=unicyclic_info(g,list(range(L)))[0]
    assert all(original in x for x in cands), (g,r,L,I)
    return tuple(map(len,cands))

def run(nmax):
    for n in range(5,nmax+1):
      for L in range(5,n+1,2):
        cnt=0;bad=co.Counter();maxbest=[0]*2
        for s in necklaces(L,n-L):
            cnt+=1;g=make(s);I=inv(g,L);best=[999]*2
            for r in range(n):
                z=card_candidates(g,r,L,I)
                best=[min(a,b) for a,b in zip(best,z)]
                if best[0]==1:break
            for i,z in enumerate(best):
                maxbest[i]=max(maxbest[i],z)
                if z>1:bad[i]+=1
            assert best[1]==1, (n,L,s,best)
        print(n,L,cnt,'nonidentifying_degree_only',bad[0],'max_best',maxbest,flush=True)
if __name__=='__main__':
 import sys;run(int(sys.argv[1]) if len(sys.argv)>1 else 16)
