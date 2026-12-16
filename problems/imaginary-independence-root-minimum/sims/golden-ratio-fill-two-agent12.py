#!/usr/bin/env python3
"""Exact adjacent/disjoint two-fill-edge exclusions and witnesses."""
import importlib.util
from pathlib import Path
from functools import reduce
from math import gcd,lcm
from itertools import combinations
spec=importlib.util.spec_from_file_location("cap_two",Path(__file__).with_name("golden-ratio-cap-two-agent12.py"))
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
SH,H,mul,pp,dot,inverse=mod.SH,mod.H,mod.mul,mod.pp,mod.dot,mod.inverse

PIV2={11:[(0,1),(1,1),(4,3),(8,3)],12:[(0,1),(0,3),(5,3),(9,3)],13:[(0,3),(1,3),(6,3),(10,3)],14:[(1,3),(2,3),(7,3),(11,3)],15:[(2,3),(3,3),(8,3),(12,3)],16:[(3,3),(4,3),(9,3),(13,3)],17:[(4,3),(5,3),(10,3),(14,3)],18:[(5,3),(6,3),(11,3),(15,3)]}
def enumerate_case(r,piv,shape=3,N=42):
    t=N-r;cols={(a,s):mul(pp(a-r),w) for s,(al,ta,loss,w) in enumerate(SH) if s in (0,1,shape) for a in range(r-al)}
    B=inverse([[cols[c][i] for c in piv] for i in range(4)])
    co={c:tuple(dot(row,v) for row in B) for c,v in cols.items()};h=tuple(dot(row,H) for row in B)
    sl={c:1-sum(q) for c,q in co.items()};assert min(sl.values())>=0
    budget=t-sum(h)
    if budget<0:return 0,0,0
    den=lcm(budget.denominator,*(s.denominator for s in sl.values()));S=int(budget*den)
    keys=sorted((c for c,s in sl.items() if 0<s<=budget),key=lambda c:sl[c]);w=[int(sl[c]*den) for c in keys]
    g=reduce(gcd,w+[S]);w=[a//g for a in w];S//=g
    zero=[c for c,s in sl.items() if not s and c not in piv];assert len(zero)<=1
    L=lcm(*(x.denominator for q in co.values() for x in q),*(x.denominator for x in h));Q={c:tuple(int(x*L) for x in q) for c,q in co.items()};z0=tuple(int(x*L) for x in h)
    reach=[0]*(len(keys)+1);reach[-1]=1;mask=(1<<(S+1))-1
    for i in range(len(keys)-1,-1,-1):
        z=reach[i+1];v=w[i]
        while v<=S:z=(z|(z<<v))&mask;v*=2
        reach[i]=z
    leaves=0;profiles=0;feasible=0;count={}
    print('start',r,'S',S,'keys',len(keys),'zero',zero,'L',L,flush=True)
    def enum(i,rem,z,used):
        nonlocal leaves,profiles,feasible
        if i==len(keys):
            assert rem==0;leaves+=1
            candidates=range(t-used+1) if zero else (0,)
            for k in candidates:
                zz=tuple(a-k*b for a,b in zip(z,Q[zero[0]])) if zero else z
                if any(x<0 or x%L for x in zz):continue
                full={**count,**dict(zip(piv,(x//L for x in zz)))}
                if zero:full[zero[0]]=k
                full={c:n for c,n in full.items() if n}
                assert sum(full.values())==t
                assert tuple(sum(n*cols[c][j] for c,n in full.items()) for j in range(4))==H
                if any(sum(n for (a,s),n in full.items() if SH[s][1]<k)<min(k,t) for k in (1,2)):continue
                profiles+=1;fail=[]
                for j in range(1,r):
                    hi=[((a,s),n) for (a,s),n in full.items() if a+SH[s][0]>=j];nh=sum(n for c,n in hi)
                    for d in (1,2):
                        nl=sum(n for (a,s),n in hi if min(SH[s][1],max(0,a+SH[s][0]-SH[s][2]-j+1))<d)
                        if nl<min(d,nh):fail.append((j,d))
                print('profile',r,full,'fails',fail,flush=True)
                if not fail:feasible+=1
            return
        c=keys[i];q=Q[c]
        for n in range(min(t-used,rem//w[i])+1):
            v=rem-n*w[i]
            if (reach[i+1]>>v)&1:
                if n:count[c]=n
                else:count.pop(c,None)
                enum(i+1,v,tuple(a-n*b for a,b in zip(z,q)),used+n)
        count.pop(c,None)
    if (reach[0]>>S)&1:enum(0,S,z0,0)
    print('DONE',r,leaves,profiles,feasible,flush=True)
    return leaves,profiles,feasible

ENC2="2:-1000,1000,-1000,1000;1:-839,1000,-1000,1000;1:-667,1000,1000,1000;1:-256,1000,1000,1000;1:63,1000,1000,-1000;1:-59,559,1000,-1000;1:154,383,-195,-1000;1:184,377,-344,-1000;1:52,391,-107,-1000;1:13330,38491,-29479,-100000;4:-;1:431906,3911850,-920852,-10000000;1:4319,39118,-9209,-100000;14:43,391,-92,-1000;5:186,393,-466,-1000;2:220,393,-557,-1000;1:236,393,-599,-1000;1:236,394,-599,-1000;1:404,512,-1000,-1000;2:682,1000,-1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"
ENC3="2:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,765;1:-719,1000,1000,1000;1:-65,722,1000,-1000;1:74,478,336,-1000;1:116,401,-2,-1000;1:131,384,-222,-1000;1:131,394,-307,-1000;8:-;1:13320,39303,-32157,-100000;13:133,393,-322,-1000;3:134,395,-340,-1000;1:134,395,-342,-1000;1:134,398,-358,-1000;1:87,1000,691,1000;1:84,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0"
PIVA={r:[(r-6,1),(r-12,2),(r-11,2),(r-6,2)] for r in range(12,16)}
EXPECTED={2:{12:(3040,0,0),13:(578,0,0),14:(0,0,0),15:(0,0,0)},3:{11:(86,0,0),12:(0,0,0),13:(1159,11,0),14:(281,0,0),15:(65,0,0),16:(6,0,0),17:(0,0,0),18:(0,0,0)}}
def exclusion(shape,N,enc,pivs):
    ds=[]
    for v in enc.split(';'):
        k,d=v.split(':');ds.extend([None if d=='-' else tuple(map(int,d.split(',')))]*int(k))
    assert len(ds)==N
    for r,D in enumerate(ds,1):
        if D is None:
            assert enumerate_case(r,pivs[r],shape,N)==EXPECTED[shape][r]
        else:
            cols=[(ta,mul(pp(a-r),w)) for s,(al,ta,_,w) in enumerate(SH) if s in (0,1,shape) for a in range(r-al)]
            assert dot(D,H)>sum(max(dot(D,v) for ta,v in cols if ta<=j) for j in range(N-r))
    print('PASS all',N,'cases; shape',shape,flush=True)

def fill_witness(shape):
    r=12 if shape==2 else 13
    K=list(range(r));edges=set(combinations(K,2));n=r
    def attach(neighbors):
        nonlocal n
        v=n;n+=1;edges.update((u,v) for u in neighbors);return v
    A=attach(range(8));fill={(8,A)}
    if shape==2:
        anchors=[A];fill.add((9,A))
        for a,k in [(0,5),(6,4)]:
            for _ in range(k):attach({A,8,*range(a)})
        for a,k in [(0,20),(3,1),(5,3),(6,1)]:
            for _ in range(k):attach({A,8,9,*range(a)})
        assert n==47
    else:
        B=attach({A,8,*range(7)});anchors=[B,A];fill.add((7,B))
        for _ in range(3):attach(range(4))
        for a,k in [(0,3),(2,1),(4,1),(7,1)]:
            for _ in range(k):attach({A,8,*range(a)})
        for a,k in [(0,13),(1,1),(2,1),(5,1),(6,3)]:
            for _ in range(k):attach({A,B,7,8,*range(a)})
        assert n==43
    order=list(range(r+len(anchors),n))+anchors+K
    assert len(fill)==2 and not(fill&edges) and sorted(order)==list(range(n))
    C=[1]+[0]*n
    completed=edges|fill
    for j,v in enumerate(order):
        w=[u for u in order[j+1:] if tuple(sorted((u,v))) in completed]
        assert all(tuple(sorted(e)) in completed for e in combinations(w,2))
        w=[u for u in order[j+1:] if tuple(sorted((u,v))) in edges]
        miss=[(i,k) for i,k in combinations(range(len(w)),2) if tuple(sorted((w[i],w[k]))) not in edges]
        for s in range(1<<len(w)):
            if any(s>>i&1 and s>>k&1 for i,k in miss):continue
            C[1+s.bit_count()]+=1
    assert C[r]>0 and not any(C[r+1:])
    print('WITNESS',n,'clique coefficients',C[:r+1])
    for j in range(len(C)-1,3,-1):c=C[j];C[j]=0;C[j-2]-=3*c;C[j-4]-=c
    assert not any(C)
    print('PASS witness',n,'fill',sorted(fill),flush=True)

if __name__=='__main__':
    exclusion(2,46,ENC2,PIVA)
    exclusion(3,42,ENC3,PIV2)
    fill_witness(2);fill_witness(3)
