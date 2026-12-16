"""Independent exact diagnostics for mixed-forest and crossing-order bounds."""
from collections import defaultdict, Counter
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations, permutations, product, combinations_with_replacement
from math import comb, factorial, prod
import random
from batch_orbits51 import stirling, typ, band_data, marks, displacement, relabel, check_schedule


@lru_cache(None)
def increasing(p,G):
    return prod(G+2*s for s in range(p))


@lru_cache(None)
def mixed(u,k,G):
    # Differentiate F^G with F_x=F^3/(1-y F^2).
    if u==0:
        return factorial(k)*G*comb(G+2*k,k)//(G+2*k)
    return G*sum(factorial(k)//factorial(k-h)*mixed(u-1,k-h,G+2*h+2)
                 for h in range(k+1))


@lru_cache(None)
def dyck(p):
    if p==0: return ((),)
    return tuple((1,)+a+(-1,)+b for r in range(p)
                 for a in dyck(r) for b in dyck(p-r-1))


@lru_cache(None)
def forest_shapes(p,G):
    if G==0: return ((),) if p==0 else ()
    return tuple((a,)+b for r in range(p+1) for a in dyck(r)
                 for b in forest_shapes(p-r,G-1))


def shape_descendants(shape):
    stack=[]; descendants=[]
    for block in shape:
        assert not stack
        for x in block:
            if x==1:
                i=len(descendants); descendants.append({i})
                for a in stack: descendants[a].add(i)
                stack.append(i)
            else: stack.pop()
    return descendants


def literal_mixed(u,k,G):
    # Sum over unlabelled forest shapes and choices of ordinary positions.
    # The induced ancestor poset is a forest: its hook-length formula counts
    # the increasing ordinary labelings; the other labels are arbitrary.
    total=0
    for shape in forest_shapes(u+k,G):
        ds=shape_descendants(shape)
        for U in combinations(range(u+k),u):
            U=set(U); den=prod(len(ds[i]&U) for i in U)
            assert factorial(u)%den==0
            total+=factorial(u)//den*factorial(k)
    return total


def mixed_checks():
    literal=ratios=0
    for G in range(1,6):
        for p in range(6):
            for k in range(p+1):
                assert literal_mixed(p-k,k,G)==mixed(p-k,k,G)
                literal+=1
    for G in range(1,31):
        for p in range(G+1):
            for k in range(p+1):
                assert mixed(p-k,k,G)<=6**k*increasing(p,G)
                ratios+=1
    return literal,ratios


def contains(e,f):
    return e!=f and e[0]<=f[0]<f[1]<=e[1]


def noncross(support):
    return not any(l<a<r<b or a<l<b<r for l,r in support for a,b in support)


def ordered_crossings(seq):
    return not any(contains(e,f) for i,f in enumerate(seq) for e in seq[i+1:])


def maximal(support):
    return tuple(e for e in support if not any(contains(f,e) for f in support))


def weighted_sequence_checks():
    cases=0
    for d in range(1,5):
        edges=list(combinations(range(d+1),2))
        weight={e:Q(1,e[0]+1)+Q(1,e[1]+1) for e in edges}
        bound=2*sum(Q(1,j+1) for j in range(d+1))
        for h in range(1,min(4,len(edges))+1):
            for support in combinations(edges,h):
                if not noncross(support): continue
                for q in range(h,6):
                    brute=sum(prod(weight[e] for e in seq) for seq in product(support,repeat=q)
                              if set(seq)==set(support) and ordered_crossings(seq))
                    def walk(remaining,t,flags):
                        if t==q: return Q(not remaining)
                        options=maximal(remaining)
                        assert len({e[0] for e in options})==len(options)
                        assert len({e[1] for e in options})==len(options)
                        assert sum(weight[e] for e in options)<=bound
                        return sum(weight[e]*walk(tuple(f for f in remaining if f!=e) if t in flags else remaining,t+1,flags)
                                   for e in options)
                    counted=sum(walk(support,0,set(flags)) for flags in combinations(range(q),h))
                    assert brute==counted<=comb(q,h)*bound**q
                    cases+=1
    return cases


