#!/usr/bin/env python3
"""Exact orbit-AMGM sieve for K_{2,n} list-color counts; standard library only."""
import itertools, math

def compositions(n,m):
    if m==1:
        yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,m-1): yield (a,)+b

def ceilroot(a,p):
    if p==1:return a
    lo=0;hi=1<<((a.bit_length()+p-1)//p)
    while lo+1<hi:
        m=(lo+hi)//2
        if m**p<a:lo=m
        else:hi=m
    return hi if a else 0

def run(k,n,d,verbose=True):
    c=k-d; A=tuple(range(k)); B=tuple(range(c))+tuple(range(k,k+d)); U=tuple(range(k+d)); C=set(range(c)); A0=set(A)-C; B0=set(B)-C
    pairs=list(itertools.product(A,B)); types=list(itertools.combinations(U,d)); factors=[[k-len(set(p)-set(o)) for o in types] for p in pairs]
    orbit={}
    for i,o in enumerate(types):
        u,a,b=(len(set(o)&s) for s in (C,A0,B0));key=(u,min(a,b),max(a,b));orbit.setdefault(key,[]).append(i)
    groups={}
    for i,(a,b) in enumerate(pairs):
        key='D' if a==b else 'R' if a in C and b in C else 'X' if a not in C and b not in C else 'M'
        groups.setdefault(key,[]).append(i)
    # Within any omission orbit, product of conditional factors over a pair
    # group is invariant. Thus each group sum admits an exact integer AM-GM lower bound.
    og=list(orbit.values()); pg=list(groups.values()); prods=[]
    for g in pg:
        row=[]
        for o in og:
            vals={math.prod(factors[p][j] for p in g) for j in o}
            assert len(vals)==1
            row.append(vals.pop())
        prods.append(row)
    target=k*(k-1)**n+k*(k-1)*(k-2)**n
    survivors=[];tested=0;pruned=0;enumerated=0;best=None;best_counts=None;bound_min=None
    for mult in compositions(n,len(og)):
        tested+=1
        lb=sum(ceilroot(len(g)**len(g)*math.prod(p**a for p,a in zip(row,mult)),len(g)) for g,row in zip(pg,prods))
        if bound_min is None or lb<bound_min:bound_min=lb
        if lb>=target:
            pruned+=1;continue
        survivors.append(mult)
    # Enumerate exactly the surviving orbit totals. Compute all conditional
    # factors using integer arithmetic, with no numerical optimization.
    for mult in survivors:
        for cm in itertools.product(*(compositions(a,len(g)) for a,g in zip(mult,og))):
            v=[0]*len(types)
            for g,cnt in zip(og,cm):
                for j,a in zip(g,cnt):v[j]=a
            total=sum(math.prod(f**a for f,a in zip(row,v)) for row in factors)
            enumerated+=1
            if best is None or total<best:best=total;best_counts=v
    if verbose:
        print('k,n,d=',k,n,d,'target',target,'orbit totals',tested,'pruned',pruned,'survivors',len(survivors),'assignments',enumerated,'min-bound',bound_min,'min-tested',best)
        print('orbits',list(orbit.keys()),'survivors',survivors)
        if best_counts:print('best assignment omissions',[(o,v) for o,v in zip(types,best_counts) if v])
    return target,best,best_counts

if __name__=='__main__':
    expected={(3,11,2):6272,(3,11,3):None,(4,25,2):3406890616359,(4,25,3):None,(4,25,4):None,(4,26,2):9925029789650,(4,26,3):None,(4,26,4):None}
    for k,n in [(3,11),(4,25),(4,26)]:
        for d in range(2,k+1):
            target,best,_=run(k,n,d)
            assert best==expected[k,n,d]
    print('All exact finite-case certificates verified.')
