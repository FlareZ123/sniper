"""Exact guarded gap-residual CNF and weighted incompatible-clique loss.
No floating point. SAT proposals require an independently checked RUP proof.
"""
from itertools import combinations, product
from collections import defaultdict
from math import comb
import random

DEAD = None
HIT = ()

def word_data(w):
    p = w.split('a')
    assert len(p) >= 2 and all(set(v) <= {'b'} for v in p)
    return len(p[0]), tuple(map(len,p[1:-1])), len(p[-1])

def reduce_pair(g,r,h,s):
    """Cancel common gaps; return DEAD, HIT or (available gap, remaining gaps, tail)."""
    k = 0
    while k < min(len(g),len(h)) and g[k] == h[k]:
        k += 1
    if k < min(len(g),len(h)):
        return DEAD
    if len(g) == len(h):
        return HIT
    if len(g) == k:
        return (h[k]-r,h[k+1:],s) if h[k]>=r else DEAD
    return (g[k]-s,g[k+1:],r) if g[k]>=s else DEAD

def graph(words,m):
    """Guarded starts and transitions on the universal dictionary."""
    assert len(set(words)) == len(words) and m>=1
    data = [word_data(w) for w in words]
    starts=[]; adj={}; todo=[]
    def add(t):
        if t not in (DEAD,HIT) and t not in adj:
            adj[t]=[];todo.append(t)
    for i,j in combinations(range(len(words)),2):
        l,g,r=data[i]; k,h,s=data[j]
        if (l-k)%m:continue
        t=reduce_pair(g,r,h,s)
        if t is not DEAD:
            starts.append((i,j,t));add(t)
    while todo:
        u=todo.pop();d,g,s=u
        for i,(l,h,v) in enumerate(data):
            if d < l or (d-l)%m:continue
            t=reduce_pair(h,v,g,s)
            if t is not DEAD:
                adj[u].append((i,t));add(t)
    return starts,adj

def functional(words,m):
    starts,adj=graph(words,m)
    seen=set();todo=[t for _,_,t in starts]
    while todo:
        t=todo.pop()
        if t == HIT:return False
        if t in seen:continue
        seen.add(t);todo.extend(v for _,v in adj[t])
    return True

def sp(words):
    seen=set();todo=[]
    for w,v in combinations(words,2):
        if w.startswith(v):todo.append(w[len(v):])
        if v.startswith(w):todo.append(v[len(w):])
    while todo:
        w=todo.pop()
        if not w:return False
        if w in seen:continue
        seen.add(w)
        for v in words:
            if w.startswith(v):todo.append(w[len(v):])
            if v.startswith(w):todo.append(v[len(w):])
    return True

def phase_cnf(words,m):
    """Selection variables 1..len(words); reachability vars follow."""
    starts,adj=graph(words,m)
    var={u:len(words)+i+1 for i,u in enumerate(sorted(adj))}
    clauses=[]
    for i,j,t in starts:
        clauses.append([-(i+1),-(j+1)]+([] if t==HIT else [var[t]]))
    for u in sorted(adj):
        for i,t in adj[u]:
            if u==t:continue
            clauses.append([-var[u],-(i+1)]+([] if t==HIT else [var[t]]))
    return len(words)+len(var),clauses

def g(j,s):
    if s<0:return 0
    return 3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1))

def score(w,J=4,S=3):
    a,b=w.count('a'),w.count('b');k=S-b
    return g(J-a,k) if a<J else 2**(a-J)*g(0,k-a+J)

def decode(n):return bin(n)[3:].translate(str.maketrans('01','ab'))

def candidate_dictionary(base,J=4,S=3,RS=2):
    types={(w.count('a'),w.count('b')) for w in base if 1<=w.count('a')<=RS}
    V=[]
    for l in range(3,J+S+1):
        for seq in product('ab',repeat=l):
            w=''.join(seq);a,b=w.count('a'),w.count('b')
            if w not in base and 1<=a<=5 and 2<=b<=S and score(w,J,S)>0 and (a,b) not in types and sp(base+[w]):
                V.append(w)
    return V

