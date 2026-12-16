#!/usr/bin/env python3
"""Literal global-onset and proper-prime tests for all CRT simplex parameters."""
from itertools import combinations, product
from math import gcd, prod
from check_crt_gap60 import data, anchors, shift, count_by_gaps


def candidates(a,w):
    m=len(a); N,t,S=data(a,w); W=sum(w)
    results={tuple(range(m)):min(map(sum,anchors(a,w)))}
    # Proper primes are identified by their non-n variable indices.
    if S<1:
        ordered=sorted(range(m),key=t.__getitem__,reverse=True)
        for j in range(1,m):
            H=tuple(sorted(ordered[:j])); A=N-t[ordered[j-1]]
            if m-1 not in H: continue
            M=max(a[i] for i in range(m) if i not in H)
            if all((M-W)*r+sum((a[i]-M)*(r*w[i]//a[i]) for i in H if a[i]>M)<=0 for r in range(1,A+1)):
                assert H==tuple(range(m-j,m)), (a,w,H)
                assert A<prod(a[i] for i in H), (a,w,H,A)
                results[H]=A
    elif m>=2 and t[0]>max(t[1:]):
        H=tuple(range(1,m)); T=max(t[1:]); p=t.index(T)
        def D(r):
            return (W-a[0])*r-sum((a[i]-a[0])*((r*w[i]+a[i]-1)//a[i]) for i in H)
        if all(D(r)<=0 for r in range(1,T)):
            assert T<=N//a[0], (a,w,T)
            results[H]=sum(max(0,-v) for v in shift(a,w,p,T))
    return results


def literal(a,w,limit):
    m=len(a); d=max(max(a),sum(w)); P={(0,)*m}; results=[]
    gs=[(0,)*m]+[tuple(ai if j==i else 0 for j in range(m)) for i,ai in enumerate(a)]+[w]
    for k in range(1,limit+1):
        P={tuple(x+y for x,y in zip(p,g)) for p in P for g in gs}
        # Sort by decreasing sum: early exit for outside-multiplier queries.
        ps=sorted(((sum(p),p) for p in P),reverse=True)
        cache={}; counts={}
        for total,p in ps:
            if total>=d*k: continue
            H=tuple(i for i in range(m) if tuple(v+(i==j) for j,v in enumerate(p)) in P)
            if len(H)==m: ok=True
            else:
                key=(H,tuple(p[i] for i in H))
                if key not in cache:
                    cache[key]=next(s for s,q in ps if all(q[i]<=p[i] for i in H))
                ok=cache[key]==total
            if ok: counts[H]=counts.get(H,0)+1
        results.append(counts)
    return results


def check(a,w,cap):
    N,t,S=data(a,w); pred=candidates(a,w)
    lim=min(max(pred.values())+2,cap)
    actual=literal(a,w,lim)
    for k,ct in enumerate(actual,1):
        expected={H for H,K in pred.items() if k>=K}
        assert expected==set(ct),(a,w,S,t,pred,k,ct)
        assert ct.get(tuple(range(len(a))),0)==count_by_gaps(a,w,k)
    return lim,pred


def main():
    cases=layers=proper_count=early_count=0; examples=[]
    for m in (1,2,3,4):
        for a in combinations(range(2,12 if m==1 else 8),m):
            if any(gcd(i,j)!=1 for i,j in combinations(a,2)): continue
            for w in product(*(tuple(x for x in range(1,ai) if gcd(x,ai)==1) for ai in a)):
                lim,pred=check(a,w,35 if m<=2 else 13 if m==3 else 8)
                cases+=1; layers+=lim
                if len(pred)>1:
                    proper_count+=1
                    if min(pred.values())<pred[tuple(range(m))]:
                        early_count+=1
                        if len(examples)<10: examples.append((a,w,pred))
    print(f'PASS {cases} CRT parameter sets; {layers} literal power layers; {proper_count} with predicted proper prime; {early_count} earlier than maximal onset.')
    print('Examples:',examples)

if __name__=='__main__': main()
