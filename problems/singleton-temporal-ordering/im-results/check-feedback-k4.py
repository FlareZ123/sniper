#!/usr/bin/env python3
"""Exact local relations and constructive graph regression for feedback-one k=4."""
from itertools import product
from collections import defaultdict, deque
from random import Random

def nae(bits): return len(set(bits))==2

def gate_options(a,b,sa,sb):
    # a,b are distinct target IDs; sa,sb are their chosen head labels.
    ans=[]
    for la,lb in product(range(2),repeat=2):
        late={z for z,l in ((a,la),(b,lb)) if l}
        extra={q for q,l in ((sa,la),(sb,lb)) if not l}
        if len(late)<=1 and len(extra)<=1: ans.append(late)
    return ans

def or_relation(a,b,c,d):
    return any(len(l|r)<=1 for l in gate_options(0,1,a,b)
                            for r in gate_options(2,3,c,d))

def graph(formula):
    edges=[]; roles={}; budget={}; heads={}; ys=[]; checks=[]; palettes={}; gates={}; top=[]
    byvar=defaultdict(list)
    def vertex(role,b):
        i=len(roles); roles[i]=role; budget[i]=b; return i
    def edge(a,b):
        assert a!=b; edges.append((a,b))
    def head(l):
        if l not in heads:
            h=vertex('X',2); y=vertex('Y',2); ys.append(y); edge(h,y); heads[l]=h
        return heads[l]
    def binary(var,pal):
        v=vertex('V',4); u=vertex('U',3); edge(u,v); checks.append(u)
        palettes[v]=tuple(pal); byvar[var].append(v)
        for l in pal: edge(v,head(l))
        return v
    fixed={}
    def unary(l):
        w=vertex('W',2); edge(w,head(l)); fixed[w]=l; return w
    def gate(a,b):
        g=vertex('G',4); u=vertex('U',3); checks.append(u); edge(u,g); edge(g,a); edge(g,b)
        gates[g]=(a,b); return g
    def clause(g,h):
        c=vertex('C',4); checks.append(c); edge(c,g); edge(c,h); top.append((g,h))
        assert not set(gates[g])&set(gates[h])
    for i,cl in enumerate(formula):
        (a,sa),(b,sb),(c,sc)=cl; assert len({a,b,c})==3
        # First pair encodes truth(a)!=truth(b); second truth(b)!=truth(c).
        def pair(var1,s1,var2,s2,base):
            labs=(base,base+1)
            x=binary(var1,labs if not s1 else labs[::-1])
            y=binary(var2,labs if s2 else labs[::-1])
            return gate(x,y)
        clause(pair(a,sa,b,sb,4*i),pair(b,sb,c,sc,4*i+2))
    # Cycle of one-way implications; distinct selectors even when a variable
    # occurs twice in the same NAE clause.
    for occ in byvar.values():
        if len(occ)<2:continue
        for a,b in zip(occ,occ[1:]+occ[:1]):
            clause(gate(a,unary(palettes[a][0])),gate(b,unary(palettes[b][1])))
    s=vertex('s',0); t=vertex('t',2)
    def arbo(root,leaves,outward):
        if len(leaves)<=2:
            if outward:budget[root]=1+len(leaves)
            for z in leaves:edge(root,z) if outward else edge(z,root)
        else:
            if outward:budget[root]=3
            mid=len(leaves)//2
            for ls in (leaves[:mid],leaves[mid:]):
                if len(ls)==1:z=ls[0]
                else:
                    z=vertex('signal' if outward else 'merge',0 if outward else 2)
                    arbo(z,ls,outward)
                edge(root,z) if outward else edge(z,root)
    arbo(s,checks,True); arbo(t,ys,False); f=(t,s); edge(*f)
    assert len(edges)==len(set(edges)) and all((b,a) not in set(edges) for a,b in edges)
    out=defaultdict(list); indeg=[0]*len(roles)
    for a,b in edges:out[a].append(b); indeg[b]+=1
    assert all(1+len(out[a])<=budget[a]<=4 for a in roles)
    assert max(indeg[a]+len(out[a])+4-budget[a] for a in roles)<=7
    deg=indeg[:]; deg[s]-=1; q=deque(a for a,d in enumerate(deg) if d==0); topo={}
    while q:
        a=q.popleft();topo[a]=len(topo)
        for b in out[a]:
            if (a,b)==f:continue
            deg[b]-=1
            if deg[b]==0:q.append(b)
    assert len(topo)==len(roles)
    fw={s}; bw={t}
    for a in sorted(topo,key=topo.get):
        if a in fw:fw.update(b for b in out[a] if (a,b)!=f)
    for a in sorted(topo,key=topo.get,reverse=True):
        if any(b in bw for b in out[a] if (a,b)!=f):bw.add(a)
    assert fw==bw==set(roles)
    return locals()

