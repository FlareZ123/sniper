"""Finite diagnostics for the three-pole rail compression and fragile majority profile.
Standard Python 3 + NetworkX 3.6.1. The proof, not this finite test, is unbounded.
"""
from itertools import combinations
from random import Random
import networkx as nx

rng = Random(2401547)


def ladder(m):
    g = nx.Graph()
    g.add_nodes_from(range(2*m))
    g.add_edges_from((2*i, 2*i+1) for i in range(m))
    g.add_edges_from((2*i+j, 2*(i+1)+j) for i in range(m-1) for j in (0,1))
    return g, (0, 1, 2*m-2, 2*m-1)


def sigs(g, corners, budget=2):
    ans = {}
    count = 0
    for s in range(budget+1):
        for h in combinations(g, s):
            h = set(h)
            deleted = sum(1 << i for i,v in enumerate(corners) if v in h)
            cs = [sum(1 << i for i,v in enumerate(corners) if v in c)
                  for c in nx.connected_components(g.subgraph(set(g)-h))]
            key = deleted, tuple(sorted(c for c in cs if c))
            ans[key] = min(s, ans.get(key, s))
            count += 1
    return ans, count


def pole(arms, center='pair'):
    """Arms run from central pair towards the singleton ports.
    R = rung, S = switch (K4 minus disjoint virtual edges), T = triangle+pendant.
    """
    g = nx.Graph()
    g.add_nodes_from([0,1])
    nextv = 2
    ports, cells = [], []
    for word in arms:
        end = [0,1]
        cc = []
        for typ in word:
            if typ == 'R':
                x,y = range(nextv,nextv+2); nextv += 2
                g.add_edge(x,y); left=right=[x,y]
                X={x,y}
            elif typ == 'S':
                a,b,c,d=range(nextv,nextv+4); nextv+=4
                left=[a,b]; right=[c,d]; X={a,b,c,d}
                g.add_edges_from((u,v) for u in left for v in right)
            else:
                a,b,c,d=range(nextv,nextv+4); nextv+=4
                left=[a,b]; right=[a,c]; X={a,b,c,d}
                g.add_edges_from([(a,d),(b,c),(b,d),(c,d)])
            g.add_edges_from(zip(end,left)); end=right
            cc.append((typ,X,left,right))
        p=nextv; nextv+=1
        g.add_edges_from((p,v) for v in end)
        ports.append(p); cells.append(cc)
    return g, ports, cells


def complete(B,P):
    G=B.copy(); apex=max(G)+1
    G.add_edges_from((apex,p) for p in P)
    return G


def check_local(B,P,cells):
    assert nx.edge_connectivity(B)==2
    assert nx.edge_connectivity(complete(B,P))==3
    assert all(d==(2 if v in P else 3) for v,d in B.degree())
    expected=[]
    for i,cc in enumerate(cells):
        pref={P[i]}; expected.append(frozenset(pref))
        for _,X,_,_ in reversed(cc):
            pref=pref|X; expected.append(frozenset(pref))
    found=[]
    edges=list(B.edges())
    for e,f in combinations(edges,2):
        C=B.copy(); C.remove_edges_from([e,f]); parts=list(nx.connected_components(C))
        if len(parts)==1: continue
        assert len(parts)==2 and all(set(P)&s for s in parts)
        side=next(s for s in parts if len(set(P)&s)==1)
        found.append(frozenset(side))
    assert set(found)==set(expected) and len(found)==len(expected)
    return len(found)


def check_profile(B,P,cells):
    count=0
    for i,cc in enumerate(cells):
        for j,(typ,X,left,right) in enumerate(cc):
            if typ!='T': continue
            a=left[0]; tri=X-{a}
            # The two components outside X along its arms.
            arms=list(nx.connected_components(B.subgraph(set(B)-X)))
            assert len(arms)==2
            W=tri|{min(c) for c in arms}
            assert len(W)==5
            for s in range(3):
                for D in combinations(B,s):
                    parts=list(nx.connected_components(B.subgraph(set(B)-set(D))))
                    assert any(len(c&W)>=3 and len(c&set(P))>=3-s for c in parts)
                    count+=1
    return count


