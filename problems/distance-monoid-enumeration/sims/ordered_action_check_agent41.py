#!/usr/bin/env python3
"""Exact diagnostics for ordered-action contraction (standard library)."""
from collections import Counter
from functools import lru_cache
from itertools import product
import sys
from clone_action_check_agent41 import laws, powers, terminal


def contract(a,b):
    n=len(a)-1; r=b+1
    if r>n or any(a[x][y]>b for x in range(b+1) for y in range(b+1)):
        return None
    if any(a[b][a[x][y]]!=a[x][y] for x in range(r,n+1) for y in range(x,n+1)):
        return None
    lower=tuple(tuple(row[:b+1]) for row in a[:b+1])
    fixed=[x for x in range(r,n+1) if a[b][x]==x]
    ix={x:i+1 for i,x in enumerate(fixed)}
    core=[[0]*(len(fixed)+1) for _ in range(len(fixed)+1)]
    for i in range(len(fixed)+1):core[0][i]=core[i][0]=i
    for x in fixed:
        for y in fixed:core[ix[x]][ix[y]]=ix[a[x][y]]
    blocks=[]; start=r
    for v in fixed:
        action=tuple(tuple(a[p][x]-start for x in range(start,v+1)) for p in range(b+1))
        blocks.append(action)
        start=v+1
    return lower,tuple(map(tuple,core)),tuple(blocks)


def inflate(lower,core,blocks):
    b=len(lower)-1; m=len(core)-1
    assert len(blocks)==m
    start=[0]; fixed=[0]; owner=[0]*(b+1)
    for i,block in enumerate(blocks,1):
        start.append(len(owner)); owner.extend([i]*len(block[0])); fixed.append(len(owner)-1)
    n=len(owner)-1
    a=[[0]*(n+1) for _ in range(n+1)]
    for x in range(n+1):a[0][x]=a[x][0]=x
    for x in range(1,n+1):
        for y in range(x,n+1):
            if y<=b:v=lower[x][y]
            elif x<=b:v=start[owner[y]]+blocks[owner[y]-1][x][y-start[owner[y]]]
            else:v=fixed[core[owner[x]][owner[y]]]
            a[x][y]=a[y][x]=v
    return tuple(map(tuple,a))


def isotone_maps(t):
    def go(x,last,arr):
        if x==t:
            yield tuple(arr+[t]); return
        for y in range(max(x,last),t+1):yield from go(x+1,y,arr+[y])
    return list(go(0,0,[]))


@lru_cache(None)
def actions(p,t):
    b=len(p)-1
    if b==0:return int(t==0)
    maps=isotone_maps(t)
    identity=tuple(range(t+1)); top=(t,)*(t+1)
    def build(fs):
        j=len(fs)
        if j==b:
            a=fs+[top]
            return int(all(tuple(a[i][a[h][x]] for x in range(t+1))==a[p[i][h]]
                           for i in range(b+1) for h in range(b+1)))
        return sum(build(fs+[f]) for f in maps if all(u<=v for u,v in zip(fs[-1],f)))
    return build([identity])


def cap(b):return tuple(tuple(min(b,i+j) for j in range(b+1)) for i in range(b+1))

def ordinal(p,q):
    b=len(p)-1; c=len(q)-1
    def add(i,j):
        if i<=b and j<=b:return p[i][j]
        if i>b and j>b:return b+q[i-b][j-b]
        return max(i,j)
    return tuple(tuple(add(i,j) for j in range(b+c+1)) for i in range(b+c+1))


def mul(a,b,N):return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(N+1)]

def power(a,h,N):
    z=[1]+[0]*N
    for _ in range(h):z=mul(z,a,N)
    return z

def tree_series(b,N):
    w=[1]+[0]*N
    for _ in range(b):
        v=[1]+[0]*N
        for i in range(1,N+1):v[i]=sum(w[j]*v[i-1-j] for j in range(i))
        w=v
    return w

def complexity(a):
    # All positive essential multisets, with least fixed in advance.
    n=len(a)-1; best=1
    for least in range(1,n+1):
        reachable={0}
        for length in range(1,n+1):
            reachable={a[x][y] for x in reachable for y in range(least,n+1)}
            if any(a[x][least]>x for x in reachable):best=max(best,length+1)
    return best


def action_depth(block):
    b=len(block)-1; t=len(block[0])-1; best=0
    for least in range(1,b+1):
        states=set(range(t+1))
        for length in range(1,min(b,t)+1):
            if any(block[least][x]>x for x in states):best=max(best,length)
            states={block[p][x] for x in states for p in range(least,b+1)}
    return best


def check(N):
    total=eligible=nonid=first=0; base=Counter(); seen=Counter(); low={}; tested=0; indecomp=0
    for n in range(1,N+1):
        for a in laws(n):
            total+=1
            ac=complexity(a)
            k=terminal(a)
            if k is not None:base[n,k]+=1
            for b in range(n):
                d=contract(a,b)
                if d is None:continue
                p,c,blocks=d
                assert inflate(p,c,blocks)==a
                cc=complexity(c)
                pred=max(cc, complexity(p) if b else 0,
                         2 if any(len(block[0])>1 for block in blocks) else 1,
                         1+max(map(action_depth,blocks)))
                assert ac==pred,(a,b,ac,pred)
                eligible+=1
                if any(p[i][i]!=i for i in range(b+1)):nonid+=1
                if len(blocks[0][0])>1:first+=1
                low[p]=b
                k=terminal(c)
                if k is None:continue
                seen[n,p,k]+=1
                assert len(powers(a,b+1))==k and powers(a,b+1)[-1]==n
                if b+1<=k:assert ac==k
                # The ordinal-cut condition depends only on the prefix and acts.
                is_indec=not any(a[i][i]==i and all(a[x][y]==y for x in range(1,i+1) for y in range(i+1,n+1))
                                 for i in range(1,n))
                action_indec=not any(p[i][i]==i and all(p[x][y]==y for x in range(1,i+1) for y in range(i+1,b+1))
                                     and all(block[x]==tuple(range(len(block[0])))
                                             for block in blocks for x in range(1,i+1))
                                     for i in range(1,b+1))
                assert is_indec==action_indec
                indecomp+=is_indec
    for n in range(3,N+1):
        for p,b in low.items():
            if n-b<3:continue
            W=[actions(p,t) for t in range(n-b-2)]
            for k in range(3,n-b+1):
                expect=sum(base[m,k]*power(W,m,n-b-m)[n-b-m] for m in range(k,n-b+1))
                assert seen[n,p,k]==expect,(n,p,k,seen[n,p,k],expect)
                if k>=4 and 2*k>n+1:assert seen[n,p,k-1]>seen[n,p,k]
                tested+=1
    for b in range(1,5):
        assert [actions(cap(b),t) for t in range(5)]==tree_series(b,4)
    for b,c in product(range(1,3),repeat=2):
        p,q=cap(b),cap(c); W=[actions(p,t) for t in range(5)]; V=[actions(q,t) for t in range(5)]
        expected=[sum(V[j]*power(W,j+1,i-j)[i-j] for j in range(i+1)) for i in range(5)]
        assert expected==[actions(ordinal(p,q),t) for t in range(5)]
    print(f'PASS n<={N}: {total} laws, {eligible} exact contraction round trips, '
          f'{nonid} nonidempotent prefixes, {first} nontrivial first fibers, '
          f'{sum(seen.values())} terminal-core laws; {tested} formula comparisons; '
          f'{indecomp} ordinal-indecomposable terminal-core laws; '
          'bounded-tree and ordinal-composition series checks.')

if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 7)