def witness(g,ass):
    chosen={a:g['palettes'][a][ass[v]] for v,occ in g['byvar'].items() for a in occ}
    chosen.update(g['fixed']); late={a:{g['heads'][l]} for a,l in chosen.items()}
    for a,(b,c) in g['gates'].items():late[a]=set() if chosen[b]==chosen[c] else {b}
    for a,b in g['top']:assert len(late[a]|late[b])<=1
    e0=[];e1=[];f=g['f'];tp=g['topo']
    for a,b in g['edges']:
        if (a,b)==f:continue
        role=g['roles'][a]
        if role in ('V','W','G'):ls=e1 if b in late[a] else e0
        elif role in ('X','Y','merge'):ls=e1
        else:ls=e0
        ls.append((a,b))
    core=sorted(e0,key=lambda e:-tp[e[0]])+[f]+sorted(e1,key=lambda e:-tp[e[0]])
    n=len(tp);pads=[]
    for a,b in g['budget'].items():
        for _ in range(4-b):pads.append((a,n));n+=1
    return n,pads+core,core

def reach_counts(n,order):
    # Independent forward propagation of origin bitsets.
    r=[1<<i for i in range(n)]
    for a,b in order:r[b]|=r[a]
    cnt=[0]*n
    for mask in r:
        while mask:
            bit=mask&-mask; cnt[bit.bit_length()-1]+=1; mask-=bit
    return cnt

def main():
    nr=0
    for a,b,c,d in product(range(4),repeat=4):
        assert or_relation(a,b,c,d)==(a==b or c==d);nr+=1
    for sa,sb,sc,a,b,c in product(range(2),repeat=6):
        aa,bb,cc=a^sa,b^sb,c^sc
        assert or_relation(aa,1-bb,bb,1-cc)==nae((aa,bb,cc));nr+=1
    for a,b in product(range(2),repeat=2):
        assert or_relation(a,0,b+2,3)==(not a or b);nr+=1
    clauses=[tuple((v,s) for v,s in enumerate(signs)) for signs in product(range(2),repeat=3)]
    forms=[[c for i,c in enumerate(clauses) if mask>>i&1] for mask in range(1,256)]
    rng=Random(4504)
    for _ in range(60):
        nv=rng.randint(3,6);nc=rng.randint(1,8)
        forms.append([tuple((v,rng.randrange(2)) for v in rng.sample(range(nv),3)) for j in range(nc)])
    ng=nassign=maxn=maxdegree=0
    for formula in forms:
        g=graph(formula);ng+=1
        vars=sorted(g['byvar']);
        for x in product(range(2),repeat=len(vars)):
            ass=dict(zip(vars,x))
            if not all(nae([ass[v]^s for v,s in cl]) for cl in formula):continue
            n,order,core=witness(g,ass)
            rc=reach_counts(len(g['roles']),core)
            assert all(rc[a]<=b for a,b in g['budget'].items())
            assert max(reach_counts(n,order))<=4
            assert len(order)==len(set(order));nassign+=1;maxn=max(maxn,n)
        maxdegree=max(maxdegree,max(g['indeg'][a]+len(g['out'][a])+4-g['budget'][a] for a in g['roles']))
    print(f'PASS local relation rows={nr}; graphs={ng}; satisfying witnesses={nassign}; max vertices={maxn}; max degree={maxdegree}')
if __name__=='__main__':main()
