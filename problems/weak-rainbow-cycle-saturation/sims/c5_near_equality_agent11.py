"""Near-equality cycle assembly and exact C5 lower certificates (stdlib).
Run: python c5_near_equality_agent11.py 1    # n=28
     python c5_near_equality_agent11.py 2    # n=27
     python c5_near_equality_agent11.py witness  # n=26 repeated-color witness
Imports the earlier checked finite and local-blocker scripts.
"""
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import defaultdict, Counter
from math import factorial, prod
from c5_finite_agent11 import pair, cycle, expand, all_paths
from c6_local_agent11 import block
from upper_agent11 import valid
import time, sys

# A weighted kernel key is canonical under all degree-preserving branch permutations.
def key(n,E,marks=()):
    adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    B=[v for v in range(n) if len(adj[v])!=2 or v in marks]
    if not B:return (0,((0,0,n),))
    bid={v:i for i,v in enumerate(B)};used=set();T=[]
    for u in B:
        for v in adj[u]:
            if pair(u,v) in used:continue
            used.add(pair(u,v));a,b=u,v;l=1
            while b not in bid:
                c=next(w for w in adj[b] if w!=a);used.add(pair(b,c));a,b=b,c;l+=1
            T.append((*pair(bid[u],bid[b]),l))
    assert len(used)==len(E)
    I=[[] for _ in B]
    for a,b,l in T:I[a].append((b,l));I[b].append((a,l))
    def compress(sig):
        d={x:i for i,x in enumerate(sorted(set(sig)))}
        return tuple(d[x] for x in sig)
    C=compress([(len(adj[v]), marks.index(v)+1 if v in marks else 0) for v in B])
    while True:
        D=compress([(C[i],tuple(sorted((C[j],l) for j,l in I[i]))) for i in range(len(B))])
        if D==C:break
        C=D
    G=defaultdict(list)
    for i,c in enumerate(C):G[c].append(i)
    groups=[G[d] for d in sorted(G)]
    out=None
    for order in product(*(permutations(g) for g in groups)):
        p={v:i for i,v in enumerate(x for g in order for x in g)}
        x=tuple(sorted((*pair(p[a],p[b]),l) for a,b,l in T))
        if marks:x=(x,tuple(p[bid[v]] for v in marks))
        if out is None or x<out:out=x
    return (len(B),out)

def graph(K):
    b,T=K
    if b==0:
        n=T[0][2];return n,cycle(list(range(n)))
    return expand(b,tuple((a,b) for a,b,l in T),tuple(l for a,b,l in T))

# Enumerate all short simple cycles; K always describes a simple graph.
def shortcycles(n,E,L=8):
    adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    for v in range(n):
        def go(p,used):
            if len(p)>=3 and v in adj[p[-1]] and p[1]<p[-1]:yield tuple(p)
            if len(p)==L:return
            for u in adj[p[-1]]:
                if u>v and u not in used:yield from go(p+[u],used|{u})
        yield from go([v],{v})

# Necessary condition: every possible short-cycle contraction fits the slack,
# and at least one exists. Rank drop one precludes all extra internal edges.
def short_ok(n,E,s):
    E=set(E);found=False
    for C in shortcycles(n,E):
        found=True;l=len(C)
        if 8-l>s:return False
        V=set(C)
        if sum(a in V and b in V for a,b in E)!=l:return False
        # A parallel pair after contraction would spend six further slack.
        neighbors=[b if a in V else a for a,b in E if (a in V)!=(b in V)]
        if len(set(neighbors))!=len(neighbors):return False
    return found

def comps(total,t,lo=0):
    if t==0:
        if total==0:yield ()
        return
    for a in range(lo,total-lo*(t-1)+1):
        for b in comps(total-a,t-1,lo):yield (a,)+b

@lru_cache(None)
def attachment_opts(K,split):
    n,E=graph(K);seen={}
    for mark in (permutations(range(n),2) if split else ((v,) for v in range(n))):
        seen.setdefault(key(n,E,mark), mark if split else (mark[0],mark[0]))
    return tuple(seen.values())

# Assemble a cycle of length L from distinct already formed components and new vertices.
# At most d old components may have different incoming and outgoing attachments.
def assemble(L,Ks,d):
    t=len(Ks);Gs=[graph(K) for K in Ks];off=0;E=[];vertices=[];offs=[]
    for n,F in Gs:
        offs.append(off);E.extend((u+off,v+off) for u,v in F);vertices.append(tuple(range(off,off+n)));off+=n
    n=off+L-t
    # The first listed component can be placed at position zero by rotation.
    for pos0 in permutations(range(1,L),t-1):
        pos=(0,)+pos0
        # Reflection reverses cycle and incoming/outgoing attachments.  For t=1
        # retain both orientations of attachments; canonical key deduplicates.
        if pos0>tuple((-x)%L for x in pos0):continue
        idx={p:i for i,p in enumerate(pos)}
        for j in range(min(t,d)+1):
            for split in combinations(range(t),j):
                opts=[tuple((u+offs[i],v+offs[i]) for u,v in attachment_opts(K,i in split)) for i,K in enumerate(Ks)]
                for att in product(*opts):
                    p=[];a=off
                    for i in range(L):
                        if i in idx:p.append(att[idx[i]])
                        else:p.append((a,a));a+=1
                    F=E+[pair(p[i][1],p[(i+1)%L][0]) for i in range(L)]
                    assert len(set(F))==len(F) and a==n
                    yield n,F

