#!/usr/bin/env python3
"""Independent literal-preference test of signed cyclic batch scores and prefix dots."""
from collections import defaultdict
from itertools import permutations
from pathlib import Path
import random, subprocess, tempfile, os, sys

def projection(q, groups, oldest):
    p=0; a=[0]*len(groups)
    for i in range(len(groups)):
        k=(oldest+i)%len(groups); b=groups[k]
        a[k]=sum(1<<j for j in q[p:p+b]); p+=b
    assert p==len(q)
    return tuple(a)

def splitproj(q, groups, slot, r):
    # At r arrivals before the boundary: r old cars; all frozen batches;
    # b-r new cars. Only the order inside the oldest r is minimized.
    a=[sum(1<<j for j in q[:r])]; p=r
    for i in range(1,len(groups)):
        k=(slot+i)%len(groups);b=groups[k]
        a.append(sum(1<<j for j in q[p:p+b]));p+=b
    a.append(sum(1<<j for j in q[p:])); assert p+groups[slot]-r==len(q)
    return tuple(a)

def successors(q,n,t):
    holes=set(range(n))-set(q)
    for pref in range(n):
        ys=[y for y in holes if y<=pref]
        if ys:
            y=max(ys)
            yield (q+(y,))[-t:]

def prefix(n,t):
    d={():1}
    for _ in range(t):
        e=defaultdict(int)
        for q,w in d.items():
            for z in successors(q,n,t):e[z]+=w
        d=e
    e=defaultdict(int)
    for q,w in d.items():
        for z in successors(q,n,t):e[z]+=w
    assert sum(d.values())==(n+1-t)*(n+1)**(t-1)
    assert sum(e.values())==(n-t)*(n+1)**t
    return d,e

def check(exe,n,groups,sgn,H):
    t=sum(groups);B=len(groups);allq=list(permutations(range(n),t));adj={q:list(successors(q,n,t)) for q in allq};w0,w1=prefix(n,t)
    with tempfile.TemporaryDirectory() as tmp:
        res=subprocess.run([exe,str(n),str(sgn),str(H),str(n-1),'1','0',*map(str,groups)],cwd=tmp,env={**os.environ,'OMP_NUM_THREADS':'1','CHECK':'1','MASS':'1','PARTIAL':'1'},text=True,capture_output=True,check=True)
    rec=[dict(x.split('=') for x in line.split()) for line in res.stdout.splitlines()]
    h=0;slot=B-1;f={projection(q,groups,0):sgn*10**9 for q in allq};scale=1;history={};tests=0;partial_count=0
    for i,a in enumerate(rec):
        assert int(a['h'])==h and int(a['m'])==t+h and int(a['slot'])==slot and int(a['scale'])==scale
        assert int(a['min'])==min(f.values()) and int(a['max'])==max(f.values())
        b=groups[slot];F={q:f[projection(q,groups,(slot+1)%B)] for q in allq}
        assert int(a['dot0'])==sum(w*F[q] for q,w in w0.items())
        assert int(a['dot1'])==sum(w*F[q] for q,w in w1.items())
        if h%t==0:
            if h:
                ratios=[(sgn*f[k],sgn*history[k]) for k in f];x,y=int(a['ratio_num']),int(a['ratio_den']);assert (x,y) in ratios
                assert all(x*d<=y*c if sgn>0 else x*d>=y*c for c,d in ratios)
            history=f.copy()
        tests+=len(f)
        if i+1==len(rec):break
        for r in range(1,b+1):
            F={q:sum(F[z] for z in adj[q]) for q in allq}
            if r<b:
                G={}
                for q,v in F.items():
                    k=splitproj(q,groups,slot,r);G[k]=min(G.get(k,v),v)
                dot=sum(w*G[splitproj(q,groups,slot,r)] for q,w in w0.items())
                assert int(a[f'part{r}'])==dot,(n,groups,sgn,h,r,a,dot)
                partial_count+=len(G)
        G={}
        for q,v in F.items():
            k=projection(q,groups,slot);G[k]=min(G.get(k,v),v)
        d=int(a['div']);f={k:v//d for k,v in G.items()};scale*=d;h+=b;slot=(slot-1)%B
    return tests,partial_count,len(allq)

def main():
    exe=str(Path(sys.argv[1]).resolve());rng=random.Random(43);count=total=part=literal=0
    for n in range(3,8):
        for t in range(1,min(n,6)):
            # Every composition with at most three parts, each <=3; two signs.
            comps=[]
            def rec(rem,a):
                if rem==0:comps.append(a);return
                if len(a)==3:return
                for b in range(1,min(3,rem)+1):rec(rem-b,a+[b])
            rec(t,[])
            for g in comps:
                for sgn in (1,-1):
                    a,b,c=check(exe,n,g,sgn,2*t);count+=1;total+=a;part+=b;literal+=c
    print(f'{count} literal cases, {total} projected state-horizons, {part} split-state-horizons, {literal} literal full queues (sum over cases): PASS')
if __name__=='__main__':main()
