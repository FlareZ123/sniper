#!/usr/bin/env python3
"""Exact reduced automaton certificates. No floating-point arithmetic.
Usage: python powered_catalan_quotient_agent19.py 6 111 1
       python powered_catalan_quotient_agent19.py 9 100
For K=6 repeat the first command for eval=1,...,7.
"""
from collections import Counter, deque
from powered_catalan_agent19 import runword, inversion, degree_bound
import sys

def reduce_automaton(A, mask):
    edges, final = A
    n = len(edges)
    suc = [{j for j,w in d if j != i} for i,d in enumerate(edges)]
    indeg = [0]*n
    for s in suc:
        for j in s: indeg[j] += 1
    queue = deque(i for i,d in enumerate(indeg) if not d)
    order = []
    while queue:
        i = queue.popleft()
        order.append(i)
        for j in suc[i]:
            indeg[j] -= 1
            if indeg[j] == 0: queue.append(j)
    assert len(order) == n
    classes, ed, fin, r = {}, [], [], [-1]*n
    for i in reversed(order):
        es, ls = Counter(), Counter()
        for (j,w),m in edges[i].items():
            w = tuple(a*b for a,b in zip(w,mask))
            if i == j: ls[w] += m
            else: es[r[j],w] += m
        sig = (final[i],tuple(sorted(ls.items())),tuple(sorted(es.items())))
        if sig not in classes:
            j = len(ed)
            classes[sig] = j
            d = es.copy()
            d.update({(j,w):m for w,m in ls.items()})
            ed.append(d)
            fin.append(final[i])
        r[i] = classes[sig]
    order = [r[0]] + [i for i in range(len(ed)) if i != r[0]]
    ren = {i:j for j,i in enumerate(order)}
    return ([Counter({(ren[j],w):m for (j,w),m in ed[i].items()}) for i in order],
            [fin[i] for i in order])

def check(K, mask, ev=None):
    A = reduce_automaton(runword(K),mask)
    B = reduce_automaton(inversion(K-1),mask)
    fa,ea = degree_bound(A)
    fb,eb = degree_bound(B)
    D = sum(max(fa.get(f,0),fb.get(f,0)) for f in fa|fb)
    N = D+max(ea,eb)
    print("K",K,"states",len(A[0]),len(B[0]),"D",D,"N",N,"mask",mask,"eval",ev,flush=True)
    bits = (K**N * (N+1)**(2*(K-1)) * (ev**K if ev is not None else 1)).bit_length()+1
    stride, steps = 1, []
    for enabled,maxdeg in zip(mask,(K,N,N)):
        steps.append(bits*stride if enabled else 0)
        if enabled: stride *= maxdeg+1
    if ev is not None:
        assert mask == (1,1,1) and ev > 0
        steps = (0,bits,bits*(N+1))
    def pack(M):
        d,f=M
        return [[(j,sum(a*b for a,b in zip(w,steps)),m*(ev**w[0] if ev is not None else 1))
                 for (j,w),m in es.items()] for es in d],f
    def step(M,v):
        d,f=M
        u=[0]*len(v)
        for i,x in enumerate(v):
            if x:
                for j,s,m in d[i]: u[j] += ((x*m if m != 1 else x)<<s)
        return u
    A,B = pack(A),pack(B)
    x,y = [1]+[0]*(len(A[0])-1),[1]+[0]*(len(B[0])-1)
    for n in range(N+1):
        pa=sum(a for a,f in zip(x,A[1]) if f)
        pb=sum(b for b,f in zip(y,B[1]) if f)
        assert pa == pb,("mismatch",K,n,mask,ev)
        if n < N: x,y=step(A,x),step(B,y)
    print("PROVED all n",K,mask,ev,flush=True)

if __name__ == "__main__":
    check(int(sys.argv[1]),tuple(map(int,sys.argv[2])),
          int(sys.argv[3]) if len(sys.argv)>3 else None)
