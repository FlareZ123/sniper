"""Independent exact IG-O2 check; full priority orders for positive boxes.
Run from sims/ with atlas32cert.json and source-masks JSON, no float assertions.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations
from collections import defaultdict
from functools import reduce
from operator import mul
import json, hashlib, sys
from pathlib import Path

N=6
V=range(N)
ED=list(combinations(V,2))
PERMS=list(permutations(V))
ALL=(1<<N)-1
SCALE=10**8
R=Q(1,10**6)
SOURCE_NEG={3,4,5,13,16,18,68}

def gitsha(b):
    return hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()

def adj(g):
    a=[1<<i for i in V]
    for k,(i,j) in enumerate(ED):
        if g>>k&1:a[i]|=1<<j;a[j]|=1<<i
    return a

def vs(s):return [i for i in V if s>>i&1]
def iss(g):
    a=adj(g)
    return [s for s in range(1,64) if all((a[i]&s)==1<<i for i in vs(s)) and reduce(int.__or__,(a[i] for i in vs(s)),0)==ALL]
def pg(g,p):
    return sum(1<<ED.index(tuple(sorted((p[i],p[j])))) for k,(i,j) in enumerate(ED) if g>>k&1)
def ps(s,p):return sum(1<<p[i] for i in vs(s))
def greedy(a,p):
    s=0
    for i in p:
        if not s&a[i]:s|=1<<i
    return s

def parts(items,maps):
    left=set(items);out=[]
    while left:
        i=min(left);block=sorted({m(i) for m in maps}); assert set(block)<=left
        out.append(block);left-=set(block)
    return out

def connected(g):
    a=adj(g);s=1
    while True:
        t=reduce(int.__or__,(a[i] for i in vs(s)),s)
        if t==s:return s==ALL
        s=t

def coverage(rows,source):
    import networkx as nx
    atlas=[(idx,sum(1<<ED.index(tuple(sorted(e))) for e in G.edges())) for idx,G in enumerate(nx.graph_atlas_g()) if len(G)==6 and nx.is_connected(G)]
    allm={r['index']:r['edge_mask'] for r in rows}
    assert len(allm)==45 and len(source)==67
    assert set(allm).isdisjoint(source) and set(allm)|set(source)==set(range(112))
    allm.update(source)
    for i,(idx,g) in enumerate(atlas):assert g==allm[i]
    for r in rows:assert atlas[r['index']][0]==r['atlas_index']
    # Independent exhaustive canonical-orbit traversal via 5 adjacent swaps.
    swap=[list(V) for _ in range(5)]
    for i,p in enumerate(swap):p[i],p[i+1]=p[i+1],p[i]
    edgeperm=[[ED.index(tuple(sorted((p[i],p[j])))) for i,j in ED] for p in swap]
    # Precompute split-half bit permutations to keep full closure fast.
    def move(g,p):return sum(1<<p[k] for k in range(15) if g>>k&1)
    remaining={g for g in range(32768) if connected(g)};total=len(remaining)
    for i,g in sorted(allm.items()):
        assert g in remaining
        todo=[g];orbit={g}
        while todo:
            h=todo.pop()
            for p in edgeperm:
                x=move(h,p)
                if x not in orbit:orbit.add(x);todo.append(x)
        assert orbit<=remaining;remaining-=orbit
    assert not remaining and total==26704
    print('coverage',total,len(allm),len(source)-len(SOURCE_NEG),len(SOURCE_NEG),flush=True)

def pos(row):
    g=row['edge_mask'];a=adj(g);ms=iss(g)
    aut=[p for p in PERMS if pg(g,p)==g]
    vo=parts(V,[lambda i,p=p:p[i] for p in aut]);mo=parts(ms,[lambda s,p=p:ps(s,p) for p in aut]);rep=[z[0] for z in mo][:-1]
    labels=[next(j for j,z in enumerate(vo) if i in z) for i in V]
    c=list(map(lambda x:Q(x,SCALE),row['centers']));pivot=row['pivots'];B=[[Q(x,SCALE) for x in z] for z in row['inverse']];k=len(pivot)
    assert len(c)==len(vo) and k==len(rep) and len(set(pivot))==k and len(B)==k and all(len(z)==k for z in B)
    assert all(0<=j<len(c) for j in pivot) and min(c)>R
    # Central value and Jacobian via all 720 strict total orders; independent of
    # the candidate's recursion on active vertices. Log derivatives give an
    # exact upper bound for the variation on the box (not finite differences).
    rad=[R if j in pivot else Q(0) for j in range(len(c))]
    v=[c[l] for l in labels];vr=[rad[l] for l in labels]
    summ={s:sum(v[i] for i in vs(s)) for s in range(1,64)}
    sr={s:sum(vr[i] for i in vs(s)) for s in range(1,64)}
    mct={(s,j):sum(labels[i]==j for i in vs(s)) for s in range(1,64) for j in pivot}
    # table for each factor. g = grad log, d = abs variation bound.
    tab={}
    for s in range(1,64):
        for i in vs(s):
            x=v[i];dx=vr[i];y=summ[s];dy=sr[s]
            assert y>dy and x>dx
            if s==(1<<i):tab[s,i]=(Q(1),Q(1),Q(1),[Q(0)]*k,[Q(0)]*k);continue
            lo=(1-dx/x)/(1+dy/y);hi=(1+dx/x)/(1-dy/y)
            gs=[Q(labels[i]==j,x)-Q(mct[s,j],y) for j in pivot]
            ds=[Q(labels[i]==j)*dx/(x*(x-dx))+mct[s,j]*dy/(y*(y-dy)) for j in pivot]
            tab[s,i]=(x/y,lo,hi,gs,ds)
    probs=defaultdict(Q);J={s:[Q(0)]*k for s in ms};E={s:[Q(0)]*k for s in ms}
    for p in PERMS:
        t=greedy(a,p);assert t in J
        s=ALL;w=lo=hi=Q(1);gs=[Q(0)]*k;ds=[Q(0)]*k
        for i in p:
            v0,l,h,g0,d0=tab[s,i];w*=v0;lo*=l;hi*=h;gs=[x+y for x,y in zip(gs,g0)];ds=[x+y for x,y in zip(ds,d0)];s^=1<<i
        probs[t]+=w
        if t not in rep:continue
        delta=max(1-lo,hi-1)
        for j in range(k):
            J[t][j]+=w*gs[j];E[t][j]+=w*(delta*abs(gs[j])+hi*ds[j])
    assert set(probs)==set(ms) and sum(probs.values())==1
    for group in mo:assert len({probs[s] for s in group})==1
    f=[probs[s]-Q(1,len(ms)) for s in rep]
    eta=max(abs(sum(B[i][h]*f[h] for h in range(k))) for i in range(k))/R
    q=max(sum(abs(Q(i==j)-sum(B[i][h]*J[rep[h]][j] for h in range(k)))+sum(abs(B[i][h])*E[rep[h]][j] for h in range(k)) for j in range(k)) for i in range(k))
    # A weaker, still sufficient contraction bound than the candidate's interval test.
    assert eta<Q(1,100) and q<Q(1,100) and max(sum(map(abs,z)) for z in B)<168,(row['index'],float(eta),float(q))
    return eta,q

# Direct target event expansion for negative minors. This uses only the
# ordering of the selected vertices, not a traversal of greedy paths.
from sympy.polys.rings import ring
from sympy import ZZ
P,*X=ring('x0,x1,x2,x3,x4,x5',ZZ)

def neg(row):
    a=adj(row['edge_mask']);ms=iss(row['edge_mask']);i,j,k,l,sgn=row['minor'];assert len({i,j,k,l})==4 and all(0<=h<len(ms) for h in [i,j,k,l]) and abs(sgn)==1
    def terms(t):
        for p in permutations(vs(t)):
            rem=ALL;num=P.one;ds=[]
            for u in p:
                # Integral over successive selected-clock gaps: vertices with
                # no earlier selected neighbour contribute to rate of this gap.
                if rem!=(1<<u):
                    ds.append(rem);num*=X[u]
                rem &= ~a[u]
            assert rem==0
            yield num,tuple(ds)
    tt={h:list(terms(ms[h])) for h in (i,j,k,l)}
    assert all(len(set(ds))==len(ds) for ts in tt.values() for _,ds in ts)
    # A smaller local common denominator than A32's all-path denominator.
    allS=set(s for ts in tt.values() for _,ds in ts for s in ds)
    lin={s:sum((X[u] for u in vs(s)),P.zero) for s in allS}
    numer={h:sum((num*reduce(mul,(lin[s] for s in allS-set(ds)),P.one) for num,ds in ts),P.zero) for h,ts in tt.items()}
    z=sgn*(numer[i]*numer[j]-numer[k]*numer[l]);assert z and all(c>0 for c in z.values()),(row['index'],len(z))
    return len(z)

if __name__=='__main__':
    p=Path(sys.argv[1]);data=p.read_bytes();assert gitsha(data)=='d60d0cab843fc8ae3f1ecb76e9069dea20d2ba83'
    cert=json.loads(data);assert cert['scale']==SCALE and cert['radius']==100
    rows=cert['rows'];source=dict(json.loads(Path(sys.argv[2]).read_text()));coverage(rows,source)
    posn=negn=mons=0;etamax=qmax=Q(0)
    for row in rows:
        if 'minor' in row:
            m=neg(row);mons+=m;negn+=1;print(row['index'],'NEG',m,flush=True)
        else:
            eta,q=pos(row);posn+=1;etamax=max(etamax,eta);qmax=max(qmax,q);print(row['index'],'POS',float(eta),float(q),flush=True)
    assert (posn,negn)==(34,11)
    assert etamax+qmax<1
    print('PASS',posn,negn,mons,'max_eta/r',float(etamax),'max_q',float(qmax),flush=True)
