#!/usr/bin/env python3
"""Exact rank-profile search and independent Lean bitvector generator, A15."""
import sys
from collections import Counter


def params(n):
    b = [0,n]+[min(n-k+1,6) for k in range(2,n-2)]+[4,4,1]
    T = n*(n+1)//2
    slack = T-1-sum(b)
    return b,T,slack,(6+slack-1)//2


def cd(a,b):
    return max(0,(a+b-1)//b)


def census(n):
    b,T,slack,cap = params(n)
    before,after = Counter(),Counter()
    nodes = leaves = 0
    for M in range(2,cap+1):
        for mask in range(1,1<<(n-3)):
            if mask & (mask<<1):
                continue
            C = {i+2 for i in range(n-3) if mask>>i&1}
            r = [1]+[1 if i in C else 0 for i in range(1,n)]+[1]
            inds = [i for i in range(1,n) if r[i]==0]
            inds.sort(key=lambda i:(i not in (1,n-1),min(abs(i-c) for c in C)))
            def cross(i,j):
                return any(min(i,j)<c<max(i,j) for c in C)
            def rec(j,w,mmax):
                nonlocal nodes,leaves
                nodes += 1
                if j==len(inds):
                    leaves += 1
                    if mmax!=M:
                        return
                    for l in range(1,n-1):
                        for h in range(l+2,n):
                            if not cross(l,h):
                                continue
                            k=h-l
                            w[k]=max(w[k],r[l]*r[h]+max(1,
                                cd(n-k+1-r[l]*r[l+1],M),
                                cd(n-k+1-r[h-1]*r[h],M)))
                    if sum(w)>=T:
                        return
                    before[M]+=1
                    if n==11:
                        assert len(C)==1 and next(iter(C)) in (2,9)
                        assert sum(x>2 for x in r)==1
                    for c in C:
                        a,z=r[c-1],r[c+1]
                        for q in range(1,M+1):
                            N=sum(r[i]<=q for i in range(1,n))
                            w[2]=max(w[2],a*z+cd(N-min(a,z),q))
                    if sum(w)<T:
                        after[M]+=1
                    return
                i=inds[j]
                for q in range(2,M+1):
                    v=w.copy();r[i]=q
                    for k in (i,n-i):
                        if k>=2:
                            v[k]=max(v[k],q+1)
                    for h in inds[:j]:
                        if cross(i,h):
                            v[abs(i-h)]=max(v[abs(i-h)],q*r[h]+1)
                    if sum(v)<T:
                        rec(j+1,v,max(mmax,q))
                r[i]=0
            rec(0,b.copy(),1)
    print(n, 'baseline',sum(b),'slack',slack,'nodes',nodes,'leaves',leaves,
          'before threshold',dict(before),'survivors',dict(after))
    assert not after
    if n==11:
        assert before=={3:16,4:14}


def lean_theorem(n):
    b,T,S,M=params(n)
    rs=[f'r{i}' for i in range(1,n)]
    ws=[f'w{i}' for i in range(2,n)]
    h=[]
    add=h.append
    for i in range(1,n):
        add(f'1 ≤ r{i}');add(f'r{i} ≤ {M}')
    add('2 ≤ r1');add(f'2 ≤ r{n-1}')
    for i in range(1,n-1):
        add(f'(r{i} ≠ 1 ∨ r{i+1} ≠ 1)')
    add('('+' ∨ '.join(f'r{i} = 1' for i in range(2,n-1))+')')
    for k in range(2,n):
        add(f'{b[k]} ≤ w{k}');add(f'w{k} ≤ {b[k]+S}')
        add(f'r{k} + 1 ≤ w{k}');add(f'r{n-k} + 1 ≤ w{k}')
    add(' + '.join(ws)+f' ≤ {T-1-n-1}')
    for l in range(1,n-1):
        for z in range(l+2,n):
            c=' ∨ '.join(f'r{i} = 1' for i in range(l+1,z))
            p=f'r{l} * r{z}';k=z-l
            add(f'(({c}) → {p} + 1 ≤ w{k})')
            add(f'(({c}) → m * {p} + {n-k+1} ≤ m * w{k} + r{l} * r{l+1})')
            add(f'(({c}) → m * {p} + {n-k+1} ≤ m * w{k} + r{z-1} * r{z})')
    add('2 ≤ m');add(f'm ≤ {M}')
    for i in range(1,n):
        add(f'r{i} ≤ m')
    add('('+' ∨ '.join(f'r{i} = m' for i in range(1,n))+')')
    for c in range(2,n-1):
        p=f'r{c-1} * r{c+1}'
        for q in range(1,M+1):
            add(f'(r{c} = 1 → {q} * {p} + N{q} ≤ {q} * w2 + r{c-1})')
            add(f'(r{c} = 1 → {q} * {p} + N{q} ≤ {q} * w2 + r{c+1})')
    return '\n'.join([f'theorem cutoff{n}_rank_one_arithmetic ({" ".join(rs+ws+["m"])} : BitVec 8) :',
        *[f'  let N{q} : BitVec 8 := '+' + '.join(f'(if r{i} ≤ {q} then 1 else 0)' for i in range(1,n))+';' for q in range(1,M+1)],
        '  ¬ (','    '+' ∧\n    '.join(h)+') := by',
        '  bv_decide (config := { timeout := 120 })',f'#print axioms cutoff{n}_rank_one_arithmetic'])


if __name__=='__main__':
    if sys.argv[1:]==['--lean']:
        print('import Std.Tactic.BVDecide\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000')
        print(lean_theorem(10));print(lean_theorem(11))
    else:
        census(10);census(11)
