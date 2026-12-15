#!/usr/bin/env python3
"""Exact high-flag elimination certificate, using the four-pattern helpers."""
from verify_psd41 import orbit_maps,decode,code,verify_exceptional
from itertools import combinations,permutations
from pathlib import Path
import base64,zlib,hashlib,sys

def verify_high(path):
    raw=zlib.decompress(base64.b64decode(Path(path).read_text().strip(),validate=True))
    assert hashlib.sha256(raw).hexdigest()=='3ea5dba5f158eb96cc623493e6eeb4fcd4e5a637c566cd6c8fe0683632ff6b19'
    rows=raw.decode().splitlines();assert rows[0]=='1 8';W={};S=[[] for _ in range(16)]
    for line in rows[1:]:
        tag,*ls=line.split();vals=list(map(int,ls))
        if tag=='w':
            i,w=vals;assert 0<=i<656 and w>0 and i not in W;W[i]=w
        else:
            assert tag=='s';t,w,*q=vals;assert 0<=t<16 and w>0 and len(q)==36 and any(q)
            if t==15:assert all(q[i]==0 for i in range(3,36,4))
            S[t].append((w,q))
    pm,pr=orbit_maps(3,1);vm,vr=orbit_maps(3,2);fm,fr=orbit_maps(4)
    hh=[i for i,r in enumerate(vr) if decode(r,3)[1][0]==0];ll=[i for i,r in enumerate(vr) if decode(r,3)[1][0]!=0]
    assert (len(pr),len(hh),len(ll),len(fr),len(fm))==(180,121,355,1585,186624)
    vrrow={j:len(pr)+i for i,j in enumerate(hh+ll)};M=None
    for r in fr:
        es,hs=decode(r,4);d=dict(zip(combinations(range(4),2),es))
        def color(i,j):return d[tuple(sorted((i,j)))]
        def root(p,c,kind):
            ee=[(color(p[i],p[j])-c)%3 for i,j in combinations(range(3),2)];hf=[3 if hs[i]==3 else (hs[i]-c)%3 for i in p];idx=(pm if kind==1 else vm)[code(ee,hf)];assert idx>=0;return idx
        val=0
        for z in range(4):
            U=[i for i in range(4) if i!=z]
            for i,j in combinations(U,2):
                k=next(k for k in U if k not in (i,j))
                for c in range(3):
                    if c==color(i,j) or c==hs[i] or c==hs[j]:continue
                    idx=root([i,j,k],c,1);val+=W.get(idx,0)*(1-8*int(color(i,z)==c==color(j,z)))
            for i in U:
                for c in range(3):
                    idx=vrrow[root([i]+[j for j in U if j!=i],c,2)];I=int(color(i,z)==c)
                    val+=W.get(idx,0)*(9-16*I if hs[i]==c else 1-8*I)
        for i,j in permutations(range(4),2):
            k,l=[v for v in range(4) if v not in (i,j)]
            for cp in permutations(range(3)):
                if cp[color(i,j)]!=0:continue
                cp=cp+(3,);ty=4*cp[hs[i]]+cp[hs[j]]
                fk=12*cp[color(i,k)]+4*cp[color(j,k)]+cp[hs[k]];fl=12*cp[color(i,l)]+4*cp[color(j,l)]+cp[hs[l]]
                val-=sum(2*w*q[fk]*q[fl] for w,q in S[ty])
        if all(h==3 for h in hs):assert val==0,(r,val)
        else:
            assert val>0,(r,val);M=val if M is None else min(M,val)
    C=sum(w*max(abs(v) for v in q)**2 for sq in S for w,q in sq)
    N=4+96*C//M
    print('HIGH FLAG EXCLUSION:',len(fr),'orbits;',len(W),'weights;',sum(map(len,S)),'squares; high margin',M,'square correction C',C,'n>=',N)
    return N

if __name__=='__main__':
    N=verify_high(sys.argv[1]);E,_,_=verify_exceptional(sys.argv[2],1,8)
    print('CERTIFIED: no high vertices in any bad coloring with m=ceil(2a/7)+2, 1<=m<=a, n=2a+m+1>=',max(N,E))
