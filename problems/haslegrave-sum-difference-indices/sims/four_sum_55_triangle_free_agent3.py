#!/usr/bin/env python3
"""Complete finite exclusion for a triangle-free (sum,dif)=(4,5) witness."""
from four_sum_62_agent3 import vectors, normal, quotient, signed_set, short_cycle_rank
from math import gcd
from pathlib import Path
import subprocess, tempfile

U=[(1,1,1,0),(2,1,0,0),(4,1,0,0),(3,2,0,0),(3,1,1,0),(2,2,1,0),(2,1,1,1)]
E=((0,0,0),(1,0,0),(0,1,0),(0,0,1))
A=(0,0,0)
def reflect(a,v):return tuple(x-y for x,y in zip(a,v))
def host(r):
    seen={A};front={A}
    for _ in range(r):
        front={reflect(a,v)for v in front for a in E}-seen;seen|=front
    V=sorted(seen);edges=sorted({tuple(sorted((v,reflect(a,v))))for v in V for a in E if reflect(a,v)in seen and reflect(a,v)!=v})
    return V,edges

def types():
    S1=[quotient((u,))for u in U];Rs=set();W=list(vectors(4,6))
    for u in U:
        for w in W:
            R=normal((u,w))
            if len(R)!=2:continue
            S=quotient(R)
            if any(not any(v)for v in S)or len(set(signed_set(S)))!=4:continue
            Rs.add(R)
    S2={signed_set(quotient(R))for R in Rs};S3=set()
    for R in Rs:
        S=quotient(R)
        for w in W:
            x,y=(sum(w[i]*S[i][j]for i in range(4))for j in range(2))
            if x==0 and y==0:continue
            a=tuple(abs(y*u-x*v)for u,v in S)
            if not all(a)or len(set(a))!=4:continue
            g=gcd(*a);S3.add(tuple(sorted(v//g for v in a)))
    assert (len(Rs),len(S2),len(S3))==(2130,1189,10228)
    return S1,[tuple((x,y,0)for x,y in a)for a in sorted(S2)]+[tuple((x,0,0)for x in a)for a in sorted(S3)]

UPPER='''0,0,0:0,0,0 1,0,0:1,0,0 0,1,0:2,0,0 0,0,1:6,0,0 -1,0,0:1,0,1 -1,1,0:1,1,0 -1,0,1:3,0,0 0,-1,0:2,0,1 1,-1,0:2,1,0 0,-1,1:8,0,0 0,0,-1:6,0,1 1,0,-1:4,0,0 0,1,-1:7,0,0 2,0,0:1,1,1 1,1,0:3,0,1 1,0,1:7,0,1 2,-1,0:-1,1,0 1,-1,1:7,1,0 2,0,-1:3,1,0 1,1,-1:9,0,0 0,2,0:2,0,2 0,1,1:4,0,1 -1,2,0:2,1,1 -1,1,1:4,1,0 0,2,-1:8,0,1 0,0,2:12,0,1 -1,0,2:10,0,0 0,-1,2:13,0,0 -2,0,0:1,2,1 -2,1,0:-1,1,1 -2,0,1:3,1,1 -1,-1,0:-3,0,1 -1,-1,1:9,0,1 -1,0,-1:5,0,1 -1,1,-1:7,1,1 -2,2,0:0,1,0 -2,1,1:5,1,0 -1,2,-1:8,1,0 -2,0,2:9,1,0 -1,-1,2:11,0,0 0,-2,0:0,0,2 1,-2,0:2,1,2 0,-2,1:8,0,2 0,-1,-1:-2,0,1 1,-1,-1:4,1,1 2,-2,0:0,1,1 1,-2,1:8,1,1 2,-1,-1:6,1,0 0,-2,2:14,0,1 0,0,-2:18,0,1 1,0,-2:10,0,1 0,1,-2:13,0,1 2,0,-2:10,1,0 1,1,-2:12,0,0 0,2,-2:14,0,0'''

def check_source():
    V,edges=host(4);assert (len(V),len(edges))==(55,81)
    r,c=short_cycle_rank(V,edges);assert (r,c)==(27,40) and r==len(edges)-len(V)+1
    assert short_cycle_rank(V,edges,3)==(0,0)
    cyc=[(-1,1,0),(1,-1,0),(0,1,0),(0,0,0),(1,0,0)]
    assert all(tuple(sorted((u,v)))in edges for u,v in zip(cyc,cyc[1:]+cyc[:1]))
    h=lambda v:v[0]+100*v[1]+10000*v[2]
    assert len({h(v)for v in V})==len(V)
    assert {h(u)+h(v)for u,v in edges}=={0,1,100,10000}
    assert max(sum(v in e for e in edges)for v in V)==4
    f={tuple(map(int,a.split(','))):tuple(map(int,b.split(',')))for a,b in (s.split(':')for s in UPPER.split())}
    assert set(f)==set(V) and len({h(f[v])for v in V})==len(V)
    assert {abs(h(f[u])-h(f[v]))for u,v in edges}=={1,2,6,100,10000}
    print('source 55 vertices, 81 edges; triangle-free, cycle rank 27; explicit palettes verified',flush=True)

def check(exe,S,ids,rad):
    st=[str(len(ids))]+[' '.join(map(str,[i]+[x for v in S[i]for x in v]))for i in ids]
    p=subprocess.run([exe,str(rad)],input='\n'.join(st)+'\n',text=True,capture_output=True,check=True)
    out=[line.split()for line in p.stdout.splitlines()]
    assert len(out)==len(ids)and [int(a[0])for a in out]==ids
    assert all(a[1]in ('YES','NO')for a in out)
    surv=[int(a[0])for a in out if a[1]=='YES']
    print('radius',rad,'tested',len(ids),'survivors',len(surv),'nodes',sum(int(a[2])for a in out),flush=True)
    return surv

def main():
    check_source();S1,S=types()
    with tempfile.TemporaryDirectory()as d:
        exe=str(Path(d)/'check');src=Path(__file__).with_suffix('.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        assert not check(exe,S1,list(range(7)),3)
        ids=check(exe,S,list(range(len(S))),3);assert len(ids)==934
        assert not check(exe,S,ids,4)
    print('PASS: all possible four-distance palettes excluded')
if __name__=='__main__':main()
