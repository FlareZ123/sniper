#!/usr/bin/env python3
"""Exact queue-wise capacity certificate; no numerical witness search in replay.
Compile: g++ -O3 -std=c++17 cap_dp12.cpp -o cap_dp12
Run: python3 cap_certificate12.py [workers (default 2)]
Requires frontier_certificate12.py in the same directory for rooted shape helpers.
"""
from frontier_certificate12 import F,C,G,B,LEAF,BUD,shapes,size,routes,params,rate,prob,dags
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
import math,subprocess,sys

CAPS=[[8,5,4,4,3],[8,5,4,4,3,4,3,3],[8,5,4,4,3,3,3,3,2],[8,5,4,4,3,2,3,2,2],[8,5,4,4,3,3,2,2],[8,5,4,3,3,3,2,2],[8,5,4,3,3,2,3,2,2,2],[8,5,4,3,2,2,2,2],[8,5,4,3,2,2,2,2],[8,5,4,3,3,3,2,2],[8,5,4,3,2,2,2,2],[8,4,3,2,2],[8,4,3,2,2,2,2],[8,4,3,2,2,2,2],[8,4,3,2,2,2,2],[8,4,3,2,2,2],[8,4,2,2,2],[8,4,2,2,2,2],[8,4,2,2,1],[8,4,2,2,1]]
CASES=[
(1204500,1204800,[2407733904,4406112366,4750334960,6099717381,5731518231,4791947993,6694013595,6336881340,7673311834,6529883507,7945155565,4691966894,6680557321,6917350494,8265901822,7632229714,6262028680,8161227702,7803190701,9138908307,6432211574,6253493744,8170866232,7821739792,9164698886,5939626168,7820351094,3980490057,5978461340,6311548096,7661136489,7258227037,6256577968,8158851896,7801632738,9138318535,8530431922,7672313002,9079184149,5553173349,7541544492,7778212155,9126868913,8493290478,7122664864,9022120596,8664016759,10000000000]),
(1204800,1205000,[2408608674,4407381320,4751680619,6101056788,5733089925,4793309711,6695437379,6338249867,7674491609,6531573118,7946847214,4693297348,6681978432,6918770630,8267128461,7633685955,6263380562,8162379698,7804346299,9139687685,6433930932,6255070360,8172506378,7823325241,9166096301,5941171627,7821956427,3981629932,5979713474,6312825307,7662218083,7259576490,6257841833,8159915810,7802686799,9138996186,8532005943,7673602534,9080276707,5554350337,7542546857,7779182172,9127455257,8494185651,7123648437,9022646618,8664581577,10000000000]),
]

def target_penalties(dag,L,A):
    H={}
    for t in reversed(dag):
        ratio=F(rate(params(t),A),rate(params(t),A)+B)
        H[t]=ratio*(1 if t==dag[-1] else max(sum(prob(t,u,z)*H[u] for u in routes(t) if u in H) for z in [L,A]))
        assert 0<=H[t]<=1
    return H

def run_cap(arg):
    dag,types,caps,K,L,A=arg
    assert len(dag)==len(caps) and dag[0]==BUD
    H=target_penalties(dag,L,A)
    queries=[(len(t)+1,t.count(LEAF),tuple(t.count(s) for s in dag)) for t in types]
    order=sorted(set(queries));inp=[' '.join(map(str,[K,len(dag),len(order),A,B,C,G]))]
    for i,t in enumerate(dag):
        v=[caps[i],rate(params(t),A),rate(params(t),L),rate(params(t),A),math.ceil(H[t]*G)]
        for new in dag[i+1:]:
            pair=routes(t).get(new,(0,0));v.extend((rate(pair,L),rate(pair,A)))
        inp.append(' '.join(map(str,v)))
    for d,j,w in order:inp.append(' '.join(map(str,(d,j,*w))))
    exe=str(Path(__file__).with_name('cap_dp12'))
    raw=subprocess.run([exe],input='\n'.join(inp)+'\n',text=True,check=True,capture_output=True).stdout.splitlines()
    assert len(raw)==len(order)
    vals={q:F(int(x),G) for q,x in zip(order,raw)}
    return [vals[q] for q in queries]

def check(L,A,nums,workers):
    K=20
    Q=set(t for n in range(2,7) for t in shapes(n));E,D,T=dags(Q)
    types=sorted(set(u for ts in T for u in ts))
    assert len(Q)==36 and len(E)==20 and len(types)==48 and max(map(len,D))==10
    assert len(CAPS)==len(D) and all(c==LEAF or c in Q for u in types for c in u)
    assert len(nums)==len(types)
    v=[F(x,10**10) for x in nums];assert all(x>0 for x in v)
    args=[(dag,types,caps,K,L,A) for dag,caps in zip(D,CAPS)]
    with ProcessPoolExecutor(max_workers=workers) as pool:cols=list(pool.map(run_cap,args))
    V=list(zip(*cols));weights=dict(zip(types,v));H=dict(weights)
    for t in sorted(Q,key=lambda t:(size(t),t),reverse=True):
        H[t]=F(rate(params(t),A),rate(params(t),A)+B)*max(sum(prob(t,u,z)*H[u] for u in routes(t)) for z in [L,A])
    R=[max(sum(prob(t,u,z)*weights[u] for u in ts) for z in [L,A]) for t,ts in zip(E,T)]
    err=F(A,B)*F(A,A+B)**K*H[BUD]
    margins=[vi-sum(x*y for x,y in zip(row,R))-err for vi,row in zip(v,V)]
    assert min(margins)>0,(L,A)
    print('PASS',L,A,'min_margin',float(min(margins)),'tail',float(err),'max states',max(math.prod(c+1 for c in cc) for cc in CAPS),flush=True)
if __name__=='__main__':
    for L,A,nums in CASES:check(L,A,nums,int(sys.argv[1]) if len(sys.argv)>1 else 2)
