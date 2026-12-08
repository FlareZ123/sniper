#!/usr/bin/env python3
"""Exact certificates for two-sided additive conditional joint-endpoint laws.

Python 3 standard library only.  All filters are necessary algebraic identities;
all surviving constant assignments are checked with integer histograms through
retained m=4p+1 (p=1,2).  The accompanying manuscript proves why this is sufficient.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations, combinations_with_replacement
from math import factorial, prod

ORD = list(permutations('acy'))
INDEX = {o:i for i,o in enumerate(ORD)}
TRIPLES = [(4,1,0),(5,3,2)]
PAIRS = [(4,1,(0,2,3)),(1,0,(0,1,3)),(5,3,(0,2,3)),(3,2,(0,1,3))]
ZERO = (0,0,0,0,0)


def table(t):
    """Six orders, four possible regions for a pivot b. P(b below all)=0."""
    x,X,z,Z,k=t
    W={(1,1):-(X+Z),(0,0):-(x+z),(1,0):k,(0,1):-(x+X+z+Z)-k}
    out=[]
    for o in ORD:
        a=o.index('a')<o.index('y'); c=o.index('c')<o.index('y')
        inc={'a':x if a else X,'c':z if c else Z,'y':W[a,c]}
        p=[0]
        for v in o:p.append(p[-1]+inc[v])
        out.append(tuple(p))
    return tuple(out)


def width(p):return tuple(max(r)-min(r) for r in p)


def possible(ps, inds, regions):
    """All simultaneous sums when each pivot occupies a common allowed region."""
    S={(0,)*len(inds)}
    for p in ps:
        S={tuple(a+b for a,b in zip(s,tuple(p[i][r] for i in inds)))
           for s in S for r in regions}
    return S


def e_solutions(ps):
    mn=[sum(min(p[i]) for p in ps) for i in range(6)]
    mx=[sum(max(p[i]) for p in ps) for i in range(6)]
    opts=[range(-mn[i],3-mx[i]) for i in range(6)]
    allowed=[]
    for i,j,regs in PAIRS:
        sums=possible(ps,(i,j),regs)
        q={(a,b) for a,b in product(opts[i],opts[j])
           if all(not(a+x==b+y and a+x!=1) for x,y in sums)}
        if not q:return []
        allowed.append(q)
    tposs=[possible(ps,t,(0,3)) for t in TRIPLES]
    result=[]
    for e in product(*opts):
        if sum(e)!=6:continue
        if not all((e[i],e[j]) in q for (i,j,_),q in zip(PAIRS,allowed)):continue
        if not all(all(len(set((a+x,b+y,c+z)))>=2 and
                       (a+x,b+y,c+z).count(0)<=1 and
                       (a+x,b+y,c+z).count(2)<=1 for x,y,z in sums)
                   for t,sums in zip(TRIPLES,tposs) for a,b,c in [tuple(e[i] for i in t)]):continue
        result.append(e)
    return result


def chambers(p):
    b=''.join(str(i+1) for i in range(p))
    return [o for o in permutations('ac'+b) if tuple(v for v in o if v in b)==tuple(b)]


def groups(ts,e):
    """Sorted per-original-gap slopes, and literal subgap slopes in rank order.

    ts is in increasing PIVOT VALUE order, not designated position order.
    """
    p=len(ts);b=''.join(str(i+1) for i in range(p)); P=list(map(table,ts))
    out=[]; full=[]
    for c in chambers(p):
        gs=[[] for _ in range(p+1)]
        for j in range(p+3):
            o=tuple(v for v in c[:j] if v in 'ac')+('y',)+tuple(v for v in c[j:] if v in 'ac')
            i=INDEX[o]
            # Number of a,c,y below each designated pivot; y is in subgap j.
            s=e[i]+sum(P[k][i][sum(c.index(str(k+1))>c.index(v) for v in 'ac')+
                                (c.index(str(k+1))>=j)] for k in range(p))
            assert 0<=s<=2,(c,j,o,s)
            gs[sum(v in b for v in c[:j])].append(s)
        full.append(tuple(tuple(g) for g in gs))
        out.append(tuple(tuple(sorted(g)) for g in gs))
    return tuple(out),tuple(full)


def moment2(g,G):
    """Exact continuous second moment via uniform spacings in each chamber."""
    E2=F(0); mass=F(0)
    for gs in g:
        m=[G[i]*F(sum(s),len(s)) for i,s in enumerate(gs)]
        v=[G[i]**2*F(sum(s)**2+sum(x*x for x in s),len(s)*(len(s)+1))
           for i,s in enumerate(gs)]
        w=prod(G[i]**(len(s)-1)/factorial(len(s)-1) for i,s in enumerate(gs))
        mass+=w
        E2+=w*(sum(v)+2*sum(m[i]*m[j] for i in range(len(G)) for j in range(i)))
    assert mass==1
    return E2


def pure_left(t):return t!=ZERO and t[2:4]==(0,0) and t[4]==-t[1]
def pure_right(t):return t!=ZERO and t[:2]==(0,0) and t[4]==-t[2]
def pure_pair(t,u):return (pure_left(t) and pure_right(u)) or (pure_right(t) and pure_left(u))


def comps(n,d):
    if d==1:yield (n,);return
    for i in range(n+1):
        for v in comps(n-i,d-1):yield (i,)+v


def hist(G,gs):
    H=[0]*(2*sum(G)+1)
    for x in product(*(tuple(comps(g,len(s))) for g,s in zip(G,gs))):
        H[sum(sum(a*b for a,b in zip(u,s)) for u,s in zip(x,gs))]+=1
    return H


def targets(p):
    # p=0 separately: G<=1 suffices for the explicit two-chamber proof.
    return [(g,tuple(min(j+1,m+1,2*m+2-j) for j in range(2*m+2)))
            for k in range(3*p+2) for g in comps(k,p+1) for m in [p+k]]


def exact_filter(p,key,cands):
    HG=[(target,[hist(G,s) for s in key]) for G,target in targets(p)]
    def check(c):
        for target,H in HG:
            a=[0]*len(target)
            for k,h in zip(c,H):
                for j,v in enumerate(h):a[k+j]+=v
            if tuple(a)!=target:return False
        return True
    # Equal denominator groups may exchange constants, with literally equal histograms.
    canon=lambda c:tuple(sorted(zip(key,c)))
    cert={};good=[]
    for c in cands:
        k=canon(c)
        if k not in cert:cert[k]=check(c)
        if cert[k]:good.append(c)
    return good


# Fixed finite-field necessary filter (not a probabilistic identity test).
MOD=2**61-1; q=17; Z=(137,251,409)
CAP=(1,2,3,3,2,1); TARGET_CODE=sum(c<<(3*i) for i,c in enumerate(CAP))
QPOW=[pow(q,k,MOD) for k in range(6)]
HALVES=[]
for cs in product(range(6),repeat=6):
    h=Counter(cs)
    if all(h[i]<=CAP[i] for i in h):HALVES.append((cs,sum(h[i]<<(3*i) for i in h)))
assert len(HALVES)==18620

def inv(d):
    x=pow(d,-1,MOD);assert x*d%MOD==1;return x

def prodmod(xs):
    p=1
    for x in xs:p=p*x%MOD
    return p
D=[[inv((1-z*pow(q,s,MOD))%MOD) for s in range(3)] for z in Z]
TARGET_MOD=(prodmod(D[i][0] for i in range(3))-(pow(q,3,MOD)+pow(q,4,MOD))*prodmod(D[i][1] for i in range(3))+pow(q,7,MOD)*prodmod(D[i][2] for i in range(3)))*inv((1-q)**2%MOD)%MOD


def filter2(key):
    W=[[prodmod(D[i][s] for i,S in enumerate(G) for s in S)*x%MOD for x in QPOW] for G in key]
    def evaluate(cs,off):return sum(W[i+off][c] for i,c in enumerate(cs))%MOD
    tab=defaultdict(list)
    for cs,h in HALVES:tab[(h,evaluate(cs,0))].append(cs)
    cands=[]
    for cs,h in HALVES:
        for xs in tab.get((TARGET_CODE-h,(TARGET_MOD-evaluate(cs,6))%MOD),()):
            c=xs+cs
            # Explicitly verify the base-eight histogram (no borrow assumption).
            if tuple(c.count(i) for i in range(6))==CAP:cands.append(c)
    return cands


class Solver:
    def __init__(self):self.cache={};self.filters=Counter();self.exact=Counter()
    def solve(self,ts,e):
        p=len(ts);g,_=groups(ts,e)
        perm=sorted(range(len(g)),key=lambda i:g[i]);key=tuple(g[i] for i in perm)
        if (p,key) not in self.cache:
            if p==0:cands=[(0,1),(1,0)]
            elif p==1:cands=sorted(set(permutations((0,1,1,2,2,3))))
            else:cands=filter2(key)
            good=exact_filter(p,key,cands)
            self.cache[p,key]=good;self.filters[p]+=len(cands);self.exact[p]+=len(good)
        restored=[]
        for cc in self.cache[p,key]:
            c=[0]*len(g)
            for i,j in enumerate(perm):c[j]=cc[i]
            restored.append(tuple(c))
        return restored


def broad_ok(tL,tR,e,cLR,cRL):
    """Explicit broad rank-insertion vocabulary at the two boundary pivots.

    B(a,b1,b2,c) minus the two cross-pivot contributions is a sum of
    functions of (a,b1,c) and (a,b2,c).  E's pivot contributions absorb.
    """
    assert pure_left(tL) and pure_right(tR)
    def A(t,endpoint,pivot,y):
        x,X=t[:2] if pure_left(t) else t[2:4]
        r=(pivot>endpoint)+(pivot>y)
        return (0,x,x-X)[r] if endpoint<y else (0,-x,X-x)[r]
    rows={}
    for labels,cs in [('12',cLR),('21',cRL)]:
        for order,C in zip(chambers(2),cs):
            a=order.index('a');c=order.index('c')
            b1=order.index(labels[0]);b2=order.index(labels[1])
            # cRL indexes sorted pivot values; swap mapping when b2<b1.
            v=C-A(tL,a,b1,b2)-A(tR,c,b2,b1)
            key=(a<c,(b1>a)+(b1>c),(b2>a)+(b2>c))
            if key in rows and rows[key]!=v:return False
            rows[key]=v
    assert len(rows)==18
    return all(rows[s,i,j]+rows[s,0,0]==rows[s,i,0]+rows[s,0,j]
               for s in (False,True) for i in range(3) for j in range(3))


def main():
    T=[]
    for t in product(range(-2,3),repeat=5):
        if t==ZERO:continue
        p=table(t);w=width(p)
        if max(w)<=2:T.append((t,p,w))
    assert len(T)==394
    # Width alone leaves 953 pairs and 32 triples; analytic theorem excludes triples.
    pairs=[];widthpairs=0
    for i,j in combinations_with_replacement(range(len(T)),2):
        if max(a+b for a,b in zip(T[i][2],T[j][2]))>2:continue
        widthpairs+=1
        for e in e_solutions([T[i][1],T[j][1]]):pairs.append((T[i][0],T[j][0],e))
    assert widthpairs==953 and len(pairs)==42
    assert len(set((t,u) for t,u,e in pairs))==42
    print('types 394; width pairs 953; range/mean/spike pairs 42')
    goodpairs=[]
    for t,u,e in pairs:
        diffs=tuple(625*(moment2(groups(ts,e)[0],(F(1,5),F(2,5),F(2,5)))-F(7,6)) for ts in ((t,u),(u,t)))
        if pure_pair(t,u):
            assert diffs==(0,0);goodpairs.append((t,u,e))
        else:
            assert all(d!=0 for d in diffs)
            print('mixed exclusion',t,u,e,'625*moment defect',diffs)
    assert len(goodpairs)==36
    print('36 pure opposite-end pairs survive')
    one=[];raw=0
    for t,p,w in T:
        for e in e_solutions([p]):
            raw+=1
            if moment2(groups((t,),e)[0],(F(1,3),F(2,3)))==F(7,6):one.append((t,e))
    zero=e_solutions([])
    assert raw==278 and len(one)==154 and len(zero)==54
    print('zero-active slopes 54; one-active slopes 278 -> 154 by second moment')
    S=Solver()
    n0=sum(len(S.solve((),e)) for e in zero);assert n0==90
    n1zero=sum(len(S.solve((ZERO,),e)) for e in zero)
    n1one=sum(len(S.solve((t,),e)) for t,e in one)
    n1L=sum(len(S.solve((t,),e)) for t,e in one if pure_left(t))
    n1R=sum(len(S.solve((t,),e)) for t,e in one if pure_right(t))
    assert (n1zero,n1one,n1L,n1R)==(150,378,90,90)
    assert all(S.solve((t,),e) for t,e in one)
    print('p=0 maps',n0,'p=1 maps by activity',n1zero,n1one,'pure left/right',n1L,n1R)
    # p=2, fixed designated identities with two independent pivot rank orders.
    n2zero=sum(len(S.solve((ZERO,ZERO),e))**2 for e in zero)
    n2one=2*sum(len(S.solve((t,ZERO),e))*len(S.solve((ZERO,t),e)) for t,e in one)
    n2two=0;n2order=0;broad=0;summary=Counter()
    for t,u,e in goodpairs:
        lr=S.solve((t,u),e);rl=S.solve((u,t),e)
        assert lr and rl
        n2two+=2*len(lr)*len(rl);n2order+=len(lr)+len(rl)
        summary[len(lr)]+=1;summary[len(rl)]+=1
        if pure_left(t):tL,tR=t,u;cLR,cRL=lr,rl
        else:tL,tR=u,t;cLR,cRL=rl,lr
        broad+=sum(broad_ok(tL,tR,e,x,y) for x in cLR for y in cRL)
    assert (n2two,n2order)==(3472,488)
    print('p=2 maps by activity',n2zero,n2one,n2two,'total',n2zero+n2one+n2two)
    print('two-active fixed-order constants',dict(sorted(summary.items())),n2order)
    print('two-active explicit broad boundary-pivot maps',broad)
    print('unique denominator systems',dict(Counter(p for p,k in S.cache)))
    print('modular candidates / exact survivors by cached denominator system',dict(S.filters),dict(S.exact))
    print('PASS')

if __name__=='__main__':main()
