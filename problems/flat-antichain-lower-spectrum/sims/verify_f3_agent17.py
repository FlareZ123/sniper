"""Exact necessary-condition exclusion of (a,b)=(23,16) on nine points.
No external solver. All relabellings of the three excess-triple units are covered.
"""
from itertools import combinations, permutations, product
from collections import Counter
from math import comb

N, A, B, E, F = 9, 23, 16, 28, 3
PAIRS = list(combinations(range(N), 2))

def patterns():
    # Membership type t in 0..7 of a vertex in the three labelled excess units.
    # Each unit has exactly three points. Repeated units are allowed.
    for m7 in range(4):
        for m3 in range(4-m7):
            for m5 in range(4-m7-m3):
                for m6 in range(4-m7-max(m3,m5)):
                    m1,m2,m4=3-m7-m3-m5,3-m7-m3-m6,3-m7-m5-m6
                    if min(m1,m2,m4)<0: continue
                    v=(0,m1,m2,m3,m4,m5,m6,m7)
                    v=(9-sum(v),)+v[1:]
                    if v[0]<0: continue
                    def moved(p):
                        w=[0]*8
                        for i,c in enumerate(v):
                            j=sum(1<<p[k] for k in range(3) if i>>k&1)
                            w[j]=c
                        return tuple(w)
                    if v==min(moved(p) for p in permutations(range(3))):
                        yield v

def vertex_cases(pattern):
    types=[t for t,m in enumerate(pattern) for _ in range(m)]
    f=[t.bit_count() for t in types]
    fr={(x,y):(types[x]&types[y]).bit_count() for x,y in PAIRS}
    # b_v<=8 from E_v>=0 and F_v<=3; d_v=7-b_v, sum d=-1.
    ds=[[d for d in range(-1,8) if 0<=28-3*(7-d)+v<=28
         and 0<=A-14+14*d+5*v<=E] for v in f]
    def gen(i=0,vec=(),sm=0):
        if i==N:
            if sm==-1: yield vec
            return
        for d in ds[i]:
            if i and types[i]==types[i-1] and d<vec[-1]: continue
            if sm+d+sum(min(z) for z in ds[i+1:])>-1: continue
            if sm+d+sum(max(z) for z in ds[i+1:])<-1: continue
            yield from gen(i+1,vec+(d,),sm+d)
    unit=[tuple(x for x,t in enumerate(types) if t>>i&1) for i in range(3)]
    ecounts=Counter(unit)
    checked=0; kept=[]
    for d in gen():
        checked+=1
        ev=[A-14+14*d[x]+5*f[x] for x in range(N)]
        dom=[]
        for x,y in PAIRS:
            ef=fr[x,y]
            minr=max([0]+[e+1 for t,e in ecounts.items() if x in t and y in t])
            opts=[]
            for c in range(-3,4):
                r=3-c; da=1+2*c+ef
                er=3*(d[x]+d[y])+7*c+4*ef+f[x]+f[y]
                # d_A>=0 implies r<=5 when F_R<=3, so [-3,3] covers all c.
                if (minr<=r<=min(7-d[x],7-d[y]) and 0<=da<=7
                    and 0<=er<=min(ev[x],ev[y]) and comb(da,2)<=er):
                    opts.append(c)
            if not opts: break
            dom.append(tuple(opts))
        if len(dom)<len(PAIRS): continue
        for x in range(N):
            inc=[dom[i] for i,p in enumerate(PAIRS) if x in p]
            if not sum(min(z) for z in inc)<=3+3*d[x]<=sum(max(z) for z in inc): break
        else:
            kept.append((types,d,dict(zip(PAIRS,dom))))
    return checked,kept

def link_graphs(degrees, forbidden):
    def rec(i,deg,edges):
        if i==8:
            if not any(deg): yield frozenset(edges)
            return
        if deg[i]<0: return
        elig=[j for j in range(i+1,8) if deg[j]>0 and (i,j) not in forbidden]
        for js in combinations(elig,deg[i]):
            nd=list(deg); nd[i]=0
            for j in js: nd[j]-=1
            yield from rec(i+1,nd,edges+[(i,j) for j in js])
    yield from rec(0,degrees,[])

TRI=list(combinations(range(8),3)); TI={t:i for i,t in enumerate(TRI)}
PP=list(combinations(range(8),2)); PI={p:i for i,p in enumerate(PP)}
QUAD=list(combinations(range(8),4))

def possible_outer_packs(types, d, dd):
    assert d==(0,)*8+(-1,) and types[8]==7
    f=[t.bit_count() for t in types]
    ex={p:(types[p[0]]&types[p[1]]).bit_count() for p in PP}
    counts=Counter()
    for cv in product(*(dd[y,8] for y in range(8))):
        if sum(cv)!=0: continue
        degrees=[1+2*cv[y]+f[y] for y in range(8)]
        assert sum(degrees)==14
        counts['center_c']+=1
        for L in link_graphs(degrees,{p for p in PP if ex[p]}):
            counts['link']+=1
            good={t for t in TRI if any(p in L for p in combinations(t,2))}
            U=[q for q in QUAD if all(t in good for t in combinations(q,3))]
            if len(U)<8: continue
            masks=[sum(1<<TI[t] for t in combinations(q,3)) for q in U]
            target=[4+z for z in cv]
            pr=[{3-z-(0 if p in L else 1+ex[p]) for z in dd[p]} for p in PP]
            pr=[{v for v in q if v>=0} for q in pr]
            if not all(pr): continue
            lo,hi=[min(q) for q in pr],[max(q) for q in pr]
            qp=[[PI[p] for p in combinations(q,2)] for q in U]
            def packs(i,depth,used,vd,pd):
                need=8-depth
                if not need:
                    return int(vd==target and all(x in p for x,p in zip(pd,pr)))
                if len(U)-i<need or any(v>t or v+need<t for v,t in zip(vd,target)):
                    return 0
                avail=[j for j in range(i,len(U)) if not used&masks[j]
                       and all(vd[x]<target[x] for x in U[j])
                       and all(pd[p]<hi[p] for p in qp[j])]
                if len(avail)<need: return 0
                if any(vd[x]+sum(x in U[j] for j in avail)<target[x] for x in range(8)): return 0
                if any(pd[p]+sum(p in qp[j] for j in avail)<lo[p] for p in range(28)): return 0
                total=0
                for j in avail:
                    if len(U)-j<need: break
                    nv=vd.copy(); np=pd.copy()
                    for x in U[j]: nv[x]+=1
                    for p in qp[j]: np[p]+=1
                    total+=packs(j+1,depth+1,used|masks[j],nv,np)
                return total
            counts['pack']+=packs(0,0,0,[0]*8,[0]*28)
    return counts

def main():
    pats=list(patterns()); assert len(pats)==16
    cases=[]; checks=0
    for p in pats:
        c,k=vertex_cases(p); checks+=c; cases+=k
    assert checks==1380, checks
    assert len(cases)==5, len(cases)
    out=[possible_outer_packs(*c) for c in cases]
    assert [(z['center_c'],z['link'],z['pack']) for z in out]==[(1,356,0),(4,946,0),(15,1886,0),(56,3390,0),(15,2484,0)],out
    print('PASS: 16 excess patterns,',checks,'vertex degree profiles, five survivors; 91 center rows, 9062 link graphs, zero compatible outer packs')
if __name__=='__main__': main()
