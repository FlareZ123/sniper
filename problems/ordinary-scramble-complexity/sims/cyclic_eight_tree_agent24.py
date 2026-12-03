#!/usr/bin/env python3
"""Finite cut-profile proof of cyclically 8-connected cubic sn=8 tree expansions.
The profile computations exhaust only the fixed modules and eight-port permutations.
The induction in the accompanying manuscript extends the result to all tree orders.
"""
from itertools import permutations
from collections import Counter

CAP, B = 8, 6
MASKS = range(256)
STATES = [(a,6) for a in range(6)] + [(6,b) for b in range(7)]
INDEX = {p:i for i,p in enumerate(STATES)}
P = (0,2,1,3,4,6,5,7)
C = (0,5,2,7,1,4,3,6)
TREE = ((8,9),(9,10),(9,11),(8,12),(8,13)) + tuple((i,10+i//2) for i in range(8))
CYCLE = tuple((C[i],8+i) for i in range(8)) + tuple((8+i,8+(i+1)%8) for i in range(8))


def index(a,b):
    return INDEX[min(B,a),min(B,b)]


def local(edges, n):
    """For a fixed terminal mask, minimize by exact nonterminal side size."""
    out = []
    for mask in MASKS:
        row = [CAP]*(n+1)
        for s in range(1<<n):
            v = mask | (s<<8)
            cost = sum(((v>>i)^(v>>j))&1 for i,j in edges)
            c = s.bit_count()
            row[c] = min(row[c],cost)
        out.append(row)
    return out


def module_profiles():
    tree, cycle = local(TREE,6),local(CYCLE,8)
    T,H = [],[]
    for mask in MASKS:
        m=mask.bit_count()
        t,h=[CAP]*13,[CAP]*13
        for a,da in enumerate(tree[mask]):
            i=index(m+a,14-m-a)
            t[i]=min(t[i],da)
            for b,db in enumerate(cycle[mask]):
                j=index(m+a+b,22-m-a-b)
                h[j]=min(h[j],da+db)
        T.append(t);H.append(h)
    return T,H


def port_distances():
    """Exact shortest port-to-port distances in the two connected modules."""
    out=[]
    for n,edges in ((14,TREE),(22,TREE+tuple((i+6 if i>=8 else i,j+6 if j>=8 else j) for i,j in CYCLE))):
        adj=[[] for _ in range(n)]
        for i,j in edges:adj[i].append(j);adj[j].append(i)
        dist=[]
        for i in range(8):
            q=[i];d={i:0}
            for v in q:
                for w in adj[v]:
                    if w not in d:d[w]=d[v]+1;q.append(w)
            dist.append([d[j] for j in range(8)])
        out.append(dist)
    return out


def allowed_maps():
    DT,DH=port_distances()
    pairs=[(i,j) for i in range(8) for j in range(i)]
    reach={k:[0]*256 for k in ('HH','HT','TT','*')}
    counts=Counter()
    for p in permutations(range(8)):
        kinds=[]
        for key,d,e in (('HH',DH,DH),('HT',DH,DT),('TT',DT,DT)):
            if all(d[i][j]+e[p[i]][p[j]]>=6 for i,j in pairs):
                kinds.append(key);counts[key]+=1
        if not kinds:continue
        f=[0]*256
        for x in range(1,256):
            lb=x&-x
            f[x]=f[x^lb]|(1<<p[lb.bit_length()-1])
        for key in kinds:
            R=reach[key]
            for x in MASKS:R[x]|=1<<f[x]
    # The unrestricted relation is precisely equal cardinality.
    for x in MASKS:
        reach['*'][x]=sum(1<<y for y in MASKS if y.bit_count()==x.bit_count())
    # Reverse HT for child T, parent H.
    reach['TH']=[0]*256
    for x in MASKS:
        for y in MASKS:
            if reach['HT'][x]>>y&1:reach['TH'][y]|=1<<x
    assert counts=={'HH':1664,'HT':5376,'TT':23040}
    assert all(DH[i][j]>=2 and DH[i][j]+DH[P[i]][P[j]]>=6 for i,j in pairs)
    print('allowed permutation counts:',dict(counts))
    return reach


def empty():
    return [[CAP]*13 for _ in MASKS]


def minimum(*profiles):
    return [[min(D[x][i] for D in profiles) for i in range(13)] for x in MASKS]


def attach(D,R):
    """Charge a seam with any locally allowed matching; index by parent mask."""
    E=empty()
    for x in MASKS:
        zset=R[x]
        while zset:
            lb=zset&-zset;zset^=lb
            z=lb.bit_length()-1
            E[z]=[min(a,b) for a,b in zip(E[z],D[x])]
    # Min-plus Hamming transform. One independent bit flip costs one.
    for b in range(8):
        for x in MASKS:
            if x&(1<<b):continue
            y=x^(1<<b)
            a,c=E[x],E[y]
            E[x]=[min(i,j+1) for i,j in zip(a,c)]
            E[y]=[min(j,i+1) for i,j in zip(a,c)]
    return E


def combine(A,B,branch=False):
    """Sum disjoint same-mask profiles; branch also adds eight new terminals."""
    out=[]
    for x in MASKS:
        m=x.bit_count() if branch else 0
        n=8-m if branch else 0
        row=[CAP]*13
        for i,(a,b) in enumerate(STATES):
            for j,(c,d) in enumerate(STATES):
                k=index(a+c+m,b+d+n)
                row[k]=min(row[k],A[x][i]+B[x][j])
        out.append(row)
    return out


def main():
    T,H=module_profiles()
    R=allowed_maps()
    # Lower envelopes from rooted subtrees of height at most one.
    D_T=combine(T,attach(H,R['HT']))
    A0=attach(H,R['*'])
    D_B=combine(A0,A0,True)
    # Inductive step: one child of any type at degree 2; two independent
    # children of any type at degree 3. All matching choices are minimized.
    A_T=minimum(attach(H,R['HT']),attach(D_T,R['TT']),attach(D_B,R['*']))
    A_B=attach(minimum(H,D_T,D_B),R['*'])
    U=combine(T,A_T)
    V=combine(A_B,A_B,True)
    assert minimum(D_T,U)==D_T and minimum(D_B,V)==D_B
    # Close at a leaf of the given tree. Neither side may have >=6 vertices.
    A_H=minimum(attach(H,R['HH']),attach(D_T,R['TH']),attach(D_B,R['*']))
    W=combine(H,A_H)
    assert all(W[x][12]==CAP for x in MASKS)
    for name,D in (('H',H),('D_T',D_T),('D_B',D_B)):
        print(name,'entries',sorted(Counter(v for row in D for v in row).items()))
    print('PASS: unary/binary profile closure, no closing cut <=7 with both shores >=6')


if __name__=='__main__':main()
