#!/usr/bin/env python3
"""Exact diagnostics for the pseudoforest width-two order-polynomial lemma.
No external dependencies. This is finite evidence for the analytic proof,
not an exhaustive verification of its unbounded claim.
"""
from itertools import combinations_with_replacement, product
from math import comb, factorial
from fractions import Fraction


def h_board(m, n, edges):
    # Count increasing sets of cells by last cell. Recompute the DP
    # independently of the source gamma recurrence.
    edges = sorted(edges)
    rows = {}
    for i, j in edges:
        p = [0, 1]
        for (u, v), q in rows.items():
            if u < i and v < j:
                p += [0] * max(0, len(q) + 1 - len(p))
                for k, x in enumerate(q):
                    p[k + 1] += x
        rows[i, j] = p
    h = [1] + [0] * min(m, n)
    for p in rows.values():
        for k, x in enumerate(p):
            h[k] += x
    return h


def poly_mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out


def omega_scaled(d, h, shift=0):
    # d! Omega(P;t+shift), including the exact sign of every coefficient.
    out = [0] * (d+1)
    for j, hj in enumerate(h):
        if not hj:
            continue
        p = [hj]
        for k in range(d):
            p = poly_mul(p, [shift+d-1-j-k, 1])
        out = [a+b for a,b in zip(out,p)]
    return out


def graph_stats(m, n, edges):
    d = m+n
    adj = [set() for _ in range(d)]
    for i,j in edges:
        adj[i].add(m+j)
        adj[m+j].add(i)
    seen=set(); comps=[]
    for v in range(d):
        if v in seen:
            continue
        todo=[v]; seen.add(v); vs=[]
        while todo:
            u=todo.pop(); vs.append(u)
            for z in adj[u]-seen:
                todo.append(z); seen.add(z)
        comps.append((len(vs),sum(len(adj[u]) for u in vs)//2))
    return adj, comps


def check_board(m, n, edges):
    d = m+n
    adj, comps = graph_stats(m,n,edges)
    if max(map(len,adj),default=0)>4 or any(e>v for v,e in comps):
        return None
    h = h_board(m,n,edges)+[0]*max(0,d-min(m,n))
    assert min(omega_scaled(d,h))>=0
    if len(edges)==d:
        assert all(e==v for v,e in comps)
        c=len(comps)
        crossings=sum(i<k and l<j for i,j in edges for k,l in edges)
        assert crossings==c
        D=sum(2<=len(s)<=3 for s in adj)
        assert h[2]==comb(d-2,2)+D-c-3
        assert (d-3)*h[2]-3*h[3]>=comb(d-2,2)
        a=[Fraction(h[j],comb(d-1,j)) for j in range(d)]
        assert all(a[j]>=a[j+1] for j in range(1,d-1))
        assert sum((-1)**j*x for j,x in enumerate(a))>=0
        return True
    return False


def board_census(max_chain=5):
    count=cyclic=0
    for m in range(1,max_chain+1):
        for n in range(1,max_chain+1):
            seq=list(combinations_with_replacement(range(n+1),m))
            for lo in seq:
                for hi in seq:
                    if any(l>u for l,u in zip(lo,hi)):
                        continue
                    edges={(i,j) for i in range(m) for j in range(lo[i],hi[i])}
                    result=check_board(m,n,edges)
                    if result is not None:
                        count+=1; cyclic+=result
    print(f'width-two boards passing: {count}; e=d pseudoforests: {cyclic}')


def source_board(word):
    # Def. 2.2 uses arrows from smaller elements to larger in the poset.
    r=len(word)+1; d=2*r+2
    up=[set() for _ in range(d)]
    for x,y in [(1,0),(2,0),(3,1),(3,2)]:
        up[x].add(y)
    for n,c in enumerate(word,1):
        up[2*n+3].update([2*n+1,2*n+2])
        turn=(n==1 and c=='L') or (n>1 and word[n-2]!=c)
        up[2*n+2].add(2*n-1 if turn else 2*n)
    for x in range(d):
        up[x] |= set().union(*(up[y] for y in up[x])) if up[x] else set()
    # Construct two chains from top downward. Each new upper (even vertex)
    # is assigned to the chain containing its one upper neighbor.
    A=[1]; B=[2]
    for n in range(1,r):
        new=2*n+2; old=2*n+1
        if A[-1] in up[new]:
            A.append(new); B.append(old)
        else:
            assert B[-1] in up[new]
            B.append(new); A.append(old)
    # Reverse both to ascending chain indices for the h DP.
    A=A[::-1]; B=B[::-1]
    edges={(i,j) for i,a in enumerate(A) for j,b in enumerate(B) if b not in up[a] and a not in up[b]}
    return edges


def runs(word):
    out=[]; start=0
    for j in range(1,len(word)+1):
        if j==len(word) or word[j]!=word[start]:
            out.append((start,j)) # ranks start..j inclusive
            start=j
    return out


def h_piece(word, l, u):
    # Half-open rank slice l..u-1 in source (top to bottom) rank numbering.
    if u<=l:
        return [1], True
    piece=word[l:u-1]
    r=u-l
    edges=source_board(piece)
    h=h_board(r,r,edges)
    adj,cs=graph_stats(r,r,edges)
    return h, max(map(len,adj),default=0)<=4 and all(e<=v for v,e in cs)


def pad(p,n):
    return p+[0]*(n-len(p))


def split_check(word,k,a,b):
    r=len(word)+1
    split=word[:k]+''.join('R' if c=='L' else 'L' for c in word[k:])
    hw=h_board(r,r,source_board(word)); hs=h_board(r,r,source_board(split))
    delta=[0]*(r+1); all_good=True
    for i in range(a,k):
        for j in range(k+1,b+1):
            h1,g1=h_piece(word,0,i)
            h2,g2=h_piece(word,i+1,j)
            h3,g3=h_piece(word,j+1,r)
            all_good &= g1 and g2 and g3
            p=[0]+poly_mul(poly_mul(h1,h2),h3)
            delta=[x+y for x,y in zip(delta,pad(p,r+1))]
    assert [x-y for x,y in zip(hw,hs)]==delta, (word,k,hw,hs,delta)
    if all_good:
        assert min(omega_scaled(2*r+2,delta,shift=1))>=0
    return all_good


def snake_census(max_len=11):
    words=certified=all_small=0
    for ell in range(1,max_len+1):
        for tail in product('LR',repeat=ell-1):
            w='L'+''.join(tail)
            excess=sum(w[j]==w[j-1] for j in range(1,ell))
            if excess>3:
                continue
            words+=1
            r=ell+1
            assert min(omega_scaled(2*r+2,h_board(r,r,source_board(w)),shift=1))>0
            if not excess:
                continue
            choices=[]
            for a,b in runs(w):
                for k in range(a+1,b):
                    choices.append(split_check(w,k,a,b))
            assert any(choices),w
            certified+=1
            if excess<=2:
                assert all(choices),w
                all_small+=len(choices)
    print(f'snake words tested: {words}; nonregular with certified split: {certified}; all low-excess splits: {all_small}')

if __name__=='__main__':
    board_census()
    snake_census()
