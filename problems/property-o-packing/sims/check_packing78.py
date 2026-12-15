#!/usr/bin/env python3
"""Exact packing maximum for k=4, given the analytic n<=8 reduction."""
import itertools as I

W3 = [(0,1,2),(1,3,0),(2,0,3),(3,2,1)]
W4 = [(0,1,2,3),(5,4,3,2),(5,3,4,1),(5,2,1,3),
      (4,2,3,1),(3,5,4,0),(3,0,5,2),(2,4,5,1),
      (1,4,5,0),(1,2,0,4),(1,0,2,5),(0,3,1,4)]

def check_witness(w,n):
    assert len(set(map(frozenset,w))) == len(w)
    for order in I.permutations(range(n)):
        pos = {v:i for i,v in enumerate(order)}
        assert sum(all(pos[a]<pos[b] for a,b in zip(e,e[1:]))
                   for e in w) <= 1

def exact(n=8,k=4):
    es=list(I.permutations(range(n),k))
    S=[sum(1<<v for v in e) for e in es]
    P=[sum(1<<(a*n+b) for a,b in I.combinations(e,2)) for e in es]
    R=[sum(1<<(b*n+a) for a,b in I.combinations(e,2)) for e in es]
    e0=es.index(tuple(range(k)))
    ids=[j for j in range(len(es)) if S[j]!=S[e0] and P[e0]&R[j]]
    C=[]
    for i in ids:
        x=0
        for l,j in enumerate(ids):
            if S[i]!=S[j] and P[i]&R[j]:
                x|=1<<l
        C.append(x)
    best=[]; nodes=0
    def search(cand,path):
        nonlocal nodes,best
        nodes+=1
        if len(path)>len(best):
            best=path
        # Greedy proper coloring of the candidate graph; each class independent.
        p=cand; col=0; order=[]; bounds=[]
        while p:
            col+=1; q=p
            while q:
                bit=q&-q; i=bit.bit_length()-1
                order.append(i); bounds.append(col); p^=bit; q&=~(bit|C[i])
        for i,b in zip(reversed(order),reversed(bounds)):
            if len(path)+b<=len(best):
                return
            bit=1<<i
            search(cand&C[i],path+[i])
            cand^=bit
    search((1<<len(ids))-1,[])
    result=[es[e0]]+[es[ids[j]] for j in best]
    check_witness(result,n)
    print("EXACT",n,k,len(result),nodes,flush=True)
    return len(result)

if __name__=="__main__":
    check_witness(W3,4)
    check_witness(W4,6)
    assert exact()==12
    print("packing certificate: PASS")
