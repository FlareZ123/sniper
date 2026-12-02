#!/usr/bin/env python3
"""Sharp slack-cap constructions and finite diagnostic, standard library only.
Place alongside slack-paged-agent34.py.
"""
from itertools import product, combinations
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
from collections import Counter

p=Path(__file__).with_name('slack-paged-agent34.py')
spec=spec_from_file_location('base',p);base=module_from_spec(spec);spec.loader.exec_module(base)

def check_wheel(s):
    E=[(0,i) for i in range(1,s+1)]+[(i,i%s+1) for i in range(1,s+1)]+[(0,s+1)]
    m=len(E); bridge=2*s; rim=set(range(s,2*s)); mandatory=[]
    if s<=9: assert m-len(base.core_cycles(E))==s
    R=[set() for _ in E];owner=list(range(m));chosen={}
    def page(e):
        x=len(E);E.append(E[e]);owner.append(e);R.append(set());mandatory.append(frozenset((e,x)));return x
    x=[page(bridge) for _ in range(s)]
    R[bridge]=rim; chosen[frozenset(rim)]=bridge; mandatory.append(frozenset(rim))
    for i in range(s):
        d=s+i; a=i; b=(i+1)%s
        R[d]={bridge,x[i]};chosen[frozenset(R[d])]=d
        R[x[i]]={d,a,b};chosen[frozenset(R[x[i]])]=x[i];mandatory.append(frozenset(R[x[i]]))
    for i in range(s):
        R[i]={i,x[i-1],x[i]}
        for _ in range(s):
            y=page(i);R[y]={i,y};R[i].add(y);chosen[frozenset(R[y])]=y
    assert len(set(mandatory))==len(mandatory)==len(chosen)
    assert len(set(chosen.values()))==len(chosen)
    assert set(chosen)==set(mandatory)
    assert all(frozenset(R[u])==D for D,u in chosen.items())
    assert set(range(m))-set(chosen.values())==set(range(s))
    assert len(R)-len(chosen)==s
    for u,row in enumerate(R):
        for v in row:assert u in R[v]
        for i in row:
            a,b=E[i];seen={a};stack=[a]
            while stack and b not in seen:
                c=stack.pop()
                for j in row-{i}:
                    v,w=E[j];z=w if v==c else v if w==c else None
                    if z is not None and z not in seen:seen.add(z);stack.append(z)
            assert b in seen,(s,u,i)
    # The original profile (s+1 at the s spokes and at the bridge) has
    # s+1 high owners. The nonfree count bound in the manuscript excludes it.
    return len(R)

def main():
    print('wheel witnesses',sum(check_wheel(s) for s in range(3,41)),'rows total; PASS',flush=True)
    # Full K4 cube and triangle profiles, with a second decision search
    # requiring all high owners to be unselected mandatory-row labels.
    report=Counter()
    for n,K in [(3,5),(4,3)]:
        E=list(combinations(range(n),2));m=len(E);cache={}
        def test(t,forbid=()):
            k=(t,forbid)
            if k not in cache:cache[k]=base.solve(E,t,forbid=forbid) is not None
            return cache[k]
        for t in product(range(K),repeat=m):
            ok=test(t);u=tuple(min(2,z) for z in t)
            assert ok==test(u),(n,t,u)
            if ok:
                high=tuple(i for i,v in enumerate(t) if v>=2)
                if high:assert test(t,high),(n,t,high)
            report['profiles']+=1;report['positive']+=ok;report['above2']+=t!=u
        print('complete',n,'vertices',K**m,'profiles',len(cache),'decision queries',flush=True)
    print('PASS',dict(report),flush=True)
if __name__=='__main__':main()
