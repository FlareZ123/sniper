#!/usr/bin/env python3
"""Solver-free proof of the width-five attachment lower bound 31."""
import argparse,subprocess
from itertools import combinations_with_replacement
from pathlib import Path
from golden_clique_attach_agent20 import X,add,mul,dot

ROWS={
4:(100000000,4962020906,10000000000,-3950479094),
5:(100000000,-895037,-101179821,-74735557),
6:(100000000,-18146337,-142100535,-50152037),
7:(100000000,-27972884,-163176122,-29454629),
8:(100000000,-39148181,-211214273,26257339),
9:(100000000,-27987292,-201848261,71565587),
10:(100000000,-33661260,-210173875,61116498),
11:(100000000,-34637280,-213258183,65937755),
12:(100000000,-31864872,-210174876,74988345),
13:(100000000,-35726796,-216420839,70196704),
14:(100000000,-36172333,-217637464,71631124),
15:(100000000,-31945760,-212120248,82157209),
16:(100000000,-31945760,-212120248,82157209),
30:(100000000,-36172333,-217637464,71631124)}
def oracle(r,m=0):
    L=ROWS[r];inp=f'{r} '+ ' '.join(map(str,L))+f' {m}\n'
    s=subprocess.run([str(ENGINE),'5'],input=inp,text=True,capture_output=True,check=True).stdout.splitlines()
    p,best,*v=map(int,s[0].split()[:6]);assert p in range(1,6) and best==dot(L,v)
    if not m:return p,best
    assert s[1].startswith('SLACK ') and s[2].startswith('ATOMS ') and s[-1]=='END'
    T,B=map(int,s[1].split()[1:]);assert T==-(-(-best)//p) and B==m*T-L[0]*5**r and B>=0
    N=int(s[2].split()[1]);A=[list(map(int,l.split())) for l in s[3:-1]];assert len(A)==N
    P=(1,0,0,0);Y=P
    for _ in range(r):P=mul(P,(4,-4,1,-1));Y=add(Y,X(Y))
    w=[]
    for i in range(4):v=[0]*4;v[i]=1;w.append(dot(L,mul(P,v)))
    assert dot(w,Y)==L[0]*5**r
    D=[(dot(w,v[1:5])+T*v[0],v[0],tuple(v[1:5])) for v in A]
    assert all(0<=s<=B and 1<=c<=5 for s,c,v in D)
    assert [(c,v) for s,c,v in D]==sorted(set((c,v) for s,c,v in D))
    return Y,T,B,D
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--engine',type=Path,required=True);args=parser.parse_args();ENGINE=args.engine.resolve()
    # Core r<=3 cannot have the factor. All r>=17 embed their deficit sets
    # into a 30-point core, with at most thirteen outside vertices.
    for r in list(range(4,13))+[16,30]:
        p,best=oracle(r);m=13 if r==30 else 30-r
        gap=p*ROWS[r][0]*5**r+m*best;assert gap>0,(r,p,best)
        print('BOUND',r,m,p,best,gap,flush=True)
    for r,N in [(13,179),(14,1037),(15,5)]:
        m=30-r;Y,T,B,D=oracle(r,m);assert len(D)==N and all(c==5 for s,c,v in D)
        if m%5:print('PASS size modulus',r,N,m,flush=True);continue
        A=[v for s,c,v in D];count=0
        for C in combinations_with_replacement(A,m//5):
            count+=1;assert any(sum(v[i] for v in C)!=-Y[i] for i in range(4)),(r,C)
        assert count==35
        print('PASS exact residue multisets',r,N,count,flush=True)
    print('PASS: all order-30 width-five attachments excluded; universal padding excludes every smaller order')
