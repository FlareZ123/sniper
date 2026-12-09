#!/usr/bin/env python3
"""Independent all-labelled-extension check of b=1 reconstruction formulas.
Only standard library. The card recognizer is exact (triangle components and
weighted quotient), and does not assume the rival partition or switch theorem.
"""
from itertools import permutations, combinations
from collections import Counter


def edgeset(es):
    return frozenset(tuple(sorted(e)) for e in es)


def mask(es):
    return sum(1 << (b*(b-1)//2+a) for a,b in es)


def quotient_masks(m, es):
    """All labelled R and marked R-e; exact, no canonical-labelling heuristic."""
    edge = next(iter(es))
    full, marked = set(), set()
    for p in permutations(range(m)):
        f = edgeset((p[a], p[b]) for a,b in es)
        z = mask(f)
        full.add(z)
        a,b = sorted((p[edge[0]], p[edge[1]]))
        a_mask = z ^ (1 << (b*(b-1)//2+a))
        marked.add((a_mask,p[edge[0]]))
    # Arc-transitivity makes the above one oriented edge sufficient.
    return full, marked


def switch_parameters(m, es, full):
    def iso(f):
        return mask(f) in full
    S=0; T=False
    for s,t in [(a,b) for u,v in es for a,b in ((u,v),(v,u))]:
        for u in range(m):
            if u in (s,t) or tuple(sorted((u,t))) in es: continue
            H = (es-{tuple(sorted((s,t)))})|{tuple(sorted((u,t)))}
            n=0
            for v in range(m):
                uv=tuple(sorted((u,v))); sv=tuple(sorted((s,v)))
                if v==s or uv not in H or sv in H:continue
                if iso((H-{uv})|{sv}):n+=1
            S=max(S,n)
    for a,b,c,d in permutations(range(m),4):
        ab=tuple(sorted((a,b))); cd=tuple(sorted((c,d)))
        if ab not in es or cd not in es:continue
        if any(tuple(sorted((i,j))) in es for i in (a,b) for j in (c,d)):continue
        F=es-{ab,cd}
        T |= (iso(F|edgeset(((a,c),(b,d)))) and iso(F|edgeset(((a,d),(b,c)))))
    return S,T


def graph(m,c,es):
    A=[0]*(m*c)
    def add(a,b):
        A[a]|=1<<b;A[b]|=1<<a
    for i in range(m):
        for a,b in combinations(range(i*c,(i+1)*c),2):add(a,b)
    used=[0]*m
    for i,j in sorted(es):
        add(i*c+used[i],j*c+used[j]);used[i]+=1;used[j]+=1
    return A


def induced(A,drop):
    keep=[i for i in range(len(A)) if i!=drop]
    return [sum(1<<j for j,v in enumerate(keep) if A[u]>>v&1) for u in keep]


def components(A,alive):
    out=[]
    while alive:
        todo=alive&-alive; seen=0
        while todo:
            v=todo&-todo;todo^=v;seen|=v
            todo |= A[v.bit_length()-1]&alive&~seen
        out.append(seen);alive&=~seen
    return out


def classify(A,m,c,full,marked,drop=None):
    """0 not target/card; 1 A; 2 B; 3 full target."""
    N=len(A);alive=(1<<N)-1
    if drop is not None:alive^=1<<drop
    if c==2:
        deg=[(A[i]&alive).bit_count() for i in range(N) if alive>>i&1]
        if drop is None:
            return 3 if all(x==2 for x in deg) and all(x.bit_count()==N for x in components(A,alive)) else 0
        return 1 if Counter(deg)==Counter({1:2,2:N-3}) and len(components(A,alive))==1 else 0
    tri=[0]*N
    for i in range(N):
        if not alive>>i&1:continue
        nb=A[i]&alive
        while nb:
            bit=nb&-nb;nb^=bit;j=bit.bit_length()-1
            if A[i]&A[j]&alive:tri[i]|=bit
    in_tri=sum(1<<i for i in range(N) if tri[i])
    blocks=components(tri,in_tri)
    rem=alive&~in_tri
    if rem:blocks.append(rem)
    if len(blocks)!=m:return 0
    sizes=sorted(x.bit_count() for x in blocks)
    if sizes!=([c]*m if drop is None else [c-1]+[c]*(m-1)):return 0
    Q=set();belong={}
    for i,b in enumerate(blocks):
        for v in range(N):
            if b>>v&1:belong[v]=i
    for i,b in enumerate(blocks):
        rem=b
        while rem:
            bit=rem&-rem;rem^=bit;v=bit.bit_length()-1
            if A[v]&b != b^bit:return 0
            cross=A[v]&alive&~b
            if cross.bit_count()>1:return 0
            if cross:
                w=cross.bit_length()-1
                if v<w:
                    e=tuple(sorted((i,belong[w])))
                    if e in Q:return 0
                    Q.add(e)
    z=mask(Q)
    if drop is None:return 3 if z in full else 0
    small=next(i for i,b in enumerate(blocks) if b.bit_count()==c-1)
    if z in full:return 2
    return 1 if (z,small) in marked else 0


def profile(name,m,c,es):
    r=2*len(es)//m;d=c-r;N=m*c
    full,marked=quotient_masks(m,es)
    S,T=switch_parameters(m,es,full)
    G=graph(m,c,es)
    assert classify(G,m,c,full,marked)==3
    reps={}
    deg_patterns={}
    for v in range(N):
        k=classify(G,m,c,full,marked,v);assert k in (1,2)
        reps.setdefault(k,induced(G,v))
        deg_patterns[k]=sorted(x.bit_count() for x in reps[k])
    assert set(reps)==({1,2} if d else {1})
    maxes=set();total=0;noniso=0
    target_deg=sorted(a.bit_count() for a in G)
    for k,C in reps.items():
        for nb in range(1<<(N-1)):
            total+=1
            H=[a|((1<<(N-1)) if nb>>i&1 else 0) for i,a in enumerate(C)]+[nb]
            deg=[x.bit_count() for x in H]
            if sorted(deg)==target_deg and classify(H,m,c,full,marked)==3:continue
            noniso+=1
            counts=[0,0,0]
            for v in range(N):
                seq=sorted(deg[w]-(H[v]>>w&1) for w in range(N) if w!=v)
                if seq not in deg_patterns.values():continue
                k2=classify(H,m,c,full,marked,v)
                counts[k2]+=1
            vec=(min(m*r,counts[1]),min(m*d,counts[2]))
            if not any(x>=vec[0] and y>=vec[1] for x,y in maxes):
                maxes={z for z in maxes if not(vec[0]>=z[0] and vec[1]>=z[1])};maxes.add(vec)
    if c==2: expected={(2,0)}
    elif d:
        expected={(min(m*r,max(2*d+2,S)),0),(0,min(m*d,4)),(1,d+1)}
    else:expected={(max(2,S,3*int(T)),0)}
    expected={z for z in expected if not any(w!=z and w[0]>=z[0] and w[1]>=z[1] for w in expected)}
    assert maxes==expected,(name,c,S,T,maxes,expected)
    print(name,'c=',c,'S=',S,'T=',int(T),'extensions=',total,'non-target=',noniso,'maximal=',sorted(maxes),'PASS',flush=True)
    return total,noniso


def cycle(m):return edgeset((i,(i+1)%m) for i in range(m))
def complete(m):return edgeset(combinations(range(m),2))
def bipartite(r):return edgeset((i,j) for i in range(r) for j in range(r,2*r))

if __name__=='__main__':
    cases=[('C3',3,2,cycle(3)),('C4',4,2,cycle(4)),('C5',5,2,cycle(5)),('C3',3,3,cycle(3)),('C4',4,3,cycle(4)),('C5',5,3,cycle(5)),('K4',4,3,complete(4)),('C4',4,4,cycle(4)),('K3,3',6,3,bipartite(3))]
    a=b=0
    for case in cases:
        x,y=profile(*case);a+=x;b+=y
    print('TOTAL',len(cases),a,b,'PASS')
