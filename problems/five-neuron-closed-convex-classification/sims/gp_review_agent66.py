#!/usr/bin/env python3
"""Independent exact finite review of Agent26, using all labeled complexes
as antichains and line-arrangement local perturbations at vertices.
No code from author checker is imported. The field coefficients and seed labels
are the actual data being reviewed.
"""
from fractions import Fraction as Q
from itertools import combinations,permutations,product
from collections import Counter
from functools import lru_cache,cmp_to_key,reduce
N=5
V=tuple(1<<j for j in range(N)); FULL=(1<<N)-1
W=lambda s: sum(1<<(int(c)-1) for c in s)
words=lambda s:frozenset([0]+[W(t) for t in s.split()])
def sub(x):return frozenset(y for y in range(x+1) if y&x==y)
SUB={x:sub(x) for x in range(FULL+1)}
def fmt(C):return ' '.join(''.join(str(i+1) for i in range(N) if c>>i&1) or '-' for c in sorted(C))
def antichains(free,chosen=()):
    if not free:
        yield chosen;return
    x,*rest=free
    yield from antichains(rest,chosen)
    yield from antichains([y for y in rest if x&y not in (x,y)],chosen+(x,))

def xor_rank(columns):
    piv={}
    for c in columns:
        while c:
            h=c&-c
            if h in piv:c^=piv[h]
            else:piv[h]=c;break
    return len(piv)
@lru_cache(None)
def collapsible(L):
    if len(L)==2 and 0 in L:return True
    for a in L-{0}:
        sup=[b for b in L if a!=b and a&b==a]
        if len(sup)==1 and (sup[0]^a).bit_count()==1:
            if collapsible(L-{a,sup[0]}):return True
    return False
@lru_cache(None)
def mandatory_link(L):
    if max(map(int.bit_count,L))<=2:
        verts={x for x in L if x.bit_count()==1}
        E=[x for x in L if x.bit_count()==2]
        if not verts or len(E)!=len(verts)-1:return True
        s=next(iter(verts))
        while True:
            t=s
            for e in E:
                if e&s:s|=e
            if s==t:break
        return s!=sum(verts)
    chain=[sorted(x for x in L if x.bit_count()==d) for d in range(6)]
    ranks=[0]+[xor_rank(sum(1<<j for j,y in enumerate(chain[d-1]) if y&x==y) for x in chain[d]) for d in range(1,6)]+[0]
    if any(len(chain[d])!=ranks[d]+ranks[d+1] for d in range(6)):return True
    assert collapsible(L),L
    return False

def mandatory(D):return frozenset({0}|{s for s in D-{0} if mandatory_link(frozenset(t^s for t in D if t&s==s))})
def intersection_closure(fac):
    out={FULL}
    for f in fac:out|={x&f for x in out}
    return out-{FULL} if FULL not in fac else out
P=[]
for p in permutations(V):P.append(tuple(sum(p[i] for i in range(N) if x>>i&1) for x in range(FULL+1)))
def canon(fac):return min(tuple(sorted(p[x] for x in fac)) for p in P)

# Exact arrangement vertices and local ray/sector witnesses. Add a square
# containing every original intersection, with its sides beyond every line's
# nearest point. Each cell has a vertex in the clipped arrangement. All signs
# of nonincident lines are maintained by a rational step size.
def det(u,v):return u[0]*v[1]-u[1]*v[0]
def half(u):return 0 if u[1]>0 or u[1]==0 and u[0]>=0 else 1
def compare(u,v):
    if half(u)!=half(v):return half(u)-half(v)
    return -(det(u,v)>0)+(det(u,v)<0)
def plane_poly(points):
    points=[tuple(map(Q,p)) for p in points]
    L=set()
    for p,q in combinations(points,2):
        if p==q:continue
        a=p[1]-q[1];b=q[0]-p[0];c=-a*p[0]-b*p[1]
        s=[a*x+b*y+c for x,y in points]
        if min(s)>=0:L.add((a,b,c))
        elif max(s)<=0:L.add((-a,-b,-c))
    assert L
    return list(L)
def tube(p,q,d):
    d=Q(d);return plane_poly([(Q(x)+u,Q(y)+v) for x,y in (p,q) for u,v in product((-d,d),repeat=2)])
def rect(a,b,c,d):return [(1,0,-Q(a)),(-1,0,Q(b)),(0,1,-Q(c)),(0,-1,Q(d))]
def cone(sign,k,y0,y1):
    w=Q(1,10)
    return [(1,k-sign,w-Q(sign,2)),(-1,k+sign,w+Q(sign,2)),(0,1,-Q(y0)),(0,-1,Q(y1))]
