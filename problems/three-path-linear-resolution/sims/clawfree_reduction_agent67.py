"""Exact GF(2) diagnostic for safe deletions and the claw-free reduction.
Requires networkx. All ranks are integer-bit Gaussian elimination.
The main theorems are analytic; this is a finite independent replay.
"""
import itertools
from collections import Counter
import networkx as nx

def graph_masks(G):
    v=list(G); idx={x:i for i,x in enumerate(v)}
    return tuple(sum(1<<idx[y] for y in G[x]) for x in v)

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def clique(A,s):
    return all((A[i]&s)==(s^(1<<i)) for i in bits(s))

def isind(A,s):
    return all(not(A[i]&s) for i in bits(s))

def comps_ok(A,s,t):
    # no induced connected component of >=t
    todo=s
    while todo:
        b=todo&-todo
        seen=b;front=b
        while front:
            ns=0
            for i in bits(front):ns|=A[i]
            front=ns&s&~seen
            seen|=front
            if seen.bit_count()>=t:return False
        todo&=~seen
    return True

def conn(A,s):
    return not comps_ok(A,s,s.bit_count()) if s else False

def triples(A,t=3):
    return [sum(1<<i for i in c) for c in itertools.combinations(range(len(A)),t) if conn(A,sum(1<<i for i in c))]

def gapfree(A,t=3):
    full=(1<<len(A))-1
    for s in triples(A,t):
        N=s
        for i in bits(s):N|=A[i]
        if not comps_ok(A,full^N,t):return False
    return True

def clawfree(A):
    for i in range(len(A)):
        for t in itertools.combinations(bits(A[i]),3):
            s=sum(1<<j for j in t)
            if isind(A,s):return False
    return True

def rank2(columns):
    piv={}
    for c in columns:
        while c:
            p=c.bit_length()-1
            if p in piv:c^=piv[p]
            else:piv[p]=c;break
    return len(piv)

def face_groups(A,U,t=3):
    F=[[] for _ in range(U.bit_count()+1)]
    s=U
    while True:
        if comps_ok(A,s,t):F[s.bit_count()].append(s)
        if not s:break
        s=(s-1)&U
    return F

def hom2(A,U,t=3):
    F=face_groups(A,U,t)
    ranks=[0]*len(F)
    for k in range(1,len(F)):
        if not F[k]: continue
        row={s:i for i,s in enumerate(F[k-1])}
        ranks[k]=rank2(sum(1<<row[s^(1<<v)] for v in bits(s)) for s in F[k])
    return tuple(len(F[k])-ranks[k]-(ranks[k+1] if k+1<len(F) else 0) for k in range(1,len(F)))

def regq2(A,U=None,t=3):
    if U is None:U=(1<<len(A))-1
    s=U;best=0
    while s:
        H=hom2(A,s,t)
        best=max(best,max((i+1 for i,b in enumerate(H) if b),default=0))
        s=(s-1)&U
    return best

def good(A,U,v,t=3):
    return comps_ok(A,U&~((1<<v)|A[v]),t)

def simplicial(A,U,v):
    return clique(A,A[v]&U)

def reduced(A,U=None,t=3):
    if U is None:U=(1<<len(A))-1
    deleted=[]
    while U:
        vs=[v for v in bits(U) if good(A,U,v,t) or simplicial(A,U,v)]
        if not vs:break
        v=vs[0]
        deleted.append(v);U^=1<<v
    return U,deleted

def dissnum(A,U,t=3):
    return max((s.bit_count() for f in face_groups(A,U,t) for s in f),default=0)

def co_crown(n):
    A=[0]*(2*n)
    for i,j in itertools.combinations(range(2*n),2):
        if (i<n)==(j<n) or (i%n)==(j%n):
            A[i]|=1<<j;A[j]|=1<<i
    return tuple(A)


def at(H,j):
    return H[j] if j<len(H) else 0

def main():
    gc=Counter(); sc=Counter(); dist=Counter()
    for G in nx.graph_atlas_g():
        A=graph_masks(G); U=(1<<len(A))-1
        for t in (3,4,5):
            H=hom2(A,U,t)
            gf=gapfree(A,t)
            for v in bits(U):
                if good(A,U,v,t):
                    K=hom2(A,U^(1<<v),t)
                    assert all(at(H,j)==at(K,j) for j in range(t-1,len(A)))
                    gc[t]+=1
                if gf and simplicial(A,U,v):
                    assert all(at(H,j)==0 for j in range(t-1,len(A)))
                    sc[t]+=1
        if not (clawfree(A) and gapfree(A)):continue
        R=regq2(A,U); V,_=reduced(A,U)
        assert dissnum(A,V)<=4
        H=hom2(A,V)
        r=4 if at(H,3) else 3 if (at(H,2) or any(
            at(hom2(A,V^(1<<v)),2) for v in bits(V))) else 2
        if not triples(A):r=0
        assert r==R
        dist[R]+=1
    assert tuple(gc[t] for t in (3,4,5))==(5113,6796,7891)
    assert tuple(sc[t] for t in (3,4,5))==(2689,2897,2897)
    assert dist=={0:20,2:372,3:7,4:1}
    A=co_crown(5); U=(1<<len(A))-1
    assert clawfree(A) and gapfree(A) and reduced(A,U)[0]==U
    assert at(hom2(A,U),3)==1 and regq2(A,U)==4
    print("good deletions", sorted(gc.items()))
    print("simplicial vanishing", sorted(sc.items()))
    print("claw-free 3-gap-free quotient regularity", sorted(dist.items()))
    print("sharp co-crown5 GF(2): quotient regularity 4")
    print("PASS")

if __name__=="__main__":
    main()
