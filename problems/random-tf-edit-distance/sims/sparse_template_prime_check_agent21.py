#!/usr/bin/env python3
"""Independent exact colored double-cover search for prime cyclic TF templates.

No third-party packages. Individualize one vertex and all possible images in
its current color cell, with simultaneous exact equitable refinement on both
copies. Every automorphism appears on exactly one leaf.
"""
from collections import Counter, defaultdict


def template(p, r, sets, classes, dense=False):
    n = p*r
    adj = [set() for _ in range(2*n)]
    for i in range(r):
        for j in range(i+1, r):
            S = set(sets.get((i, j), ()))
            if dense:
                S = set(range(p)) - S
            for x in range(p):
                for y in range(p):
                    if (x+y) % p in S:
                        a,b = i*p+x,j*p+y
                        adj[a].add(n+b); adj[n+b].add(a)
                        adj[b].add(n+a); adj[n+a].add(b)
    color = [side*(max(classes)+1)+classes[i//p]
             for side in range(2) for i in range(n)]
    return adj,color


def automorphisms(adj, initial, stop=None):
    N=len(adj)
    out=[]
    nodes=0
    def refine(a,b):
        while True:
            ca=Counter(a); cb=Counter(b)
            if ca!=cb: return None
            keys={}
            z=[]
            for col in (a,b):
                nxt=[]
                for v in range(N):
                    key=(col[v], tuple(sorted(col[w] for w in adj[v])))
                    nxt.append(keys.setdefault(key,len(keys)))
                z.append(nxt)
            a,b=z
            if len(keys)==len(ca):
                return (a,b) if Counter(a)==Counter(b) else None
    def dfs(a,b):
        nonlocal nodes
        if stop is not None and len(out)>=stop: return
        nodes+=1
        z=refine(a,b)
        if z is None: return
        a,b=z
        A=defaultdict(list); B=defaultdict(list)
        for i,k in enumerate(a): A[k].append(i)
        for i,k in enumerate(b): B[k].append(i)
        if len(A)==N:
            f=tuple(B[k][0] for k in a)
            assert all({f[w] for w in adj[v]}==adj[f[v]] for v in range(N))
            out.append(f); return
        k=min((k for k in A if len(A[k])>1),key=lambda k:(len(A[k]),k))
        v=A[k][0]; new=max(A)+1
        for w in B[k]:
            aa=a.copy(); bb=b.copy(); aa[v]=new; bb[w]=new
            dfs(aa,bb)
    dfs(initial.copy(),initial.copy())
    return out,nodes


def expected(p,r):
    n=p*r
    return {tuple(side*n+i*p+(x+(a if side==0 else -a))%p
                  for side in range(2) for i in range(r) for x in range(p))
            for a in range(p)}


def check(p,r,sets,classes,label,dense=False):
    adj,col=template(p,r,sets,classes,dense)
    perms,nodes=automorphisms(adj,col)
    assert set(perms)==expected(p,r),(p,label,dense,len(perms))
    print(f'p={p:2d} {label:24s} dense={int(dense)}: {len(perms):2d} automorphisms, {nodes} search nodes')


def main():
    for p in (3,5):
        diamond={(0,1):{0},(0,2):{0},(0,3):{0},(1,2):{0},(1,3):{1}}
        weighted=dict(diamond); weighted[(0,2)]={1,p-1}
        for dense in (False,True):
            check(p,4,diamond,[1,0,2,0],'marked diamond',dense)
            check(p,4,weighted,[0,0,0,0],'intrinsic weighted diamond',dense)
    for p in (7,11,13):
        weighted={(0,1):{0},(0,2):{0,1},(1,2):{0,1,3}}
        for dense in (False,True):
            check(p,3,weighted,[0,0,0],'weighted triangle',dense)
            if p>=11:
                small={(0,1):{0},(0,2):{0},(1,2):{0,1,3}}
                check(p,3,small,[0,1,0],'marked triangle',dense)
    # The unweighted F_7 noncentral triple has extra affine multipliers.
    for S in ({0,1,3},{0,1,5}):
        sets={(0,1):{0},(0,2):{0},(1,2):S}
        adj,col=template(7,3,sets,[0,1,2]); f,nodes=automorphisms(adj,col,stop=8)
        assert len(f)>7
        print('p= 7 two matchings plus noncentral triple: >7 automorphisms')


if __name__=='__main__': main()
