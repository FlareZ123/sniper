"""Finite diagnostics for the weak-capped wiring/cell construction.
No external packages.  Not a proof of the asymptotic or convexity lemmas.
"""
from collections import defaultdict
from itertools import combinations, product
from random import Random
from math import isqrt


def weak(M):
    n, m = len(M), len(M[0]) if M else 0
    for a,b in combinations(range(n),2):
        switched = False
        for k in range(m):
            if M[a][k] and not M[b][k]: switched = True
            elif not M[a][k] and M[b][k] and switched: return False
    return True


def wiring(M):
    n, m = len(M), len(M[0]) if M else 0
    states=[tuple(reversed(range(n)))]; times=[]; ranks=[]
    p=list(states[0]); swaps=set()
    def move(target):
        nonlocal p
        for j,r in enumerate(target):
            k=p.index(r)
            while k>j:
                a,b=p[k-1],p[k]
                assert a>b and (b,a) not in swaps
                swaps.add((b,a)); p[k-1],p[k]=b,a; k-=1
                states.append(tuple(p))
        assert p==target
    for j in range(m):
        yes=[i for i in p if M[i][j]]
        no=[i for i in p if not M[i][j]]
        move(yes+no); times.append(len(states)-1); ranks.append(len(yes))
    move(list(range(n)))
    assert len(swaps)==n*(n-1)//2
    for j,(t,k) in enumerate(zip(times,ranks)):
        assert set(states[t][:k])=={i for i in range(n) if M[i][j]}
    return states,times,ranks


def cells(states,S):
    """One state for each open x-interval between full wiring swaps.
    A refined cell is (rank, consecutive interval of unchanged bounding pair).
    """
    n=len(states[0]); S=set(S); s=len(S)
    cur={}; cellinfo={}; edges=[]; at=[]; nextid=0
    members=defaultdict(set)
    for t,p in enumerate(states):
        q=[i for i in p if i in S]
        active=[]
        for k in range(s+1):
            lo=q[k-1] if k else -1
            hi=q[k] if k<s else n
            pair=(lo,hi)
            if k not in cur or cellinfo[cur[k]][0]!=pair:
                c=nextid; nextid+=1
                cellinfo[c]=(pair,t,k)
                if k in cur: edges.append((cur[k],c))
                cur[k]=c
            c=cur[k]; active.append(c)
        if t==0: edges.extend(zip(active,active[1:]))
        pos=0
        for i in p:
            if i in S: pos+=1
            else: members[active[pos]].add(i)
        at.append(active)
    assert len(cellinfo)<=s+1+3*s*(s-1)//2
    assert len(edges)==len(cellinfo)-1
    adj=defaultdict(list)
    for u,v in edges: adj[u].append(v);adj[v].append(u)
    assert max(map(len,adj.values()),default=0)<=3
    order=[]
    def dfs(v,prev):
        order.append(v)
        for w in adj[v]:
            if w!=prev: dfs(w,v)
    dfs(0,-1)
    assert len(set(order))==len(cellinfo)
    return at,cellinfo,members,order,edges


def point_cells(states,times,ranks,S,at):
    out=[]
    for t,k in zip(times,ranks):
        gap=sum(i in S for i in states[t][:k]);out.append(at[t][gap])
    return out


def status_test(M,S,states,times,ranks):
    n,m=len(M),len(M[0]);s=len(S)
    at,info,conf,order,edges=cells(states,S)
    pc=point_cells(states,times,ranks,S,at)
    # Evaluate side in an open interval where cell first exists.  No conflict
    # means this side is constant in the whole cell.
    pos=[{v:i for i,v in enumerate(p)} for p in states]
    label={}
    for c,((lo,hi),t,k) in info.items():
        p=pos[t]; lower=-1 if lo==-1 else p[lo];upper=n if hi==n else p[hi]
        for i in range(n):
            if i in conf[c]: label[i,c]=False
            else:
                assert p[i]<=lower or p[i]>=upper
                label[i,c]=(p[i]<=lower)
    for i in range(n):
        f=sum(i in conf[c] for c in info)
        changes=sum(label[i,u]!=label[i,v] for u,v in edges)
        if i not in S:
            assert f<=16*s+4, (s,f)
            assert changes<=3*f
        else:
            assert f==0 and changes<=s+1
    for j,c in enumerate(pc):
        for i in range(n):
            if i not in conf[c]: assert M[i][j]==label[i,c]
    # Every edge falls into exactly one of common-positive or residual.
    common={(i,j) for i in range(n) for j,c in enumerate(pc) if label[i,c]}
    residual={(i,j) for j,c in enumerate(pc) for i in conf[c] if M[i][j]}
    assert not common&residual
    assert common|residual=={(i,j) for i in range(n) for j in range(m) if M[i][j]}
    return pc,conf


