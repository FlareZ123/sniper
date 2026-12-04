#!/usr/bin/env python3
"""Independent graph enumeration, exact direct-walk checks, and spectrum replay.
Usage: g++ -O3 -std=c++17 small_spectra_agent17.cpp -o /tmp/small_spectra
       python3 replay_small_spectra_agent17.py /tmp/small_spectra
"""
import itertools as it
import subprocess
import sys

# (n, edge mask, global cutoff, excluded profiles, nodes, max depth, spectrum)
EXPECTED = '''3 3 152 2637 417626 18 0-20
3 7 68 165 7642 11 0-11
4 7 97 712 619523 17 0-15,18-20
4 13 89 1031 377425 15 0-16,18
4 15 87 874 206686 13 0-15
4 30 66 167 25639 11 0-10,12-14
4 31 65 280 37745 11 0-10,12-14
4 63 54 56 2260 9 0-5,7-9
5 15 95 377 2102720 19 0-14,16-19,24
5 29 90 1463 2872049 18 0-21
5 31 88 696 1046276 16 0-14,16-18
5 58 92 1376 1857530 15 0-19
5 59 89 961 1385305 15 0-18
5 62 89 1046 1079092 14 0-18
5 63 87 878 933742 14 0-14,16-18
5 126 71 264 120602 14 0-13,16-18
5 127 70 242 110615 14 0-13,16-18
5 185 82 759 482655 12 0-17
5 187 80 610 346486 11 0-12,14-17
5 191 79 285 99430 14 0-12,14,16
5 207 63 210 84150 14 0-13
5 220 63 135 70717 14 0-12
5 221 63 448 273784 14 0-12
5 223 62 397 223410 14 0-12
5 254 62 317 106347 13 0-12
5 255 62 301 92761 13 0-12
5 495 62 157 41011 9 0-7,9-12
5 511 61 147 24515 9 0-7,9-12
5 1023 52 33 937 7 0-6,9-10'''

def graph_reps(n):
    edges=list(it.combinations(range(n),2)); idx={e:k for k,e in enumerate(edges)}
    transforms=[[idx[tuple(sorted((p[i],p[j])))] for i,j in edges]
                for p in it.permutations(range(n))]
    for mask in range(1,1<<len(edges)):
        es=[e for k,e in enumerate(edges) if mask>>k&1]
        reach={0}
        while True:
            new=reach|{v for u,v in es if u in reach}|{u for u,v in es if v in reach}
            if new==reach:break
            reach=new
        if len(reach)!=n:continue
        if any(sum(1<<p[k] for k in range(len(edges)) if mask>>k&1)<mask
               for p in transforms):continue
        yield mask,es

def defect(w,i,j):
    targets=[t for t,v in enumerate(w) if v==j]
    if not targets:return 0
    own=[t for t,v in enumerate(w) if v==i]
    d=targets[-1]; h=[];s=0
    for t,v in enumerate(w):
        s+=-1 if v==i else int(v==j and t!=d)
        h.append(s)
    # Direct formula (sequel Theorem 2.1), not the search recurrence.
    return sum(h[t] if v in (i,j) else max(h[t:]) for t,v in enumerate(w))

def expand(s):
    a=set()
    for r in s.split(','):
        v=list(map(int,r.split('-')));a.update(range(v[0],v[-1]+1))
    return a

def main():
    expected={tuple(map(int,s.split()[:2])):s.split()[2:] for s in EXPECTED.splitlines()}
    reps={(n,mask):es for n in (3,4,5) for mask,es in graph_reps(n)}
    assert set(expected)==set(reps) and len(reps)==29
    binary=sys.argv[1]; checks=nodes=profiles=0
    for (n,mask),es in reps.items():
        output=subprocess.check_output([binary,f'G{n}:{mask}'],text=True)
        lines=output.splitlines();upper=int(lines[0].split()[2]);rows=[s.split() for s in lines[1:]]
        assert [int(r[0]) for r in rows]==list(range(upper+1))
        sat=set();p0=n0=d0=0
        for row in rows:
            m=int(row[0]);w=row[1]
            if w=='UNSAT':p0+=int(row[3]);n0+=int(row[5]);d0=max(d0,int(row[7]));continue
            sat.add(m);w=[] if w=='EMPTY' else list(map(int,w))
            assert len(w)==m and all(0<=v<n for v in w)
            for i,j in es:
                assert defect(w,i,j)<=0 and defect(w,j,i)<=0,(n,mask,m,i,j)
                checks+=2
        U,P,N,D,S=expected[n,mask]
        assert (upper,p0,n0,d0)==tuple(map(int,(U,P,N,D)))
        assert sat==expand(S),(n,mask,sat,S)
        nodes+=n0;profiles+=p0
        print(n,mask,upper,p0,n0,d0,S,flush=True)
    print('PASS',len(reps),'graphs;',profiles,'excluded profiles;',nodes,'nodes;',checks,'direct-walk witness arcs')
if __name__=='__main__':main()
