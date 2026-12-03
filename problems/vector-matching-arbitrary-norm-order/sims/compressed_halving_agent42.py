"""Exact compressed dyadic rounding, simple complete bipartite graph.
For fixed coordinate dimension k, enumerate Hobby-Rice cuts and exact vertices.
Only standard library. Run as script for reproducible checks.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import prod
import random


def unique_solution(eq, m):
    """Return (rank, solution); None rank means inconsistent."""
    mat = [list(map(F, a)) + [F(b)] for a,b in eq]
    rank = 0
    piv = []
    for j in range(m):
        p = next((p for p in range(rank,len(mat)) if mat[p][j]),None)
        if p is None: continue
        mat[rank],mat[p] = mat[p],mat[rank]
        v = mat[rank][j]
        mat[rank] = [x/v for x in mat[rank]]
        for p in range(len(mat)):
            if p != rank and mat[p][j]:
                v=mat[p][j]; mat[p]=[a-v*b for a,b in zip(mat[p],mat[rank])]
        piv.append(j); rank+=1
    if any(not any(row[:m]) and row[m] for row in mat): return None,None
    if rank<m: return rank,None
    sol=[F(0)]*m
    for p,j in enumerate(piv): sol[j]=mat[p][m]
    return rank,sol


def feasible(eq, m, cells):
    rank,sol=unique_solution(eq,m)
    if rank is None:return None
    ine=[]
    for j in range(m):
        a=[0]*m;a[j]=1;ine.append((a,1))
        a=[0]*m;a[j]=-1;ine.append((a,0))
    for j in range(m-1):
        if cells[j]==cells[j+1]:
            a=[0]*m;a[j]=1;a[j+1]=-1;ine.append((a,0))
    if sol is not None:
        return sol if all(sum(x*y for x,y in zip(a,sol))<=b for a,b in ine) else None
    for active in combinations(ine,m-rank):
        _,sol=unique_solution(eq+list(active),m)
        if sol is not None and all(sum(x*y for x,y in zip(a,sol))<=b for a,b in ine):return sol
    return None


def hobby_rice(f,k):
    """Cut locations for signed integral zero, with starting sign +."""
    T=len(f); pref=[(F(0),)*k]
    for a in f:pref.append(tuple(x+y for x,y in zip(pref[-1],a)))
    if not any(pref[-1]):return []
    for m in range(1,k+1):
        for cells in combinations_with_replacement(range(T),m):
            eq=[]
            for d in range(k):
                a=[2*(-1)**j*f[c][d] for j,c in enumerate(cells)]
                b=-((-1)**m*pref[-1][d]+sum(2*(-1)**j*pref[c][d] for j,c in enumerate(cells)))
                eq.append((a,b))
            sol=feasible(eq,m,cells)
            if sol is not None:
                cuts=[c+u for c,u in zip(cells,sol)]
                assert cuts==sorted(cuts)
                return cuts
    raise AssertionError('Hobby-Rice feasibility failure')


def signed_integral(j,cuts):
    a=F(j); b=F(j+1); sign=(-1)**sum(t<=a for t in cuts); z=F(0)
    for t in cuts:
        if a<t<b:
            z+=sign*(t-a); a=t; sign=-sign
        elif t==a and j<a<b:
            sign=-sign # coincident interior cuts
    return z+sign*(b-a)


def pairs_to_cycles(pairs):
    edges=[]; last=set()
    for a,(p,q) in enumerate(pairs):
        n=len(p); inv={c:i for i,c in enumerate(q)}; seen=set()
        for i in range(n):
            if i in seen:continue
            j=i
            while j not in seen:
                seen.add(j); c=p[j]; nxt=inv[c]
                edges.append((a,j,c,1));edges.append((a,nxt,c,-1));j=nxt
            assert j==i
            last.add(len(edges)-1)
    return edges,last


def labelsum(p,labels):
    return tuple(sum(labels[i][j][d] for i,j in enumerate(p)) for d in range(len(labels[0][0])))


def half_pairs(pairs,labels,k):
    if not pairs:return [],0,0
    n=len(pairs[0][0]); edges,last=pairs_to_cycles(pairs)
    f=[tuple(sign*x for x in labels[i][j]) for _,i,j,sign in edges]
    cuts=hobby_rice(f,k)
    ps=[sign*signed_integral(j,cuts) for j,(*_,sign) in enumerate(edges)]
    assert all(sum(x*labels[i][j][d] for x,(_,i,j,_) in zip(ps,edges))==0 for d in range(k))
    marked={j for j in range(len(edges)) if any(j<t<j+1 or (t==j+1 and j not in last) for t in cuts)}
    out=[]
    for side in [1,-1]:
        selected=[[] for _ in pairs]; loss=sum((1+side*ps[j])/2 for j in marked)
        for j,(a,i,c,_) in enumerate(edges):
            if j not in marked:
                assert ps[j] in (-1,1)
                if ps[j]==side:selected[a].append((i,c))
        d=len(pairs)*n-sum(map(len,selected)); R=0; half=[]
        for E in selected:
            rows=set(); cols=set(); p=[None]*n
            for i,j in E:
                if i in rows or j in cols:R+=1;continue
                rows.add(i);cols.add(j);p[i]=j
            for i,j in zip(sorted(set(range(n))-rows),sorted(set(range(n))-cols)):p[i]=j
            half.append(tuple(p))
        out.append((loss+d+2*R,half))
    bound,half=min(out,key=lambda a:a[0]); assert bound<=2*k
    h=[labelsum(p,labels) for pair in pairs for p in pair]; g=[labelsum(p,labels) for p in half]
    err=[sum(x[d] for x in g)-sum(x[d] for x in h)/2 for d in range(k)]
    # Diagnostic under the applicable norm unit-ball promise.
    if max(abs(x) for row in labels for v in row for x in v)<=1:assert max(map(abs,err))<=bound
    if max(sum(map(abs,v)) for row in labels for v in row)<=1:assert sum(map(abs,err))<=bound
    return half,bound,len(cuts)


def round_counts(counts,labels):
    """Counts are binary integers, sum a power of two. Return matching, stats."""
    counts=Counter({p:c for p,c in counts.items() if c}); N=sum(counts.values()); assert N>0 and N&(N-1)==0
    k=len(labels[0][0]); s=len(counts); max_support=s; pairs_total=0; stage=0; max_pairs=0
    while N>1:
        carry=Counter({p:c//2 for p,c in counts.items() if c//2}); odd=[p for p,c in sorted(counts.items()) if c%2]; assert len(odd)%2==0
        pairs=list(zip(odd[::2],odd[1::2])); half,_,cuts=half_pairs(pairs,labels,k)
        before=set(counts); new=set(half)-before; assert len(new)<=cuts
        carry.update(half); counts=carry;N//=2;stage+=1
        assert sum(counts.values())==N and len(counts)<=s+k*stage
        max_support=max(max_support,len(counts));pairs_total+=len(pairs);max_pairs=max(max_pairs,len(pairs))
    return next(iter(counts)),dict(stages=stage,max_support=max_support,pairs_total=pairs_total,max_pairs=max_pairs)


def dyadic_counts(weights,m):
    N=1<<m; vals=[(p,N*w) for p,w in weights.items()];assert sum(w for _,w in vals)==N
    counts=Counter({p:int(w) for p,w in vals}); rem=N-sum(counts.values())
    for p,w in sorted(vals,key=lambda x:(-(x[1]-int(x[1])),x[0]))[:rem]:counts[p]+=1
    assert sum(counts.values())==N
    assert all(abs(F(counts[p],N)-w)<=F(1,N) for p,w in weights.items())
    return counts


def target(weights,labels):
    return tuple(sum(w*labelsum(p,labels)[d] for p,w in weights.items()) for d in range(len(labels[0][0])))


def exact_bound(weights,labels,norm='linf'):
    """Exact 4k guarantee for linf/l1; common denominator via product.
    Input labels and weights rational; unit-ball promise checked. """
    k=len(labels[0][0]); n=len(labels); h=target(weights,labels)
    normfn=max if norm=='linf' else sum
    assert all(normfn(map(abs,v))<=1 for row in labels for v in row)
    D=prod(x.denominator for row in labels for v in row for x in v)*prod(x.denominator for x in h)
    m=(D*n*len(weights)).bit_length()+1
    p,stats=round_counts(dyadic_counts(weights,m),labels)
    err=normfn(abs(x-y) for x,y in zip(labelsum(p,labels),h));assert err<=4*k
    return p,err,stats


def demo():
    rng=random.Random(4203); total=0; maxs=0; maxpairs=0
    for n in range(2,5):
        for k in (1,2):
            for _ in range(8):
                labels=[[[F(rng.randint(-3,3),3*k) for _ in range(k)] for _ in range(n)] for _ in range(n)]
                p=tuple(range(n)); q=list(p);rng.shuffle(q); q=tuple(q)
                r=list(p);rng.shuffle(r);r=tuple(r)
                weights=Counter(); weights[p]+=F(2,7);weights[q]+=F(3,7);weights[r]+=F(2,7)
                _,_,stats=exact_bound(weights,labels,'l1'); total+=1;maxs=max(maxs,stats['max_support']);maxpairs=max(maxpairs,stats['max_pairs'])
    n=3;k=2;labels=[[[F(rng.randint(-2,2),2) for _ in range(k)] for _ in range(n)] for _ in range(n)]
    huge=Counter({(0,1,2):(1<<79)+1,(1,2,0):(1<<78)-2,(2,0,1):(1<<78)+1})
    p,stats=round_counts(huge,labels);h=target({p:F(c,1<<80) for p,c in huge.items()},labels)
    err=max(abs(x-y) for x,y in zip(labelsum(p,labels),h));assert err<=8
    print('random exact rational instances',total,'max support',maxs,'max paired types',maxpairs)
    print('2^80 multiplicity instance',stats,'error',err,'matching',p)

if __name__=='__main__':demo()