def canonical_partition(M,S,states,times,ranks):
    """Actually construct the common-positive rectangle partition and the
    residual submatrix partitions by the all-sample transpose batching proof.
    Return bicliques with original row/column indices.
    """
    n,m=len(M),len(M[0]);s=len(S)
    at,info,conf,order,edges=cells(states,S)
    pc=point_cells(states,times,ranks,S,at)
    groups=defaultdict(list)
    for j,c in enumerate(pc): groups[c].append(j)
    cols=[j for c in order for j in groups[c]]
    nodes=defaultdict(set)
    def cover(l,r,a,b,i):
        if b<=l or r<=a:return
        if a<=l and r<=b: nodes[l,r].add(i);return
        mid=(l+r)//2;cover(l,mid,a,b,i);cover(mid,r,a,b,i)
    for i in range(n):
        start=None
        for k in range(m+1):
            positive=(k<m and i not in conf[pc[cols[k]]] and M[i][cols[k]])
            if positive and start is None:start=k
            if not positive and start is not None:cover(0,m,start,k,i);start=None
    out=[(tuple(sorted(A)),tuple(cols[l:r])) for (l,r),A in nodes.items()]
    for c,js in groups.items():
        rs=sorted(conf[c]);r=len(rs)
        if not r:continue
        batch=max(1,isqrt(r))
        for q in range(0,len(js),batch):
            J=js[q:q+batch]
            T=[[M[i][j] for i in rs] for j in J]
            ts,tt,tr=wiring(T)
            for A,B in canonical_partition(T,set(range(len(J))),ts,tt,tr):
                out.append((tuple(rs[b] for b in B),tuple(J[a] for a in A)))
    all_edges=set()
    for A,B in out:
        for e in product(A,B):
            assert M[e[0]][e[1]] and e not in all_edges
            all_edges.add(e)
    assert all_edges=={(i,j) for i in range(n) for j in range(m) if M[i][j]}
    return out


def backward_exact(M,states,times,ranks,s):
    n,m=len(M),len(M[0]);total=[0]*m;count=0
    for tup in combinations(range(n),s):
        pc,conf=status_test(M,set(tup),states,times,ranks)
        count+=1
        for j,c in enumerate(pc):total[j]+=len(conf[c])
    for x in total:assert x*(s+1)<=6*(n-s)*count


def random_matrix(n,m,rng):
    p=list(reversed(range(n)));states=[tuple(p)]
    while True:
        idx=[k for k in range(n-1) if p[k]>p[k+1]]
        if not idx:break
        k=rng.choice(idx);p[k],p[k+1]=p[k+1],p[k];states.append(tuple(p))
    M=[[0]*m for _ in range(n)]
    for j,t in enumerate(sorted(rng.randrange(len(states)) for _ in range(m))):
        for i in states[t][:rng.randrange(n+1)]:M[i][j]=1
    return M


def main():
    checked=0;cells_checked=0
    for bits in range(1<<16):
        M=[[bool(bits>>(4*i+j)&1) for j in range(4)] for i in range(4)]
        if not weak(M):continue
        st,ts,ks=wiring(M);checked+=1
        for s in (1,2,3,4):
            for S in combinations(range(4),s):
                status_test(M,set(S),st,ts,ks);cells_checked+=1
        canonical_partition(M,{0,2},st,ts,ks)
    rng=Random(5704042);random_checked=0
    for q in range(120):
        n=rng.randrange(5,31);m=rng.randrange(5,41);M=random_matrix(n,m,rng)
        assert weak(M)
        st,ts,ks=wiring(M)
        S=set(rng.sample(range(n),rng.randrange(1,n+1)))
        status_test(M,S,st,ts,ks);canonical_partition(M,S,st,ts,ks)
        random_checked+=1
    for q in range(25):
        n=rng.randrange(5,11);m=9;M=random_matrix(n,m,rng)
        st,ts,ks=wiring(M)
        for s in (1,2,3):backward_exact(M,st,ts,ks,s)
    print('PASS: weak 4x4 matrices',checked,'sampled cell systems',cells_checked,
          'random full partitions',random_checked,'backward-expectation samples',75)

if __name__=='__main__':main()