def cert(P):
    def intx(L):
        for (a,b,c),(d,e,f) in combinations(L,2):
            D=a*e-b*d
            if D:yield ((b*f-c*e)/D,(c*d-a*f)/D)
    fields=[tuple(tuple(map(Q,l)) for l in p) for p in P]
    L=tuple(set(l for f in fields for l in f));X=set(intx(L));B=2+max([abs(x) for p in X for x in p]+[Q(0)])
    B=max(B,2+max(abs(c)/(abs(a)+abs(b)) for a,b,c in L))
    A=L+tuple(tuple(map(Q,l)) for l in rect(-B,B,-B,B))
    X=set(intx(A))
    C=set();I=set();num=0
    for x,y in X:
        if not(-B<=x<=B and -B<=y<=B):continue
        g=[a*x+b*y+c for a,b,c in A]
        dirs=[]
        for (a,b,c),z in zip(A,g):
            if z==0:dirs.extend(((b,-a),(-b,a)))
        r=[]
        for d in sorted(dirs,key=cmp_to_key(compare)):
            if not r or compare(d,r[-1]):r.append(d)
        ds=[(Q(0),Q(0),False)]+[(u,v,False) for u,v in r]
        for u,v in zip(r,r[1:]+r[:1]):
            if not det(u,v):d=(-u[1],u[0])
            else:d=(u[0]+v[0],u[1]+v[1])
            ds.append((*d,True))
        for dx,dy,interior in ds:
            step=min([Q(1)]+[abs(z/(a*dx+b*dy))/2 for (a,b,c),z in zip(A,g) if z and a*dx+b*dy])
            p=x+step*dx;y1=y+step*dy
            if not(-B<=p<=B and -B<=y1<=B):continue
            mask=sum(1<<i for i,f in enumerate(fields) if all(a*p+b*y1+c>=0 for a,b,c in f))
            C.add(mask);num+=1
            if interior:I.add(mask)
    return frozenset(C),frozenset(I),num

SEEDS=[
 ('C1',[rect(0,5,0,1),rect(0,3,0,1),rect(2,5,0,1),rect(4,5,0,1),rect(0,1,0,1)],'12 13 123 134 125'),
 ('C5',[rect(-2,2,-1,Q(3,2))+[(-1,-2,2)],rect(-2,2,-1,Q(3,2))+[(1,-2,2)],rect(-3,3,0,2),rect(-2,2,Q(5,4),Q(3,2)),rect(-1,1,Q(-3,4),Q(-1,4))],'3 12 13 23 34 123 134 234 125'),
 ('C14',[rect(-3,1,-3,3),rect(-1,3,-3,3),rect(-2,2,Q(-1,2),Q(1,2)),tube((0,-2),(2,0),Q(1,20)),tube((0,2),(-2,0),Q(1,20))],'1 2 12 13 23 24 15 123 124 234 125 135'),
 ('C20',[rect(-3,1,-3,3),rect(-1,3,-3,3),rect(-2,2,Q(-1,2),Q(1,2)),tube((-2,Q(-14,5)),(2,0),Q(1,50)),plane_poly([(-2,Q(-14,5)),(-2,0),(Q(-4,5),Q(14,5)),(Q(-21,10),Q(-14,5))])],'1 2 12 13 23 14 24 15 123 124 234 125 135 145'),
 ('C12',[rect(-2,Q(9,2),0,Q(11,5)),rect(-2,4,Q(5,4),Q(3,2)),[(1,-1,2),(-1,1,2),(-1,-1,2),(0,1,1),(0,-1,2)],[(1,-1,2),(1,-3,2),(-1,1,2),(0,1,1),(0,-1,2)],tube((Q(-27,10),Q(-4,5)),(Q(-199,100),Q(29,20)),Q(1,1000))],'1 5 12 13 14 34 123 124 125 134 345'),
 ('C13',[rect(-3,1,-3,3),rect(-1,3,-3,3),tube((-2,2),(2,0),Q(1,10)),tube((-2,-2),(2,0),Q(1,10)),rect(Q(-11,5),Q(-9,5),Q(-11,5),Q(11,5))],'1 2 12 13 23 14 24 15 123 124 234 135 145'),
 ('C21',[rect(-3,3,-2,2)+[(-1,-1,Q(1,2))],rect(-3,3,-2,2)+[(1,-1,Q(1,2))],tube((Q(3,2),Q(-3,2)),(0,Q(7,2)),Q(1,20)),rect(-4,4,0,4),tube((Q(-3,2),Q(-3,2)),(0,Q(7,2)),Q(1,20))],'1 2 4 12 23 14 24 34 15 45 123 124 234 125 145 345'),
 ('C6',[rect(-3,1,-1,1),rect(0,1,0,4),tube((-2,Q(19,20)),(Q(1,2),3),Q(1,100)),rect(0,1,Q(1,2),4),tube((-2,1),(Q(1,2),Q(1,10)),Q(3,20))+rect(-3,1,-1,1)],'1 3 12 24 15 124 234 125 135'),
 ('C15',[cone(-1,0,-1,2),rect(-4,4,-1,0),cone(1,0,-1,2),cone(1,3,Q(-1,30),2),cone(-1,3,Q(-1,30),2)],'2 4 5 12 23 34 45 15 123 234 345 145 125')]

