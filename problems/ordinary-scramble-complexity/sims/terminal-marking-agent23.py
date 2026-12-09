#!/usr/bin/env python3
"""Exact small-network regression for root-sensitive marked compression.
Standard library only. Edge triples (u,v,capacity); zero edges retain adjacency.
Tests the graph partition and exact directional predicate, not Courcelle.
"""
from itertools import combinations
from collections import defaultdict, Counter
from random import Random


def subs(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask


def bitset(xs): return sum(1<<x for x in set(xs))
def vertices(s):
    while s:
        b=s&-s; s-=b; yield b.bit_length()-1


def adjacency(n,E):
    adj=[0]*n
    for u,v,w in E:
        adj[u]|=1<<v;adj[v]|=1<<u
    return adj


def components(adj,s):
    while s:
        c=todo=s&-s
        while todo:
            b=todo&-todo;todo-=b
            ext=adj[b.bit_length()-1]&s&~c;c|=ext;todo|=ext
        yield c;s&=~c


def costs(n,E):
    return [sum(w for u,v,w in E if ((s>>u)^(s>>v))&1) for s in range(1<<n)]


def classes(n,E,T,d,rooted=True):
    cs=costs(n,E);sig=[0]*n;idx=0
    for S,c in enumerate(cs):
        if c>=d or (rooted and (S&T in (0,T))):continue
        for x in vertices(S):sig[x]|=1<<idx
        idx+=1
    groups={};lab=[];C=[]
    for i,s in enumerate(sig):
        if s not in groups:groups[s]=len(C);C.append(0)
        lab.append(groups[s]);C[lab[-1]]|=1<<i
    return C,lab


def marked(n,E,T,d):
    C,lab=classes(n,E,T,d);a=len(C);N=(1<<a)-1
    qe=[(lab[u],lab[v],w) for u,v,w in E if lab[u]!=lab[v]]
    adj=adjacency(a,qe);req=bitset(lab[v] for v in vertices(T))
    for S0 in sorted(subs(N^req),key=int.bit_count):
        S=S0|req;twos=[];ones=[];ok=True
        for K in components(adj,N^S):
            X=0
            for j in vertices(K):X|=C[j]
            anchors=defaultdict(set)
            for u,v,w in E:
                if bool(X>>u&1)!=bool(X>>v&1):
                    out=v if X>>u&1 else u
                    assert S>>lab[out]&1
                    anchors[lab[out]].add(out)
            if len(anchors)==1:ones.append((X,next(iter(anchors))))
            elif len(anchors)==2 and all(len(L)==1 for L in anchors.values()):twos.append((X,tuple(sorted(anchors)),tuple(next(iter(L)) for L in anchors.values())))
            else:ok=False;break
        if not ok:continue
        regions={i:C[i] for i in vertices(S)}
        for X,i in ones:regions[i]|=X
        pair_count=Counter(pair for X,pair,A in twos)
        for u,v,w in qe:
            if S>>u&1 and S>>v&1:pair_count[tuple(sorted((u,v)))]+=w
        assert all(x<d for x in pair_count.values()),(E,T,d,pair_count)
        for i,X in regions.items():
            B=X&T
            for u,v,w in E:
                if bool(X>>u&1)!=bool(X>>v&1): B|=1<<(u if X>>u&1 else v)
            assert B&~C[i]==0 and B.bit_count()<=T.bit_count()+(d-1)*(S.bit_count()-1)
            assert all(D&B for D in components(adjacency(n,E),X))
        return S.bit_count(),len(C),len(twos),len(ones)
    raise AssertionError('all classes marked must work')


def unary(n,E,p,r):
    T=(1<<p)-1;N=(1<<n)-1;I=N^T;adj=adjacency(n,E);cs=costs(n,E)
    mu=tuple(min([r]+[cs[Q|U] for U in subs(I)]) for Q in range(1<<p))
    types=[]
    for j in range(p):
        L=set()
        for hh in combinations(vertices(I),j):
            H=bitset(hh);row=[]
            for S in range(1,1<<p):
                C=[X for X in components(adj,(N^H)&~(T^S)) if X&S]
                trace=0
                for X in C:trace|=X
                row.append(tuple(sorted(X&S for X in C)))
                for Q in range(1<<p):
                    if S&~Q:continue
                    row.append(min([r]+[cs[Q|U] for U in subs(I) if trace&~(Q|U)==0]))
            L.add(tuple(row))
        types.append(frozenset(L))
    return mu,tuple(types)


def oracle(n,E,h,r,R):
    if n<h:return False
    N=(1<<n)-1;adj=adjacency(n,E);cs=costs(n,E)
    cuts=[s for s in range(1,1<<(n-1)) if cs[s]<r]
    sig={};choices=set()
    for H in combinations(range(n),h-1):
        opts=[]
        for C in components(adj,N^bitset(H)):
            if not C&R:continue
            if C not in sig:
                a=b=0
                for i,S in enumerate(cuts):
                    if C&~S==0:a|=1<<i
                    elif C&S==0:b|=1<<i
                sig[C]=(a,b)
            opts.append(sig[C])
        if not opts:return False
        choices.add(tuple(sorted(set(opts))))
    failed=set()
    def dfs(a,b,L):
        if a&b:return False
        if (a,b) in failed:return False
        while True:
            todo=[];old=(a,b)
            for opts in L:
                opts=tuple((u,v) for u,v in opts if not (a&v or b&u))
                if not opts:return False
                if any(u&~a==0 and v&~b==0 for u,v in opts):continue
                if len(opts)==1:
                    a|=opts[0][0];b|=opts[0][1]
                    if a&b:return False
                else:todo.append(opts)
            L=todo
            if old==(a,b):break
        if not L:return True
        B=min(L,key=len);L.remove(B)
        for u,v in B:
            if dfs(a|u,b|v,L):return True
        failed.add((a,b));return False
    return dfs(0,0,list(choices))


def context(rng,p,r):
    n=p+rng.randrange(1,4);E=[]
    for u,v in combinations(range(n),2):
        if rng.random()<0.45:E.append((u,v,rng.randrange(1,4)))
    R=(1<<n)-1
    if rng.random()<0.3:R=bitset(rng.sample(range(n),rng.randrange(1,n+1)))
    return n,E,R


def glue(n,A,N,W,p):
    def f(v):return v if v<p else v+n-p
    return n+N-p,A+[(f(u),f(v),w) for u,v,w in W]


def connected_random(rng,n):
    E=[(i,rng.randrange(i),rng.choice((1,1,1,2,3))) for i in range(1,n)]
    used={tuple(sorted((u,v))) for u,v,w in E}
    for u,v in combinations(range(n),2):
        if (u,v) not in used and rng.random()<0.22:E.append((u,v,rng.choice((1,1,2,3))))
    return E


def planted_network(W):
    # Original W terminals 0,1,2; old local labelled boundary 3,4,5.
    # 0--1 has capacity 3, 1--2 capacity 2. A root-splitting cut <3
    # must separate {0,1} from {2}, keeping all the local graph on left.
    return [(u+3,v+3,w) for u,v,w in W]+[(0,1,3),(1,2,2),(0,3,1),(1,4,1),(0,5,1)]


def majority_example():
    # Bags each contain five original vertices. Q occupies 2,2,1.
    bag=[set(range(5)),set(range(5,10)),set(range(10,15))]
    Q={0,1,5,6,10};stars=[{2,7,11},{3,8,12}];matches=[{4,13},{9,14}]
    cross=[(2,7,1),(2,11,1),(8,3,1),(8,12,1),(4,13,1),(9,14,1)]
    E=cross+[(u,v,6) for B in bag for u,v in combinations(sorted(B),2)]
    witnesses=[ [{0},{1},{5,7,2},{6,8,3},{10,13,4}],
                [{5},{6},{0,2,7},{1,3,8},{10,14,9}],
                [{10},{0,2,11},{1,4,13},{5,8,12},{6,9,14}] ]
    adj=adjacency(15,E);C=costs(15,E);N=(1<<15)-1
    cheap=[S for S in range(1,1<<14) if C[S]<5]
    assert len(cheap)==3
    signs=[]
    for i,eggs in enumerate(witnesses):
        assert len(eggs)==5 and len(set.union(*eggs))==sum(map(len,eggs))
        assert all(len(e&Q)==1 and e&bag[i] for e in eggs)
        assert all(len(list(components(adj,bitset(e))))==1 for e in eggs)
        orient=[]
        for S in cheap:
            sides={1 if bitset(e)&~S==0 else -1 for e in eggs if bitset(e)&~S==0 or bitset(e)&S==0}
            assert len(sides)==1;orient.append(next(iter(sides)))
        signs.append(orient)
    H=bitset({2,8,4,9})
    assert all(any(C&~bitset(B)==0 for B in bag) for C in components(adj,N^H))
    for j,S in enumerate(cheap):
        majority=sum(s[j] for s in signs)>0
        small=S if S.bit_count()==5 else N^S
        assert majority != (small==S)
    assert all(C[bitset(B)]==4 for B in bag)
    return signs


def main():
    rng=Random(23154);stat=Counter()
    for n in range(3,10):
        for _ in range(75):
            p=rng.randrange(2,min(4,n)+1);r=rng.randrange(2,6);d=min(p,r)
            E=connected_random(rng,n);T=(1<<p)-1
            m,a,b,c=marked(n,E,T,d);C0,_=classes(n,E,T,d,False)
            stat['mark_tests']+=1;stat['root_classes']+=a;stat['ordinary_classes']+=len(C0)
            stat['strict_root_coarsening']+=a<len(C0);stat['two_anchor_components']+=b;stat['absorbed_components']+=c
    # Matched profiles in local graphs with low terminal cuts.
    pairs=[
      ([(0,1,1),(0,2,1),(0,4,1),(1,3,1),(3,4,1)],[(0,1,1),(0,2,1),(0,3,1),(0,4,1),(1,3,1)]),
      ([(0,2,1),(0,3,1),(0,4,1),(1,3,1),(1,4,1),(3,4,1)],[(0,2,1),(0,3,1),(0,4,1),(1,3,1),(1,4,1)]),
      ([(0,1,1),(0,2,1),(0,4,1),(1,2,1),(1,3,1),(3,4,1)],[(0,1,1),(0,2,1),(0,3,1),(0,4,1),(1,2,1),(1,3,1)])]
    cases=[]
    for W,V in pairs:
        for r in (3,4,5):
            if unary(5,W,3,r)!=unary(5,V,3,r):continue
            X=planted_network(W);Y=planted_network(V)
            root,lab=classes(8,X,7,3);base,lab0=classes(8,X,7,3,False)
            assert len({lab[x] for x in (3,4,5)})==1
            if len({lab0[x] for x in (3,4,5)})>1:cases.append((X,Y,r))
    assert cases
    for _ in range(240):
        X,Y,r=rng.choice(cases);n,A,R=context(rng,3,r)
        N,E=glue(n,A,8,X,3);M,F=glue(n,A,8,Y,3)
        ans=oracle(N,E,r,r,R);ans2=oracle(M,F,r,r,R)
        assert ans==ans2,(X,Y,r,A,R,ans,ans2)
        stat['strict_root_replacement_checks']+=1;stat['strict_root_replacement_yes']+=ans
    # Long unit cycle with three labelled terminals, exact subdivision/path compression.
    for _ in range(180):
        lengths=[rng.randrange(1,4) for j in range(3)];W=[];N=3
        for u,v,L in zip(range(3),(1,2,0),lengths):
            last=u
            for j in range(L-1):W.append((last,N,1));last=N;N+=1
            W.append((last,v,1))
        V=[(0,1,1),(1,2,1),(2,0,1)];r=rng.randrange(3,6)
        assert marked(N,W,7,3)[0]<=3
        n,A,R=context(rng,3,r);NN,E=glue(n,A,N,W,3);MM,F=glue(n,A,3,V,3)
        x=oracle(NN,E,r,r,R);y=oracle(MM,F,r,r,R)
        assert x==y,(W,A,R,r,x,y)
        stat['three_terminal_cycle_checks']+=1;stat['three_terminal_cycle_yes']+=x
    print(dict(sorted(stat.items())))
    print('strict unary pairs',len(cases),'majority signs',majority_example())

if __name__=='__main__':main()
