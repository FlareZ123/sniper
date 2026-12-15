"""Independent exact census and convex nonrealizability of the seven-vertex pair.
Completeness of the S^3 census uses Barnette's published 1,2,5,39 counts.
No external packages, numerical spectra or general-position assumptions.
"""
from collections import Counter, defaultdict, deque
from functools import lru_cache
from itertools import combinations, permutations, product

A=tuple(tuple(map(int,t)) for t in '0135 1235 0345 0246 1246 0346 1256 2356 1456 3456'.split())
B=tuple(tuple(map(int,t)) for t in '1234 0135 1345 0246 2346 0156 0256 2356 1456 3456'.split())

def parity(t):
    return (-1)**sum(x>y for i,x in enumerate(t) for y in t[i+1:])

def fs(F,k):
    return sorted({x for t in F for x in combinations(t,k)})

def incidence(F):
    D=defaultdict(list)
    for i,t in enumerate(F):
        for k in range(4):
            D[t[:k]+t[k+1:]].append((i,(-1)**k))
    return D

def shell(F,order):
    prior=[]
    for j in order:
        t=set(F[j]); common=[t&set(u) for u in prior]
        if prior:
            tri=[s for s in common if len(s)==3]
            assert 1<=len(tri)<=3 and len(tri)==len({frozenset(s) for s in tri})
            assert all(not s or any(s<=v for v in tri) for s in common)
        prior.append(F[j])
    assert len(prior)==len(F)==len(set(prior))

def certificate(F,base,quads):
    incid=incidence(F); s={0:1}; q=deque([0])
    while q:
        i=q.popleft()
        for k in range(4):
            t=F[i]; z=t[:k]+t[k+1:]
            if len(incid[z])!=2: continue
            j,v=next((j,v) for j,v in incid[z] if j!=i)
            v=-s[i]*(-1)**k*v
            if j in s: assert s[j]==v
            else: s[j]=v; q.append(j)
    assert len(s)==len(F)
    D={t:(s[i],True) for i,t in enumerate(F)}
    for t,inc in incid.items():
        if len(inc)!=1: continue
        i,_=inc[0]; opp=next(x for x in F[i] if x not in t)
        g=s[i]*parity((*t,opp))
        for x in range(7):
            if x in t: continue
            k=tuple(sorted((*t,x))); v=g*parity((*t,x))
            if k in D: assert D[k][0]==v
            else: D[k]=(v,False)
    forced=set()
    for a,b,c,d in quads:
        terms=[((*base,a,b),(*base,c,d)),((*base,a,c),(*base,b,d)),((*base,a,d),(*base,b,c))]
        term_sign=[]
        for i,(x,y) in enumerate(terms):
            X,Y=tuple(sorted(x)),tuple(sorted(y)); gx,sx=D[X]; gy,sy=D[Y]
            term_sign.append((-1 if i==1 else 1)*gx*gy*parity(x)*parity(y))
            assert not (sx and sy)
            if sx: forced.add(Y)
            if sy: forced.add(X)
        assert len(set(term_sign))==1
    # Every remaining point belongs to the plane through the base pair and 0.
    assert all(tuple(sorted((*base,0,w))) in forced for w in set(range(7))-{0,*base})
    print('convex sign obstruction:',base,sorted(forced),flush=True)

@lru_cache(maxsize=None)
def canonical(F,n):
    # Vertex signatures only from tetrahedral incidences and edge-link sizes.
    v=Counter(x for t in F for x in t)
    e=Counter(x for t in F for x in combinations(t,2))
    g=defaultdict(list)
    for i in range(n): g[(v[i],tuple(sorted(e[tuple(sorted((i,j)))] for j in range(n) if i!=j)))].append(i)
    blocks=[g[k] for k in sorted(g)]
    best=None
    for p in product(*(permutations(b) for b in blocks)):
        order=[x for b in p for x in b]; mask=[0]*n
        for k,i in enumerate(order): mask[i]=1<<k
        W=tuple(sorted(sum(mask[x] for x in t) for t in F))
        if best is None or W<best: best=W
    return tuple(sorted(tuple(i for i in range(n) if m&(1<<i)) for m in best))

def canon(F,n):
    return canonical(tuple(sorted(F)),n)

