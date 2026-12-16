"""Five shared P5 blocks yield ten-colour wheels for all m >= 25.
Pure Python exact certificate generator and independent literal enumeration.
"""
from itertools import product, combinations
import json
from pathlib import Path

Q = range(10)
P = range(8)
L = [204,240,43,51,204,212,15,51]
R = [86,180,139,71,105,139,180,120]
UL = [49,14,7,200,19,224,112,140]
UR = [161,82,44,28,152,38,67,193]
COMPONENTS = [((0,), (5,)), ((1,9), (2,3)), ((4,6), (7,8))]
EDGES = [(h,k) for A,B in COMPONENTS for h in A for k in B]

def bit(mask,x): return (mask >> x) & 1

def target(i,a,b):
    if i == 0: return [x for x in P if x != b and bit(UL[b], x)]
    if i == 1: return [x for x in P if x != b and not bit(L[b],x) and not bit(UL[x],a)]
    if i == 2: return [x for x in P if bit(L[x],a) and bit(R[x],b)]
    if i == 3: return [x for x in P if x != a and not bit(R[a],x) and not bit(UR[x],b)]
    return [x for x in P if x != a and bit(UR[a],x)]

def decode(A,B,h,k):
    if len(A)==1: return [x for x in Q if x not in (h,k)]
    return [next(x for x in A if x!=h), next(x for x in B if x!=k)] + [x for x in Q if x not in A+B]

def view(i,a,b):
    seen=({a} if i else set())|({b} if i!=4 else set())
    ans={}
    for A,B in COMPONENTS:
        for h,k in product(A,B):
            if h in seen or k in seen: continue
            D=decode(A,B,h,k)
            T=target(i,D.index(a) if i else 0,D.index(b) if i!=4 else 0)
            assert len(T)<=2
            # Labels 0,1 are reserved for the opposite member of each shore.
            # In K2,2 assign these to their respective shores, and allocate
            # any remaining targets deterministically to remaining shores.
            if len(A)==2:
                slots={0:0,1:1}
                chosen={slots[x]:x for x in T if x in slots}
                for x in T:
                    if x not in slots:chosen[next(j for j in (0,1) if j not in chosen)]=x
            else: chosen=dict(enumerate(T))
            for j,x in chosen.items():
                hub=(h,k)[j]; val=D[x]
                assert val not in seen and val!=hub
                assert hub not in ans or ans[hub]==val
                ans[hub]=val
    return [ans.get(h,next(x for x in Q if x not in seen and x!=h)) for h in Q]

def build():
    rows=[[view(i,a,b) for a in (Q if i else [0]) for b in (Q if i!=4 else [0])] for i in range(5)]
    codes=[[sum(x*10**h for h,x in enumerate(v)) for v in row] for row in rows]
    def g(i,h,a,b):return rows[i][b if i==0 else a if i==4 else 10*a+b][h]
    # Check all literal words for all nine edges, not just target coverage.
    checked=0
    for h,k in EDGES:
        for w in product([x for x in Q if x not in (h,k)],repeat=5):
            if any(w[i]==w[i+1] for i in range(4)):continue
            assert any(g(i,t,w[i-1] if i else 0,w[i+1] if i!=4 else 0)==w[i] for i in range(5) for t in (h,k)),(h,k,w)
            checked+=1
    assert checked==9*8*7**4
    perms=[[5*(x//5)+(x+t)%5 for x in Q] for t in range(5)]
    inv=[[p.index(x) for x in Q] for p in perms]
    all_edges=[tuple(sorted((p[h],p[k]))) for p in perms for h,k in EDGES]
    assert sorted(all_edges)==list(combinations(Q,2))
    print('PASS literal words',checked,'pair partition',len(all_edges))
    return dict(codes=codes,edges=EDGES,perms=perms,inv=inv)

if __name__=='__main__':
    print(json.dumps(build()))
