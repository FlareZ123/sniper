"""Finite candidate subdivision maps for angle-generic n-gons, q<=5.
Uses only the Python standard library. Boundary order is CCW; interior labels
and cyclic face starts are canonicalized. A template is (b,L,orig,faces), with
faces tuples of (vertex,is_flat). Maps/templates are necessary supersets, not
assertions of geometric realizability.
"""
from collections import Counter
from itertools import combinations, permutations, product


def graphs(q):
    pairs=list(combinations(range(q),2)); perms=list(permutations(range(q)))
    seen=set()
    for mask in range(1<<len(pairs)):
        if mask in seen or mask.bit_count()<q-1: continue
        es=[p for j,p in enumerate(pairs) if mask>>j&1]
        adj=[set() for _ in range(q)]
        for a,b in es:adj[a].add(b);adj[b].add(a)
        reached={0};todo=[0]
        while todo:
            for v in adj[todo.pop()]-reached:reached.add(v);todo.append(v)
        if len(reached)!=q:continue
        idx={p:j for j,p in enumerate(pairs)}
        for p in perms:seen.add(sum(1<<idx[tuple(sorted((p[a],p[b])))] for a,b in es))
        yield es


def face_walks(rot,edges):
    seen=set();fs=[];df={}
    for u,r in enumerate(rot):
        for e in r:
            if (e,u) in seen:continue
            f=[];d=(e,u)
            while d not in seen:
                seen.add(d);df[d]=len(fs);f.append(d)
                ee,uu=d;a,b=edges[ee];v=b if uu==a else a
                r2=rot[v];d=(r2[(r2.index(ee)+1)%len(r2)],v)
            assert d==f[0];fs.append(f)
    return fs,df


def comps(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for t in comps(n-a,k-1):yield (a,)+t


def cycmin(a):
    a=tuple(a);return min(a[i:]+a[:i] for i in range(len(a)))


def canonical(faces,b,L):
    return min(tuple(sorted(cycmin([m[v] for v in f]) for f in faces))
               for shift in range(b) for p in permutations(range(b,b+L))
               for m in [tuple((v+shift)%b for v in range(b))+p])


def maps(q=5,n=5):
    out=set()
    for es in graphs(q):
        L=len(es)-q+1
        if L<1:continue
        opts=[]
        for v in range(q):
            r=[i for i,e in enumerate(es) if v in e]
            opts.append([(r[0],)+t for t in permutations(r[1:])])
        for rot in product(*opts):
            ff,_=face_walks(rot,es)
            if len(ff)!=L+1:continue # genus zero
            for fi,outer in enumerate(ff):
                if any(len({v for _,v in f})!=len(f) or len(f)<3 for j,f in enumerate(ff) if j!=fi):continue
                wedges=[]
                for e,u in outer:
                    a,b=es[e];v=b if a==u else a;wedges.append((v,e))
                for B in range(max(n,2*q+2-2*L),2*q+2-L):
                    for ks in comps(B,len(wedges)):
                        if any(len(rot[v])+sum(k for k,(w,e) in zip(ks,wedges) if w==v)<4 for v in range(q)):continue
                        e2=list(es);ins={};outsp=[]
                        for k,(v,e) in zip(ks,wedges):
                            sp=[]
                            for _ in range(k):
                                idx=len(e2);e2.append((v,q));sp.append(idx);outsp.append(idx)
                            ins[(v,e)]=sp
                        r2=[sum(([e]+ins.get((v,e),[]) for e in rot[v]),[]) for v in range(q)]+[outsp[::-1]]
                        fs,df=face_walks(r2,e2)
                        if len(fs)!=B+L or any(len({v for _,v in f})!=len(f) for f in fs):continue
                        bd=[df[(e,q)] for e in r2[q]][::-1]
                        if len(set(bd))!=B:continue
                        ii=[i for i in range(len(fs)) if i not in bd]
                        rename={v:i for i,v in enumerate(bd+ii)}
                        tiles=[tuple(rename[df[(e,v)]] for e in r2[v]) for v in range(q)]
                        co=Counter((a,b) for t in tiles for a,b in zip(t,t[1:]+t[:1]))
                        assert all(co[(i,(i+1)%B)]==1 and co[((i+1)%B,i)]==0 for i in range(B))
                        if any(len(set(t))!=len(t) for t in tiles):continue
                        out.add((B,L,canonical(tiles,B,L)))
    return sorted(out)


def components(V,edges):
    g=[[] for _ in range(V)]
    for a,b in edges:g[a].append(b);g[b].append(a)
    unseen=set(range(V));cc=[]
    while unseen:
        todo=[min(unseen)];c=set()
        while todo:
            a=todo.pop()
            if a in c:continue
            c.add(a);todo+=g[a]
        cc.append(tuple(sorted(c)));unseen-=c
    return tuple(cc)


def templates(q,n,reflex,ms=None):
    ts=set()
    for b,L,faces in (maps(q,n) if ms is None else ms):
        V=b+L;deg=Counter(v for f in faces for v in f)
        opts=[list(combinations(f,len(f)-4)) for f in faces]
        for flatsets in product(*opts):
            flat=tuple(v for ff in flatsets for v in ff)
            if len(set(flat))!=len(flat):continue
            if any(deg[v]<3 for v in range(b,V)):continue
            true=tuple(tuple(v for v in f if v not in ff) for f,ff in zip(faces,flatsets))
            edges=[tuple(sorted((f[i],f[i+2]))) for f in true for i in (0,1)]
            if len(set(edges))!=len(edges):continue
            cc=components(V,edges)
            T=sum(v>=b for v in flat);R=len(flat)-T;I=L-T
            if I<R+1:continue
            for C0 in cc:
                Cset=set(C0)
                if sum(v<b for v in C0)<n or any(v not in Cset for v in flat if v<b):continue
                if any(sum(v<b or v in flat for v in C)<3 for C in cc if C!=C0):continue
                if any(sum(2-(v in flat) if v>=b else 1 for v in C)!=sum(a in C and z in C for a,z in edges) for C in cc if C!=C0):continue
                force={v for v in range(b) if deg[v]==1}|{v for v in flat if v<b}
                if not force<=Cset:continue
                for origsorted in combinations([v for v in C0 if v<b],n):
                    if not force<=set(origsorted):continue
                    for shift in range(n):
                        orig=origsorted[shift:]+origsorted[:shift]
                        if any(deg[v]<(2 if i in reflex else 1) or (v in flat and i not in reflex) for i,v in enumerate(orig)):continue
                        if any(v not in orig and (v in flat or deg[v]<2) for v in range(b)):continue
                        m0=orig[0];mp=tuple((v-m0)%b for v in range(b));best=None
                        for p in permutations(range(b,V)):
                            m=mp+p
                            tf=[cycmin([(m[v],int(v in ff)) for v in f]) for f,ff in zip(faces,flatsets)]
                            can=(b,L,tuple(m[v] for v in orig),tuple(sorted(tf)))
                            if best is None or can<best:best=can
                        ts.add(best)
    return sorted(ts)

if __name__=='__main__':
    for q in (4,5):
        ms=maps(q,5);print('q',q,'maps',len(ms),flush=True)
        for r in [(),(2,),(1,2),(1,3)]:print('reflex',r,'templates',len(templates(q,5,r,ms)),flush=True)
