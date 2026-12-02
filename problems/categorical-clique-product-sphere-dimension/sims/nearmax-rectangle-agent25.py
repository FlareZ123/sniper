"""Integral graph and rectangle chain analysis. Standard Python; optional NumPy/SymPy not needed."""
from collections import Counter, defaultdict, deque
from math import factorial
from sys import argv

def load(path):
    with open(path) as f:
        q,j,ne,nr,nc,n2,nz=map(int,f.readline().split())
        edges=[]
        for _ in range(ne):
            r,c,rp,cp=f.readline().split(); edges.append((int(r),int(c),rp,cp))
        rels=[]
        for _ in range(nz):
            z=f.readline().split(); assert len(z)==1+3*int(z[0])
            rels.append([(int(z[k]),int(z[k+1]),z[k+2]) for k in range(1,len(z),3)])
        assert not f.read().strip()
    return q,j,ne,nr,nc,n2,edges,rels

def inv(p): return tuple(p.index(i) for i in range(len(p)))
def tup(p): return tuple(map(int,p))
# Label vector at source, map source positions to target positions.
def transfer(L,p): return tuple(L[i] for i in inv(p))

def group(gens,j):
    unit=tuple(range(j)); H={unit}; todo=[unit]
    while todo:
        a=todo.pop()
        for b in gens:
            c=tuple(a[k] for k in b)
            if c not in H: H.add(c); todo.append(c)
    return H

def lift_structure(adj,j):
    # Each edge carries a map source canonical positions -> target positions.
    n=len(adj); seen=[None]*n; unit=tuple(range(j))
    for i in range(n):
        if seen[i] is not None: continue
        seen[i]=unit; nodes=[i]; todo=[i]; gens=set()
        while todo:
            v=todo.pop(); L=seen[v]
            for w,p in adj[v]:
                M=transfer(L,p)
                if seen[w] is None: seen[w]=M; nodes.append(w);todo.append(w)
                elif M!=seen[w]: gens.add(tuple(M[seen[w].index(k)] for k in range(j)))
        H=group(gens,j)
        yield nodes,seen,H

def integral_rank(columns):
    # Unit Gaussian elimination over Z, preserving the cokernel up to free factors.
    # If nonunit residual remains, compute exact SNF instead of assuming torsion-free.
    cols=[{k:v for k,v in c.items() if v} for c in columns]; rank=0
    while True:
        pivot=None
        for i,c in enumerate(cols):
            for k,v in c.items():
                if abs(v)==1: pivot=(i,k,v); break
            if pivot: break
        if not pivot: break
        i,k,v=pivot; base=cols.pop(i); rank+=1
        for c in cols:
            a=c.pop(k,0)*v
            if a:
                for r,b in base.items():
                    if r==k: continue
                    t=c.get(r,0)-a*b
                    if t:c[r]=t
                    elif r in c: del c[r]
    if any(cols):
        from sympy import Matrix, ZZ
        from sympy.matrices.normalforms import smith_normal_form
        keys=sorted({k for c in cols for k in c})
        mat=Matrix([[c.get(k,0) for c in cols] for k in keys]); D=smith_normal_form(mat,domain=ZZ)
        ds=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
        return rank+len(ds),tuple(d for d in ds if d>1),True
    return rank,(),False

def analyze(path):
    q,j,ne,nr,nc,n2,edges,rels=load(path); fact=factorial(j); nrel=len(rels)
    adj=[[] for _ in range(ne+nrel)]
    for i,rel in enumerate(rels):
        for e,c,p in rel:
            p=tup(p); adj[ne+i].append((e,p)); adj[e].append((ne+i,inv(p)))
    print('relation sizes:',Counter(map(len,rels)),flush=True)
    hist=Counter(); group_hist=Counter(); totalrank=0; torsion=Counter(); fallback=0; max_size=0
    for nodes,seen,H in lift_structure(adj,j):
        m=len(H); rs=[v-ne for v in nodes if v>=ne]; es=[v for v in nodes if v<ne]
        hist[(len(es),len(rs),m)]+=1; group_hist[m]+=1
        if not rs:continue
        max_size=max(max_size,len(nodes)*m)
        # Labelled lift: label states at node v are h applied to its spanning-tree state.
        cols=[]
        for i in rs:
            for h in H:
                L=tuple(h[k] for k in seen[ne+i]); col={}
                for e,c,p in rels[i]:
                    M=transfer(L,tup(p)); key=(e,M)
                    col[key]=col.get(key,0)+c
                cols.append(col)
        rank,ts,fb=integral_rank(cols);copies=fact//m;assert copies*m==fact
        totalrank+=copies*rank;fallback+=fb
        for t in ts:torsion[t]+=copies
    print('relation component histogram:', sorted(hist.items()),flush=True)
    print('monodromy orders:',group_hist,'largest lifted component',max_size,'SNF fallbacks',fallback,flush=True)
    print('rank d2',totalrank,'torsion',dict(torsion),flush=True)
    # Graph lift away from basepoint; flag each component which connects to basepoint.
    adj=[[] for _ in range(nr+nc)];touch=set()
    for r,c,rp,cp in edges:
        if r and c:
            r-=1;c+=nr-1;rp=tup(rp);cp=tup(cp)
            # p row position -> col position
            p=tuple(cp[k] for k in inv(rp));adj[r].append((c,p));adj[c].append((r,inv(p)))
        elif r:touch.add(r-1)
        elif c:touch.add(c+nr-1)
        else:raise AssertionError
    bottom=0;gh=Counter()
    for nodes,seen,H in lift_structure(adj,j):
        dead=any(v in touch for v in nodes);m=len(H);gh[(dead,m)]+=1
        if not dead:bottom+=fact//m
    print('graph components:',gh,flush=True)
    d1=(nr+nc)*fact-bottom
    b1=ne*fact-d1-totalrank;b2=n2*fact-totalrank
    assert b1>=0 and b2>=0
    print('reduced ranks',bottom,b1,b2,'Euler',bottom-b1+b2,flush=True)
    return bottom,b1,b2,torsion

if __name__=='__main__':analyze(argv[1])
