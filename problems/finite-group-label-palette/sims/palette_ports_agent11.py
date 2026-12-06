#!/usr/bin/env python3
"""Independent exact group-palette checks and universal pendant-two-path construction."""
from itertools import product, combinations
from collections import Counter
from math import prod

def parts(n, bound=None):
    if n == 0:
        yield ()
    else:
        for b in range(min(n, n if bound is None else bound), 0, -1):
            for tail in parts(n-b,b): yield (b,)+tail

def factors(s):
    fs=[]; p=2
    while p*p <= s:
        a=0
        while s%p==0: a+=1; s//=p
        if a: fs.append((p,a))
        p+=1
    if s>1: fs.append((s,1))
    return fs

def types(s):
    fs=factors(s)
    for pp in product(*(list(parts(a)) for p,a in fs)):
        yield tuple(p**b for (p,a),part in zip(fs,pp) for b in part)

def add(a,b,ms): return tuple((x+y)%m for x,y,m in zip(a,b,ms))
def mul(n,a,ms): return tuple(n*x%m for x,m in zip(a,ms))
def elems(ms): return product(*(range(m) for m in ms))
def zero(ms): return (0,)*len(ms)

def validate(n, edges, labels, ms):
    w=[zero(ms)]*n
    for (u,v),x in zip(edges,labels):
        w[u]=add(w[u],x,ms);w[v]=add(w[v],x,ms)
    return all(w[u]!=w[v] for u,v in edges)

def distribution(n,edges,ms):
    out=Counter()
    for x in product(tuple(elems(ms)),repeat=len(edges)):
        if validate(n,edges,x,ms):out[len(set(x))]+=1
    return out

def setparts(m,k):
    if m==0:
        if k==0:yield ()
        return
    def rec(seq,maxx):
        if len(seq)==m:
            if maxx+1==k: yield tuple(seq)
            return
        for x in range(min(maxx+2,k)):
            yield from rec(seq+[x],max(maxx,x))
    yield from rec([0],0)

def partition_count(n,edges,ms):
    """Independent direct tuple verification of canonical set partitions."""
    out=Counter(); group=tuple(elems(ms)); m=len(edges)
    for k in range(1,min(m,len(group))+1):
        for part in setparts(m,k):
            for vals in product(group,repeat=k):
                if len(set(vals))!=k:continue
                if validate(n,edges,[vals[i] for i in part],ms):out[k]+=1
    return out

def digits(ms,k):
    """Construct subgroup M and digit vectors; ms consists of prime powers."""
    pr={}
    for i,m in enumerate(ms):
        p,a=factors(m)[0]
        pr.setdefault(p,[]).append((i,p,a))
    b={p:min(sum(a for _,_,a in rows),k-1) for p,rows in pr.items()}
    q=max(b.values()); z=[[0]*len(ms) for _ in range(q)]
    for p,rows in pr.items():
        remaining=b[p]; idx=0
        for i,p,a in rows:
            take=min(a,remaining);remaining-=take
            for j in range(take):
                z[idx][i]=p**(a-take+j);idx+=1
        assert remaining==0
    z=list(map(tuple,z)); t=prod(pr); r=prod(p**bp for p,bp in b.items())
    # Generate p-digit coordinate arrays for M and use CRT separately
    # for each digit position. Injectivity uses the first differing t_i.
    prime_digits=[list(product(range(p),repeat=b[p])) for p in pr]
    witness={}
    for components in product(*prime_digits):
        d=[]
        for i in range(q):
            wanted={p:ds[i] if i<len(ds) else 0 for p,ds in zip(pr,components)}
            x=next(x for x in range(t) if all(x%p==v for p,v in wanted.items()))
            d.append(x)
        w=zero(ms)
        for x,u in zip(d,z):w=add(w,mul(x,u,ms),ms)
        assert w not in witness
        witness[w]=tuple(d)
    assert len(witness)==r
    Z=[zero(ms)]+z
    assert len(set(Z))==q+1
    a=next(a for a in elems(ms) if all(add(a,u,ms)!=zero(ms) for u in Z))
    P=[add(a,u,ms) for u in Z]
    return r,t,P,witness

def inflate(n,core,s):
    """Core H plus L_v vertex-disjoint v-u-w paths at every v."""
    fs=factors(s); A=max(a for p,a in fs);t=prod(p for p,a in fs)
    deg=[0]*n
    for u,v in core:deg[u]+=1;deg[v]+=1
    L=[A*(t-1)+(-(d+A*(t-1)))%s for d in deg]
    edges=list(core);ports=[[] for _ in range(n)];N=n
    for v,l in enumerate(L):
        assert (deg[v]+l)%s==0
        for _ in range(l):
            ports[v].append((len(edges),len(edges)+1))
            edges += [(v,N),(N,N+1)];N+=2
    return N,edges,ports

def realize(n,core,col,ms,k):
    s=prod(ms);N,E,ports=inflate(n,core,s)
    r,t,P,witness=digits(ms,k)
    assert all(col[u]!=col[v] for u,v in core) and max(col)<r
    targets=list(witness);labels=[P[0]]*len(E)
    for v in range(n):
        W=targets[col[v]];d=witness[W];j=0
        for i,count in enumerate(d,1):
            for _ in range(count):
                labels[ports[v][j][0]]=P[i];j+=1
        for f,g in ports[v]:
            x=labels[f];labels[g]=next(y for y in P if add(x,y,ms)!=W)
    assert len(set(labels))<=k and all(x!=zero(ms) for x in labels)
    assert validate(N,E,labels,ms)
    return len(E)

def main():
    graphs=[(3,[(0,1),(1,2)]),(3,[(0,1),(1,2),(2,0)]),(4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(0,2),(0,3)]),(4,[(0,1),(1,2),(2,3),(3,0)]),(4,[(0,1),(1,2),(2,0),(2,3)])]
    count=0
    for s in range(2,13):
        for ms in types(s):
            for n,E in graphs:
                assert distribution(n,E,ms)==partition_count(n,E,ms),(n,E,ms)
                count+=1
    print('Independent literal-versus-canonical-partition distributions:',count,flush=True)
    cases=0;edgetotal=0;subgroups=0
    for s in range(3,101):
        A=max(a for p,a in factors(s))
        for ms in types(s):
            for k in range(2,A+2):
                r,t,P,W=digits(ms,k);subgroups+=1
                m=min(r,7)
                for n,E,col in [(m,list(combinations(range(m),2)),list(range(m))), (5,[(0,1),(1,2),(2,3),(3,4),(1,4)],[0,1,0,1,0])]:
                    if max(col)>=r:continue
                    edgetotal+=realize(n,E,col,ms,k);cases+=1
    print('Subgroup-digit checks:',subgroups,'literal nonzero-label constructions:',cases,'edge labels checked:',edgetotal,flush=True)

if __name__=='__main__': main()
