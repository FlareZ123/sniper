"""Exact rank-two Jaeger/greedoid classification through eight vertices."""
from itertools import combinations, combinations_with_replacement, permutations, product


def bits(s):
    while s:
        b=s&-s; s-=b; yield b


def tree_data(E,n):
    m=len(E); ts=[]
    for C in combinations(range(m),2):
        c=sum(1<<e for e in C); T=((1<<m)-1)^c
        par=list(range(n))
        def root(i):
            while par[i]!=i: i=par[i]
            return i
        for i,(u,v) in enumerate(E):
            if T>>i&1:par[root(u)]=root(v)
        if len({root(u) for u in range(n)})==1: ts.append((T,c))
    return ts


def ribbon_orders(E,n):
    adj=[[i for i,(u,v) in enumerate(E) if u==x or v==x] for x in range(n)]
    return adj,product(*[[(a[0],)+p for p in permutations(a[1:])] for a in adj])


def jaeger(E,rot,start,T):
    first={}; u,i=start
    for _ in range(2*len(E)):
        assert (u,i) not in first
        first[u,i]=len(first)
        if T>>i&1:u=E[i][0]+E[i][1]-u
        i=rot[u,i]
    assert (u,i)==start
    return all(first[u,i]<first[v,i] for i,(u,v) in enumerate(E) if not T>>i&1)


def compatible(E,n,T,U):
    par=list(range(n))
    def root(i):
        while par[i]!=i:i=par[i]
        return i
    for e,(a,b) in enumerate(E):
        if (T&U)>>e&1:par[root(a)]=root(b)
    reach=[0]*n
    for e,(a,b) in enumerate(E):
        if (T^U)>>e&1:
            if U>>e&1:a,b=b,a
            reach[root(a)] |= 1<<root(b)
    for k in range(n):
        for i in range(n):
            if reach[i]>>k&1:reach[i]|=reach[k]
    return all(not (reach[i]>>i&1) for i in range(n))


def good_singletons(B):
    assert B and all(b.bit_count()==2 for b in B)
    V=0
    for b in B:V|=b
    S=set(B);good=0
    for v in bits(V):
        if all((v&b) or any((v|u) in S for u in bits(b)) for b in B):good|=v
    return good


def greedoid(B):
    good=good_singletons(B)
    return bool(good and all(good&b for b in B))


def theta(lengths,dirs):
    E=[]; n=2
    for j,L in enumerate(lengths):
        path=[0]+list(range(n,n+L-1))+[1]; n+=L-1
        E.extend((u,v) if d==1 else (v,u) for u,v,d in zip(path,path[1:],dirs[j]))
    return E,n


def test(E,n):
    ts=tree_data(E,n); adj,orders=ribbon_orders(E,n)
    compat={tuple(sorted((T,U))):compatible(E,n,T,U) for (T,c),(U,d) in combinations(ts,2)}
    seen=set();stats=[0]*4
    for R in orders:
        rot={(v,e):r[(i+1)%len(r)] for v,r in enumerate(R) for i,e in enumerate(r)}
        for u,adj_u in enumerate(adj):
            for i in adj_u:
                J=[(T,c) for T,c in ts if jaeger(E,rot,(u,i),T)]
                b=tuple(c for T,c in J)
                if b in seen:continue
                seen.add(b)
                t=all(compat[tuple(sorted((T,U)))] for (T,c),(U,d) in combinations(J,2))
                g=greedoid(b);stats[2*t+g]+=1
                assert t==g,(E,R,(u,i),b)
    return stats


def add(a,b):return [x+y for x,y in zip(a,b)]


def check(lengths):
    count=0;stats=[0]*4
    for h in range(-min(lengths),min(lengths)+1,2):
        ds=[tuple(d for d in product((1,-1),repeat=L) if sum(d)==h) for L in lengths]
        for dirs in product(*ds):
            E,n=theta(lengths,dirs);count+=1
            stats=add(stats,test(E,n))
    print('THETA',lengths,'orientations',count,'family counts',stats,flush=True)
    return count,stats


def reverse(E,R,base,expected,bad,mid):
    n=len(R);ts=tree_data(E,n);rot={(v,e):r[(i+1)%len(r)] for v,r in enumerate(R) for i,e in enumerate(r)}
    B={c for T,c in ts if jaeger(E,rot,base,T)}
    mask=lambda x:sum(1<<i for i in x)
    assert len(ts)==28 and B=={mask(x) for x in expected}
    S=mask((0,1,2,3));F={0}|set(bits(S))|B
    assert all(any(x^v in F for v in bits(x)) for x in F if x)
    assert all(any(y|v in F for v in bits(x&~y)) for x in F for y in F if x.bit_count()>y.bit_count())
    T,U=[((1<<len(E))-1)^mask(x) for x in bad]
    assert mask(bad[0]) in B and mask(bad[1]) in B and not compatible(E,n,T,U)
    assert mask(mid[0])&T==mask(mid[0]) and mask(mid[1])&U==mask(mid[1])
    def vs(es):
        a=[0]*n
        for i in es:u,v=E[i];a[u]-=1;a[v]+=1
        return a
    assert vs(mid[0])==vs(mid[1]) and (mask(mid[0])&~U or mask(mid[1])&~T)
    print('PASS reverse witness',base,'28 trees, 8 exact bases, greedoid axioms and nonface midpoint')


if __name__=='__main__':
    total=0;st=[0]*4
    for n in range(4,9):
        for lengths in combinations_with_replacement(range(1,n+1),3):
            if sum(lengths)!=n+1 or len({l%2 for l in lengths})!=1 or lengths.count(1)>1:continue
            c,s=check(lengths);total+=c;st=add(st,s)
    count=0;stats=[0]*4
    cycles=[(0,1,2,3,0),(0,4,5,6,0)]
    signs=[d for d in product((1,-1),repeat=4) if sum(d)==0]
    for ds in product(signs,repeat=2):
        E=[(a,b) if d==1 else (b,a) for path,D in zip(cycles,ds) for a,b,d in zip(path,path[1:],D)];count+=1
        stats=add(stats,test(E,7))
    print('FIGURE8 4+4','orientations',count,'family counts',stats,flush=True)
    assert total+count==212 and add(st,stats)==[1360,0,0,1094]
    print('TOTAL',total+count,add(st,stats),flush=True)
    R=((0,2,4),(1,3,9),(0,1),(2,3),(4,5),(5,6),(6,7),(7,8),(8,9))
    E=[(2,0),(1,2),(3,0),(1,3),(4,0),(5,4),(6,5),(7,6),(7,8),(8,1)]
    reverse(E,R,(8,9),[(0,2),(0,3),(0,8),(1,2),(1,3),(1,8),(2,9),(3,9)],[(3,9),(1,8)],[(0,1),(2,3)])
    E=[(2,0),(1,2),(3,0),(1,3),(0,4),(4,5),(6,5),(7,6),(8,7),(1,8)]
    reverse(E,R,(4,5),[(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,5),(3,5)],[(0,4),(2,5)],[(2,3),(0,1)])
