"""Replay terminal-boundary charging and one-root search. Stdlib only."""
import argparse,random,itertools
from collections import Counter

def components(adj,V):
    V=set(V)
    while V:
        q=[min(V)];C=set(q);V-=C
        while q:
            x=q.pop();new=adj[x]&V;V-=new;C|=new;q.extend(new)
        yield C

def boundary(adj,C):
    return set().union(*(adj[v] for v in C))-C

def plant(rng):
    parts=[];n=0
    for _ in range(rng.randint(2,7)):
        s=rng.randint(1,5);parts.append(list(range(n,n+s)));n+=s
    kinds=[rng.choice('EWWSSS') if len(p)>1 else 'E' for p in parts]
    H=[set(range(n))-{v} for v in range(n)]
    weak={};rows=[]
    def remove(x,y):H[x].discard(y);H[y].discard(x)
    for i,p in enumerate(parts):
        outside=list(set(range(n))-set(p))
        if kinds[i]=='S':
            if len(outside)<2:return None
            A=set(rng.sample(outside,rng.randint(1,len(outside)-1)));Z=set(outside)-A
            for x in A:
                for y in Z:remove(x,y)
        elif kinds[i]=='W':
            w=rng.choice(p);weak[i]=w;target=rng.choice(outside)
            for v in outside:
                if v!=target:remove(w,v)
        rows.extend({v,rng.choice(p[:j])} for j,v in enumerate(p) if j)
        if kinds[i]=='E':
            R=set(rng.sample(p,rng.randint(1,len(p))))
            if outside and rng.random()<.7:R.add(rng.choice(outside))
            rows.append(R)
    if min(map(len,H))<2 or len(list(components(H,range(n))))!=1:return None
    if not any(k=='S' for k in kinds):return None
    for i,p in enumerate(parts):
        if kinds[i]=='S':assert len(list(components(H,set(range(n))-set(p))))>=2
        if kinds[i]=='W':assert len(H[weak[i]]-set(p))<=1
    rows += [set(rng.sample(range(n),rng.randint(1,min(n,7)))) for _ in range(rng.randint(0,3))]
    r=len(rows);G=[s.copy() for s in H]+[set(range(n,n+r))-{d} for d in range(n,n+r)]
    for i,row in enumerate(rows):
        for v in row:G[v].add(n+i);G[n+i].add(v)
    return H,G,parts,kinds,weak,n,r

def terminal_check(H,G,parts,kinds,weak,n,r,C):
    D=boundary(G,C);assert len(D)<=r,(n,r,C,D,parts,kinds)
    N=boundary(H,C);R=set(range(n))-C-N
    F=[i for i,p in enumerate(parts) if not C.intersection(p)]
    assert all(set(p)<=C or not C.intersection(p) for p in parts)
    root=-1;V=R|N|{root};T={v:set() for v in V};uf={v:v for v in V}
    def find(v):
        while uf[v]!=v:uf[v]=uf[uf[v]];v=uf[v]
        return v
    def add(x,y,required=False):
        u,v=find(x),find(y)
        if u==v:assert not required;return
        uf[u]=v;T[x].add(y);T[y].add(x)
    for v in N:add(root,v,True)
    internal={}
    for i in F:
        if kinds[i]=='W':
            w=weak[i];assert w in R
            v=min(H[w]&set(parts[i]));internal[i]=(w,v);add(w,v,True)
    for x in sorted(R|N):
        for y in sorted(H[x]&(R|N)):
            if x<y:add(x,y)
    parent={root:None};q=[root]
    for x in q:
        for y in T[x]:
            if y not in parent:parent[y]=x;q.append(y)
    assert set(parent)==V
    charge={}
    for i in F:
        p=set(parts[i])
        if kinds[i]=='W':
            w,v=internal[i];charge[i]=w if parent[w]==v else v
        elif kinds[i]=='S':
            L=next(K for K in components(H,set(range(n))-p) if not K&C)
            y=min(L)
            while parent[y] in L:y=parent[y]
            assert parent[y] in p
            charge[i]=y
    assert set(charge.values())<=R and len(charge)==len(set(charge.values()))
    assert len(charge)<=len(R)
    return len(charge)

def close(H,G,B,parts,kinds,weak,n,r,counts,search=False):
    B=set(B);V=set(range(n));maxwidth=0
    while True:
        cs=list(components(H,V-B));forced=None
        for C in cs:
            D=boundary(G,C)
            if search:assert len(D)<=r+1
            for d in sorted(D):
                nb=G[d]&C
                if len(nb)==1:forced=(next(iter(nb)),len(D));break
            if forced:break
        if forced:
            v,w=forced;B.add(v);counts['forces']+=1;maxwidth=max(maxwidth,w);continue
        for C in cs:
            counts['terminal_components']+=1
            counts['charges']+=terminal_check(H,G,parts,kinds,weak,n,r,C)
        if not search or not cs:return B,maxwidth
        C=min(cs,key=lambda x:min(x));v=min(C);maxwidth=max(maxwidth,len(boundary(G,C)));B.add(v);counts['extra_roots']+=1

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=30000);ap.add_argument('--seed',type=int,default=33168920261203);args=ap.parse_args()
    rng=random.Random(args.seed);counts=Counter();maxgap=-999
    for _ in range(args.trials):
        case=plant(rng)
        if case is None:continue
        H,G,parts,kinds,weak,n,r=case;D=set(range(n,n+r));counts['graphs']+=1;counts['separator_packets']+=kinds.count('S')
        for _ in range(5):
            B=D|set(rng.sample(range(n),rng.randrange(n+1)));close(H,G,B,parts,kinds,weak,n,r,counts);counts['random_closures']+=1
        for p in (None,rng.randrange(n)):
            B=D if p is None else D|{p};F,w=close(H,G,B,parts,kinds,weak,n,r,counts,True)
            assert len(F)==n+r and w<=r+1;maxgap=max(maxgap,w-r);counts['search_orders']+=1
    print(dict(counts),'max_width_minus_boundary',maxgap,'PASS')
if __name__=='__main__':main()
