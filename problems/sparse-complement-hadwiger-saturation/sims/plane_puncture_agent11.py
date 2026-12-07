"""Check explicit lower-bound minor models for the punctured plane theorem.
Prime fields and GF(4), GF(8); no search for upper bounds.
"""
from itertools import combinations
from random import Random

def plane(q):
    binary = {4: 0b111, 8: 0b1011}
    if q in binary:
        def mul(a,b):
            c=0
            while b:
                if b&1: c ^= a
                b >>= 1; a <<= 1
                if a&q: a ^= binary[q]
            return c
        def dot(x,y):
            return mul(x[0],y[0]) ^ mul(x[1],y[1]) ^ mul(x[2],y[2])
    else:
        assert q>1 and all(q%d for d in range(2,q))
        def dot(x,y): return sum(a*b for a,b in zip(x,y))%q
    coords=[(1,a,b) for a in range(q) for b in range(q)]+[(0,1,a) for a in range(q)]+[(0,0,1)]
    m=len(coords)
    inc=[{j for j,y in enumerate(coords) if dot(x,y)==0} for x in coords]
    assert all(len(s)==q+1 for s in inc)
    return inc

def match(selected, lines):
    owners={}
    def augment(i,seen):
        for l in lines:
            if l==selected[i][1] or l in seen: continue
            seen.add(l)
            if l not in owners or augment(owners[l],seen):
                owners[l]=i; return True
        return False
    assert all(augment(i,set()) for i in range(len(selected)))
    return [(selected[i][0],l) for l,i in owners.items()]

def puncture(q,inc,P):
    m=len(inc); k=len(P); D=set(P)
    if (q+k)%2==0:
        D.add(next(p for p in range(m) if p not in D))
    p=next(p for p in range(m) if p not in D)
    lines=sorted(inc[p]); pencils={l:[] for l in lines}
    for x in range(m):
        if x==p or x in D: continue
        shared=inc[p]&inc[x]; assert len(shared)==1
        pencils[next(iter(shared))].append(x)
    counts={l:len(xs)%2 for l,xs in pencils.items()}
    remaining=len(lines)-sum(counts.values()); assert remaining>=0 and remaining%2==0
    for l,xs in pencils.items():
        delta=min(remaining,len(xs)-counts[l]); assert delta%2==0
        counts[l]+=delta; remaining-=delta
    assert remaining==0
    selected=[(x,l) for l,xs in pencils.items() for x in xs[:counts[l]]]
    B=[(p,)]+[(m+l,) for l in range(m) if l not in inc[p]]
    B += [(x,m+l) for x,l in match(selected,lines)]
    for l,xs in pencils.items():
        xs=xs[counts[l]:]
        B += list(zip(xs[::2],xs[1::2]))
    assert len(B)==(3*m-q-k)//2
    return B

def star(q,inc,p,l0):
    assert q%2==0 and l0 in inc[p]
    m=len(inc); lines=sorted(inc[p]-{l0})
    pencils={l:[] for l in inc[p]}
    for x in range(m):
        if x!=p: pencils[next(iter(inc[p]&inc[x]))].append(x)
    B=[(p,), (m+l0,)]+[(m+l,) for l in range(m) if l not in inc[p]]
    B += [(x,m+l) for x,l in zip(pencils[l0],lines)]
    for l in lines:
        xs=pencils[l]; B += list(zip(xs[::2],xs[1::2]))
    assert len(B)==(3*m-q+1)//2
    return B

def verify(inc,B,P=(),removed=()):
    m=len(inc); P=set(P); removed=set(removed)
    def adj(x,y):
        if x==y: return False
        if (x<m)==(y<m): return True
        if x>=m: x,y=y,x
        return y-m not in inc[x] or (x,y-m) in removed
    used=set()
    for X in B:
        assert len(X) in (1,2)
        for x in X:
            assert 0<=x<2*m and x not in P and x not in used
            used.add(x)
        if len(X)==2: assert adj(*X)
    for X,Y in combinations(B,2):
        assert any(adj(x,y) for x in X for y in Y)

if __name__=='__main__':
    rng=Random(20261207)
    for q in (2,3,4,5,7,8,11):
        inc=plane(q); m=len(inc); count=0
        for k in range(q+2):
            samples=combinations(range(m),k) if q<=3 else [tuple(rng.sample(range(m),k)) for _ in range(100)]
            for P in samples:
                verify(inc,puncture(q,inc,P),P); count+=1
        stars=0
        if q%2==0:
            for p in range(m):
                for l in inc[p]:
                    verify(inc,star(q,inc,p,l),removed=[(p,l)]); stars+=1
        print(f'q={q}: punctures={count}, one-edge star models={stars}',flush=True)
