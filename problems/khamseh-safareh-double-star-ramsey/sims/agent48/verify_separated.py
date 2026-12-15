#!/usr/bin/env python3
"""Integer-only verifier for separated high-vertex and all-low certificates."""
from itertools import combinations, permutations
from pathlib import Path
from verify_flag import edges, digits, decode, code, orbit_maps
import sys

def weights(path, n):
    w = [0]*n
    for line in Path(path).read_text().splitlines():
        i,v = map(int,line.split())
        assert 0<=i<n and v>0 and w[i]==0
        w[i]=v
    return w

def high_certificate(path):
    p,q=13,100
    pm,pr=orbit_maps(3,1);vm,vr=orbit_maps(3,2);fm,fr=orbit_maps(4,0)
    hh=[i for i,r in enumerate(vr) if decode(r,3)[1][0]==0]
    assert (len(pr),len(hh),len(fr))==(180,121,1585) and all(v>=0 for v in fm)
    w=weights(path,len(pr)+len(hh));wh={j:w[len(pr)+i] for i,j in enumerate(hh)}
    scores=[];low=0
    for r in fr:
        es,hs=decode(r,4);d=dict(zip(edges(4),es))
        def color(i,j):return d[tuple(sorted((i,j)))]
        def root(vs,c,kind):
            ee=[(color(vs[i],vs[j])-c)%3 for i,j in edges(3)]
            hf=[3 if hs[i]==3 else (hs[i]-c)%3 for i in vs]
            idx=(pm if kind==1 else vm)[code(ee,hf)];assert idx>=0;return idx
        val=0
        for z in range(4):
            U=[i for i in range(4) if i!=z]
            for i,j in combinations(U,2):
                for c in range(3):
                    if c==color(i,j) or c==hs[i] or c==hs[j]:continue
                    k=next(k for k in U if k not in (i,j))
                    val+=w[root([i,j,k],c,1)]*(p-q*int(color(i,z)==c==color(j,z)))
            for i in U:
                c=hs[i]
                if c!=3:
                    idx=root([i]+[j for j in U if j!=i],c,2)
                    val+=wh[idx]*(q+p-2*q*int(color(i,z)==c))
        if all(h==3 for h in hs):assert val==0;low+=1
        else:assert val>0,(r,val);scores.append(val)
    assert min(scores)==1356
    print('high exclusion:',len(fr),'orbits;',low,'all-low;',sum(v!=0 for v in w),'weights; high margin',min(scores))

def unflag_maps(n,rooted):
    ee=edges(n);m=len(ee)
    ps=[p for p in permutations(range(n)) if not rooted or set(p[:2])=={0,1}]
    cs=[c for c in permutations(range(3)) if not rooted or c[0]==0]
    mp=[-1]*(3**m);reps=[]
    for i in range(len(mp)):
        if mp[i]>=0 or (rooted and i%3==0):continue
        es=digits(i,3,m);d=dict(zip(ee,es))
        orb={sum(c[d[tuple(sorted((p[x],p[y])))]]*3**j for j,(x,y) in enumerate(ee)) for p in ps for c in cs}
        assert min(orb)==i
        for v in orb:assert mp[v]<0;mp[v]=len(reps)
        reps.append(i)
    return mp,reps

def unflag_certificate(path):
    p,q=279,2000
    mp,pr=unflag_maps(4,True);fm,fr=unflag_maps(5,False)
    assert (len(pr),len(fr))==(81,142) and all(v>=0 for v in fm)
    w=weights(path,len(pr));scores=[]
    for r in fr:
        d=dict(zip(edges(5),digits(r,3,10)))
        def color(i,j):return d[tuple(sorted((i,j)))]
        val=0
        for z in range(5):
            U=[i for i in range(5) if i!=z]
            for i,j in combinations(U,2):
                vs=[i,j]+[k for k in U if k not in (i,j)]
                for c in range(3):
                    if c==color(i,j):continue
                    idx=mp[sum((color(vs[x],vs[y])-c)%3*3**l for l,(x,y) in enumerate(edges(4)))]
                    assert idx>=0
                    val+=w[idx]*(p-q*int(color(i,z)==c==color(j,z)))
        assert val>0,(r,val)
        scores.append(val)
    assert min(scores)==4560
    print('all-low:',len(fr),'orbits;',sum(v!=0 for v in w),'weights; margin',min(scores))

if __name__=='__main__':
    base=Path(__file__).parent
    high_certificate(sys.argv[1] if len(sys.argv)>1 else base/'high-excl-13-100.txt')
    unflag_certificate(sys.argv[2] if len(sys.argv)>2 else base/'flag-un-279-2000.txt')
