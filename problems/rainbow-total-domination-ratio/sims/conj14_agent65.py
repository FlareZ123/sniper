#!/usr/bin/env python3
"""Independent exact domination census by Boolean-lattice zeta/Mobius transforms.
No optimization solver and no recurrence from either prior verifier.
Requires Python 3 and NumPy (int64 throughout, range proved in review).
"""
from math import comb
import numpy as np

ROWS = [
 (0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
 (0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
 (0,5,8,17),(0,5,8,18),(0,6,8,14),
 (1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
 (1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
 (1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
 (1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
 (2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
 (2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),
 (2,6,8,13)
]
CORE_EDGES = [(0,1),(0,2),(3,4),(5,6),(7,8),(9,10),(11,12),
              (13,14),(15,16),(17,18)]
COLORS = [0]*3+[1]*4+[2]*6+[3]*6
N = 19; M = 1 << N; FULL = M-1; K = 11

def mask(vs): return sum(1 << x for x in vs)

def check_graph():
    assert len(ROWS) == len(set(ROWS)) == 36
    A = [set() for _ in range(55)]
    for i,j in CORE_EDGES + [(i,19+r) for r,row in enumerate(ROWS) for i in row]:
        assert i != j and j not in A[i]
        A[i].add(j); A[j].add(i)
    assert sum(map(len,A)) == 2*154
    seen = {0}; todo = [0]
    while todo:
        v = todo.pop()
        for w in A[v]-seen: seen.add(w); todo.append(w)
    assert len(seen)==55
    for v in range(N): assert any(w<N and COLORS[w]==COLORS[v] for w in A[v])
    for v in range(N,55): assert {COLORS[w] for w in A[v]}==set(range(4))
    D = {0,1,2,3,5,7,9,11,13,15,17}
    assert all(v in D or A[v]&D for v in range(55))
    return A

def lower_zeta(a):
    for i in range(N):
        h=1<<i; b=a.reshape(-1,2*h); b[:,h:] += b[:,:h]

def lower_mobius(a):
    for i in range(N):
        h=1<<i; b=a.reshape(-1,2*h); b[:,h:] -= b[:,:h]

def upper_zeta(a):
    for i in range(N):
        h=1<<i; b=a.reshape(-1,2*h); b[:,:h] += b[:,h:]

def count_cover():
    # g[X] = number of independent vertices whose neighborhoods are contained in X.
    g=np.zeros(M,dtype=np.int64)
    for t in ROWS: g[mask(t)] += 1
    lower_zeta(g)
    assert g[-1] == len(ROWS)
    H=[]
    for j in range(K+1):
        vals=np.array([comb(i,j) if i>=j else 0 for i in range(len(ROWS)+1)],dtype=np.int64)
        f=vals[g]   # number of j-row choices with union contained in X
        lower_mobius(f)  # number with union exactly X
        assert np.all(f>=0) and sum(int(x) for x in f)==comb(len(ROWS),j)
        upper_zeta(f)    # number with union containing X
        assert f[0]==comb(len(ROWS),j) and np.all(f>=0)
        H.append(f)
    return np.asarray(H)

def census(A, H):
    t=[mask(row) for row in ROWS]
    core=[mask({i}|{j for j in A[i] if j<N}) for i in range(N)]
    B=np.zeros(M,dtype=np.int64)
    counts=[[0]*(K+1) for _ in range(K+1)]
    checks=[0]*(K+1); viable=[0]*(K+1)
    for s in range(M):
        if s:
            bit=s&-s; B[s]=B[s^bit]|core[bit.bit_length()-1]
        w=s.bit_count()
        if w>K: continue
        checks[w]+=1
        forced=[r for r in t if not r&s]
        u=len(forced)
        if w+u>K: continue
        viable[w]+=1
        b=int(B[s]);
        for r in forced: b|=r
        R=FULL^b
        # All forced rows are disjoint from R. H_j(R)=sum_i binom(u,i)*A_{j-i}(R)
        # where A counts choices excluding forced rows. Invert this convolution.
        z=[]
        for j in range(K-w-u+1):
            v=int(H[j,R])-sum(comb(u,i)*z[j-i] for i in range(1,min(u,j)+1))
            assert v>=0
            z.append(v)
            counts[w][w+u+j]+=v
    totals=[sum(row[k] for row in counts) for k in range(K+1)]
    assert sum(checks)==sum(comb(N,w) for w in range(K+1))==430104
    assert totals[:11]==[0]*11 and totals[11]>0
    print('support subset counts:',checks)
    print('viable after forced rows:',viable)
    print('dominating-set counts for cardinalities 0..11:',totals)
    print('size-11 counts by support cardinality:',[row[11] for row in counts])
    return totals,counts

if __name__=='__main__':
    A=check_graph(); H=count_cover(); census(A,H)
    print('PASS: independently verified gamma=11 and four-rainbow total weight <=19')
