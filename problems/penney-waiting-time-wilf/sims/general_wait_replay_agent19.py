#!/usr/bin/env python3
"""Exact reproducible certificates for waiting-time and c-Wilf class bounds.
Requires Python 3 and a C++17 compiler with Boost headers. No floats are used.
"""
from collections import deque
from itertools import permutations
from fractions import Fraction as F
from math import factorial
import subprocess,sys,tempfile
from pathlib import Path

HERE=Path(__file__).resolve().parent

def st(p):
    return tuple(sorted(range(len(p)),key=p.__getitem__))

def sig(p):
    k=len(p)
    return tuple((d,tuple(sorted(p[:-d])),tuple(sorted(p[d:])))
                 for d in range(1,k) if st(p[:-d])==st(p[d:]))

def sym(p):
    c=tuple(len(p)-1-x for x in p)
    return p,p[::-1],c,c[::-1]

def gaps(p):return tuple(d for d,_,_ in sig(p))
def canon(p):return min(map(sig,sym(p)))
def patstr(p):return ''.join(chr(97+x) for x in p)
def num(p):return ''.join(str(x+1) for x in p)

def reps(k):
    groups={}
    for p in permutations(range(k)):
        if p!=min(sym(p)):continue
        groups.setdefault(canon(p),p)
    return sorted(groups.values())

def intervals(exe,ps,h):
    out=subprocess.check_output([str(exe),str(h)],input='\n'.join(map(patstr,ps))+'\n',text=True)
    ans={};paths=0
    for row in out.splitlines():
        s,a,b,c,n=row.split();p=tuple(ord(x)-97 for x in s);a,b,c,n=map(int,(a,b,c,n));paths+=n
        x=F(a,c);e=F(b,c);gs=gaps(p)
        if gs[0]>1:e/=1-sum(F(1,factorial(g)) for g in gs)
        assert p not in ans and e>=0
        ans[p]=(x-e,x+e)
    assert set(ans)==set(ps)
    return ans,paths

def clusters(ans):
    groups=[]
    for p,(lo,hi) in sorted(ans.items(),key=lambda z:z[1][0]):
        if not groups or groups[-1][1]<lo:groups.append(([p],hi))
        else:groups[-1][0].append(p);groups[-1]=(groups[-1][0],max(groups[-1][1],hi))
    return [sorted(p) for p,_ in groups]

def advance(p,state,g):
    # -1: tracked vertex is less; +1: greater; 0: incomparable; 2: equal.
    k=len(p);t=list(state[g:])+[0]*g
    for j in range(k-g,k):
        less=any(r in (-1,2) and p[i]<p[j] for i,r in enumerate(state[g:]))
        more=any(r in (1,2) and p[i]>p[j] for i,r in enumerate(state[g:]))
        assert not(less and more)
        t[j]=-1 if less else 1 if more else 0
    return tuple(t)

def equality_graphs(p,q):
    k=len(p);gs=gaps(p)
    if gs!=gaps(q):return False
    seed=[(tuple(2 if i==j else -1 if p[i]<p[j] else 1 for j in range(k)),tuple(2 if i==j else -1 if q[i]<q[j] else 1 for j in range(k)))for i in range(k)]
    seen=set(seed);work=deque(seed)
    while work:
        a,b=work.popleft()
        for g in gs:
            x,y=advance(p,a,g),advance(q,b,g)
            if any((u==0)!=(v==0) for u,v in zip(x,y)):return False
            if (x,y) not in seen:seen.add((x,y));work.append((x,y))
    return True

# Four all-length block identities proved in the accompanying manuscript.
BLOCK_PAIRS={frozenset(pair) for pair in [('1746253','1754263'),('1734265','1742365'),('1736254','1752364'),('2315674','2513674')]}
def equiv(p,q):
    return (any(equality_graphs(p,r) for r in sym(q)) or
            any(frozenset((num(a),num(b))) in BLOCK_PAIRS for a in sym(p) for b in sym(q)))

def certified_partition(G):
    groups=[]
    for p in G:
        joins=[i for i,H in enumerate(groups) if any(equiv(p,q) for q in H)]
        if not joins:groups.append([p]);continue
        H=[p]
        for i in reversed(joins):H+=groups.pop(i)
        groups.append(H)
    return groups

EXPECTED={3:(2,2,2),4:(7,7,7),5:(25,25,25),6:(96,92,92),7:(366,329,329),8:(1524,1330,1365),9:(6525,5399,5647)}
LIMITS={3:5,4:7,5:9,6:11,7:13,8:15,9:23}

def main(exe,k):
    ps=reps(k);nrep=len(ps);ans={}
    for h in range(5,LIMITS[k]+1,2):
        a,n=intervals(exe,ps,h);ans.update(a)
        groups=clusters(ans);unres=[g for g in groups if len(g)>1]
        print('k',k,'h',h,'interval components',len(groups),'ambiguous reps',sum(map(len,unres)),'paths',n,flush=True)
        if not unres:break
        ps=[p for g in unres for p in g]
    upper=sum(len(certified_partition(G)) for G in groups)
    assert (nrep,len(groups),upper)==EXPECTED[k],(k,nrep,len(groups),upper)
    print('PASS k',k,'signatures',nrep,'lower',len(groups),'upper',upper,flush=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'cluster'
        subprocess.run(['g++','-std=c++17','-O3',str(HERE/'general_wait_agent19.cpp'),'-o',str(exe)],check=True)
        for k in map(int,sys.argv[1:] or range(3,10)):main(exe,k)
