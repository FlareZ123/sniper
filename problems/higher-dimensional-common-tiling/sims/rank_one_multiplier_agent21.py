#!/usr/bin/env python3
"""Exact arbitrary-degree XOR multiplier decision for two planar common figures."""
from collections import defaultdict, deque

def xorprod(a,b):
    s=set()
    for x in a:
        for y in b:
            v=x+y
            if v in s: s.remove(v)
            else: s.add(v)
    return s

def matching(A,d):
    rem=set(A); M=set()
    for p in sorted(A,key=lambda p:sum(a*b for a,b in zip(p,d))):
        if p not in rem: continue
        q=tuple(a+b for a,b in zip(p,d))
        assert q in rem,(d,p,q)
        rem.remove(p); rem.remove(q); M.add(p)
    assert 2*len(M)==len(A) and not rem
    return M

def col(A):
    D=defaultdict(set)
    for x,y in A: D[x].add(y)
    return dict(D)

def constraints(A,B):
    tA=col(matching(A,(0,1))); tB=col(matching(B,(0,1)))
    pairs=set()
    def add(P,Q,shift):
        Q={y-shift for y in Q}
        if not P or not Q: return
        m=min(min(P),min(Q))
        p=sum(1<<(y-m) for y in P)
        q=sum(1<<(y-m) for y in Q)
        pairs.add(tuple(sorted((p,q))))
    for d in [(1,0),(1,1)]:
        M=col(matching(A,d))
        for x,p in M.items():
            if x+1 in M:
                for t in tB.values():
                    add(xorprod(p,t),xorprod(M[x+1],t),d[1])
    for d in [(1,0),(1,1)]:
        M=col(matching(B,d))
        for z,p in M.items():
            if z+1 in M:
                for t in tA.values():
                    add(xorprod(p,t),xorprod(M[z+1],t),d[1])
    for p in tA.values():
        for q in tB.values():
            t=xorprod(p,q)
            add(t,t,1)
    return sorted(pairs,key=lambda pq:(max(pq).bit_length(),pq))

def solve(A,B):
    C=constraints(A,B)
    W=max((max(p,q).bit_length()-1 for p,q in C),default=0)
    mask=(1<<W)-1
    def allowed(v):
        return all(not ((p&v).bit_count()%2 and (q&v).bit_count()%2)
                   for p,q in C)
    if not allowed(1): return len(C),W,0,None
    if W==0: return len(C),W,0,[1]
    seen={1:(0,1)}; queue=deque([1]); n=0
    while queue:
        s=queue.popleft(); n+=1
        for bit in (0,1):
            v=(s<<1)|bit
            if not allowed(v): continue
            t=v&mask
            if t==0:
                out=[bit]
                while s:
                    s,bb=seen[s]; out.append(bb)
                return len(C),W,n,list(reversed(out))
            if t not in seen:
                seen[t]=(s,bit); queue.append(t)
    return len(C),W,n,None

def figure(seq):
    return {(x,y) for x,(a,l) in enumerate(seq) for y in range(a,a+l)}

def main():
    A=figure([(0,4),(0,6),(1,6),(1,6),(2,4),(1,6),(1,6),(2,6),(4,4)])
    B=figure([(1,4),(0,8),(0,10),(1,10),(3,8),(2,8),(2,6),(3,6),
              (1,8),(0,6),(0,6),(1,8),(3,8),(2,10),(2,10),(3,8),(5,4)])
    assert len(A)==48 and len(B)==128
    for p,q,expected in [(A,A,(15,9,4,None)),(A,B,(47,13,4,None)),
                         (B,B,(54,17,4,None))]:
        got=solve(p,q)
        assert got==expected,(got,expected)
        print(len(p),len(q),got,"EXCLUDED")
if __name__=="__main__": main()
