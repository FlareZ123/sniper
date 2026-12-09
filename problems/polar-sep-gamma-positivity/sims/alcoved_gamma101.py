"""Exact directed Gorenstein type-A alcoved gamma-positivity regression.
Pure Python, no dependencies. All graph/order/height/point counts integral.
"""
from collections import Counter
from itertools import product
from math import comb, factorial, prod
import random


def distances(n, arcs):
    inf = 10**9
    D = [[0 if i == j else inf for j in range(n)] for i in range(n)]
    for i, j, c in arcs:
        D[i][j] = min(D[i][j], c)
    for k in range(n):
        for i in range(n):
            for j in range(n):
                if D[i][k] != inf and D[k][j] != inf:
                    D[i][j] = min(D[i][j], D[i][k]+D[k][j])
    if any(x == inf for row in D for x in row):
        return None
    assert all(D[i][i] == 0 for i in range(n))
    return D


def potentials(n, arcs, D, t, height=False):
    # Directed inequality x[i]-x[j] <= t*c.  For heights t=1
    # additionally enforce strict root-incoming quotient bound c-1.
    lo = [-t*D[0][i] for i in range(n)]
    hi = [t*D[i][0] for i in range(n)]
    inc = [[] for _ in range(n)]
    for i,j,c in arcs:
        c *= t
        if height and j == 0:
            c -= 1
            hi[i] = min(hi[i],c)
        inc[i].append((j,c,1));inc[j].append((i,c,-1))
    order=sorted(range(1,n),key=lambda i:hi[i]-lo[i])
    x=[None]*n;x[0]=0
    def rec(k):
        if k==len(order):
            yield tuple(x);return
        v=order[k];a,b=lo[v],hi[v]
        for u,c,direction in inc[v]:
            if x[u] is None:continue
            if direction==1:b=min(b,x[u]+c)
            else:a=max(a,x[u]-c)
        for z in range(a,b+1):
            x[v]=z;yield from rec(k+1)
        x[v]=None
    yield from rec(0)


def extensions(n, arcs, h):
    pre=[0]*n
    for a,b,c in arcs:
        if a and b and h[a]-h[b]==c:pre[b]|=1<<a
    def rec(mask,seq):
        if len(seq)==n-1:yield tuple(seq);return
        for i in range(1,n):
            if not (mask>>i)&1 and pre[i]&mask==pre[i]:
                seq.append(i);yield from rec(mask|(1<<i),seq);seq.pop()
    yield from rec(1,[])