def exact_directed(G,A,k):
    n=len(G); full=(1<<n)-1
    assert set(G)==set(range(n))
    nbr=[sum(1<<v for v in G[u]) for u in range(n)]
    w=[[(v,G.number_of_edges(u,v)) for v in G[u]] for u in range(n)]
    am=sum(1<<v for v in A)
    cheap=[]
    prev=0; cut=0
    # Gray enumeration of one representative per complementary pair.
    for i in range(1,1<<(n-1)):
        m=i^(i>>1); v=(prev^m).bit_length()-1
        if m>>v&1:
            cut+=sum(c if not (prev>>u&1) else -c for u,c in w[v])
        else:
            cut+=sum(c if prev>>u&1 else -c for u,c in w[v])
        if cut<k: cheap.append(m)
        prev=m
    cache={}
    def sig(c):
        if c not in cache:
            L=R=0
            for i,m in enumerate(cheap):
                if c&m==c: L|=1<<i
                if c&m==0: R|=1<<i
            cache[c]=(L,R)
        return cache[c]
    domains=set()
    for D in combinations(range(n),k-1):
        rem=full^sum(1<<v for v in D); out=set()
        while rem:
            C=0; front=rem&-rem
            while front:
                b=front&-front; front^=b
                if C&b: continue
                C|=b; front|=nbr[b.bit_length()-1]&rem&~C
            rem^=C
            if C&am: out.add(sig(C))
        if not out: return False
        domains.add(tuple(sorted(out)))
    domains=sorted(domains,key=len); seen=set()
    def dfs(L,R):
        if (L,R) in seen: return False
        while True:
            best=None; change=False
            for dom in domains:
                opts=[(a,b) for a,b in dom if not(a&R or b&L)]
                if not opts: return False
                if any((a&~L)==0 and (b&~R)==0 for a,b in opts): continue
                if len(opts)==1:
                    a,b=opts[0]; L|=a;R|=b;change=True;break
                if best is None or len(opts)<len(best): best=opts
            if not change: break
        if best is None: return True
        seen.add((L,R))
        return any(dfs(L|a,R|b) for a,b in best)
    return dfs(0,0)


def join(B,P,A,anchors):
    G=nx.disjoint_union(nx.MultiGraph(B),nx.MultiGraph(A))
    aa=set(range(len(B),len(G)))
    G.add_edges_from((p,len(B)+a) for p,a in zip(P,anchors))
    return G,aa


def main():
    reference,n=sigs(*ladder(3)); counts=[n,0,0,0,0,0]
    for m in range(3,13):
        ss,n=sigs(*ladder(m)); assert ss==reference; counts[0]+=n
    for _ in range(32):
        words=[''.join(rng.choice('RST') for _ in range(rng.randrange(1,5))) for i in range(3)]
        B,P,C=pole(words);counts[1]+=check_local(B,P,C)
        counts[2]+=check_profile(B,P,C)
    # Compare exact arbitrary-exterior directional predicates. Weighted exterior is allowed.
    for i in range(16):
        k=(4,5,6,5)[i%4]; n=k
        A=nx.MultiGraph();A.add_nodes_from(range(n))
        for u in range(n): A.add_edge(u,(u+1)%n)
        for u,v in combinations(range(n),2):
            if rng.random()<0.38: A.add_edge(u,v)
            if i%4==0 and rng.random()<0.35: A.add_edge(u,v)
        anchors=[rng.randrange(n) for _ in range(3)] if i%5==0 else rng.sample(range(n),3)
        old,pp,_=pole(['RRRR','','']); new,qq,_=pole(['RRR','','']); tiny,tt,_=pole(['','',''])
        G,a=join(old,pp,A,anchors); H,b=join(new,qq,A,anchors); T,c=join(tiny,tt,A,anchors)
        x=exact_directed(G,a,k);y=exact_directed(H,b,k);z=exact_directed(T,c,k)
        assert x==y==z,(i,k,x,y,z)
        counts[3]+=1;counts[4]+=int(x);counts[5]+=int(not x)
    print('PASS: deletion signatures, local cut-two cases, majority deletion checks, exact context comparisons, YES, NO:',*counts)

if __name__=='__main__':main()
