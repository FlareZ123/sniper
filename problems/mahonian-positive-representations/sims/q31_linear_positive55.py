from itertools import permutations
from fractions import Fraction
from random import Random

def std(v):
    s=sorted(v); return tuple(s.index(x) for x in v)

def graph(K):
    # Two fixed anchor letters, the first smaller than the second.
    # Order-type tuple = anchors followed by the interior letters.
    vertices=[p for p in permutations(range(K+1)) if p[0]<p[1]]
    edges=[]
    for p in permutations(range(K+2)):
        if p[0]<p[1]: edges.append((std(p[:-1]),std(p[:2]+p[3:]),p))
    return vertices,edges

def reweight(K,seed):
    V,E=graph(K); r=Random(seed)
    q={v:Fraction(r.randrange(-12,13),3) for v in V}
    alpha={v:r.randrange(7) for v in V}; beta={v:r.randrange(7) for v in V}
    c={p:r.randrange(7) for u,v,p in E}
    L={v:alpha[v]+q[v] for v in V}; R={v:beta[v]-q[v] for v in V}
    w={p:c[p]-q[u]+q[v] for u,v,p in E}
    d=L.copy()
    for i in range(len(V)-1):
        nd=d.copy()
        for u,v,p in E: nd[v]=min(nd[v],d[u]+w[p])
        if nd==d: break
        d=nd
    A={v:L[v]-d[v] for v in V}; B={v:R[v]+d[v] for v in V}
    C={p:w[p]+d[u]-d[v] for u,v,p in E}
    assert all(x>=0 and x.denominator==1 for x in [*A.values(),*B.values(),*C.values()])
    # Test literal anchored word evaluations, not just abstract graph identities.
    checks=0
    for n in range(K+1,9):
        for t in permutations(range(n)):
            if t[0]>t[-1]: continue
            anchors=(t[0],t[-1]); x=t[1:-1]
            s=std(anchors+x[:K-1]); e=std(anchors+x[-(K-1):]);
            P=[std(anchors+x[i:i+K]) for i in range(len(x)-K+1)]
            assert L[s]+sum(w[p] for p in P)+R[e]==A[s]+sum(C[p] for p in P)+B[e]
            checks+=1
    return len(V),len(E),checks

if __name__=='__main__':
    total=0
    for K in (2,3):
        for s in range(2):
            v,e,c=reweight(K,s); total+=c
            print(K,s,v,e,c)
    print('PASS',total,'exact fractional-to-nonnegative-integral path cost comparisons')
