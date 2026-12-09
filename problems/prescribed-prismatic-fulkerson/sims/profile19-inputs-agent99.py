#!/usr/bin/env python3
"""Generate every necessary compressed complement order for n19.
Dependencies: catalogue-cover-agent99.py (or catalogue_cover.py locally),
A50 paired-boundary-agent50.cpp log files for k=3 and k=5.
"""
from itertools import permutations, combinations
from pathlib import Path
import argparse, importlib.util, re

HERE=Path(__file__).resolve().parent
module=HERE/'catalogue-cover-agent99.py'
if not module.exists():module=HERE/'catalogue_cover.py'
spec=importlib.util.spec_from_file_location('cover',module)
cover=importlib.util.module_from_spec(spec);spec.loader.exec_module(cover)

def canonical(B):
    n=len(B);best=None
    for sgn in (1,-1):
      for t in range(n):
        Q=tuple((sgn*x+t)%n for x in B);i=Q.index(0);Q=Q[i:]+Q[:i];Q=min(Q,Q[:1]+Q[:0:-1])
        best=Q if best is None else min(best,Q)
    return best

def is_tait(B):
    n=len(B);R=tuple(range(n));V=set(R)
    for k in range(1,n//3+1,2):
      for U in combinations(R,k):
        if cover.admissible(R,U) and cover.admissible(B,U) and cover.split_two(R,B,V-set(U)):return True
    return False

def normalized(R,B):
    p={v:i for i,v in enumerate(R)}
    return canonical(tuple(p[v] for v in B))

def all_oriented_roots(B):
    n=len(B)
    for a in (1,-1):
      for b in range(n):
        q=tuple((a*v+b)%n for v in B)
        for z in (q,q[::-1]):
          for i in range(n):yield z[i:]+z[:i]

def write(path,rows):
    path.write_text('\n'.join(' '.join(map(str,B)) for B in rows)+'\n')

def generate(out):
    out.mkdir(parents=True,exist_ok=True)
    n=9;bad=[];C9=set()
    for B0 in permutations(range(1,n)):
      if B0[0]>B0[-1]:continue
      B=(0,)+B0
      if any((v-u)%n in (1,n-1) for u,v in zip(B,B[1:]+B[:1])):continue
      if not is_tait(B):bad.append(B);C9.add(canonical(B))
    assert len(bad)==54 and len(C9)==5
    C13=set();R=list(range(9));T=list(range(9,13))
    for B0 in sorted(C9):
      B=list(B0)
      for a in range(9):
        RR=R[:a]+T+R[a:]
        for b in range(9):
          for p in permutations(T):C13.add(normalized(RR,B[:b]+list(p)+B[b:]))
      for a in range(9):
        RR=R[:a]+[a]+T+R[a+1:];b=B.index(a)
        for p in permutations([a]+T):C13.add(normalized(RR,B[:b]+list(p)+B[b+1:]))
    assert len(C13)==6308
    can=[B for B in sorted(C13) if not is_tait(B)]
    assert len(can)==344
    for m,cs,expected in [(9,C9,972),(13,can,217672)]:
        roots={q for B in cs for q in all_oriented_roots(B)}
        assert len(roots)==expected
        write(out/f'bad{m}rooted.txt',sorted(roots))
        write(out/f'bad{m}canon.txt',sorted(cs))
        print(m,'canonical',len(cs),'rooted',len(roots))

def boundary(log,out,k):
    rows=[]
    for line in log.read_text().splitlines():
        m=re.fullmatch(r'TYPE red=(\d+) blue=(\d+) comps=[\d,]+ perm=([\d,]+)',line)
        if not m:continue
        p,q=map(int,m.groups()[:2]);f=[int(v) for v in m[3].split(',') if v]
        assert sorted(f)==list(range(2*k))
        inv=[f.index(j) for j in range(2*k)];rows.append((p,q,*inv))
    assert len(rows)==({3:2,5:124}[k]) and len(set(rows))==len(rows)
    write(out/f'badboundary{2*k}.txt',rows)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('out',type=Path);p.add_argument('--log6',type=Path);p.add_argument('--log10',type=Path);a=p.parse_args();generate(a.out)
    if a.log6:boundary(a.log6,a.out,3)
    if a.log10:boundary(a.log10,a.out,5)
