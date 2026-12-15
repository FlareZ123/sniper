"""Exact PGL(2,17) orbit coverage, independent list recovery, and finite cube check.
No randomness, no tolerance, no solver. Infinity is 17. Output is auditable."""
from itertools import combinations, product
import argparse, subprocess, pathlib, sys
P=17
def mov(t,g):
    if g==0:return (t+1)%P if t!=P else P
    if g==1:return (3*t)%P if t!=P else P
    return P if t==0 else 0 if t==P else pow(t,-1,P)
def orbits(n,k):
    # k distinguished low times, remaining times high.
    remaining=set()
    for S in combinations(range(18),n):
        for L in combinations(S,k):
            remaining.add((tuple(x for x in S if x not in L),L))
    total=len(remaining);ans=[];covered=0
    while remaining:
        seed=min(remaining);orbit={seed};q=[seed]
        while q:
            H,L=q.pop()
            for g in range(3):
                t=(tuple(sorted(mov(x,g) for x in H)),tuple(sorted(mov(x,g) for x in L)))
                if t not in orbit:orbit.add(t);q.append(t)
        assert orbit<=remaining
        remaining-=orbit;covered+=len(orbit)
        rep=min((tuple(x for x in H if x not in (0,1,17)),L) for H,L in orbit if {0,1,17}<=set(H))
        ans.append((rep,len(orbit)))
    assert covered==total
    return sorted(ans),total
def run(mode,exe,out):
    n,k,target,expected={'five':(5,0,23,4),'six':(6,0,16,10),'seven':(7,0,14,10),'mixed1':(5,1,25,11),'mixed24':(5,1,24,11),'mixed2':(5,2,25,21)}[mode]
    reps,total=orbits(n,k)
    assert len(reps)==expected
    print('ORBIT COVER',mode,total,len(reps),reps,flush=True)
    total_grids=0;records=[];maxsize=0
    for i,((H,L),size) in enumerate(reps):
        args=[str(exe),str(target),'1' if mode in ('five','seven') else '0']+[str(x) for t in H for x in (t,4)]+[str(x) for t in L for x in (t,5)]
        r=subprocess.run(args,check=True,text=True,capture_output=True)
        print('ORBIT',i,H,L,'SIZE',size,r.stderr.strip(),flush=True)
        total_grids+=215600
        for line in r.stdout.splitlines():
            p=line.split();assert p[0]=='S' and len(p)==14
            vals=list(map(int,p[1:]))
            A,B,C=vals[:4],vals[4:8],vals[8:12];m=vals[12]
            Q=[(a,(b-a-c)%17,c) for a,b,c in product(A,B,C)]
            S=[q for i,q in enumerate(Q) if m>>i&1]
            assert len(S)>=target
            def eval(q,t):return q[2] if t==17 else (q[0]+t*q[1]+t*t*q[2])%17
            assert all(len({eval(q,t) for q in S})<=4 for t in (0,1,17)+H)
            assert all(len({eval(q,t) for q in S})<=5 for t in L)
            maxsize=max(maxsize,len(S));records.append((H,L,S))
    print('TOTAL',total_grids,'SUPPORTS',len(records),'MAXSIZE',maxsize,flush=True)
    if mode in ('five','seven'):assert not records
    if mode=='six':assert maxsize<=18
    import json
    pathlib.Path(out).write_text(json.dumps(records))
    return records
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('mode');a.add_argument('exe');a.add_argument('out');x=a.parse_args();run(x.mode,pathlib.Path(x.exe).absolute(),x.out)
