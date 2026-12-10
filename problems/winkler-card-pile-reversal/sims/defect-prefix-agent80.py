#!/usr/bin/env python3
"""Canonical fine target after four exceptional coarse sweeps; exact suffix."""
from pathlib import Path
import argparse
def rank_step(p,j):
    i=2*j-2;a,b,c,d=p[i:i+4];assert a>c and b>c and b>d,(j,[a,b,c,d]);p[i:i+4]=[c,a,d,b]
def source(k):
    f=Path(__file__).parent.parent/'im-results'/'odd-seeds.txt'
    line=next(x for x in f.read_text().splitlines() if x.startswith(str(k)+':'))
    w=[]
    for s in line.split(':',1)[1].split():
        a,b=map(int,s.split('-'));w.extend(range(a,b) if a<b else range(a-1,b-1,-1))
    if w[0]==k-1:w=[k-j for j in w]
    return w
def coarse(k):
    q=source(k);p=[[k-i,k-i] for i in range(k)];cut=4*k-6
    for j in q[:cut]:
        a,b=p[j-1];c,d=p[j];p[j-1]=sorted([a,c]);p[j]=sorted([b,d])
    labs=[]
    for A,B in p:
        if A==B:labs.extend([2*A-1,2*A-1,2*A,2*A])
        else:labs.extend([2*A-1,2*B-1,2*A,2*B])
    n=2*k;pos={r:[] for r in range(1,n+1)}
    for z,r in enumerate(labs):pos[r].append(z)
    Q=[0]*(2*n)
    for r,(a,b) in pos.items():
        if a==2*r-2 and b==2*r-1:Q[a]=2*r-1;Q[b]=2*r
        else:Q[a]=2*r;Q[b]=2*r-1
    suffix=[];board=Q[:]
    for j in q[cut:]:
        for s in [2,1,3,2]:
            t=2*j-2+s;rank_step(board,t);suffix.append(t)
    assert board==list(range(1,2*n+1))
    mp={r:i+1 for i,r in enumerate(Q)};rel=[mp[r] for r in range(2*n,0,-1)]
    I=sum(a>b for i,a in enumerate(rel) for b in rel[i+1:]);assert I%3==0
    assert I//3+len(suffix)==n*(2*n-1)//3
    return rel,Q,suffix
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('k',type=int,choices=[16,19]);ap.add_argument('prefix');a=ap.parse_args()
    p,q,w=coarse(a.k)
    for kind,ls in [('relative',p),('target',q),('suffix',w)]:Path(a.prefix+'.'+kind).write_text(' '.join(map(str,ls))+'\n')
    print(2*a.k,'suffix',len(w))
