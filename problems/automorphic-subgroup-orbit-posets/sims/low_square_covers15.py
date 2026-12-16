#!/usr/bin/env python3
"""Independent literal-group cover census for lower-exponent-two orbits.

Uses explicit ambient subgroup orbits, then adjoins each possible order-p
quotient line.  No symbolic cover rule or pair-height formula is used.
Only ranks through half the group length are stored; annihilator duality
produces the upper half of the cover graph.  The selected cases have even
length, so there is no untested middle crossing.
"""
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import time

from low_square_check15 import labels, subgroup_rank_counts


def dual_name(name, a):
    k,*uv=name
    u=uv[0]
    if k=="P": return ("P",a-u)
    if k=="Q": return ("Q",2-u)
    if k=="A": return ("C",a+1-u)
    if k=="C": return ("A",a+1-u)
    if k=="B": return ("B",a+2-u)
    return ("F",a+1-uv[1],a+1-u)


def census(p,a,r,s):
    start=time.monotonic()
    ps,ls=labels(a,r,s)
    exps=[a]*r+[2]*s
    mods=[p**e for e in exps]
    strides=[1]
    for mod in mods[:-1]: strides.append(strides[-1]*mod)
    size=strides[-1]*mods[-1]
    dim=len(exps)
    length=sum(exps)
    assert length%2==0,"This exact census handles even total length."
    vals=[tuple(i//t%m for t,m in zip(strides,mods)) for i in range(size)]
    def encode(v): return sum(t*(x%m) for t,x,m in zip(strides,v,mods))
    px=[encode(tuple(p*x for x in v)) for v in vals]
    def generators(label):
        out=[]
        hi,lo=0,r
        for k in label:
            typ,h,l,_=ps[k]
            name,*uv=typ
            u=uv[0]
            row=[0]*dim
            if name=="P": row[hi]=p**(a-u)
            elif name=="Q": row[lo]=p**(2-u)
            else:
                row[hi]=p**(a-u)
                row[lo]=p if name in ("A","F") else 1
            out.append(tuple(x%m for x,m in zip(row,mods)))
            if name=="C":
                row=[0]*dim;row[lo]=p;out.append(tuple(row))
            if name=="F":
                row=[0]*dim;row[hi+1]=p**(a-uv[1]);row[lo]=1;out.append(tuple(row))
            hi+=h;lo+=l
        return out
    def subgroup(gs):
        h={0}
        for g in gs:
            cyc=[];v=(0,)*dim
            while not cyc or any(v):
                cyc.append(encode(v));v=tuple((x+y)%m for x,y,m in zip(v,g,mods))
            h={encode(tuple(x+y for x,y in zip(vals[t],vals[c]))) for t in h for c in cyc}
        return frozenset(h)
    maps=[]
    for i in range(dim):
        for j in range(dim):
            if i==j: continue
            c=p**max(exps[i]-exps[j],0)
            maps.append([idx+strides[i]*(((v[i]+c*v[j])%mods[i])-v[i])
                         for idx,v in enumerate(vals)])
        units=[-1,5] if p==2 else [2] if p==3 else range(1,mods[i])
        for c in units:
            if c%p and c%mods[i]!=1:
                maps.append([idx+strides[i]*(((c*v[i])%mods[i])-v[i])
                             for idx,v in enumerate(vals)])
    ranks=[sum(ps[k][3] for k in label) for label in ls]
    seen={}; reps={}; actual=Counter()
    for ident,label in enumerate(ls):
        h=ranks[ident]
        if 2*h>length: continue
        rep=subgroup(generators(label));assert len(rep)==p**h
        assert rep not in seen,("duplicate normal forms",ident,seen.get(rep))
        seen[rep]=ident;todo=[rep]
        for x in todo:
            for f in maps:
                y=frozenset(f[j] for j in x)
                if y not in seen:seen[y]=ident;todo.append(y)
                else: assert seen[y]==ident
        reps[ident]=rep;actual[h]+=len(todo)
    expected=subgroup_rank_counts(exps,p)
    assert all(actual[h]==expected[h] for h in range(length//2+1))
    # All actual subgroups at these ranks are now represented, independently
    # checked by the Gaussian-binomial subgroup count.
    prim_index={x[0]:i for i,x in enumerate(ps)}
    label_index={label:i for i,label in enumerate(ls)}
    dual=[label_index[tuple(sorted(prim_index[dual_name(ps[k][0],a)] for k in label))]
          for label in ls]
    assert all(dual[dual[i]]==i and ranks[dual[i]]==length-ranks[i] for i in range(len(ls)))
    covers=set();literal_extensions=0
    for ident,h in reps.items():
        if 2*ranks[ident]>=length:continue
        encountered=set(h)
        for x in range(size):
            if x in encountered or px[x] not in h:continue
            v=vals[x]
            hh=frozenset(encode(tuple(y+t*z for y,z in zip(vals[yid],v)))
                         for yid in h for t in range(p))
            assert len(hh)==p*len(h)
            encountered.update(hh)
            assert hh in seen,"Missing actual cover orbit"
            j=seen[hh]
            assert ranks[j]==ranks[ident]+1
            covers.add((ident,j));covers.add((dual[j],dual[ident]))
            literal_extensions+=1
    edges=sorted(covers)
    serial=json.dumps(edges,separators=(",",":"))
    out={"p":p,"a":a,"r":r,"s":s,"orbits":len(ls),
         "labels":[[list(ps[k][0]) for k in label] for label in ls],
         "cover_edges":edges,"cover_count":len(edges),
         "cover_sha256":hashlib.sha256(serial.encode()).hexdigest(),
         "literal_lower_half_extensions":literal_extensions,
         "actual_subgroups_through_middle":len(seen),
         "seconds":round(time.monotonic()-start,3)}
    print(json.dumps({k:v for k,v in out.items() if k not in ("labels","cover_edges")}),flush=True)
    return out


if __name__=="__main__":
    ap=argparse.ArgumentParser();ap.add_argument("p",type=int);ap.add_argument("a",type=int)
    ap.add_argument("r",type=int);ap.add_argument("s",type=int);ap.add_argument("--output",required=True)
    args=ap.parse_args()
    result=census(args.p,args.a,args.r,args.s)
    Path(args.output).write_text(json.dumps(result,indent=2)+"\n")
