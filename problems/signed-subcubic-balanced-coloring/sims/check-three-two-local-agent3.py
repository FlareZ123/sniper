#!/usr/bin/env python3
"""Finite local palette lemmas for the signed subcubic (3,2) theorem.
No external dependencies. Signs 0=positive, 1=negative; signed colors
+1,-1,+2,-2,+3,-3 are bits 0,...,5. Boundary edges are positive after
absorbing their signs into the exterior palettes. Every successful
assignment is checked against the original constraints.
"""
from itertools import combinations, permutations, product

P = [(1 << a) | (1 << b) for a,b in combinations(range(6),2) if a//2 != b//2]
assert len(P)==12
FULL=(1<<12)-1

def neg(m): return ((m&21)<<1)|((m&42)>>1)
def comp(a,b,s=0): return not (a & (b if s else neg(b)))
N = [[sum(1<<j for j,b in enumerate(P) if comp(a,b,s)) for a in P] for s in (0,1)]
S = [[0]*(FULL+1) for _ in range(2)]
for s in (0,1):
    for m in range(1,FULL+1):
        b=m&-m; S[s][m]=S[s][m^b]|N[s][b.bit_length()-1]

def solve(n,E,ss,bound):
    adj=[[] for _ in range(n)]
    for (a,b),s in zip(E,ss):
        adj[a].append((b,s)); adj[b].append((a,s))
    dom=[FULL]*n
    for v,p in bound: dom[v]&=N[0][p]
    if not all(dom): return None
    def rec(d,q):
        while q:
            v=q.pop()
            for u,s in adj[v]:
                z=d[u]&S[s][d[v]]
                if not z: return None
                if z!=d[u]: d[u]=z; q.add(u)
        vs=[i for i in range(n) if d[i].bit_count()>1]
        if not vs: return [x.bit_length()-1 for x in d]
        v=min(vs,key=lambda i:d[i].bit_count()); x=d[v]
        while x:
            b=x&-x; x^=b; f=d.copy(); f[v]=b
            r=rec(f,{v})
            if r is not None: return r
        return None
    r=rec(dom,set(v for v,p in bound))
    if r is not None:
        assert all(comp(P[r[a]],P[r[b]],s) for (a,b),s in zip(E,ss))
        assert all(comp(P[r[v]],P[p]) for v,p in bound)
    return r

def chords(n,E):
    par=list(range(n))
    def find(x):
        while par[x]!=x:x=par[x]
        return x
    C=[]
    for i,(a,b) in enumerate(E):
        a,b=find(a),find(b)
        if a==b:C.append(i)
        else:par[a]=b
    assert len({find(i) for i in range(n)})==1
    return C

def patch(n,E,ports,kind):
    ch=chords(n,E); k=len(ports); print(kind,'chords',ch,flush=True)
    for bits in range(1<<len(ch)):
        ss=[0]*len(E)
        for i,j in enumerate(ch):ss[j]=bits>>i&1
        cases=0;fail=[]
        for a in product(range(12),repeat=k-1):
            a=(0,)+a
            if kind=='square' and not (comp(P[a[0]],P[a[1]]) and comp(P[a[2]],P[a[3]])):continue
            cases+=1
            if solve(n,E,ss,list(zip(ports,a))) is None:fail.append(a)
        print(' ',bits,'cases',cases,'fail',fail,flush=True)
        assert cases==(300 if kind=='square' else 144)
        assert fail==([(0,5,0)] if kind=='cube-minus-vertex' and bits==7 else [])

def glue():
    group=[]
    for perm in permutations(range(3)):
        for s in product(range(2),repeat=3):
            def g(p):return sum(1<<(2*perm[i//2]+((i%2)^s[i//2])) for i in range(6) if p>>i&1)
            group.append([P.index(g(p)) for p in P])
    assert len({tuple(g) for g in group})==48
    fails=0
    for a,b,c,d in product(range(12),repeat=4):
        ok=any(N[0][a]>>g[c]&1 and N[0][b]>>g[d]&1 for g in group)
        expected=(a==b and P[d]==neg(P[c])) or (P[b]==neg(P[a]) and c==d)
        assert (not ok)==expected
        fails+=not ok
    print('glue cases',12**4,'failures',fails,flush=True)
    assert fails==288

def cube_missing_edge():
    pal=[(1,2),(1,-2),(1,3),(2,3),(2,-3),(-1,-3),(-1,2),(2,3)]
    masks=[sum(1<<(2*(abs(x)-1)+(x<0)) for x in p) for p in pal]
    for a in range(8):
        for i in range(3):
            b=a^(1<<i)
            if a<b and (a,b)!=(0,1):
                assert comp(masks[a],masks[b],(a&((1<<i)-1)).bit_count()%2), (a,b)
    assert masks[0]!=masks[1] and masks[0]!=neg(masks[1])
    print('cube-minus-edge witness verified',flush=True)

if __name__=='__main__':
    glue()
    patch(5,[(a,b) for a in range(2) for b in range(2,5)],[2,3,4],'K2,3')
    patch(7,[(0,1),(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(4,5),(4,6)],[3,5,6],'cube-minus-vertex')
    patch(4,[(0,1),(1,2),(2,3),(3,0)],[0,1,2,3],'square')
    cube_missing_edge()
