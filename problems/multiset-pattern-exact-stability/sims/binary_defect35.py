"""Deterministic diagnostics for binary factorial-defect proof (not a proof of asymptotics)."""
from itertools import product, combinations
from collections import Counter
from math import comb
from random import Random

def words(counts):
    if not sum(counts):
        yield ()
    else:
        for j,c in enumerate(counts):
            if c:
                cc=list(counts); cc[j]-=1
                for tail in words(cc): yield (j,)+tail

def intervals(v,r):
    p=[0]+[j+1 for j,t in enumerate(v) if t==r]+[len(v)+1]
    return [frozenset(range(a,b)) for a,b in zip(p,p[1:])]

def components(j):
    out=[]
    for t in sorted(j):
        if not out or t!=out[-1][-1]+1: out.append([])
        out[-1].append(t)
    return [set(c) for c in out]

def structure(v,sel):
    n=len(sel); q=len(v)//n; N=len(v)
    edges=[(r,k,intervals(v,r)[k]) for r,ks in enumerate(sel) for k in ks]
    J=set().union(*(s for r,k,s in edges))
    if len(J)==N+1: return False
    d=len(J)-n; assert d>=0
    E={r for r,ks in enumerate(sel) if len(ks)>1}; excess=0
    for C in components(J):
        ec=[(r,k,s) for r,k,s in edges if s<=C]
        rs={r for r,k,s in ec}; de=len(C)-len(ec)
        assert de>=0; excess+=de
        if 0 not in C and N not in C:
            assert len(rs)<=de+1
            if de: E.update(rs)
        else:
            boundary=0 if 0 in C else N
            good={r for r,k,s in ec if boundary in s}
            assert len(rs-good)<=de; E.update(rs-good)
    assert d==len(edges)-n+excess and len(E)<=4*d
    P=[]; S=[]; I=[]
    for r,ks in enumerate(sel):
        if r in E: continue
        assert len(ks)==1
        k=ks[0]; s=intervals(v,r)[k]
        if k==0: P.append(r)
        elif k==q: S.append(r)
        else:
            assert len(s)==1
            assert s in components(J)
            I.append(r)
    K=(4*(q+1)+1)*d
    for r in P: assert v.index(r)<len(P)+K
    for r in S: assert N-1-max(j for j,t in enumerate(v) if t==r)<len(S)+K
    return True

def literal(p,w):
    total=0
    for a,b in combinations(sorted(set(w)),2):
        D=[1]+[0]*len(p)
        for x in w:
            if x not in (a,b): continue
            for j in range(len(p)-1,-1,-1):
                if (a,b)[p[j]]==x: D[j+1]+=D[j]
        total+=D[-1]
    return total

def required(p,role):
    a=[0]*(p.count(1-role)+1); j=0
    for x in p:
        if x==role: a[j]+=1
        else: j+=1
    return a

def seed_config(p,v,g,X):
    labels=sorted(set(v)); q=len(p)//2
    count=literal(p,v); selections=[]
    for r in labels:
        role=0 if X<r else 1
        ds=required(p,role); iv=intervals(v,r)
        ts=[sum(g[j] for j in s) for s in iv]; z=1
        for t,d in zip(ts,ds):
            if d: z*=comb(t,d) if t>=d else 0
        count+=z
        selections.append([k for k,d in enumerate(ds) if d] if z else [next(k for k,d in enumerate(ds) if ts[k]<d)])
    J=set().union(*(intervals(v,r)[k] for r,ks in zip(labels,selections) for k in ks))
    return count,J

def assemble(v,g,X):
    out=[]
    for j,t in enumerate(g):
        out.extend([X]*t)
        if j<len(v): out.append(v[j])
    return out

def pad_test(rng,p,v,g,m):
    q=len(p)//2; n=len(set(v)); X=-1
    i,J=seed_config(p,v,g,X)
    assert literal(p,assemble(v,g,X))==i
    if len(J)==len(v)+1: return False
    prefix=list(range(n,n+m)); rng.shuffle(prefix)
    buckets=[[] for _ in g]; rem=prefix*(q-1); rng.shuffle(rem)
    free=[j for j in range(len(g)) if j not in J]
    # Sort randomly assigned bucket indices to retain an arbitrary order within each.
    for x in rem: buckets[rng.choice(free)].append(x)
    v2=prefix[:]; g2=[0]*m; fixed=set(range(m))
    for j,ct in enumerate(g):
        if j in J: fixed.add(len(g2)); g2.append(ct)
        else:
            for x in buckets[j]: g2.append(rng.randrange(5)); v2.append(x)
            g2.append(rng.randrange(5))
        if j<len(v): v2.append(v[j])
    assert len(g2)==len(v2)+1
    assert len(fixed)-(n+m)==len(J)-n
    assert literal(p,assemble(v2,g2,X))==i
    return True

def main():
    c=0
    for q,n in [(2,2),(3,2),(2,3)]:
        subs=[tuple(j for j in range(q+1) if b>>j&1) for b in range(1,1<<(q+1))]
        for v in words([q]*n):
            for sel in product(subs,repeat=n): c+=structure(v,sel)
    rng=Random(350063); r=0; pt=0
    for _ in range(4000):
        q=rng.randrange(2,7); n=rng.randrange(1,9)
        v=list(range(n))*q; rng.shuffle(v)
        sel=[tuple(k for k in range(q+1) if b>>k&1) for b in (rng.randrange(1,1<<(q+1)) for _ in range(n))]
        r+=structure(v,sel)
        p=[0,0]+[0]*(q-2)+[1]*q; tail=p[2:]; rng.shuffle(tail); p=p[:2]+tail
        # All X at the last gap gives a proper deficient-prefix seed.
        # Also test arbitrary existing X populations (possibly active labels).
        g=[0]*len(v)+[rng.randrange(8)] if _%2 else [rng.randrange(4) for j in range(len(v)+1)]
        pt+=pad_test(rng,p,v,g,rng.randrange(1,5))
    print('proper exhaustive path configurations:',c)
    print('proper randomized path configurations:',r)
    print('literal padding / defect checks:',pt)

if __name__=='__main__': main()
