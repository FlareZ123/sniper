from itertools import product, permutations
from collections import Counter, defaultdict
import sympy as sp
import networkx as nx
x,t=sp.symbols('x t')

def occupied(p,i,j):
    a,b=sorted((p[i],p[j])); m=0
    for k,c in enumerate(p):
        if k not in (i,j):
            X=(k>i)+(k>j);Y=(c>a)+(c>b)
            m|=1<<(3*X+Y)
    return m

def transform(m,f):
    return sum(1<<(3*i+j) for a,b in product(range(3),repeat=2) if m>>(3*a+b)&1 for i,j in [f(a,b)])
def orb(m):return min(transform(m,f) for f in (lambda a,b:(a,b),lambda a,b:(b,a),lambda a,b:(2-a,2-b),lambda a,b:(2-b,2-a)))

def brute(N=5):
    hs={m:[] for m in range(512)}
    for n in range(1,N+1):
        hist={m:Counter() for m in hs}
        for p in permutations(range(n)):
            bad=False
            for i,j,k,l in __import__('itertools').combinations(range(n),4):
                a,b,c,d=p[i],p[j],p[k],p[l]
                if c<a<d<b or b<d<a<c:bad=True;break
            if bad:continue
            masks=[occupied(p,i,j) for i in range(n) for j in range(i+1,n) if p[i]<p[j]]
            for m in hist:hist[m][sum((m&c)==0 for c in masks)]+=1
        for m,h in hist.items():hs[m].append(tuple(sorted(h.items())))
    g=defaultdict(list)
    for m in hs:g[tuple(hs[m])].append(m)
    return sorted(g.values()),hs

def flags(m):
    # global 3x3 cell i,j: row i = position gap, column j = value gap.
    shade=lambda i,j:bool(m>>(3*i+j)&1)
    A={(i,j) for i,j in product(range(2),repeat=2) if shade(i,j)}
    B={(i,j) for i,j in product(range(2),repeat=2) if shade(i+1,j+1)}
    bounded=lambda D:any(i==k or j==l for i,j in D for k,l in D if (i,j)!=(k,l))
    return A,B,bounded(A),bounded(B),shade

def grammar(m):
    A,B,ba,bb,shade=flags(m)
    if not (ba or bb):raise ValueError(m)
    # Last-cut, not first-cut, canonical grammar. Root right indecomposable.
    # Use contexts a,b in {0,1}: K plus unbounded pending; prune unreachable.
    both=ba and bb
    # For B bounded (A free): if a_l=1 and crossing active, c_l=0;
    # A bounded similarly b_r=1 implies c_r=0.
    conflict = ((1,1) not in A) if bb and not ba else ((0,0) not in B) if ba and not bb else False
    contexts=[(i,j) for i,j in product(range(2),repeat=2) if (not both or j==0) and (not conflict or i*j==0)]
    counts=list(product(range(2),repeat=2 if both else 1))
    states=list(product((-1,0,1),counts,contexts))
    leaves={s:s[2][1] for s in states if s[0]==-1 and all(s[1])}
    rules=defaultdict(Counter)
    for e in range(2):
        al,ar=int((1,1-e) not in A),int((0,e) not in A)
        bl,br=int((1,1-e) not in B),int((0,e) not in B)
        cl,cr=int(not shade(2,2-2*e)),int(not shade(0,2*e))
        for L,R in product(counts,repeat=2):
            if both:q=(al*L[0]+ar*R[0],bl*L[1]+br*R[1])
            elif ba:q=(al*L[0]+ar*R[0],)
            else:q=(bl*L[0]+br*R[0],)
            if max(q)>1:continue
            for i,j in contexts:
                cL,cR=i*cl,i*cr
                w=0
                if both:pL=pR=0;w=i*(e==0)*L[0]*R[1]
                elif ba:pL=j*bl;pR=j*br+i*(e==0)*L[0]
                else:pL=j*al+i*(e==0)*R[0];pR=j*ar
                assert (cL,pL) in contexts and (cR,pR) in contexts
                for el,er in product((-1,0,1),(-1,1-e)):
                    l=(el,L,(cL,pL));r=(er,R,(cR,pR))
                    rules[e,q,(i,j)][(l,r,w)]+=1
    live=set(leaves)
    while True:
        new={s for s in states if any(l in live and r in live for l,r,w in rules[s])}
        if new<=live:break
        live|=new
    rules={s:Counter({(l,r,w):k for (l,r,w),k in rules[s].items() if l in live and r in live}) for s in live}
    outs=[s for s in live if s[2]==(1,0)]
    return leaves,rules,outs

def reduce(m):
    leaves,rules,outs=grammar(m)
    live=list(rules)
    q={s:leaves.get(s,-1)+1 for s in live}
    while True:
        sig={}
        for s in live:
            terms=Counter()
            for (l,r,w),v in rules[s].items():terms[(min(q[l],q[r]),max(q[l],q[r]),w)]+=v
            sig[s]=(leaves.get(s,-1),tuple(sorted(terms.items())))
        ix={s:i for i,s in enumerate(sorted(set(sig.values())))}
        nq={s:ix[sig[s]] for s in live}
        if len(set(q.values()))==len(ix):q=nq;break
        q=nq
    ys=sp.symbols('y:'+str(len(ix)))
    eqs={}
    for s,k in q.items():
        val=x*t**leaves[s] if s in leaves else 0
        val+=sum(v*ys[q[l]]*ys[q[r]]*t**w for (l,r,w),v in rules[s].items())
        val=sp.expand(val)
        if ys[k] in eqs:assert val==eqs[ys[k]]
        eqs[ys[k]]=val
    out=sum(ys[q[s]] for s in outs)
    dep=nx.DiGraph();dep.add_nodes_from(ys)
    for v,val in eqs.items():
        for y in val.free_symbols&set(ys):dep.add_edge(v,y)
    reach=set()
    for v in out.free_symbols:reach|={v}|nx.descendants(dep,v)
    dep=dep.subgraph(reach).copy()
    eqs={v:eqs[v] for v in dep.nodes}
    cond=nx.condensation(dep); blocks=[sorted(cond.nodes[c]['members'],key=str) for c in reversed(list(nx.topological_sort(cond)))]
    return out,eqs,blocks

