#!/usr/bin/env python3
"""Exact finite diagnostics for the quadratic-lift Gray path construction."""
from collections import deque
from itertools import product


def gray(q, d):
    g = [()]
    for _ in range(d):
        g = [(i,) + w for i in range(q) for w in (g if i % 2 == 0 else g[::-1])]
    assert len(g) == q ** d == len(set(g))
    assert all(sum(abs(x-y) for x,y in zip(a,b)) == 1 for a,b in zip(g,g[1:]))
    return [w + (sum(x*x for x in w),) for w in g]


def parameters(q, d):
    mod = (2*q-1,)*d + (2*d*(q-1)**2+1,)
    U = gray(q,d)
    add = lambda x,y: tuple((a+b)%m for a,b,m in zip(x,y,mod))
    sub = lambda x,y: tuple((a-b)%m for a,b,m in zip(x,y,mod))
    W = [add(U[0],U[0])] + [add(a,b) for a,b in zip(U,U[1:])]
    assert len(set(W)) == len(U)
    return mod,U,W,add,sub


def check_offsets(q,d):
    mod,U,W,add,sub = parameters(q,d)
    where = {u:i for i,u in enumerate(U)}
    for j,w in enumerate(W):
        reps = {(i,where[b]) for i,a in enumerate(U) if (b:=sub(w,a)) in where}
        expect = {(0,0)} if j==0 else {(j-1,j),(j,j-1)}
        assert reps == expect, (q,d,j,reps,expect)
    return len(U)**2


def graph(q,d):
    mod,U,W,add,sub = parameters(q,d)
    H = list(product(*(range(m) for m in mod)))
    A = {(p,h):set() for p in range(3) for h in H}
    for h in H:
        for p,r,offsets in [(0,1,U),(1,2,U),(0,2,W)]:
            v=(p,h)
            for off in offsets:
                w=(r,add(h,off))
                A[v].add(w); A[w].add(v)
    n = 3*len(H)
    assert len(A)==n and all(len(neigh)==2*len(U) for neigh in A.values())
    seen={next(iter(A))}; todo=list(seen)
    while todo:
        for w in A[todo.pop()]-seen:
            seen.add(w);todo.append(w)
    assert len(seen)==n
    for v,neigh in A.items():
        link={w:A[w]&neigh for w in neigh}
        deg=sorted(map(len,link.values()))
        assert deg==[1,1]+[2]*(2*len(U)-2)
        seen={next(iter(neigh))}; todo=list(seen)
        while todo:
            for w in link[todo.pop()]-seen:
                seen.add(w);todo.append(w)
        assert seen==neigh,(q,d,v)
    return n,n*len(U)


def main():
    pairs=sum(check_offsets(q,d) for q in range(3,8) for d in range(1,4))
    pairs+=check_offsets(5,4)
    print('ordered candidate sum pairs checked:',pairs)
    for q,d in [(3,1),(4,1),(3,2),(4,2),(3,3)]:
        print(q,d,graph(q,d))

if __name__ == '__main__':
    main()
