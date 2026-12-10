"""Exact diagnostics for unrestricted-core-constant-agent24.md.
Stdlib only. The diagnostics illustrate the proved algebra and local reductions;
they do not replace the universal electrical or stability arguments.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from heapq import heappop, heappush
from random import Random


def f(x): return 2*x*(1-x)


def conn(n, edges):
    seen={0}
    while True:
        nxt=seen|{v for u,v in edges if u in seen}|{u for u,v in edges if v in seen}
        if nxt==seen:return len(seen)==n
        seen=nxt


def solve(A,b):
    a=[list(map(Q,row))+[Q(x)] for row,x in zip(A,b)]
    for i in range(len(a)):
        j=next(j for j in range(i,len(a)) if a[j][i]);a[i],a[j]=a[j],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(len(a)):
            if j==i:continue
            v=a[j][i]
            if v:a[j]=[x-v*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]


def energy(n,edges,d,eta,target=None):
    # Contract all zero-resistance edges. Conservation determines their energy-free flow.
    parent=list(range(n))
    def root(i):
        while i!=parent[i]:i=parent[i]
        return i
    re=[]
    for u,v in edges:
        r=1-Q(1,d[u])-Q(1,d[v])
        if target in (u,v):r+=Q(1,d[target])
        assert r>=0
        if not r:parent[root(u)]=root(v)
        else:re.append((u,v,r))
    ids={x:i for i,x in enumerate(sorted(set(root(j) for j in range(n))))}
    c=[ids[root(i)] for i in range(n)];N=len(ids)
    rhs=[Q(0)]*N
    for i,x in enumerate(eta):rhs[c[i]]+=x
    assert sum(rhs)==0
    if N==1:return Q(0)
    A=[[Q(0)]*N for _ in range(N)]
    for u,v,r in re:
        u,v=c[u],c[v]
        if u==v:continue
        A[u][u]+=1/r;A[v][v]+=1/r;A[u][v]-=1/r;A[v][u]-=1/r
    sol=solve([row[:-1] for row in A[:-1]],rhs[:-1])+[Q(0)]
    assert all(sum(a*x for a,x in zip(row,sol))==y for row,y in zip(A,rhs))
    return sum(a*x for a,x in zip(rhs,sol))


def deg(n,edges,ports=()):
    d=[ports.count(v) for v in range(n)]
    for u,v in edges:d[u]+=1;d[v]+=1
    return d


def local(n,edges,ports,x,pi=None):
    d=deg(n,edges,ports)
    if pi is None:pi=[Q(0)]*n
    eta=list(pi)
    for z,a in zip(ports,x):eta[z]+=a
    assert sum(eta)==1
    ans=Q(n,2)+sum((1-pi[v])**2/d[v] for v in range(n))-sum(a*a for a in x)
    for v in range(n):
        q=list(eta);q[v]-=1
        ans-=d[v]*(energy(n,edges,d,q,v)-energy(n,edges,d,q))
    return ans


def cases():
    # All small labeled graphs through four vertices, plus selected five/six-vertex graphs.
    for n in (3,4):
        all_edges=list(combinations(range(n),2))
        for mask in range(1<<len(all_edges)):
            E=[e for j,e in enumerate(all_edges) if mask>>j&1]
            if min(deg(n,E))>=2 and conn(n,E) and all(conn(n,E[:i]+E[i+1:]) for i in range(len(E))):
                yield n,E
    for n in (5,6):
        cycle=[(i,(i+1)%n) for i in range(n)]
        yield n,cycle
        yield n,cycle+[(0,2)]
        yield n,list(combinations(range(n),2))


def port_jensen():
    cnt=0;gap=None;smallgap=None
    for n,E in cases():
        for t in (2,3,4):
            for ports in combinations_with_replacement(range(n),t):
                # For larger graphs sample a deterministic subfamily to keep runtime small.
                if n>4 and sum((i+1)*v for i,v in enumerate(ports))%7:continue
                point={v:local(n,E,ports,[Q(int(i==ports.index(v))) for i in range(t)]) for v in set(ports)}
                for z in point:
                    assert point[z]+Q(t-2,6)>=Q(1,108)
                mixes=[[Q(1,t)]*t,[Q(i+1,t*(t+1)//2) for i in range(t)],
                       [Q(1,3),Q(2,3)]+[Q(0)]*(t-2)]
                for x in mixes:
                    F=local(n,E,ports,x);J=1-sum(a*a for a in x)
                    d=F-sum(xi*point[z] for xi,z in zip(x,ports))-J
                    assert d>=0
                    gap=d if gap is None else min(gap,d)
                    if t<=3:
                        diff=F-(Q(-1,2)+Q(1,t)+J)
                        assert diff>=Q(1,108)
                        smallgap=diff if smallgap is None else min(smallgap,diff)
                    cnt+=1
    # Rooted star comparison genuinely fails with many ports, even for one cycle.
    t=300;ports=tuple([0]*100+[1]*100+[2]*100)
    F=local(3,[(0,1),(1,2),(2,0)],ports,[Q(1)]+[Q(0)]*(t-1))
    diff=F-(Q(-1,2)+Q(1,t));assert diff<0
    return cnt,gap,smallgap,diff


def full_local_reduction():
    cnt=0
    for n,E,ports in [(3,[(0,1),(1,2),(2,0)],(0,0)),
                      (3,[(0,1),(1,2),(2,0)],(0,1,2)),
                      (4,[(0,1),(1,2),(2,3),(3,0)],(0,2)),
                      (4,[(0,1),(1,2),(2,3),(3,0),(0,2)],(1,1,3)),
                      (5,[(0,1),(1,2),(2,3),(3,4),(4,0)],(0,3,3,4))]:
        G=list(E);N=n;side=[]
        for j,z in enumerate(ports):
            prev=z;L=1+j%2
            for _ in range(L):G.append((prev,N));prev=N;N+=1
            G.extend([(prev,N),(N,N+1),(N+1,prev)]);N+=2
            side.append(L+3)
        m=len(G);d=deg(N,G);pi=[Q(x,2*m) for x in d]
        F=Q(n,2)
        for v in range(n):
            eta=list(pi);eta[v]-=1
            F-=d[v]*(energy(N,G,d,eta,v)-energy(N,G,d,eta))-eta[v]**2/d[v]
        x=[Q(2*a-1,2*m) for a in side]
        assert F==local(n,E,ports,x,pi[:n])
        cnt+=1
    return cnt


def transfer():
    cnt=0
    for m in range(8,201):
        for a in range((m-2)//2+1):
            for c in range(a//2+1):
                lhs=2*(a-c)*(m-a-c-2)
                assert 8*lhs>=a*m
                cnt+=1
    return cnt


def qexact(l):
    b=1<<(l.bit_length()-1);r=l-b;z=Q(0)
    for h in range(b.bit_length()-1):
        b0=b>>h;t=Q(r%b0,b0);z+=t*(1-t)/4**h
    return (2*(1+3*Q(r,b))-z)/Q(l,b)**2


def binary_moments():
    cnt=0
    for l in range(1,1025):
        b=1<<(l.bit_length()-1);r=l-b;h=[1]*l;s1=s2=0
        while len(h)>1:
            x=heappop(h)+heappop(h);s1+=x;s2+=x*x;heappush(h,x)
        assert s1==l*(b.bit_length()-1)+2*r
        assert s2==l*l*qexact(l)-2*l
        cnt+=1
    return cnt


def path_identity():
    rng=Random(24);cnt=0
    for k in range(3,40):
        for _ in range(4):
            # Grow a full binary tree, occasionally merging more than two groups.
            groups=[(i,{i}) for i in range(k)];edges=[];N=k
            while len(groups)>1:
                r=len(groups) if len(groups)<=3 else rng.randint(2,min(4,len(groups)-1))
                # A nonroot r-ary merge produces global degree r+1. Root uses all groups.
                for j in range(r):
                    v,_=groups[j];edges.append((v,N))
                if r==len(groups):groups=[(N,set(range(k)))];N+=1;break
                leaves=set().union(*(s for _,s in groups[:r]));groups=groups[r:]+[(N,leaves)];N+=1
            # If root has degree 2, suppress it; identity in fact also holds with degree 2.
            adj=[[] for _ in range(N)]
            for u,v in edges:adj[u].append(v);adj[v].append(u)
            def side(u,v):
                seen={u};todo=[v];s=0
                while todo:
                    z=todo.pop()
                    if z in seen:continue
                    seen.add(z);s+=int(z<k);todo.extend(adj[z])
                return Q(s,k)
            J=sum(1-sum(side(u,v)**2 for v in adj[u]) for u in range(k,N))
            rhs=1-Q(1,k)+sum(f(side(u,v)) for u,v in edges if min(u,v)>=k)
            assert J==rhs
            cnt+=1
    return cnt


if __name__=='__main__':
    cnt,gap,smallgap,star=port_jensen()
    print('port Jensen mixtures:',cnt,'min Jensen remainder:',gap,'min two/three-port star improvement:',smallgap,flush=True)
    print('large-port triangle rooted star counterexample gap:',star,flush=True)
    print('full electrical vs local component identities:',full_local_reduction(),flush=True)
    print('integer transfer inequalities:',transfer(),flush=True)
    print('exact full binary moment identities:',binary_moments(),flush=True)
    print('leaf-pair path identities:',path_identity(),flush=True)