@lru_cache(None)
def family(r,s):
    if r==1:return frozenset({(0,((0,0,8-s),))})
    out=set();raw=bad=0;start=time.time()
    for d in range(s+1):
        L=8-d
        for t in range(1,r):
            for R in comps(r-1,t,1):
                if tuple(sorted(R))!=R:continue
                for S in comps(s-d,t):
                    if any(R[i]==R[i+1] and S[i]>S[i+1] for i in range(t-1)):continue
                    for Ks in product(*(sorted(family(x,y)) for x,y in zip(R,S))):
                        if any((R[i],S[i])==(R[i+1],S[i+1]) and Ks[i]>Ks[i+1] for i in range(t-1)):continue
                        for n,E in assemble(L,Ks,d):
                            raw+=1
                            if not short_ok(n,E,s):bad+=1;continue
                            out.add(key(n,E))
    print('family',r,s,'raw',raw,'shortbad',bad,'unique',len(out),'sec',round(time.time()-start,2),flush=True)
    return frozenset(out)

def signature(P,E):
    p=len(P);O=[];J=[];index=defaultdict(int)
    for i,edges in enumerate(P):
        for f in edges:index[f]|=1<<i
    for f,mask in index.items():
        (O if f in E else J).append(mask)
    # Any path ordering is safe; canonicalize small symmetric row groups.
    G=defaultdict(list)
    for i in range(p):
        o=P[i]&E;a=P[i]-E
        sig=(len(o),len(a),tuple(sorted((len(o&Q),len(a&Q)) for Q in P)))
        G[sig].append(i)
    groups=[G[s] for s in sorted(G)]
    if prod(factorial(len(g)) for g in groups)<=120:
        orders=product(*(permutations(g) for g in groups))
    else:orders=[groups]
    best=None
    for order in orders:
        perm=tuple(x for g in order for x in g)
        def move(mask):return sum(1<<j for j,i in enumerate(perm) if mask>>i&1)
        q=(tuple(sorted(move(m) for m in O)),tuple(sorted(move(m) for m in J)))
        if best is None or q<best:best=q
    return p,best

@lru_cache(maxsize=200000)
def _block(p,key,limit):
    O,J=key;E={(0,i) for i in range(len(O))};A={(1,i) for i in range(len(J))}
    P=[]
    for i in range(p):
        P.append(frozenset([(0,j) for j,m in enumerate(O) if m>>i&1]+[(1,j) for j,m in enumerate(J) if m>>i&1]))
    return block(P,E,A,(2,0),limit)

def fast_block(P,E,limit):
    if not P:return 0,0
    O=[q&E for q in P]
    if any(not q for q in O):return None
    if set.intersection(*(set(q) for q in O)):return 1,1
    if limit==1:return None
    p,key=signature(P,E)
    return _block(p,key,limit)

def fast_close(n,E,limit=5):
    E=set(E);A=set();M=set(combinations(range(n),2))-E
    while True:
        P=all_paths(n,E,A);ready=[];maxs=cases=0
        for e,ps in P.items():
            b=fast_block(ps,E,limit)
            if b is None:ready.append(e)
            else:s,c=b;maxs=max(s,maxs);cases+=c
        if not ready:return len(M),A,maxs,cases
        A.update(ready);M.difference_update(ready)
        if not M:return 0,A,0,0

def repeated_witness():
    K=(6,((0,1,1),(0,2,3),(0,3,3),(1,4,3),(1,5,3),(2,4,1),(2,4,7),(3,5,1),(3,5,7)))
    n,E=graph(K)
    S=[(0,1),(0,6),(2,7),(3,5),(4,19),(6,7),(16,17),(17,18),(18,19),(22,23)]
    C=(0,1,2,3,2,3,0,3,1,2)
    I=dict(zip(S,C));I={f:I.get(f,4+i) for i,f in enumerate(E)}
    A=set();M=set(combinations(range(n),2))-set(E);rounds=[]
    assert n==26 and len(E)==29
    while M:
        ready={e for e in M if valid(n,I,A,e,4)}
        assert ready,(n,len(A),len(M))
        rounds.append(len(ready));A.update(ready);M.difference_update(ready)
    print('repeated witness',n,len(E),'added',len(A),'rounds',rounds,flush=True)
    return n,E,I

if __name__=='__main__':
    if sys.argv[1]=='witness':repeated_witness()
    else:
        s=int(sys.argv[1]);assert s in (1,2)
        H=Counter();F=sorted(family(4,s));tic=time.time()
        a=int(sys.argv[2]) if len(sys.argv)>2 else 0
        b=int(sys.argv[3]) if len(sys.argv)>3 else len(F)
        for K in F[a:b]:
            n,E=graph(K);rem,A,k,c=fast_close(n,E,5)
            assert rem,(s,K)
            H[k]+=1
        print('EXCLUDED',s,a,min(b,len(F)),len(F),H,'sec',round(time.time()-tic,2),flush=True)
