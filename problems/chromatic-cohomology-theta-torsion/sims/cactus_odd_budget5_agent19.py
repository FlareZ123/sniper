#!/usr/bin/env python3
"""Exact local Smith checks for the m=4 ordinary odd-block budget.
Each state is an additive integral cyclic presentation with its x action.
No modular truncation or field-rank surrogate is used.
"""
from itertools import product, combinations
from collections import defaultdict, Counter
from functools import lru_cache
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

# entries: (degree, order (0=free), successor (None or (axis, coefficient)))
def chain(a, order=0, top=0):
    return tuple((i, top if i==a-1 and top else order, (i+1,1) if i+1<a else None) for i in range(a))

def X(a):
    return tuple([(i,0,(i+1,1) if i+1<a else (2*a-1,2)) for i in range(a)] + [(i+1,0,(a+i+1,1) if i+1<a else None) for i in range(a)])

STATES={f'K{i}':chain(i) for i in range(1,5)}
STATES.update({'X1':X(1),'X3':X(3),'Y1':chain(1,top=2),'Y3':chain(3,top=2),'T3':chain(3,order=2),'J':chain(4,order=2),
    'L':((0,0,(1,1)),(1,0,(3,-1)),(1,2,(3,1)),(2,2,(4,1)),(3,2,None))})
COST={'K1':1,'K2':2,'K3':1,'K4':0,'X1':3,'X3':3,'Y1':4,'Y3':4,'T3':4,'J':4,'L':4}

def parts(n):
    def go(a):
        if len(a)==n:
            yield tuple(a); return
        for i in range(max(a)+2): yield from go(a+[i])
    yield from go([0])

def forests(n):
    es=list(combinations(range(n),2))
    for mask in range(1<<len(es)):
        g=[e for i,e in enumerate(es) if (mask>>i)&1]
        if len(g)>=n: continue
        par=list(range(n))
        def root(i):
            while par[i]!=i: i=par[i]
            return i
        ok=True
        for a,b in g:
            a,b=root(a),root(b)
            if a==b: ok=False; break
            par[a]=b
        if ok: yield tuple(g)

@lru_cache(None)
def local(names, groups, edges, odd_kind=0):
    # Vertex 0 is the root token. Groups encode terminal identifications.
    mods=[STATES[s] for s in names]
    axes=list(product(*(range(len(M)) for M in mods)))
    bydeg=defaultdict(list)
    for a in axes:
        bydeg[sum(M[i][0] for M,i in zip(mods,a))].append(a)
    idx={a:j for d,row in bydeg.items() for j,a in enumerate(row)}
    deg={a:d for d,row in bydeg.items() for a in row}
    reps={g:groups.index(g) for g in set(groups)}
    rels=[]
    # A homogeneous polynomial is a tuple of (coefficient, powers on tokens).
    def mon(c, powers):
        t=[0]*len(mods)
        for i,k in powers: t[i]+=k
        return c,tuple(t)
    for i,g in enumerate(groups):
        j=reps[g]
        if i!=j: rels.append((mon(1,[(i,1)]),mon(-1,[(j,1)])))
    for a,b in edges:
        i,j=reps[a],reps[b]
        rels.append(tuple(mon(1,[(i,k),(j,3-k)]) for k in range(4)))
    if odd_kind==1: # one residual B loop after saturation
        assert len(reps)==1
        rels.append((mon(1,[(0,3)]),))
    elif odd_kind==3: # saturated triangle's kernel generator x^3 G_2
        assert len(reps)==3
        i,j,k=(reps[g] for g in range(3))
        rels.append(tuple(mon(1,[(i,3+a),(j,b),(k,2-a-b)]) for a in range(3) for b in range(3-a)))
    def eval_monom(a,powers):
        a=list(a); c=1
        for j,k in enumerate(powers):
            for _ in range(k):
                v=mods[j][a[j]][2]
                if v is None:return None,0
                a[j],w=v;c*=w
        return tuple(a),c
    cols=defaultdict(list)
    for a in axes:
        d=deg[a]
        if any(M[i][1] for M,i in zip(mods,a)):
            # All finite input axes have order two.
            col=[0]*len(bydeg[d]);col[idx[a]]=2;cols[d].append(col)
        for poly in rels:
            out=defaultdict(int)
            for c,pp in poly:
                b,w=eval_monom(a,pp)
                if w:out[b]+=c*w
            out={b:w for b,w in out.items() if w}
            if not out:continue
            d2=deg[next(iter(out))]
            col=[0]*len(bydeg[d2])
            for b,w in out.items():
                assert deg[b]==d2;col[idx[b]]=w
            cols[d2].append(col)
    profile=[]
    for d,cs in sorted(cols.items()):
        sm=smith_normal_form(Matrix(cs).T,domain=ZZ)
        for i in range(min(sm.shape)):
            s=abs(int(sm[i,i]))
            if s>1: profile.append((d,s))
    return tuple(profile)

def cases(limit=5):
    # at most one exceptional child, its cost at least 3. Other cap children
    # have cost 1 or 2. Test root and all possible identifications, all forests,
    # a residual simple triangle or square, and a saturated loop.
    for x in ('X1','X3','Y1','Y3','L','T3','J'):
        for n in range(3):
            for ks in product(('K1','K2','K3'),repeat=n):
                names=('K4',x)+ks
                cost=sum(COST[s] for s in names)
                if cost>limit: continue
                for g in parts(len(names)):
                    v=max(g)+1
                    for e in forests(v): yield names,g,e,0,cost
                    if v==1 and cost+1<=limit:yield names,g,(),1,cost+1
                    if v==3 and cost+1<=limit:yield names,g,((0,1),(1,2),(0,2)),3,cost+1
                    if v==4:
                        for missing in (((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))):
                            e=tuple(e for e in combinations(range(4),2) if e not in missing)
                            yield names,g,e,0,cost

def main():
    hist=Counter(); bad=[]; num=0
    for names,g,edges,odd,cost in cases():
        p=local(names,g,edges,odd);num+=1
        maxv=max((s&-s for _,s in p),default=1)
        hist[(cost,maxv)]+=1
        if maxv>2:
            bad.append((names,g,edges,odd,cost,p));print('INFLATION',bad[-1],flush=True)
    print('cases',num,'histogram',sorted(hist.items()),'bad',len(bad))
    assert num==1044 and not bad

if __name__=='__main__':main()