def profile_bound(p,d):
    # Width a (doubling ranks), with only labels of retained marks free.
    bs,rank,time=band_data(p,d,Q(1,10**9))
    assert all(w<=a for _,a,w,_,_,_ in bs)
    selected=set();gs=defaultdict(list)
    for j,a,b in marks(p,d):
        xs=tuple(i for i in range(a,b+1) if p[i-1]==(j,j))
        if len({rank[i] for i in xs})==1:
            selected.update(xs);gs[(rank[xs[0]],b-a+1,tuple(i-a for i in xs))].append(xs)
    counts=[0]*(d+1);exact=1;seq=[]
    for l,r in p:
        if l==r: exact*=counts[l]+1
        else:
            assert not any(counts[l+1:r]);seq.append((l,r))
        counts[l]+=1;counts[r]+=1
    assert noncross(set(seq)) and ordered_crossings(seq)
    counts=[0]*(d+1);relaxed=1;active=[]
    for j,a,w,pure,c,_ in bs:
        free=tuple(x for x in pure if x in selected);k=len(free);u=len(pure)-k
        G=counts[j]+c+1
        assert u+k<=G
        relaxed*=mixed(u,k,G)
        counts[j]+=2*len(pure)+c
        if len(free)>1:active.append(free)
    assert Q(relaxed,exact)<=6**len(selected)*3**(2*len(seq))
    return exact,relaxed,active,time,gs


def profile_checks():
    patterns=relaxed_words=swaps=0
    for n in range(2,6):
        words=list(stirling(n))
        for mask in range(1,1<<(n-1)):
            ends=[0]+[i for i in range(1,n) if mask>>(i-1)&1]+[n]
            sizes=[b-a for a,b in zip(ends,ends[1:])];d=len(sizes)-1
            by=defaultdict(list)
            for w in words:by[typ(w,sizes)].append(w)
            for p,ws in by.items():
                N,R,active,time,gs=profile_bound(p,d)
                assert N==len(ws)
                rel=set()
                for w in ws:
                    for pm in product(*(permutations(a) for a in active)):
                        rel.add(relabel(w,{x:y for a,b in zip(active,pm) for x,y in zip(a,b)}))
                assert len(rel)<=R
                for w in rel:
                    assert typ(w,sizes)==p and check_schedule(w,time)
                    for g in gs.values():
                        if len(g)<2:continue
                        a,b=g[:2];w2=relabel(w,dict(zip(a,b))|dict(zip(b,a)))
                        assert w2 in rel and displacement(w2)==displacement(w);swaps+=1
                patterns+=1;relaxed_words+=len(rel)
    rng=random.Random(510231)
    for _ in range(1200):
        n=rng.randrange(8,81);w=()
        for k in range(1,n+1):
            i=rng.randrange(len(w)+1);w=w[:i]+(k,k)+w[i:]
        d=rng.randrange(1,min(8,n-1)+1);ends=[0]+sorted(rng.sample(range(1,n),d))+[n]
        sizes=[b-a for a,b in zip(ends,ends[1:])];p=typ(w,sizes)
        N,R,active,time,gs=profile_bound(p,d)
        mp={}
        for a in active:
            b=list(a);rng.shuffle(b);mp.update(zip(a,b))
        wr=relabel(w,mp);assert typ(wr,sizes)==p and check_schedule(wr,time)
        for g in gs.values():
            if len(g)<2:continue
            a,b=g[:2];w2=relabel(wr,dict(zip(a,b))|dict(zip(b,a)))
            assert displacement(w2)==displacement(wr);swaps+=1
    return patterns,relaxed_words,swaps


def potential(C,v):return prod(t**(-h) for t,h in zip(v,C))


def update(C,l,r):return tuple(max(0,c+(2 if r<=i else 1 if l<=i else 0)-1) for i,c in enumerate(C))


