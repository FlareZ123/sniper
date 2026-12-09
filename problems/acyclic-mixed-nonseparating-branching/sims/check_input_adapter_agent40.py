#!/usr/bin/env python3
"""Finite diagnostics of the *physical* degree-six mixed graph construction.
The manuscript proves all input sizes, including the reverse direction.
This checker constructs canonical forward witnesses for positive source inputs.
"""
from collections import Counter, defaultdict, deque
from random import Random


class Mixed:
    def __init__(self):
        self.n = 0
        self.arcs = []  # (tail, head, fixed?, selected?)
        self.pairs = set()

    def vertex(self):
        x = self.n
        self.n += 1
        return x

    def add(self, u, v, fixed=True, selected=False):
        assert u != v and tuple(sorted((u, v))) not in self.pairs
        self.pairs.add(tuple(sorted((u, v))))
        self.arcs.append((u, v, fixed, selected))

    def factory(self, resource_count, port_count):
        """Return root, requested output ports and unused resource pairs."""
        p,a,z,d,w,b,c,e,f = [self.vertex() for _ in range(9)]
        fixed = [(p,a),(p,d),(z,d),(z,b),(z,c),(z,e),(z,f),(w,b),(w,c),(w,e),(w,f)]
        und = [(a,z),(a,b),(d,w),(d,c),(e,f)]
        chosen = {(p,a),(a,z),(z,d),(d,w),(z,b),(w,c),(z,e),(w,f)}
        for uv in fixed:
            self.add(*uv, selected=uv in chosen)
        for uv in und:
            self.add(*uv, fixed=False, selected=uv in chosen)
        h,l = p,w
        pairs = []
        for _ in range(resource_count + port_count + 1):
            a,w,c,y,b,d = [self.vertex() for _ in range(6)]
            fixed = [(h,a),(l,a),(h,c),(w,c),(w,b),(y,b),(w,d),(y,d)]
            und = [(a,w),(a,b),(c,y),(c,d)]
            chosen = {(h,a),(a,w),(w,c),(c,y),(y,b),(w,d)}
            for uv in fixed:
                self.add(*uv, selected=uv in chosen)
            for uv in und:
                self.add(*uv, fixed=False, selected=uv in chosen)
            pairs.append((y,w))
            h,l = y,w
        pairs.pop()  # last pair is never spent; earlier pairs each have 1+1 spare
        ports = []
        for y,w in pairs[:port_count]:
            x = self.vertex()
            self.add(y,x,selected=True)
            self.add(w,x)
            ports.append(x)
        return p,ports,pairs[port_count:]


def reachable(n, edges, root, undirected=False):
    g = defaultdict(list)
    for u,v in edges:
        g[u].append(v)
        if undirected:
            g[v].append(u)
    seen={root}
    q=[root]
    for u in q:
        for v in g[u]:
            if v not in seen:
                seen.add(v); q.append(v)
    return len(seen)==n


def verify(m, root):
    n, arcs = m.n,m.arcs
    indeg=Counter(v for u,v,f,t in arcs)
    degree=Counter(x for u,v,f,t in arcs for x in (u,v))
    fixedin=Counter(v for u,v,f,t in arcs if f)
    fixedout=Counter(u for u,v,f,t in arcs if f)
    assert max(degree.values(),default=0)<=6
    assert max(fixedin.values(),default=0)<=2
    assert not(set(fixedin)&set(fixedout))
    assert indeg[root]==0
    und=defaultdict(list)
    for u,v,f,t in arcs:
        if not f:
            und[u].append(v);und[v].append(u)
    seen=set()
    for u in und:
        if u in seen: continue
        q=[u]; seen.add(u)
        for v in q:
            assert len(und[v])<=2
            for w in und[v]:
                if w not in seen: seen.add(w);q.append(w)
        assert len(q)<=3 and sum(len(und[v]) for v in q)==2*(len(q)-1)
    g=defaultdict(list)
    for u,v,f,t in arcs: g[u].append(v)
    q=deque(v for v in range(n) if indeg[v]==0); count=0
    while q:
        u=q.popleft();count+=1
        for v in g[u]:
            indeg[v]-=1
            if not indeg[v]: q.append(v)
    assert count==n
    T=[(u,v) for u,v,f,t in arcs if t]
    R=[(u,v) for u,v,f,t in arcs if not t]
    assert len(T)==n-1
    di=Counter(v for u,v in T)
    assert all(di[v]==(v!=root) for v in range(n))
    assert reachable(n,T,root)
    assert reachable(n,R,root,True)
    return n,len(arcs)


def lift(n, edges, selected):
    inc=[[] for _ in range(n)]; out=[[] for _ in range(n)]
    for j,(u,v) in enumerate(edges):
        inc[v].append(j);out[u].append(j)
    assert not inc[0]
    m=Mixed(); entry={}; exit={}; root=None
    for v in range(n):
        k=len(inc[v]); q=len(out[v]); p=[]; pairs=[]; bridges=[]
        if k>=2:
            choices=[i for i,j in enumerate(inc[v]) if j in selected]
            assert len(choices)==1
            chosen=choices[0]
            for i in range(k):
                a,ports,res=m.factory(2,(q if i==0 else 0)+1)
                p.append(a);pairs.append(res);bridges.append(ports[-1])
                if i==0: exit.update(zip(out[v],ports[:-1]))
            for i in range(k):
                ni=(i+1)%k; b=m.vertex();d=m.vertex()
                u,w=pairs[i][0]; m.add(u,b,selected=True);m.add(w,b)
                if ni==chosen: m.add(p[ni],b,fixed=False)
                else: m.add(b,p[ni],fixed=False,selected=True)
                m.add(pairs[i][1][0],d);m.add(pairs[ni][1][1],d)
                m.add(bridges[i],d,fixed=False,selected=True)
        else:
            a,ports,res=m.factory(0,q);p.append(a)
            exit.update(zip(out[v],ports))
        entry.update(zip(inc[v],p))
        if v==0: root=p[0]
    for j,(u,v) in enumerate(edges):
        if j in selected: m.add(exit[j],entry[j],fixed=False,selected=True)
        else: m.add(entry[j],exit[j],fixed=False)
    return verify(m,root)


def main():
    tests=0; max_n=0; max_m=0
    def run(n,edges,T):
        nonlocal tests,max_n,max_m
        v,e=lift(n,edges,T);tests+=1;max_n=max(max_n,v);max_m=max(max_m,e)
    # Every choice of entering terminal on two high-indegree vertices.
    for k in range(2,13):
        for q in range(2,13):
            E=[(0,1)]*k+[(1,2)]*q
            for j in range(k):
                for h in range(q): run(3,E,{j,k+h})
    # Diverse positive instances: two arc-disjoint physical trees, the
    # first out-branching, second oriented arbitrarily except at source 0.
    rng=Random(4012094)
    run(1,[],set())
    for n in range(2,25):
        for _ in range(10):
            order=[0]+rng.sample(list(range(1,n)),n-1)
            T=[(rng.choice(order[:i]),order[i]) for i in range(1,n)]
            order=[0]+rng.sample(list(range(1,n)),n-1)
            R=[]
            for i in range(1,n):
                a,b=rng.choice(order[:i]),order[i]
                R.append((a,b) if a==0 or rng.randrange(2) else (b,a))
            extra=[(rng.randrange(n),rng.randrange(1,n)) for _ in range(n)]
            extra=[(a,b) for a,b in extra if a!=b]
            run(n,T+R+extra,set(range(n-1)))
    print(f'PASS {tests} positive physical lifts; max vertices {max_n}, max physical edges {max_m}')

if __name__=='__main__': main()
