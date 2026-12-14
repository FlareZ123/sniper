#!/usr/bin/env python3
"""Audit the quantifiers for the Petersen-minus-edge 2-pole profile transition.

This does not assume which family quantifier the inherited theorem needs.
It reports:
  * whether every input profile has some transition into some output family;
  * whether a single output family can be reached from every input profile;
  * whether one output family is covered in its entirety by transitions from
    the input family.
Run beside profiles20-agent36.txt. No third-party dependencies.
"""
from pathlib import Path

families=[]
for line in Path(__file__).with_name("profiles20-agent36.txt").read_text().splitlines():
    xs=line.split()
    families.append((int(xs[0]),[tuple(map(int,p.split(","))) for p in xs[1:]]))

E=[]
for i in range(5): E.append((i,(i+1)%5))
E += [(5,7),(7,9),(9,6),(6,8),(8,5)]
for i in range(5): E.append((i,i+5))
E=[e for e in E if set(e)!={0,1}]+[(1,10)]

def local(mask,p):
    sw=(mask>>14)&1
    d=[0,0,0,0]
    parent_open=None
    for color in (0,1):
        included=set(range(10))
        if sw==color: included.add(10)
        adj={v:[] for v in included}
        uf={v:v for v in included}
        def find(x):
            while uf[x]!=x: x=uf[x]
            return x
        def union(x,y):
            x=find(x); y=find(y)
            if x==y: return False
            uf[x]=y
            return True
        for j,(u,v) in enumerate(E):
            if ((mask>>j)&1)==color:
                if u not in included or v not in included: return None
                adj[u].append(v); adj[v].append(u)
                if not union(u,v): return None
        for v,ns in adj.items():
            if v==0 and color==0:
                if len(ns)>1: return None
            elif not 1<=len(ns)<=2:
                return None
        seen=set()
        for start in included:
            if start in seen: continue
            stack=[start]; seen.add(start); vs=[]; twice=0
            while stack:
                v=stack.pop(); vs.append(v); twice+=len(adj[v])
                for w in adj[v]:
                    if w not in seen: seen.add(w); stack.append(w)
            if twice//2 != len(vs)-1: return None
            size=sum(v<10 for v in vs)+(p if 10 in vs else 0)
            is_open=(color==0 and 0 in vs)
            if size>5 or (not is_open and size<2): return None
            if is_open:
                if parent_open is not None: return None
                parent_open=size
            else:
                d[size-2] += 1 if color==0 else -1
    if parent_open is None: return None
    return parent_open,tuple(d),sw

patterns={p:[] for p in range(1,6)}
for p in patterns:
    for mask in range(1<<15):
        z=local(mask,p)
        if z is not None: patterns[p].append((mask,z))

for i,(res,profiles) in enumerate(families):
    reachable=set()
    by_input=[]
    for q in profiles:
        outputs=set()
        for mask,(pout,delta,sw) in patterns[q[0]]:
            sign=-1 if sw else 1
            out=(pout,)+tuple(q[k+1]+sign*delta[k] for k in range(4))
            if 1<=pout<=5 and all(-2<=x<=2 for x in out[1:]):
                for j,(rj,group) in enumerate(families):
                    if rj==(res+2)%4 and out in group:
                        outputs.add((j,out))
        by_input.append(outputs)
        reachable.update(outputs)
    common_targets=[]
    full_targets=[]
    for j,(rj,group) in enumerate(families):
        if rj!=(res+2)%4: continue
        if all(any(tj==j for tj,_ in outs) for outs in by_input):
            common_targets.append(j)
        if set(group).issubset({out for _,out in reachable}):
            full_targets.append(j)
    missing=sum(not x for x in by_input)
    print(f"F{i}: {len(profiles)} profiles; input profiles with some output {len(profiles)-missing}/{len(profiles)}; common target families={common_targets}; fully covered target families={full_targets}")
print("Pattern counts by child open-path order:",{p:len(v) for p,v in patterns.items()})
