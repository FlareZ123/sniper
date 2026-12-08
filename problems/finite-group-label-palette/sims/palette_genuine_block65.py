#!/usr/bin/env python3
"""Independent exact constructions for odd genuine-block cuts; stdlib only.
An edge of M is a tuple (u,v,kind,F_u,F_v); kind g or v. All pairs
are negative in the gauge. Full simple-graph lift tests are literal.
"""
from collections import defaultdict, deque
from itertools import combinations
import random


def components(vertices, edges):
    a = {x: [] for x in vertices}
    for i, (x, y, *_) in enumerate(edges):
        if x in a and y in a:
            a[x].append(y); a[y].append(x)
    out = []
    while a:
        todo = [next(iter(a))]; c = set()
        while todo:
            x = todo.pop()
            if x not in a: continue
            c.add(x); todo.extend(a.pop(x))
        out.append(c)
    return out


def parity_complete(vertices, edges, demands):
    """Ordinary edge bits, each edge contributes equally at both endpoints."""
    a = {x: [] for x in vertices}
    for i, (x, y) in enumerate(edges):
        a[x].append((y, i)); a[y].append((x, i))
    left = set(vertices); p = dict(demands); bits = [0]*len(edges)
    while left:
        x = min(left); left.remove(x); queue = [x]; parent = {}
        for z in queue:
            for w, i in a[z]:
                if w in left:
                    left.remove(w); parent[w] = (z, i); queue.append(w)
        for w in reversed(queue[1:]):
            z, i = parent[w]; bits[i] = p[w]; p[z] ^= p[w]
        if p[x]: return None
    return bits


