"""Finite certificate for exceptional lifts in the five-obstruction (3,2) proof.
No external graph catalog, no graph-generation census.  Cube-edge palette CSP.
Every success is checked on the actual signed edges.  An unsuccessful lift
must be directly switching-isomorphic to one of the five obstructions.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter
from cube_geometry_agent27 import E, anti, meet, orient

def graph(s, neg=''):
    negative=set(neg.split())
    return {tuple(map(int,e)):(-1 if e in negative else 1) for e in s.split()}
K=graph('01 02 03 12 13 23','01 02 03 12 13 23')
F=graph('02 03 12 13 23 04 14','02 03 12 13 23 04')
A=graph('01 02 04 13 17 24 26 35 36 47 56 57','17 24 36')
B=graph('01 02 04 13 17 24 26 35 37 46 56 57','13 17 24 37')
C=graph('01 02 03 14 16 24 27 36 37 45 56 57','14 16 27 56')
EX=(K,F,A,B,C); cubic=(K,A,B,C)
def nverts(g): return 1+max(max(e) for e in g)
def key(u,v):return tuple(sorted((u,v)))
def add(g,u,v,s):
    assert u!=v and key(u,v) not in g
    g[key(u,v)]=s

def adjacency(g):
    adj=[[] for _ in range(nverts(g))]
    for (u,v),s in g.items():adj[u].append((v,s));adj[v].append((u,s))
    return adj

def palette_solver(g, nonextreme=None):
    adj=adjacency(g);n=len(adj);full=(1<<len(E))-1
    compat={s:tuple(sum(1<<j for j,f in enumerate(E) if meet(e,orient(f,s))) for e in E) for s in (1,-1)}
    if nonextreme is not None:
        u,v=nonextreme
        assert key(u,v) not in g
        adj[u].append((v,0));adj[v].append((u,0))
        compat[0]=tuple(sum(1<<j for j,f in enumerate(E) if f!=e and f!=anti(e)) for e in E)
    def bits(m):
        while m:
            b=m&-m;m-=b;yield b.bit_length()-1
    def solve(dom):
        while True:
            changed=False
            for u in range(n):
                for v,s in adj[u]:
                    mask=0
                    for i in bits(dom[u]):mask|=compat[s][i]
                    new=dom[v]&mask
                    if not new:return None
                    if new!=dom[v]:dom[v]=new;changed=True
            if not changed:break
        if all(d.bit_count()==1 for d in dom):return tuple(d.bit_length()-1 for d in dom)
        u=min((u for u in range(n) if dom[u].bit_count()>1),key=lambda u:(dom[u].bit_count(),-sum(dom[v].bit_count()>1 for v,s in adj[u])))
        for i in bits(dom[u]):
            child=dom[:];child[u]=1<<i
            ans=solve(child)
            if ans is not None:return ans
        return None
    # Signed permutations act transitively on the 12 cube edges.
    ans=solve([1]+[full]*(n-1))
    if ans is not None:
        assert all(meet(E[ans[u]],orient(E[ans[v]],s)) for (u,v),s in g.items())
        if nonextreme is not None:
            u,v=nonextreme;assert E[ans[u]] not in (E[ans[v]],anti(E[ans[v]]))
    return ans

def switching_iso(g,h):
    if nverts(g)!=nverts(h) or len(g)!=len(h):return False
    G,H=adjacency(g),adjacency(h);n=len(G)
    if sorted(map(len,G))!=sorted(map(len,H)):return False
    # Exact backtracking isomorphism, then solve vertex switching equations.
    image=[-1]*n;used=set()
    def rec():
        if len(used)==n:
            t=[0]*n
            for r in range(n):
                if t[r]:continue
                t[r]=1;todo=[r]
                while todo:
                    u=todo.pop()
                    for v,s in G[u]:
                        want=t[u]*s*h[key(image[u],image[v])]
                        if t[v] and t[v]!=want:return False
                        if not t[v]:t[v]=want;todo.append(v)
            return True
        u=max((u for u in range(n) if image[u]<0),key=lambda u:sum(image[v]>=0 for v,s in G[u]))
        for v in range(n):
            if v in used or len(G[u])!=len(H[v]):continue
            if any((key(u,a) in g)!=(key(v,image[a]) in h) for a in range(n) if image[a]>=0):continue
            image[u]=v;used.add(v)
            if rec():return True
            used.remove(v);image[u]=-1
        return False
    return rec()

def check(g,counts,tag):
    ans=palette_solver(g)
    if ans is None:
        exc=[i for i,h in enumerate(EX) if switching_iso(g,h)]
        assert len(exc)==1,(tag,g,exc)
        counts[tag,'excluded',exc[0]]+=1
    else:counts[tag,'pass']+=1

def subdiv(g,e):
    h=g.copy();s=h.pop(e);u,v=e;w=nverts(g)
    add(h,u,w,1);add(h,v,w,s);return h

def diamond(g,e):
    h=g.copy();s=h.pop(e);u,v=e;a=nverts(g);b=a+1;c=a+2;d=a+3
    for x,y in ((a,c),(a,d),(b,c),(b,d),(c,d)):add(h,x,y,-1)
    add(h,u,a,1);add(h,v,b,s);return h

def triangle(g,u):
    # Reuse u as one triangle vertex, add n,n+1 as others.
    h=g.copy();n=nverts(g);t=(u,n,n+1);neighbors=sorted(adjacency(g)[u])
    assert len(neighbors)==3
    for v,s in neighbors:del h[key(u,v)]
    for x,(v,s) in zip(t,neighbors):add(h,x,v,s)
    for x,y in combinations(t,2):add(h,x,y,1)
    return h

def gauge_signings(g):
    adj=adjacency(g);seen={0};todo=[0];tree=set()
    while todo:
        u=todo.pop()
        for v,s in adj[u]:
            if v not in seen:seen.add(v);todo.append(v);tree.add(key(u,v))
    assert len(seen)==len(adj)
    chords=[e for e in g if e not in tree]
    for sig in product((1,-1),repeat=len(chords)):
        yield {**dict.fromkeys(tree,1),**dict(zip(chords,sig))}

def negative_tip(g,e,s):
    h=g.copy();sg=h.pop(e);assert sg==-1;u,v=e;z=4
    assert z not in e
    t=(5,6,7)
    for a,b in combinations(t,2):add(h,a,b,-1)
    add(h,u,t[0],1);add(h,v,t[1],1);add(h,z,t[2],s);return h

def star(g,es,sgn):
    h=g.copy();n=nverts(g)
    for i,(u,v) in enumerate(es):
        s=h.pop((u,v));add(h,u,n+i,1);add(h,v,n+i,s);add(h,n+i,n+3,sgn[i])
    return h

def sq_lift(g,es,orientbits,s,t):
    h=g.copy();n=nverts(g);a,b,c,d=range(n,n+4)
    e,f=es;se=h.pop(e);sf=h.pop(f)
    x,y=e[::orientbits[0]];z,w=f[::orientbits[1]]
    for u,v,sg in ((a,b,1),(b,c,1),(c,d,1),(d,a,s),(x,a,1),(y,b,se),(z,c,t),(w,d,t*sf)):add(h,u,v,sg)
    return h

def ismatching(es):return len({v for e in es for v in e})==2*len(es)
def triangles(g):
    return [frozenset(combinations(t,2)) for t in combinations(range(nverts(g)),3) if all(e in g for e in combinations(t,2))]

def balanced(g,m):
    adj=adjacency(g);pot=[0]*len(adj)
    for r in range(len(adj)):
        if not (m>>r&1) or pot[r]:continue
        pot[r]=1;todo=[r]
        while todo:
            u=todo.pop()
            for v,s in adj[u]:
                if not(m>>v&1):continue
                want=pot[u]*s
                if pot[v] and pot[v]!=want:return False
                if not pot[v]:pot[v]=want;todo.append(v)
    return True

def exact_cover(g,p,q):
    n=nverts(g);good=[m for m in range(1<<n) if balanced(g,m)];alpha=max(m.bit_count() for m in good)
    # For all five obstructions the optimal ratio p/q=n/alpha,
    # so every set in an optimal exact cover has size alpha.
    assert p*alpha==q*n
    good=[m for m in good if m.bit_count()==alpha]
    def packed(m):return sum(1<<(4*i) for i in range(n) if m>>i&1)
    target=q*sum(1<<(4*i) for i in range(n))
    vals={m:packed(m) for m in good}
    lookup={sum(vals[m] for m in a):a for a in combinations_with_replacement(good,p//2)}
    for b in combinations_with_replacement(good,p-p//2):
        a=lookup.get(target-sum(vals[m] for m in b))
        if a is not None:
            cert=a+b
            assert all(balanced(g,m) for m in cert)
            assert all(sum(m>>i&1 for m in cert)==q for i in range(n))
            return alpha,cert
    raise AssertionError('no cover')

def main():
    counts=Counter()
    for g in EX:
        for e in g:check(subdiv(g,e),counts,'subdivision')
    for g in cubic:
        for e in g:check(diamond(g,e),counts,'diamond')
        for u in range(nverts(g)):check(triangle(g,u),counts,'positive triangle')
    prism=graph('01 02 12 34 35 45 03 14 25')
    for h in gauge_signings(prism):check(h,counts,'prism')
    for e in F:
        if 4 not in e:
            for s in (1,-1):check(negative_tip(F,e,s),counts,'negative triangle tip')
    for es in combinations(C,3):
        if ismatching(es):
            for a,b in product((1,-1),repeat=2):check(star(C,es,(1,a,b)),counts,'star')
    for g in cubic:
        T=triangles(g)
        for es in combinations(g,2):
            if not ismatching(es) or any(t.isdisjoint(es) for t in T):continue
            for orientbits in product((1,-1),repeat=2):
                for s,t in product((1,-1),repeat=2):check(sq_lift(g,es,orientbits,s,t),counts,'square')
    for e in C:
        h=C.copy();del h[e]
        assert palette_solver(h,e) is not None
    # Exact exceptional ratios, and proper subgraph criticality (from main theorem).
    for i,g in enumerate(EX):
        p,q=(2,1) if i==0 else (5,3) if i==1 else (8,5)
        alpha,cert=exact_cover(g,p,q)
        assert alpha==(2 if i==0 else 3 if i==1 else 5)
        print('obstruction',i,'alpha',alpha,'cover',cert)
    for k,v in sorted(counts.items()):print(k,v)
    print('total lifts',sum(counts.values()),'passes',sum(v for k,v in counts.items() if k[1]=='pass'))
    print('12 nonextreme cube-minus-edge witnesses')

if __name__=='__main__':main()
