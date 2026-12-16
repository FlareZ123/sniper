#!/usr/bin/env python3
'''Exact replay of C8.6 for m<=6. Compile the three C++ sources in this
folder as census, classify_extend, packed_dp_tail (last requires x86 BMI2,
C++20). Run python3 verify_six.py [--reuse] [--cache DIR]. Default runs all
counts; --reuse accepts cached exact stdout files from an earlier run.
The word-equivalence upper bound uses Jelinek--Mansour, EJC 16 (2009),
R58, Lemma 2.1, Facts 2.2-2.3 and Lemma 2.4, not their appendix table.
'''
from argparse import ArgumentParser
from collections import defaultdict
from itertools import product
from pathlib import Path
import subprocess


def sym(p):
    c=''.join(str(int(max(p))+1-int(x)) for x in p)
    return p,p[::-1],c,c[::-1]


def rep(p):
    return min(sym(p))


def patterns(m):
    return [''.join(map(str,x)) for x in product(range(1,m+1),repeat=m)
            if set(x)==set(range(1,max(x)+1))]


def equiv(m):
    pats=patterns(m)
    reps=set(map(rep,pats))
    parent={p:p for p in reps}
    def root(x):
        while x!=parent[x]:
            x=parent[x]
        return x
    def merge(p,q):
        a,b=root(rep(p)),root(rep(q))
        if a!=b:
            parent[max(a,b)]=min(a,b)
    for p in pats:
        # Fact 2.2: reverse a monotone block of the lowest k ranks,
        # each appearing once, at the beginning of the pattern.
        for k in range(2,m+1):
            asc=''.join(map(str,range(1,k+1)))
            if p[:k] in (asc,asc[::-1]) and all(int(x)>k for x in p[k:]):
                merge(p,p[:k][::-1]+p[k:])
        # Fact 2.3: move the unique lowest letter before the other
        # copies of the second-lowest letter; suffix entirely higher.
        for t in range(2,m+1):
            a,b=p[:t],p[t:]
            if a.count('1')==1 and a.count('2')==t-1 and all(int(x)>2 for x in b):
                merge(p,'1'+'2'*(t-1)+b)
        # Lemma 2.4: unique extremes, all remaining letters equal.
        if p.count('1')==1 and p.count('3')==1 and p.count('2')==m-2:
            merge(p,'1'+'2'*(m-2)+'3')
    classes=defaultdict(list)
    for p in reps:
        classes[root(p)].append(p)
    return {p:r for r,g in classes.items() for p in g}, classes


def main():
    ap=ArgumentParser()
    ap.add_argument('--reuse',action='store_true')
    ap.add_argument('--cache',type=Path,default=Path('six-cache'))
    args=ap.parse_args()
    args.cache.mkdir(parents=True,exist_ok=True)
    def run(name,cmd):
        f=args.cache/name
        if not (args.reuse and f.exists()):
            data=subprocess.check_output(cmd,text=True)
            f.write_text(data)
        return [r.split() for r in f.read_text().splitlines()]

    upper=[1,2,3,16,116,1084]
    for m,u in enumerate(upper,1):
        eq,cl=equiv(m)
        assert len(cl)==u
        print('word-equivalence upper bound',m,u,flush=True)
    eq,cl=equiv(6)
    pats=set(patterns(6))
    assert len(pats)==4683 and len(eq)==1211
    rows=run('sigs6.txt',['./census','6','9'])
    sig={p:tuple(map(int,nums)) for p,*nums in rows}
    assert len(rows)==len(sig)==len(pats) and set(sig)==pats
    assert all(len(s)==4 for s in sig.values())
    assert [len({s[:i] for s in sig.values()}) for i in range(1,5)]==[1,10,43,410]
    ext=[]
    for a,b in [(1,5),(6,7),(8,9)]:
        rows=run(f'ext6-10-k{a}-{b}.txt',['./classify_extend','6','10',str(a),str(b)])
        d={p:int(t) for p,t in rows}
        assert len(rows)==len(d)==len(pats) and set(d)==pats
        ext.append(d)
    for p in pats:
        sig[p]+= (sum(d[p] for d in ext),)
    assert len(set(sig.values()))==1017
    # Restrict to one representative of each proved equivalence class.
    # Check that all computed short signatures respect those equivalences.
    for p in pats:
        assert sig[p]==sig[eq[rep(p)]]
    def groups():
        g=defaultdict(list)
        for p in sorted(cl):
            g[sig[p]].append(p)
        return list(g.values())
    print('through n=10:',len(groups()),flush=True)
    for n,expected,needed in [(11,1079,124),(12,1083,9),(13,1084,2)]:
        active=sorted(p for g in groups() if len(g)>1 for p in g)
        assert len(active)==needed,(n,len(active))
        # Split output into chunks to keep command lengths, memory and
        # runtime modest. Each count is independently exact.
        found={}
        for i in range(0,len(active),12):
            batch=active[i:i+12]
            rows=run(f'dp6-{n}-{i//12:02d}.txt',['./packed_dp_tail',str(n),*batch])
            assert len(rows)==len(batch)
            for p,l,t,*strata in rows:
                assert p in batch and p not in found and int(l)==n
                assert len(strata)==n and sum(map(int,strata))==int(t)
                found[p]=int(t)
        assert set(found)==set(active)
        # For singleton groups, append a sentinel distinct from any count;
        # those groups were already separated before this host length.
        for p in cl:
            sig[p]+= (found.get(p,-1),)
        assert len(groups())==expected,(n,len(groups()))
        print(f'through n={n}: {expected}',flush=True)
        if n==13:
            assert found=={'111223':516766706100,'111332':516766706184}
    assert all(len(g)==1 for g in groups())
    print('PASS: C8.6 holds for m=6; 1084 distinct classes, sharp last separating n=13')

if __name__=='__main__':
    main()
