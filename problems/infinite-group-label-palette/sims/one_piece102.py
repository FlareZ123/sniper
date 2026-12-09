"""Exact local checks and literal constructor for A102 one-piece theorem.
Python 3 standard library. All actual edge tests use exact integer counts.
"""
from itertools import product
from random import Random

C=range(3)
def unit(x,y): return abs(x-y)==1
def local(b,a,z,cs):
    return unit(a,cs.count((b+1)%3)) or unit(z,cs.count((b+2)%3))
def inward(b,a,z,f):
    return [l for l in C if local(b,a,z,[f,l])]
def root(mask,ret):
    for ep in product([(a,b) for a,b in product(C,repeat=2) if a!=b],repeat=3):
        for ds in product(*(C if mask>>i&1 else (3,) for i in C)):
            cnt=[[0]*3 for _ in C]
            for i,(a,z) in enumerate(ep):
                j=(i+1)%3
                cnt[i][a]+=1;cnt[j][z]+=1
                if ds[i]<3:
                    cnt[i][ds[i]]+=1;cnt[j][ds[i]]+=1
                if ret>>i&1:
                    cnt[i][i]+=1;cnt[i][(i+2)%3]+=1
            if all(cnt[i][(i+1)%3]==1 and cnt[i][(i+2)%3] in (0,2) for i in C):
                return ep,ds
    raise AssertionError((mask,ret))

def exact():
    for b,a,z,f in product(C,repeat=4):
        assert len(inward(b,a,z,f))>=2
        for g in C:
            if f!=g:
                assert sum(local(b,a,z,[f,g,l]) for l in C)>=2
    for hf,hg,r in product(range(2),repeat=3):
        sf=1-hf;sg=(hg+r)%2
        assert sf in (0,1) and sg in (0,1)
        assert hf+sf==1 and hg+r+sg in (0,2)
    for m,r in product(range(8),repeat=2): root(m,r)
    print("PASS 81 inward, 162 decorated, 8 ear and 64 root cases")

def literal(seed,n):
    rng=Random(seed)
    B=[0,1,2];parents=[None]*3;E=[(0,1),(1,2),(0,2)]
    for v in range(3,n):
        u,w=rng.choice(E)
        parents.append((u,w));B.append(3-B[u]-B[w])
        E.extend([(u,v),(w,v)])
    direct={e for e in E if rng.randrange(2)}
    ret=[rng.randrange(2) for _ in B]
    bundles={};pieces=[];direct_colors={}
    def add(u,v,L):
        p=[u,v,L,B[u],B[v] if v is not None else None]
        pieces.append(p);return p
    for u,v in E:
        bundles[u,v]=[add(u,v,rng.choice(("D",3))) for _ in range(1+rng.randrange(3))]
        for _ in range(rng.randrange(3)):add(u,v,rng.randrange(4,9))
    for u in range(n):
        for _ in range(rng.randrange(4)):add(u,None,rng.randrange(1,8))
        for _ in range(rng.randrange(3)):add(u,u,rng.randrange(4,9))
        if ret[u]:
            p=add(u,u,3);p[4]=(B[u]+2)%3
    for _ in range(n//2):
        u,v=rng.sample(range(n),2);add(u,v,rng.randrange(4,9))
    mask=sum((tuple(sorted((b,(b+1)%3))) in direct)<<b for b in C)
    ep,ds=root(mask,sum(ret[b]<<b for b in C))
    for b in C:
        j=(b+1)%3;e=tuple(sorted((b,j)))
        p=bundles[e][0];p[3:]=ep[b] if b<j else ep[b][::-1]
        if ds[b]<3:direct_colors[e]=ds[b]
    for v in range(3,n):
        f,g=parents[v]
        if B[f]!=(B[v]+1)%3:f,g=g,f
        ef=(f,v);eg=(g,v)
        hf=int(ef in direct);hg=int(eg in direct)
        if hf:direct_colors[ef]=B[f]
        if hg:direct_colors[eg]=B[g]
        if not hf:bundles[eg][0][4]=B[f]
        if (hg+ret[v])%2:bundles[ef][0][4]=B[g]
    assert set(direct_colors)==direct
    P=[[0]*3 for _ in B]
    for (u,v),c in direct_colors.items():P[u][c]+=1;P[v][c]+=1
    for u,v,L,a,z in pieces:
        P[u][a]+=1
        if v is not None:P[v][z]+=1
    for u,b in enumerate(B):
        assert P[u][(b+1)%3]==1 and P[u][(b+2)%3] in (0,2)
    A=[[0]*3 for _ in B];edges=[]
    def fresh():A.append([0]*3);return len(A)-1
    def edge(u,v,c):
        assert u!=v
        A[u][c]+=1;A[v][c]+=1;edges.append(tuple(sorted((u,v))))
    def ok(u,cs):
        b=B[u];return local(b,P[u][(b+1)%3],P[u][(b+2)%3],cs)
    for (u,v),c in direct_colors.items():edge(u,v,c)
    for u,v,L,a,z in pieces:
        if L=="D":
            assert a!=z
            l=next(l for l in C if ok(u,[a,z,l]) and ok(v,[a,z,l]))
            w=fresh();q=fresh()
            edge(u,w,a);edge(v,w,z);edge(w,q,l)
            continue
        if v is None:
            word=[a]
            if L>1:
                word.append(next(l for l in C if ok(u,[a,l])))
                while len(word)<L:word.append(next(l for l in C if l!=word[-2]))
            v=fresh()
        else:
            word=next([a,*w,z] for w in product(C,repeat=L-2)
                      if ok(u,[a,w[0]]) and ok(v,[w[-1],z])
                      and all(x!=y for x,y in zip([a,*w,z],[a,*w,z][2:])))
        cur=u
        for i,c in enumerate(word):
            nxt=v if i==len(word)-1 else fresh()
            edge(cur,nxt,c);cur=nxt
    assert A[:n]==P
    assert len(set(edges))==len(edges)
    assert all(any(unit(x,y) for x,y in zip(A[u],A[v])) for u,v in edges)
    return len(edges)

if __name__=="__main__":
    exact()
    total=sum(literal(102000+i,3+i%40) for i in range(1000))
    print("PASS 1000 literal graphs, %d actual unit-edge comparisons"%total)