def pending_checks():
    # Literal carry-and-mode DP, not the descending-chain decomposition.
    rows=segments=paired=0
    for d in range(1,5):
        P=[Q(512+j,512+d) for j in range(d+1)];v=[P[j]/P[j+1] for j in range(d)]
        eps=[1-t for t in v];lam=1/(1+sum(P[j]*eps[j] for j in range(d)))
        a=[lam*P[j]*eps[j] for j in range(d)]+[lam]
        theta=[Q(1,10**(3+j)) for j in range(d)];H=[];S=[];D=[]
        for j in range(d):
            L=1
            while (8*eps[j])**L>theta[j]:L+=1
            H.append(2*L-1);m={1:Q(1)};sj=dj=Q(0)
            for t in range(1,H[-1]+1):
                sj+=sum(m.values());new=defaultdict(Q)
                for h,z in m.items():
                    new[h+1]+=z*eps[j]
                    if h==1:
                        assert t%2==1
                        dj+=z*v[j]*theta[j]/(8*eps[j])**((t-1)//2)
                    else:new[h-1]+=z*v[j]
                m=new
            dj+=sum(m.values());assert sj<=1+16*eps[j] and dj<=3*theta[j]
            S.append(sj);D.append(dj)
        T=[prod(1+eps[k]*S[k] for k in range(j+1,d)) for j in range(d)]
        Cj=[eps[j]*S[j]*T[j] for j in range(d)];B=sum(eps[j]*D[j]*T[j] for j in range(d))
        D0=1+sum(Cj);r0=lam*(1+B)
        Dl=[1+sum(Cj[j]*min(Q(1),P[j]/P[l]) for j in range(d)) for l in range(d)]
        for C0 in combinations_with_replacement(range(3),d):
            dp={(C0,None):Q(1)}
            for m in range(7):
                normal=sum(w for (C,pending),w in dp.items() if pending is None)
                assert normal<=r0**m
                for j in range(d):
                    mass=sum(w for (C,pending),w in dp.items() if pending is not None and pending[0]==j)
                    assert mass<=r0**m*Cj[j]
                assert sum(dp.values())<=r0**m*D0;segments+=1
                for l,r in combinations(range(d+1),2):
                    val=Q(0)
                    for (C,pending),w in dp.items():
                        ratio=potential(update(C,l,r),v)/potential(C,v)
                        if pending is not None:
                            j,t=pending;assert C[j]>0 and not any(C[:j])
                            assert ratio==min(Q(1),P[j]/P[l])/P[r]
                        assert ratio<=1/P[r];val+=w*ratio;rows+=1
                    assert val<=r0**m*Dl[l]/P[r];paired+=1
                nd=defaultdict(Q)
                for (C,pending),w in dp.items():
                    for x,ax in enumerate(a):
                        E=update(C,x,x);pen=Q(1);p=pending
                        if x<d and C[x]==0:p=(x,0)
                        elif p is not None:
                            j,t=p;t+=1
                            if E[j]==0:
                                assert t%2==1;pen=theta[j]/(8*eps[j])**((t-1)//2);p=None
                            elif t>=H[j]:p=None
                            else:p=(j,t)
                        nd[E,p]+=w*ax*potential(E,v)/potential(C,v)*pen
                dp=nd
    return rows,segments,paired


if __name__=='__main__':
    literal,ratios=mixed_checks()
    print(f'PASS mixed_literal={literal} mixed_ratios={ratios}',flush=True)
    print(f'PASS weighted_last_occurrence_flags={weighted_sequence_checks()}',flush=True)
    patterns,words,swaps=profile_checks()
    print(f'PASS patterns={patterns} relaxed_words={words} literal_swaps={swaps} random=1200',flush=True)
    rows,segments,paired=pending_checks()
    print(f'PASS crossing_rows={rows} pure_segments={segments} paired_segment_bounds={paired}',flush=True)