def negative_complete(n, M, S, bits, free=None):
    """Complete internal pairs on a connected shore with one optional free parity."""
    ids = [i for i,(u,v,*_) in enumerate(M) if u in S and v in S]
    need = {u: ((sum(u in e[:2] for e in M)-1)//2 + (u in flipped))%2 for u in S}
    for i,(u,v,*_) in enumerate(M):
        if i not in ids and i in bits:
            if u in S: need[u] ^= bits[i]
            if v in S: need[v] ^= 1-bits[i]
    # Convert a negative pair's incidence bits (b,1-b) to ordinary b,b.
    for i in ids: need[M[i][1]] ^= 1
    if free is not None: need[free] ^= sum(need.values())%2
    got = parity_complete(S, [M[i][:2] for i in ids], need)
    assert got is not None
    bits.update(zip(ids,got))


def spins(n,M,bits):
    s = [0]*n
    for i,(u,v,*_) in enumerate(M):
        s[u] += 2*bits[i]-1; s[v] -= 2*bits[i]-1
    return s


def high(s, f):
    assert s%4 == (2*f-1)%4
    return ((s-(2*f-1))//4)%2


def set_at(M,bits,i,x,b):
    bits[i] = b if M[i][0]==x else 1-b


def toggle_internal(n,M,S,bits,x):
    """Find and reverse a cycle changing x's spin by 4, using >=3
    stubs into one component. The crossing bits and all parities stay fixed."""
    allowed = [i for i,(u,v,*_) in enumerate(M) if u in S and v in S]
    a = defaultdict(list); stubs=[]
    for i in allowed:
        u,v,*_=M[i]
        if x in (u,v): stubs.append((v if u==x else u,i,bits[i] if u==x else 1-bits[i]))
        else: a[u].append((v,i)); a[v].append((u,i))
    for (u,i,b),(v,j,c) in combinations(stubs,2):
        if b!=c: continue
        par={u:None}; q=[u]
        for z in q:
            for w,k in a[z]:
                if w not in par: par[w]=(z,k); q.append(w)
        if v not in par: continue
        bits[i]^=1; bits[j]^=1
        while v!=u:
            v,k=par[v]; bits[k]^=1
        return True
    return False


def solve(n,M,S,mode,port=None,c0=None,B=None):
    global flipped
    flipped=set(S); T=set(range(n))-S
    cut=[i for i,(u,v,*_) in enumerate(M) if (u in S)!=(v in S)]
    genuine=[i for i in cut if M[i][2]=='g']; virt=[i for i in cut if M[i][2]=='v']
    assert len(S)%2==1 and len(components(S,M))==len(components(T,M))==1
    bits={}
    for i in cut: set_at(M,bits,i,next(x for x in M[i][:2] if x in S),0)
    if mode=='ports':
        assert not genuine and port in S
        negative_complete(n,M,S,bits,free=port)
        d=sum(port in e[:2] for e in M)
        before=spins(n,[e for j,e in enumerate(M) if j in bits],{j:bits[i] for j,i in enumerate(sorted(bits))})[port]
        assert before%2==1 and d%2==1
        if before%4!=1:
            opts=[i for i in virt if port in M[i][:2]]
            a=high(before+2,1)
            forbidden=lambda i: M[i][3 if M[i][0]==port else 4]
            ok=[i for i in opts if forbidden(i)!=a]
            use=ok[:1] if ok else opts[:3]
            assert len(use)==1 or len(use)==3
            for i in use: set_at(M,bits,i,port,1)
    elif mode=='single_genuine':
        assert len(genuine)==1
        i=genuine[0]; x=next(x for x in M[i][:2] if x in S)
        negative_complete(n,M,S,bits,free=x)
        # Only the genuine edge can absorb the missing parity.
        sx=sum((2*bits[j]-1)*(1 if e[0]==x else -1) for j,e in enumerate(M) if j in bits and x in e[:2])
        if sx%4!=1: set_at(M,bits,i,x,1)
    else: raise ValueError(mode)
    negative_complete(n,M,T,bits)
    s=spins(n,M,bits); a=[high(s[x],int(x in S)) for x in range(n)]
    if mode=='single_genuine':
        i=genuine[0]; u,v,*_=M[i]
        if (a[u]^a[v])==(B[u]^B[v]):
            assert port in (u,v)
            assert toggle_internal(n,M,S if port in S else T,bits,port)
            s=spins(n,M,bits); a=[high(s[x],int(x in S)) for x in range(n)]
    for i in cut:
        u,v,k,fu,fv=M[i]
        if k=='g': assert (a[u]^a[v])!=(B[u]^B[v])
        else:
            x=u if u in S else v
            aligned=(bits[i] if x==u else 1-bits[i])==1
            assert not aligned or (a[u],a[v])!=(fu,fv)
    return bits


def make_literal(n,M,c0,rng):
    """Mixed realization: 4 K-interior vertices per virtual edge; pair stubs
    via fresh degree-two adjacent vertices. Tune half-degree parity once."""
    E=[]; cols={x:c0[x] for x in range(n)}; K=set(range(n)); branch={}; deg=[0]*n
    for u,v,*_ in M: deg[u]+=1; deg[v]+=1
    B=[(d-1)//2%2 for d in deg]; rootB=sum(B)%2; virtual=[i for i,e in enumerate(M) if e[2]=='v']
    want={i:rng.randrange(2) for i in virtual}
    if virtual: want[virtual[0]]^=(1-rootB-sum(want.values()))%2
    nxt=n
    for i,(u,v,k,fu,fv) in enumerate(M):
        if k=='g': assert c0[u]!=c0[v]; branch[i]=None; E.append((u,v)); continue
        x,w,z,y=range(nxt,nxt+4); nxt+=4; K.update((x,w,z,y))
        a=1-c0[u]; cols[x]=a; cols[w]=1-a; cols[y]=1-c0[v]
        if c0[u]==c0[v]:
            cols[z]=a; interior=[(x,w),(w,y),(w,z)]
            stubs={x:1+2*(B[u]^fu^1),y:1+2*(B[v]^fv^1),w:0,z:2}
            # d_x=2+stubs, so B_x=(1+stubs)/2 mod 2.
            mandatory=[(x,z),(z,y)]
        else:
            cols[z]=a; interior=[(x,w),(w,z),(z,y)]
            stubs={x:1+2*(B[u]^fu^1),y:1+2*(B[v]^fv^1),w:1,z:1}
            mandatory=[(x,w),(z,y)]
        if sum(stubs.values())//2%2 != want[i]: stubs[w]+=2
        e0=len(E); E.extend([(u,x),*interior,(y,v)])
        e1=len(E)-1; nodes={x,w,z,y}
        pairs=mandatory[:]
        for p,q in mandatory: stubs[p]-=1; stubs[q]-=1
        for p,t in stubs.items(): assert t>=0 and t%2==0; pairs.extend([(p,p)]*(t//2))
        for p,q in pairs:
            aa,bb=nxt,nxt+1; nxt+=2; nodes.update((aa,bb)); cols[aa]=0; cols[bb]=1
            E.extend([(p,aa),(aa,bb),(bb,q)])
        branch[i]=(x,y,e0,e1,nodes)
    d=[0]*nxt
    for u,v in E: d[u]+=1; d[v]+=1
    assert len(set(tuple(sorted(e)) for e in E))==len(E)
    assert all(d[x]%2==(x in K) for x in range(nxt))
    assert all(cols[u]!=cols[v] for u,v in E if d[u]%2==d[v]%2)
    assert sum(cols.values())%2==0 and sum(x//2 for x in d)%2==1
    for i,(u,v,k,fu,fv) in enumerate(M):
        if k=='v':
            x,y,*_=branch[i]; assert ((d[x]//2)^B[u])%2==fu and ((d[y]//2)^B[v])%2==fv
    return E,cols,d,branch


def lift(n,M,S,bits,c0,literal):
    E,cols,d,branch=literal; z=[None]*len(E); rootE={}
    for j,(u,v) in enumerate(E):
        if u<n and v<n: rootE[(u,v)]=j
    for i,(u,v,k,fu,fv) in enumerate(M):
        bu=bits[i]^c0[u]; bv=(1-bits[i])^c0[v]
        if k=='g': assert bu==bv; z[rootE[(u,v)]]=bu; continue
        x,y,e0,e1,nodes=branch[i]; z[e0]=bu; z[e1]=bv
        # Try both proper K-interior color orientations. Then enumerate
        # every internal parity solution by independently varying non-tree
        # bits until both terminal comparisons are proper.
        inner=[j for j,(a,b) in enumerate(E) if a in nodes and b in nodes]
        assert len(inner)<=24
        # Root sum determined from compressed spins, in original gauge.
        sv=spins(n,M,bits); W={w:(2*d[w]+((-1)**c0[w])*sv[w])%8 for w in (u,v)}
        found=None
        # Only cycle-space variations are needed; enumerate with parity tree
        # completion on random choices of all inner edges (fixed finite seed).
        for orient in (0,1):
            p={w:(cols[w]^(orient if d[w]%2 else 0)^(d[w]//2%2)) for w in nodes}
            p[x]^=bu; p[y]^=bv
            edges=[E[j] for j in inner]
            adj=defaultdict(list)
            for jj,(a,b) in enumerate(edges): adj[a].append((b,jj));adj[b].append((a,jj))
            q=[min(nodes)]; seen=set(q); tree=[]
            for a in q:
                for b,jj in adj[a]:
                    if b not in seen: seen.add(b);q.append(b);tree.append(jj)
            assert seen==nodes
            free=[jj for jj in range(len(edges)) if jj not in set(tree)]
            for mask in range(1<<len(free)):
                need=p.copy(); out=[0]*len(edges)
                for k0,jj in enumerate(free):
                    b=(mask>>k0)&1;out[jj]=b;a,c=edges[jj];need[a]^=b;need[c]^=b
                t=parity_complete(nodes,[edges[jj] for jj in tree],need)
                if t is None: continue
                for jj,b in zip(tree,t):out[jj]=b
                sums=defaultdict(int);sums[x]=1+2*bu;sums[y]=1+2*bv
                for (a,b),bit in zip(edges,out): sums[a]+=1+2*bit;sums[b]+=1+2*bit
                if sums[x]%8!=W[u] and sums[y]%8!=W[v] and all(sums[a]%8!=sums[b]%8 for a,b in edges):
                    found=out;break
            if found is not None: break
        assert found is not None
        for j,b in zip(inner,found):z[j]=b
    assert all(b in (0,1) for b in z)
    sums=[0]*len(d)
    for (u,v),b in zip(E,z): sums[u]+=1+2*b;sums[v]+=1+2*b
    assert all(sums[u]%8!=sums[v]%8 for u,v in E)
    return len(E)


def fixture(rng):
    # Both genuine components are odd paths. Every virtual bundle has all
    # four forbidden pairs; total cut 39, so the all-anti test fails.
    M=[(0,1,'g',0,0),(1,2,'g',0,0),(3,4,'g',0,0),(4,5,'g',0,0)]
    for u in range(3):
        for v in range(3,6):
            q=4+2*(u==0 and v==3)+(u==1 and v==4)
            F=[(0,0),(0,1),(1,0),(1,1)]+[(rng.randrange(2),rng.randrange(2)) for _ in range(q-4)]
            rng.shuffle(F)
            M.extend((u,v,'v',a,b) for a,b in F)
    return M,[0,1,0,0,1,0]


def bridge_fixture(rng):
    # Two genuine K2,3 sides, one genuine bridge, then one virtual cross
    # at each degree-two root except the bridge endpoints. Extra virtual
    # bundles maintain odd degrees; the flexible bridge endpoint has 3
    # genuine edges into its own connected side.
    S=set(range(5)); T=set(range(5,10)); c0=[0,0,1,1,1,1,1,0,0,0]
    M=[(u,v,'g',0,0) for A,B in [([0,1],[2,3,4]),([5,6],[7,8,9])] for u in A for v in B]
    M.append((0,5,'g',0,0))
    for u,v in [(0,5),(2,7),(3,8),(4,9)]:
        M.append((u,v,'v',rng.randrange(2),rng.randrange(2)))
    # Min cut >=3: add two parallel pairs per cross adjacency to connect
    # any potentially thin separation, preserving every root degree parity.
    for u in S:
        for v in T:
            M.extend((u,v,'v',rng.randrange(2),rng.randrange(2)) for _ in range(2))
    return M,c0


def mincut(n,M):
    return min(sum((u in S)!=(v in S) for u,v,*_ in M) for m in range(1,1<<(n-1)) for S in [{i for i in range(n) if m>>i&1}])


def main():
    rng=random.Random(651207); count=edges=0
    for mode,n,S,fn,port in [('ports',6,set(range(3)),fixture,0),('single_genuine',10,set(range(5)),bridge_fixture,0)]:
        for _ in range(12):
            M,c0=fn(rng); assert mincut(n,M)>=3
            B=[(sum(u in e[:2] for e in M)-1)//2%2 for u in range(n)]
            bits=solve(n,M,S,mode,port,c0,B)
            edges+=lift(n,M,S,bits,c0,make_literal(n,M,c0,rng));count+=1
    print(f'PASS {count} literal mixed realizations, {edges} edge comparisons')

if __name__=='__main__':main()
