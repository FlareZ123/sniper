#!/usr/bin/env python3
"""Exact three-vertex attachment interval 44--46, plus conditional cases."""
from golden_clique_attach_agent20 import K3, relaxed, exact_atoms, dot
from golden_clique_attach_42_agent20 import reach
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from functools import lru_cache
from math import comb

RAYS={11:((6882,-98743,0,47949),98743,3226347),
12:((2393154,-308223,-959523,237054),2870720,83144730),
13:((9553878,2375190,-3879603,-906114),14984785,419279640),
14:((25683411,22079751,-10132893,-9271650),76536925,2109631200),
15:((13553397,114863658,-4464903,-46199562),382684625,10548156000),
16:((-72701277,86254674,28608984,-33073887),382684625,10548156000),
17:((-574140933,210634548,220638822,-77593902),1913423125,52740780000)}
G={12:(-1436334,-3253847,530213,1247406),13:(6600202,-14381495,-2550487,5430504),
14:(76160534,-44850031,-29034267,16961250),17:(-474994623,-1030604687,180785782,391076113)}
@lru_cache(None)
def library(r):
    w,T,Y0=RAYS[r];Y,A=exact_atoms(r);assert dot(w,Y)==Y0
    D=[(dot(w,v)+T*c,c,v) for c,v in A];assert all(s>=0 for s,c,v in D)
    if r in G:assert all(dot(G[r],v)>=0 for s,c,v in D if not s)
    return Y,T,Y0,D

def data(n,r):
    Y,T,Y0,D=library(r);B=(n-r)*T-Y0;assert B>=0
    return Y,B,[(s,c,v) for s,c,v in D if 0<s<=B]

def bitset(n,r):
    Y,B,D=data(n,r);bits=1;mask=(1<<(B+1))-1
    for s in sorted({s for s,c,v in D}):bits=reach(bits,s,B,mask)
    assert not (bits>>B)&1;print(n,r,'unreachable slack',B,flush=True)

def support(n,r,exe):
    Y,B,A=data(n,r);D={};g=G[r];target=-dot(g,Y)
    for s,c,v in A:
        h=dot(g,v);D[s]=min(D.get(s,h),h)
    inp=f'{B} {len(D)}\n'+''.join(f'{s} {h}\n' for s,h in sorted(D.items()))
    ans=run([str(exe)],input=inp,text=True,capture_output=True,check=True).stdout.split()
    assert ans[1]=='unreachable' or int(ans[1])>target,(n,r,ans,target)
    print(n,r,'budget',B,'minimum',ans[1],'target',target,flush=True)

def cap17(exe):
    Y,B,A=data(45,17);g=G[17];H=-dot(g,Y)+89*B;scale=10000;H0=H//scale
    assert B%5==0 and all(s>B//2 for s,c,v in A if s%5)
    D={}
    for s,c,v in A:
        h=dot(g,v)+89*s;assert h>=0
        if s%5==0 and h//scale<=H0:D[s//5]=min(D.get(s//5,h//scale),h//scale)
    inp=f'{B//5} {len(D)} {H0}\n'+''.join(f'{s} {h}\n' for s,h in sorted(D.items()))
    ans=run([str(exe)],input=inp,text=True,capture_output=True,check=True).stdout.split()
    assert ans[1]=='excluded';print(45,17,'capped support',H0,ans,flush=True)

def witness():
    r=13;rows=[(1,1,[4,0,0,1,0,1,1,6]),(1,1,[1,1,2,1,7,1,0,0]),
        (1,1,[3,0,1,1,1,1,0,6]),(1,1,[3,3,3,0,4,0,0,0]),
        (1,1,[8,0,1,1,1,1,1,0]),(1,1,[7,0,2,1,2,1,0,0]),
        (3,1,[6,1,2,1,3,0,0,0]),(1,1,[0,2,2,0,3,0,6,0]),
        (1,0,[1,3,3,1,4,0,1,0])]
    P=[comb(r,j) for j in range(r+1)]
    for k,tri,w in rows:
        assert len(w)==8 and sum(w)==r and min(w)>=0
        for T in (1,2,4,3,6)+((5,7) if tri else ()):
            j=sum(w[i] for i in range(8) if i&T==T);d=T.bit_count();assert j+d<=r
            for a in range(j+1):P[a+d]+=k*comb(j,a)
    Q=P[:]
    for j in range(r,3,-1):v=Q[j];Q[j]=0;Q[j-2]-=3*v;Q[j-4]-=v
    assert not any(Q) and P[1]==46 and r+3*sum(k for k,tri,w in rows)==46
    print('WITNESS',P,flush=True)

def main():
    for r,L in K3.items():relaxed(r,3,43-r,(10**6,)+L)
    for r,L in K3.items():
        if r<=10:relaxed(r,3,45-r,(10**6,)+L)
    relaxed(45,3,27,(10**6,-707246,-2249992,1706159))
    for n,r in [(43,12),(43,15),(44,16),(45,11)]:bitset(n,r)
    with TemporaryDirectory() as d:
        exes=[]
        for name in ['golden_clique_attach_three_min_agent20.cpp','golden_clique_attach_three_cap_agent20.cpp']:
            exe=Path(d)/name[:-4];run(['g++','-std=c++17','-O3',str(Path(__file__).with_name(name)),'-o',str(exe)],check=True);exes.append(exe)
        for n,r in [(43,13),(43,14),(44,13),(44,14),(45,12),(45,13),(45,14)]:support(n,r,exes[0])
        cap17(exes[1])
    witness();print('PASS 44--46',flush=True)
if __name__=='__main__':main()