class CNF:
    def __init__(self,n,C): self.n=n;self.C=C;self.bounds=[]
    def new(self):self.n+=1;return self.n
    def atmost(self,L,k):
        """Sequential prefix counter; only implications needed for at-most."""
        if k<0:self.C.append([]);return
        if k==0:self.C.extend([[-x] for x in L]);return
        if len(L)<=k:return
        prev=[]
        for x in L:
            cur=[self.new() for _ in range(min(k,len(prev)+1))]
            self.C.append([-x,cur[0]])
            for i,y in enumerate(prev):
                self.C.append([-y,cur[i]])
                if i+1<len(cur):self.C.append([-x,-y,cur[i+1]])
                else:self.C.append([-x,-y])
            prev=cur

def enhanced_phase_cnf(base,B,m=2,J=4,S=3,RS=2,reverse=False,partitions=3):
    assert B==g(J,S)-1-sum(score(w,J,S) for w in base)
    assert 'b'*m in base and all('a' in w or w=='b'*m for w in base)
    V=candidate_dictionary(base,J,S,RS)
    F=[w for w in base if 'a' in w]
    if reverse:F=[w[::-1] for w in F];V=[w[::-1] for w in V]
    if not functional(F,m):return CNF(0,[[]]),F,[]
    V=[v for v in V if functional(F+[v],m)]
    words=F+V;K=len(F);N=len(V)
    n,C=phase_cnf(words,m);cnf=CNF(n,C)
    C += [[i+1] for i in range(K)]
    # Explicit necessary pair conflicts and sparse types.
    types=[(w.count('a'),w.count('b')) for w in V]
    fixedtypes=[(w.count('a'),w.count('b')) for w in F if w.count('a')<=RS]
    if len(set(fixedtypes))!=len(fixedtypes):return CNF(0,[[]]),F,[]
    bad=[set() for _ in V]
    for i,j in combinations(range(N),2):
        if (types[i]==types[j] and types[i][0]<=RS) or not functional(F+[V[i],V[j]],m):
            bad[i].add(j);bad[j].add(i);C.append([-(K+i+1),-(K+j+1)])
    # Several deterministic greedy covers, each a disjoint incompatible clique partition.
    c=[score(w,J,S) for w in V];rng=random.Random(926)
    allcovers=[]
    def cover(order):
        groups=[]
        for i in order:
            fits=[G for G in groups if all(j in bad[i] for j in G)]
            if fits:min(fits,key=lambda G:(max(0,c[i]-max(c[j] for j in G)),-len(G))).append(i)
            else:groups.append([i])
        return groups
    assert partitions>=1
    for p in range(max(partitions,24)):
        if p==0:order=sorted(range(N),key=lambda i:(-c[i],-len(bad[i]),i))
        elif p==1:order=sorted(range(N),key=lambda i:(-len(bad[i]),-c[i],i))
        else:order=sorted(range(N),key=lambda i:(-c[i],rng.random()))
        G=cover(order);M=sum(max(c[j] for j in a) for a in G)
        allcovers.append((M,G))
    seen=set();bounds=[]
    for M,G in sorted(allcovers,key=lambda a:a[0]):
        key=tuple(sorted(tuple(sorted(a)) for a in G))
        if key in seen:continue
        seen.add(key)
        assert sorted(j for a in G for j in a)==list(range(N))
        assert all(j in bad[i] for a in G for i,j in combinations(a,2))
        bounds.append(M)
        if M<=B:cnf.C.append([]);break
        loss=[]
        for a in G:
            mx=max(c[j] for j in a)
            for d in range(1,mx+1):
                t=cnf.new();loss.append(t)
                cnf.C.append([t]+[K+j+1 for j in a if c[j]>=mx-d+1])
        cnf.atmost(loss,M-(B+1))
        if len(bounds)>=partitions:break
    cnf.bounds=bounds;return cnf,F,V

def diagnostics():
    from phase import input_functional
    rng=random.Random(82601209)
    allw=[''.join(x) for l in range(1,9) for x in product('ab',repeat=l) if 'a' in x]
    n=0
    for m in (1,2,3,4,5):
        for _ in range(2500):
            W=rng.sample(allw,rng.randrange(1,11))
            a=functional(W,m);b=input_functional(tuple(sorted(W)),m)
            assert a==b,(m,W,a,b)
            if m in (2,3):assert sp(['b'*m]+W)==(a or functional([w[::-1] for w in W],m))
            n+=1
    print(n,'gap residual versus independent phase-square comparisons PASS')
