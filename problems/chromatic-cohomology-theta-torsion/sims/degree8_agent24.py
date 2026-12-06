#!/usr/bin/env python3
"""Polyhedral relation blocks with octahedral boundary subdivisions: degree <=8.
Uses exact integral sparse elimination on literal Dowker 3-skeleta."""
from itertools import product,combinations
from collections import Counter,defaultdict
from heapq import heappush,heappop
from sparse_direct_agent24 import presentation,parity

BITS=list(product(range(2),repeat=3))

def blocks():
    V=list(product(range(4),range(2),range(2),range(2)));D={v:i for i,v in enumerate(V)}
    F=[]
    for axis in (1,2,3):
        for z in range(2):
            for i in range(3):
                C=[]
                for b in BITS:
                    v=list(b);v[0]+=i;v.insert(axis,z);C.append(D[tuple(v)])
                F.append(tuple(C))
    # Cut the two opposite corner tetrahedra of end cube x=0 and one at x=3.
    F.append(tuple(D[(0,*b)] for b in BITS if 1<=sum(b)<=2))
    F.append(tuple(D[(3,*b)] for b in BITS if sum(b)>=1))
    H=[tuple(D[(0,*b)] for b in BITS if sum(b)<=1),
       tuple(D[(0,*b)] for b in BITS if sum(b)>=2),
       tuple(D[(3,*b)] for b in BITS if sum(b)<=1)]
    # All boundary tetra orderings here are sorted local indices. Their signs
    # in the oriented 4D box boundary are computed by determinant of 3D corners.
    def det3(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    def oldsign(h):
        p=[V[v] for v in h];d=[tuple(q[i]-p[0][i] for i in (1,2,3)) for q in p[1:]]
        z=det3(*d)*(1 if p[0][0]==3 else -1)
        assert abs(z)==1;return z
    # Boundary of puncture is negative of removed oriented cube/tetra.
    S=[-oldsign(h) for h in H];B=[];attach={};n=32
    for j,h in enumerate(H):
        t=tuple(range(n,n+4));n+=4;B.append(t)
        for a in combinations(range(4),3):
            attach[len(F)]=[(j,a)];F.append(tuple(h[i] for i in a)+tuple(t[i] for i in a))
    assert len(F)==32 and n==44 and len(set(v for h in H for v in h))==12
    assert max(Counter(v for c in F for v in c).values())<=7
    tern=(F,B,n,S,attach)
    F=[];attach={}
    for a in combinations(range(4),3):
        attach[len(F)]=[(0,a),(1,a)];F.append(tuple(a)+tuple(i+4 for i in a))
    binary=(F,[(0,1,2,3),(4,5,6,7)],8,[-1,1],attach)
    unary=([(0,1,2,3)],[(0,1,2,3)],4,[1],{})
    return {1:unary,2:binary,3:tern}

BLOCKS=blocks()

def octa_interface(axis,sgn):
    """Map tetra boundary old ranks to other axes; low axis labels subdivide
    opposite pairs of old edges. Determine degree by signed triangle chains."""
    j,k=[i for i in range(3) if i!=axis]
    h=[2*j,2*j+1,2*k,2*k+1];low={frozenset(h[:2]):2*axis,frozenset(h[2:]):2*axis+1}
    # Each old tetra triangle is split along its opposite-pair edge.
    # Degree of resulting oriented triangles relative to octa boundary.
    # An ordered octa face has geometric sign parity of axes times product signs.
    def deg(h):
        vals=[]
        for i in range(4):
            a=[v for z,v in enumerate(h) if z!=i]
            for z in range(3):
                x,y,w=a[z],a[(z+1)%3],a[(z+2)%3]
                if frozenset((x,y)) not in low:continue
                m=low[frozenset((x,y))]
                for t in ((x,m,w),(m,y,w)):
                    assert len({v//2 for v in t})==3
                    vals.append((-1)**i*parity(tuple(v//2 for v in t))*(-1)**sum(v%2 for v in t))
        assert len(vals)==8 and len(set(vals))==1;return vals[0]
    if deg(h)!=sgn:h[0],h[1]=h[1],h[0]
    assert deg(h)==sgn
    return h,low

def graph8(N):
    g,rel,k,b=presentation(N);req=defaultdict(list)
    for e,row in enumerate(rel):
        for j,(v,s) in enumerate(row):req[v].append((e,j,s))
    off={};size=0;maps={};lows={}
    for v in range(g):
        a=req[v];off[v]=size;size+=6 if len(a)==3 else 4
        for i,(e,j,s) in enumerate(a):
            _,_,_,S,_=BLOCKS[len(rel[e])];sgn=s*S[j]
            if len(a)==3:
                h,low=octa_interface(i,sgn);maps[e,j]=[off[v]+u for u in h]
                lows[e,j]={frozenset(off[v]+u for u in p):off[v]+q for p,q in low.items()}
            else:
                h=[0,1,2,3]
                if sgn==-1:h[0],h[1]=h[1],h[0]
                maps[e,j]=[off[v]+u for u in h]
    F=[]
    for e,row in enumerate(rel):
        cells,bd,n,S,at=BLOCKS[len(row)];M={u:w for j,h in enumerate(bd) for u,w in zip(h,maps[e,j])}
        for u in range(n):
            if u not in M:M[u]=size;size+=1
        for i,c in enumerate(cells):
            C=set(M[u] for u in c)
            for j,a in at.get(i,[]):
                if (e,j) in lows:
                    T={maps[e,j][r] for r in a};match=[m for p,m in lows[e,j].items() if p<=T]
                    assert len(match)==1;C.add(match[0])
            assert len(C)<=8;F.append(tuple(sorted(C)))
    d=Counter(v for c in F for v in c)
    assert len(d)==size==46*k+42*b+2 and max(d.values())<=8
    assert len(F)==40*k+36*b+1 and sum(map(len,F))==289*k+265*b-8
    assert all(d[off[v]+i]==8 for v,a in req.items() if len(a)==3 for i in range(6))
    return F,size

def fast_smith(cols):
    inv=defaultdict(set)
    for j,c in enumerate(cols):
        for i in c:inv[i].add(j)
    heap=[]
    for i,S in inv.items():heappush(heap,(len(S),i))
    while heap:
        d,i=heappop(heap)
        if d!=len(inv[i]) or d==0:continue
        js=[j for j in inv[i] if abs(cols[j][i])==1]
        if not js:continue
        j=min(js,key=lambda j:len(cols[j]));c=cols[j];p=c[i];changed=set(c)
        for k in list(inv[i]-{j}):
            col=cols[k];a=col[i]*p
            for u,b in c.items():
                v=col.get(u,0)-a*b
                if v:col[u]=v;inv[u].add(k)
                else:col.pop(u,None);inv[u].discard(k)
        for u in c:inv[u].discard(j)
        cols[j]={}
        for u in changed:
            if inv[u]:heappush(heap,(len(inv[u]),u))
    rem=[c for c in cols if c];rr=sorted({i for c in rem for i in c})
    if not rem:return [],(0,0)
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    M=Matrix([[c.get(i,0) for c in rem] for i in rr]);D=smith_normal_form(M,domain=ZZ)
    return [abs(int(D[i,i])) for i in range(min(D.shape)) if abs(D[i,i])>1],M.shape

def literal(F):
    # Vertex-side Dowker complex: each cell contributes a full simplex.
    T={t for c in F for t in combinations(c,4)};rows={};cols=[]
    for t in sorted(T):
        col={}
        for i in range(4):col[rows.setdefault(t[:i]+t[i+1:],len(rows))]=(-1)**i
        cols.append(col)
    return fast_smith(cols)

if __name__=='__main__':
    import sys
    Ns=list(map(int,sys.argv[1:])) or list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**64-59]
    for N in Ns:
        F,n=graph8(N);t,shape=literal(F);assert t==[N],(N,t,shape)
        print(N,n+len(F),sum(map(len,F)),max(Counter(v for c in F for v in c).values()),max(map(len,F)),shape,t,flush=True)
    print('PASS literal Dowker',len(Ns),flush=True)