def convolve(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c


def eulerian(m):
    a=[1]
    for n in range(2,m+1):
        a=[(i+1)*(a[i] if i<len(a) else 0)+(n-i)*(a[i-1] if i else 0) for i in range(n)]
    return a


def gamma(h):
    d=len(h)-1;a=h[:];out=[]
    for k in range(d//2+1):
        c=a[k];out.append(c)
        for j in range(d-2*k+1):a[k+j]-=c*comb(d-2*k,j)
    assert all(v==0 for v in a),(h,a)
    return out


def add(dest,src,shift):
    assert shift>=0 and len(src)+shift<=len(dest)
    for j,c in enumerate(src):dest[shift+j]+=c


def runclass(p,seq):
    groups=[]
    for v in seq:
        if groups and groups[-1][0]==p[v]:groups[-1][1].append(v)
        else:groups.append((p[v],[v]))
    return tuple((p,tuple(sorted(vs))) for p,vs in groups)


def formula(n,k,m,arcs,D):
    d=n-1;odd=k%2;s=(k-1)//2 # T=t+s in both parity cases
    degree=d+1-k;center=d if odd else d-1
    F=[0]*(center+1);B=[0]*(center+1);L=[0]*center;H=[0]*center
    parts={};hs=list(potentials(n,arcs,D,1,height=True));Hs=set(hs)
    for h in hs:
        p=tuple((m[i]-k*h[i])%2 for i in range(n));counts=Counter()
        for a,b,c in arcs:
            if h[a]-h[b]==c:assert p[a]!=p[b]
        for seq in extensions(n,arcs,h):
            lab=[(p[v],v) for v in seq]
            desc=sum(lab[i]>lab[i+1] for i in range(len(seq)-1))+(p[seq[-1]] if odd and seq else 0)
            assert s<=desc<=center-s,(n,k,m,arcs,h,seq,desc,s,center)
            F[desc]+=1;counts[runclass(p,seq)]+=1
        for cl,cnt in counts.items():
            assert cnt==prod(factorial(len(vs)) for p,vs in cl)
            parts[h,cl]=cnt
            aa=sum(p==0 for p,_ in cl);bb=len(cl)-aa
            v=[1]
            for _,vs in cl:v=convolve(v,eulerian(len(vs)))
            cross=bb-(0 if odd or not cl else cl[-1][0])
            parameter=2*cross+len(v)-1
            if parameter==center:add(B,v,cross)
            elif parameter==center-1:add(L,v,cross)
            else:
                assert parameter==center+1
                add(H,v,cross-1)
    assert L==H,(n,k,m,arcs,L,H)
    assert all(c>=0 for c in gamma(B))
    assert all(c>=0 for c in gamma(L)) if center else not L
    reconstruct=B[:]
    if L:add(reconstruct,convolve(L,[1,1]),0)
    assert reconstruct==F,(F,reconstruct)
    assert all(c==0 for c in F[:s]) and all(c==0 for c in F[s+degree+1:])
    hstar=F[s:s+degree+1]
    assert all(c>=0 for c in gamma(hstar))
    return hstar,Hs,parts


def direct(n,k,arcs,D):
    # Independent literal polytope integer points, full numerator,
    # no symmetry shortcut. One extra coefficient verifies trailing zero.
    degree=n-k
    vals=[sum(1 for _ in potentials(n,arcs,D,t)) for t in range(degree+2)]
    h=[sum((-1)**j*comb(n,j)*vals[i-j] for j in range(i+1)) for i in range(degree+2)]
    assert h[-1]==0
    return h[:-1]


def verify(n,k,m,arcs,D,check_reflection=False):
    assert all(k*c-m[a]+m[b]==1 for a,b,c in arcs)
    h,Hs,parts=formula(n,k,m,arcs,D)
    assert h==direct(n,k,arcs,D),(n,k,m,arcs,h)
    if check_reflection:
        mt=tuple(-x for x in m);at=[(b,a,c) for a,b,c in arcs];Dt=[list(x) for x in zip(*D)]
        h2,Hs2,parts2=formula(n,k,mt,at,Dt)
        assert h2==h
        for (height,cl),cnt in parts.items():
            ht=(0,)+tuple(-1-x for x in height[1:]);ct=tuple(((k-p)%2,vs) for p,vs in reversed(cl))
            assert ht in Hs2 and parts2[ht,ct]==cnt
    return len(Hs),len(parts)


def main():
    tested=Counter();nh=nc=0
    for n in range(2,5):
        for k in range(1,n+1):
            for colors in product(range(k),repeat=n-1):
                m=(0,)+colors
                if len(set(m))<k:continue
                possible=[(i,j,(1+m[i]-m[j])//k) for i in range(n) for j in range(n) if i!=j and (m[j]-m[i]-1)%k==0]
                for mask in range(1<<len(possible)):
                    arcs=[a for i,a in enumerate(possible) if mask>>i&1]
                    D=distances(n,arcs)
                    if D is None:continue
                    h,c=verify(n,k,m,arcs,D,True);tested[n,k]+=1;nh+=h;nc+=c
            print('exhaustive',n,k,tested[n,k],'total',sum(tested.values()),'heights',nh,'classes',nc,flush=True)
    rng=random.Random(101)
    # Random color-compatible strongly connected directed graphs, including
    # translated polytopes (arbitrary negative integral facet constants).
    for n,count in [(5,45),(6,25),(7,12)]:
        for _ in range(count):
            k=rng.randrange(1,n+1);m=[0]+list(range(1,k))+[rng.randrange(k) for _ in range(n-k)]
            tail=m[1:];rng.shuffle(tail);m[1:]=tail # root stays color 0
            while True:
                probability=rng.uniform(.55,1)
                arcs=[(i,j,(1+m[i]-m[j])//k) for i in range(n) for j in range(n) if i!=j and (m[j]-m[i]-1)%k==0 and rng.random()<probability]
                D=distances(n,arcs)
                if D is not None:break
            sh=[0]+[rng.randint(-2,2) for _ in range(n-1)]
            arcs=[(i,j,c+sh[i]-sh[j]) for i,j,c in arcs]
            m=tuple(m[i]+k*sh[i] for i in range(n));D=distances(n,arcs)
            h,c=verify(n,k,m,arcs,D,True);tested[n,k]+=1;nh+=h;nc+=c
        print('random',n,'total',sum(tested.values()),'heights',nh,'classes',nc,flush=True)
    print('PASS',sum(tested.values()),'digraphs;',nh,'height vectors;',nc,'run classes;',dict(tested),flush=True)

if __name__=='__main__':main()
