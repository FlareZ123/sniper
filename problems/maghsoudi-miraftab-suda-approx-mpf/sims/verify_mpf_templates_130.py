#!/usr/bin/env python3
from itertools import combinations
from random import Random
from verify_error_compression_130 import discrepancies


def groups(sizes):
    n = 0
    out = []
    for s in sizes:
        out.append(list(range(n, n+s)))
        n += s
    return n, out


def star_template(sizes, template):
    n, g = groups(sizes)
    target = [(x,y) for i,j in template for x in g[i] for y in g[j]]
    second = [(p[0],x) for p in g for x in p[1:]]
    first = []
    for i,j in template:
        X,Y = g[i],g[j]
        if len(X)>len(Y):
            X,Y=Y,X
        first.extend((X[0],y) for y in Y)
        first.extend((x,Y[0]) for x in X[1:])
        first.extend(zip(X[1:],Y[1:len(X)]))
        first.extend((X[-1],y) for y in Y[len(X):])
    expected=sum((sizes[i]>2)+(sizes[j]>2)+(sizes[i]!=sizes[j]) for i,j in template)
    assert len(discrepancies(n,target,first,second))==expected


def singleton_template(sizes,template):
    n,g=groups(sizes)
    k=len(sizes)
    if n<2*k: return
    target=[(x,y) for i,j in template for x in g[i] for y in g[j]]
    active=[i for i in range(k) if sizes[i]>=2]
    single=[i for i in range(k) if sizes[i]==1]
    typ={x:i for i,p in enumerate(g) for x in p}
    edge_set={tuple(sorted(e)) for e in template}
    u={i:g[i][0] for i in active}; v={i:g[i][1] for i in active}
    spare=[x for i in active for x in g[i][2:]]
    helpers={g[i][0]:a for i,a in zip(single,spare)}
    core=set(u.values())|set(v.values())|set(helpers)|set(helpers.values())
    assert len(core)==2*k
    bulk=set(range(n))-core
    def adj(i,j):return tuple(sorted((i,j))) in edge_set
    mate={}
    for i in active:mate[u[i]]=v[i];mate[v[i]]=u[i]
    for z,a in helpers.items():mate[z]=a;mate[a]=z
    first=[(u[i],u[j]) for i,j in template if i in u and j in u]
    first.extend((w,u[j]) for w in core-set(u.values()) for j in active if adj(typ[w],j))
    first.extend((w,x) for w in core for x in bulk if adj(typ[mate[w]],typ[x]))
    second=[(w,z) for w,z in mate.items() if w<z]
    second.extend((u[typ[x]],x) for x in bulk)
    bad=discrepancies(n,target,first,second)
    assert all(x in core and y in core for x,y in bad)
    assert len(bad)<=4*k*k


def path(n):
    target=[(i,i+1) for i in range(n-1)]
    target_set={tuple(sorted(e)) for e in target}
    sigma=lambda i:n-1-i
    first=[(i,sigma(i)) for i in range(n) if i<sigma(i)]
    second=[(i,j) for i in range(n) for j in range(i+1,n)
            if tuple(sorted((sigma(i),j))) in target_set]
    assert len(discrepancies(n,target,first,second))==2


def main():
    rng=Random(130)
    count=0
    for s in range(2,31):
        for t in range(2,31):star_template([s,t],[(0,1)]);count+=1
    templates=0;singletons=0
    for r in range(1,6):
        pairs=list(combinations(range(r),2))
        masks=range(1<<len(pairs)) if r<=4 else [rng.randrange(1<<len(pairs)) for _ in range(100)]
        for mask in masks:
            e=[x for j,x in enumerate(pairs) if (mask>>j)&1]
            for _ in range(8):
                star_template([rng.randint(2,7) for _ in range(r)],e);templates+=1
                sizes=[rng.randint(1,7) for _ in range(r)]
                if sum(sizes)>=2*r:singleton_template(sizes,e);singletons+=1
    for n in range(2,101):path(n)
    print(count,'complete bipartite,',templates,'star templates,',singletons,'singleton templates, 99 path constructions: PASS')


if __name__=='__main__':main()