def sphere_steps(F,n):
    V=set(range(n)); E=set(fs(F,2)); T=set(fs(F,3)); S=set(F)
    I=incidence(F)
    for t,inc in I.items():
        assert len(inc)==2
        other=tuple(sorted({x for i,_ in inc for x in F[i]}-set(t)))
        if other not in E:
            yield (S-{F[i] for i,_ in inc})|{tuple(sorted(other+e)) for e in combinations(t,2)}
    for e in E:
        star={t for t in F if set(e)<=set(t)}
        if len(star)!=3:continue
        other=tuple(sorted(set.union(*(set(t) for t in star))-set(e)))
        if len(other)==3 and other not in T and {tuple(sorted(set(t)-set(e))) for t in star}==set(combinations(other,2)):
            yield (S-star)|{tuple(sorted(other+(x,))) for x in e}

def sphere_census():
    S={canon(tuple(combinations(range(5),4)),5)}
    for n,expected in [(5,1),(6,2),(7,5),(8,39)]:
        if n>5:
            Q=set()
            for F in S:
                for t in F:
                    Q.add(canon((set(F)-{t})|{tuple(sorted(tr+(n-1,))) for tr in combinations(t,3)},n))
            S=set(Q)
            while Q:
                F=Q.pop()
                for W in sphere_steps(F,n):
                    C=canon(W,n)
                    if C not in S: S.add(C);Q.add(C)
        assert len(S)==expected,(n,len(S))
        balls=set()
        for F in S:
            for v in range(n):
                W=[tuple(x-(x>v) for x in t) for t in F if v not in t]
                assert set.union(*(set(t) for t in W))==set(range(n-1))
                balls.add(canon(W,n-1))
        yield n-1,balls

def gram(F,k):
    lower,upper=fs(F,k),fs(F,k+1)
    # D D^T directly by accumulating signed incidence products in each column.
    # Use the smaller of the two equivalent nonzero Gram spectra.
    I={f:i for i,f in enumerate(lower)}
    C=[[(I[t[:i]+t[i+1:]],(-1)**i) for i in range(k+1)] for t in upper]
    if len(lower)<=len(upper):
        G=[[0]*len(lower) for _ in lower]
        for col in C:
            for i,a in col:
                for j,b in col:G[i][j]+=a*b
    else:
        D=[dict(c) for c in C]
        G=[[sum(v*d.get(i,0) for i,v in c.items()) for d in D] for c in D]
    return G

def mul(M,N):
    T=list(zip(*N))
    return [[sum(a*b for a,b in zip(row,col)) for col in T] for row in M]

def characteristic(G):
    n=len(G);P=G; p=[1]; tr=[]
    for k in range(1,n+1):
        tr.append(sum(P[i][i] for i in range(n)))
        a=-sum(p[k-j]*tr[j-1] for j in range(1,k+1)); q,r=divmod(a,k);assert not r
        p.append(q)
        if k<n:P=mul(P,G)
    while len(p)>1 and p[-1]==0:p.pop() # remove zero roots only
    return tuple(p)

def polyprod(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)

def spectra(F):
    f=tuple(len(fs(F,k)) for k in range(1,5)); p=[characteristic(gram(F,k)) for k in (1,2,3)]
    # A ball has beta=(1,0,0,0).  Each positive singular square appears twice.
    assert 2*sum(len(q)-1 for q in p)+1==sum(f)
    return (f,*p),polyprod(polyprod(p[0],p[1]),p[2])

def main():
    shell(A,[0,1,2,5,9,7,6,8,4,3]); shell(B,[0,2,1,4,9,7,8,5,6,3])
    certificate(A,(1,2),[(0,3,5,6),(0,4,5,6)])
    certificate(B,(3,4),[(0,1,5,6),(0,2,5,6)])
    U=defaultdict(list)
    for n,balls in sphere_census():
        assert len(balls)=={4:1,5:3,6:12,7:167}[n]
        G=defaultdict(list)
        for F in sorted(balls):
            g,u=spectra(F);G[g].append(F);U[u].append(F)
        assert all(len(v)==1 for v in G.values())
        print('degreewise:',n,len(balls),len(G),flush=True)
    coll=[v for v in U.values() if len(v)>1]
    assert len(coll)==1 and set(coll[0])=={canon(A,7),canon(B,7)}
    print('combined: 183 balls,',len(U),'spectra, unique pair A,B',flush=True)
    print('PASS',flush=True)

if __name__=='__main__': main()
