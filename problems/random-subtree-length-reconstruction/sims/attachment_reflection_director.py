from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from random import Random


def clean(p):
    return {k: v for k, v in p.items() if v}


def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return clean(out)


def scale(p, c):
    return clean({k: c*v for k, v in p.items()})


def mul(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i+j] += a*b
    return clean(out)


def rev(p, d=0):
    return {d-k: v for k, v in p.items()}


def div(p, q):
    rem = {k: Fraction(v) for k, v in p.items()}
    out = Counter()
    j = max(q)
    while rem:
        i = max(rem)
        assert i >= j, (rem, q)
        c = rem[i]/q[j]
        out[i-j] += c
        rem = add(rem, scale({k+i-j: v for k,v in q.items()}, -c))
    return clean(out)


def dist(adj, s):
    out = {s: 0}
    stack = [s]
    while stack:
        u = stack.pop()
        for v, w in adj[u]:
            if v not in out:
                out[v] = out[u]+w
                stack.append(v)
    return out


def candidates(sym, target, d):
    assert all(v >= 0 and v == int(v) for v in sym.values())
    pairs = [(s, int(sym.get(s, 0))) for s in range((d+1)//2)]
    assert all(sym.get(s, 0) == sym.get(d-s, 0) for s,_ in pairs)
    center = int(sym.get(d//2, 0)) if d % 2 == 0 else 0
    assert center % 2 == 0
    found = []
    for amounts in product(*(range(v+1) for _,v in pairs)):
        p = Counter()
        for (s,v),a in zip(pairs, amounts):
            p[s],p[d-s] = a,v-a
        if d % 2 == 0:
            p[d//2] = center//2
        p = clean(p)
        if mul(p, rev(p,d)) == target:
            found.append(p)
    return found


def test(d, m, interior, branches):
    # Each branch is (site, group, successive radial coordinates, mark counts).
    # Direct graph distances supply the observed endpoint and pair polynomials.
    sites = sorted({0,d,*interior,*(s for s,_,_,_ in branches)})
    adj = defaultdict(list)
    labels, items = [], []
    def edge(u,v,w):
        adj[u].append((v,w)); adj[v].append((u,w))
    def mark(u,c):
        a = list(range(len(labels),len(labels)+c))
        labels.extend([u]*c)
        return a
    for s,t in zip(sites,sites[1:]): edge(s,t,t-s)
    left,right=mark(0,m),mark(d,m)
    for s,c in interior.items():
        for x in mark(s,c): items.append((s,0,[x],{0:1}))
    next_node=d+1
    for s,g,rad,counts in branches:
        u=s; prev=0; ids=[]
        for r,c in zip(rad,counts):
            v=next_node; next_node+=1
            edge(u,v,r-prev); ids+=mark(v,c); u=v; prev=r
        items.append((s,g,ids,dict(zip(rad,counts))))
    ds={u:dist(adj,u) for u in set(labels)|{0,d}}
    S=Counter(ds[a][u] for a in (0,d) for u in labels)
    B=Counter(ds[labels[i]][labels[j]] for i,j in combinations(range(len(labels)),2))
    S=add(S,scale({0:1,d:1},-2*m))
    B=add(B,scale({0:1},-m*(m-1)),scale({d:1},-m*m),scale(S,-m))
    for s,g,ids,_ in items:
        B=add(B,scale(Counter(ds[labels[i]][labels[j]] for i,j in combinations(ids,2)),-1))
    assert all(v>0 for v in S.values()) and all(v>0 for v in B.values())
    A={}; mu=defaultdict(Counter); w2=Counter()
    for s,g,ids,rad in items:
        w=len(ids)
        profile={r:Fraction(c,w) for r,c in rad.items()}
        assert g not in A or A[g]==profile
        A[g]=profile; mu[g][s]+=w; w2[g]+=w*w
    gs=sorted(A)
    # Distinct bands are used only when there is more than one group.
    sb={g:(min(A[g]),max(A[g])+d) for g in gs}
    pairs=[(g,h) for g in gs for h in gs if g<=h]
    pb={(g,h):(min(A[g])+min(A[h]),max(A[g])+max(A[h])+d) for g,h in pairs}
    def split(p,bands):
        out={g:{} for g in bands}
        for k,v in p.items():
            matches=[g for g,(lo,hi) in bands.items() if lo<=k<=hi]
            assert len(matches)==1,(k,matches)
            out[matches[0]][k]=v
        return out
    s_parts=split(S,sb); b_parts=split(B,pb)
    U={g:div(s_parts[g],A[g]) for g in gs}
    Q={(g,h):div(b_parts[g,h],mul(A[g],A[h])) for g,h in pairs}
    choices=[]
    for g in gs:
        assert U[g]==add(mu[g],rev(mu[g],d))
        q=Q[g,g]
        inner=add({0:w2[g]},q,rev(q))
        target={k+d:v for k,v in inner.items()}
        assert target==mul(mu[g],rev(mu[g],d))
        cs=candidates(U[g],target,d)
        assert {tuple(sorted(c.items())) for c in cs}=={tuple(sorted(mu[g].items())),tuple(sorted(rev(mu[g],d).items()))}
        choices.append(cs)
    found=[]
    for trial in product(*choices):
        f=dict(zip(gs,trial))
        ok=True
        for g,h in pairs:
            if g==h: continue
            q=Q[g,h]
            rhs={k+d:v for k,v in add(q,rev(q)).items()}
            lhs=add(mul(f[g],rev(f[h],d)),mul(rev(f[g],d),f[h]))
            if lhs!=rhs: ok=False; break
        if ok: found.append(tuple(tuple(sorted(f[g].items())) for g in gs))
    exact=tuple(tuple(sorted(mu[g].items())) for g in gs)
    reflected=tuple(tuple(sorted(rev(mu[g],d).items())) for g in gs)
    assert set(found)=={exact,reflected}
    return len(items),len(gs),len(found)


def main():
    rng=Random(20261203); stats=Counter()
    for k in range(120):
        d=rng.randrange(3,10); m=2
        groups=1 if k<50 else rng.choice([2,3])
        interior={}
        if groups>1:
            for _ in range(rng.randrange(1,5)):
                s=rng.randrange(1,d); interior[s]=interior.get(s,0)+rng.randrange(1,4)
        branches=[]
        for g in range(1,groups+1 if groups==1 else groups):
            rad=(1,3) if groups==1 else ((20,21) if g==1 else (80,81))
            for _ in range(rng.randrange(1,5)):
                s=rng.randrange(d+1); a=rng.randrange(1,4)
                branches.append((s,g,rad,(a,2*a)))
        it,ng,nf=test(d,m,interior,branches)
        stats['cases']+=1; stats['items']+=it; stats['multigroup']+=(ng>1); stats['asymmetric']+=(nf==2)
    # Same P, endpoint sum and unordered split spectrum, but distinct pair law:
    # with four identical three-mark branches, sites (1,4,5,7) or (1,5,6,7).
    d=10
    a=(1,4,5,7); b=(1,5,6,7)
    def endpoint_coeff(s): return [tuple(sorted((s[i],d-s[-1-i]))) for i in range(len(s))]
    def split(s):
        z=(0,*s,d); return [z[i+1]-z[i]+(z[-1-i]-z[-2-i]) if i<2 else z[i+1]-z[i] for i in range(3)]
    assert endpoint_coeff(a)==endpoint_coeff(b) and split(a)==split(b)
    assert Counter(y-x for x,y in combinations(a,2))!=Counter(y-x for x,y in combinations(b,2))
    for s in (a,b): test(d,2,{},[(x,1,(1,),(3,)) for x in s])
    test(10,2,{3:3,7:3},[(2,1,(12,),(4,)),(8,1,(12,),(4,))])
    print(dict(stats),'plus 3 strict examples: PASS')

if __name__=='__main__': main()