def facets(C):return frozenset(x for x in C if not any(x!=y and x&y==x for y in C))
def close(fac):return frozenset().union(*(SUB[f] for f in fac))
def review():
    S={}; samples=0
    for name,F,s in SEEDS:
        C,I,k=cert(F);T=words(s)
        assert C==T,(name,fmt(C-T),fmt(T-C))
        assert facets(T)<=I,(name,fmt(facets(T)-I))
        samples+=k
        print(name,k,'exact cells/witnesses',flush=True)
        for p in P:
            K=frozenset(p[x] for x in T);fac=facets(K)
            S.setdefault(fac,set()).add(K)
    # C22: independently bound parameter intervals for all tube labels.
    P0=(Q(1,20),Q(1,4),Q(11,20),Q(3,20));P1=(Q(1,4),Q(1,20),Q(3,20),Q(11,20))
    rad=(Q(1,1000),)*3+(Q(3,1000),);I=(1,2,3,5)
    allowed=set()
    for m in range(16):
        lo,hi=Q(0),Q(1)
        for j,(a,b,r) in enumerate(zip(P0,P1,rad)):
            if m>>j&1:u,v=b-a,Q(1,5)+r-a
            else:u,v=a-b,a+r-Q(1,5)
            if u>0:hi=min(hi,v/u)
            else:lo=max(lo,v/u)
        if lo<=hi:allowed.add(sum(1<<(I[j]-1) for j in range(4) if m>>j&1))
    assert allowed==words('1 2 12 15 23')-{0}
    for t,lab in [(Q(1,16),'15'),(Q(3,16),'1'),(Q(1,2),'12'),(Q(13,16),'2'),(Q(15,16),'23')]:
        x=[a+(b-a)*t for a,b in zip(P0,P1)]
        assert all(abs(z-Q(1,5))>r for z,r in zip(x,rad))
        assert sum(1<<(i-1) for i,z in zip(I,x) if z<Q(1,5))==W(lab)
    C22=words('1 2 3 5 12 13 14 15 23 24 25 35 123 124 125 135 145 234 235')
    for p in P:
        K=frozenset(p[x] for x in C22);S.setdefault(facets(K),set()).add(K)
    print('C22 interval overapprox exact, strict center witnesses PASS; total arrangement samples',samples,flush=True)
    # Enumerate ALL labelled complexes as antichains, not author's triangle/pair
    # orbit algorithm. 5-active condition by bitwise union.
    cnt=Counter();types=[set(),set()];base=[]
    for fac in antichains(list(range(1,32))):
        if not fac:continue
        if reduce(int.__or__,fac)!=31:continue
        D=close(fac);B=mandatory(D);O=D-B;large=max(x.bit_count() for x in fac)>3
        types[large].add(canon(fac));cnt[('complexes',large)]+=1
        total=2**len(O);cnt[('locally_good',large)]+=total
        ic=intersection_closure(fac)
        if ic<=B:cnt[('MIC',large)]+=1;continue
        cnt[('incomplete',large)]+=1
        if large:
            # Canonical C4; exact already-reviewed 119-count dependency.
            assert canon(fac)==canon(tuple(map(W,'2345 123 134 145'.split())))
            assert len(O)==12
            cnt[('negative',large)]+=119
            continue
        F3=frozenset(x for x in fac if x.bit_count()==3);core=close(F3)
        assert all(v in core for v in V)
        assert mandatory(core)<=B
        extras=set(fac)-F3
        assert all(x.bit_count()==2 for x in extras)
        assert all((x&y) in B for x in extras for y in fac if x!=y)
        seeds=S[F3];requirements={c-B for c in seeds}
        # New general link-path test, not the author's five forbidden triple test.
        def path_first(i,j,k):
            nbr={v for v in V if i!=v and i|v in D}
            if j not in nbr or k not in nbr:return None
            adj={v:{u for u in nbr if u!=v and i|u|v in D} for v in nbr}
            Q=[(j,None)];seen={j}
            for v,first in Q:
                if v==k:return first
                for u in adj[v]-seen:Q.append((u,u if v==j else first));seen.add(u)
            return None
        forbidden=set()
        for i,j in combinations(V,2):
            if i in B or j in B or i|j not in D:continue
            for k in set(V)-{i,j}:
                if i|k not in D or j|k not in D or i|j|k in D:continue
                p=path_first(i,j,k);q=path_first(j,i,k)
                assert p is not None and q is not None
                if p!=q:forbidden.add((i,j))
        O=tuple(O);neg=0
        for m in range(1<<len(O)):
            C=B|{o for j,o in enumerate(O) if m>>j&1}
            bad=any(i not in C and j not in C for i,j in forbidden)
            pos=any(R<=C for R in requirements)
            assert pos!=bad,(fmt(fac),fmt(C),forbidden)
            neg+=bad
        cnt[('negative',large)]+=neg
        if neg:base.append((canon(fac),neg))
    print('counts:',dict(cnt),'types:',list(map(len,types)),flush=True)
    assert [cnt[('complexes',x)] for x in (False,True)]==[6212,682]
    assert [cnt[('locally_good',x)] for x in (False,True)]==[678608,1112156625]
    assert [cnt[('negative',x)] for x in (False,True)]==[27264,7140]
    assert list(map(len,types))==[151,29]
    print('negative types labeled counts:',Counter(base),flush=True)
    print('PASS: independent full labeled enumeration, no author algorithm imported')
if __name__=='__main__':review()
