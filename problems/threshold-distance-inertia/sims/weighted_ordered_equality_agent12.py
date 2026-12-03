#!/usr/bin/env python3
"""Independent exact check of ordered gap, optimal-tree equality and full trace maxima."""
from functools import lru_cache
from itertools import product
from math import prod
from fractions import Fraction
import argparse
from weighted_sorted_gap_agent12 import gaps, det, ordered

@lru_cache(None)
def optimal_count(e):
    if len(e)==1:
        return 1
    H=ordered(e)
    W=prod(e)
    return sum(optimal_count(e[:j])*optimal_count(e[j:])
               for j in range(1,len(e))
               if ordered(e[:j])+ordered(e[j:])+W==H)


def terminal(e):
    # Appended unit is a dummy exterior edge, not part of the full path.
    for d,D,f,g,s in gaps(e+(1,)):
        prev,curr=D,e[0]*f
        if curr<D:
            continue
        for i,x in enumerate(d):
            prev,curr=curr,x*curr-e[i]*prev
            if i<len(d)-1 and curr<D:
                break
        else:
            assert curr==0
            yield d,D,f,g


def pd(d,e):
    p,q=1,0
    for i,x in enumerate(d):
        p,q=x*p-(e[i-1]*q if i else 0),p
        if p<=0:return False
    return all(det(d[:i],e[:i-1])*det(d[i+1:],e[i+1:])>=p for i in range(len(d)))


def all_psd(e):
    out=set()
    for d,D,f,g in terminal(e):
        x=Fraction(e[0]*f,D)
        if x.denominator==1:
            out.add((int(x),)+d)
    return out


def all_minpd(e):
    n=len(e)+1
    out=set()
    for mask in range(1<<(n-1)):
        contacts=[0]+[j for j in range(1,n) if mask>>(j-1)&1]
        # Each interior gap is independently enumerated with boundaries 1,1.
        options=[]
        for i,j in zip(contacts,contacts[1:]):
            options.append(list(gaps(e[i:j])))
        if contacts[-1]<n-1:
            options.append([(d,D,f,g,sum(d)) for d,D,f,g in terminal(e[contacts[-1]:])])
        for choices in product(*options):
            raw=[None]*n
            base=[Fraction(0) for _ in contacts]
            for k,(i,j) in enumerate(zip(contacts,contacts[1:])):
                d,D,f,g,s=choices[k]
                raw[i+1:j]=d
                W=prod(e[i:j])
                base[k]+=Fraction(e[i]*f+1,D)
                base[k+1]+=Fraction(e[j-1]*g+W,D)
            if contacts[-1]<n-1:
                d,D,f,g,s=choices[-1]
                raw[contacts[-1]+1:]=d
                base[-1]+=Fraction(e[contacts[-1]]*f,D)
            candidates=[range(max(1,(b.numerator+b.denominator-1)//b.denominator), (b+1).__floor__()+1) for b in base]
            for ds in product(*candidates):
                for j,x in zip(contacts,ds):raw[j]=x
                d=tuple(raw)
                if pd(d,e):out.add(d)
    return out


def predicted(e):
    m=len(e);W=prod(e);G=m+sum(e)+ordered(e)
    singular=set();minimal=set();count=0
    for d,D,f,g,s in gaps(e):
        if D*s+e[0]*f+e[-1]*g+1+W!=G*D:continue
        assert D==1
        count+=1
        for x,y in {(1,W),(W,1)}:
            singular.add((e[0]*f+x,)+d+(e[-1]*g+y,))
        pairs={(1,W+1),(W+1,1)}
        if W==2:pairs.add((2,2))
        for x,y in pairs:
            minimal.add((e[0]*f+x,)+d+(e[-1]*g+y,))
    assert count==optimal_count(e),(e,count,optimal_count(e))
    assert len(singular)==count*(1 if W==1 else 2)
    assert len(minimal)==count*(3 if W==2 else 2)
    for d in singular:
        assert sum(d)==G and det(d,e)==0 and all(det(d[:i],e[:i-1])>0 for i in range(1,len(d)))
    for d in minimal:
        assert sum(d)==G+1 and pd(d,e)
    return singular,minimal


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--gap-edges',type=int,default=5)
    ap.add_argument('--gap-weight',type=int,default=3)
    ap.add_argument('--full-edges',type=int,default=4)
    ap.add_argument('--full-weight',type=int,default=2)
    args=ap.parse_args()
    for m in range(1,args.gap_edges+1):
        ng=ns=np=0
        for e in product(range(1,args.gap_weight+1),repeat=m):
            x,y=predicted(e);ng+=optimal_count(e);ns+=len(x);np+=len(y)
        print(f'gap edges={m}: optimal_trees={ng} singular_witnesses={ns} minimal_PD_witnesses={np} PASS',flush=True)
    for m in range(1,args.full_edges+1):
        ns=np=0
        for e in product(range(1,args.full_weight+1),repeat=m):
            G=m+sum(e)+ordered(e)
            x,y=predicted(e)
            sx,py=all_psd(e),all_minpd(e)
            assert sx and py
            assert max(map(sum,sx))==G and max(map(sum,py))==G+1
            assert {d for d in sx if sum(d)==G}==x
            assert {d for d in py if sum(d)==G+1}==y
            ns+=len(sx);np+=len(py)
        print(f'full edges={m}: PSD_singular={ns} minimal_PD={np} PASS',flush=True)

if __name__=='__main__':main()
