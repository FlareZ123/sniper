#!/usr/bin/env python3
"""Independent exact test for the unordered occupied-run quotient."""
from collections import defaultdict
from itertools import permutations
from random import Random
import os,subprocess,sys

def project(q,n):
    free=set(range(n))-set(q)
    return tuple(sum(y<x for y in free) for x in q)

def concrete(q,n,t,f):
    free=sorted(set(range(n))-set(q));w=0
    for i,y in enumerate(free):
        d=(free[i+1] if i+1<len(free) else n)-y
        w+=d*f[project((q[1:] if len(q)==t else q)+(y,),n)]
    return w

def quotient(r,n,t,f):
    p=len(r);B=n-p+1;counts=[r.count(g) for g in range(B)]
    if p<t:
        return sum((1+counts[i])*f[tuple(g-(g>=i) for g in r)+(i-1,)] for i in range(1,B))
    j=r[0];same=[u for u in range(1,p) if r[u]==j];best=None
    for mask in range(1<<len(same)):
        below={same[k] for k in range(len(same)) if mask>>k&1};groups=[g+int(g>j or (g==j and u not in below)) for u,g in enumerate(r) if u>0]
        v=0
        for i in range(1,B):
            ii=i+(i>j);rr=tuple(g-(g>=ii) for g in groups)+(ii-1,)
            v+=(1+counts[i])*f[rr]
        best=v if best is None else min(best,v)
    return best

def run():
    rng=Random(620093);rows=ct=checks=0
    for n in range(2,8):
        for t in range(1,n):
            qs=[defaultdict(list) for _ in range(t+1)]
            for p in range(t+1):
                for q in permutations(range(n),p):qs[p][project(q,n)].append(q)
            for p in range(t+1):
                assert len(qs[p])==(n-p+1)**p
                for rep in range(3):
                    f={r:rng.randrange(-100,101) for r in qs[min(p+1,t)]}
                    for r,src in qs[p].items():
                        assert min(concrete(q,n,t,f) for q in src)==quotient(r,n,t,f)
                        rows+=1;ct+=len(src)
            if len(sys.argv)>1:
                for sign in (-1,1):
                    a,b=3,4;cap=32763;sc=cap//max(a,abs(a-b*t));f=[{r:sc*sign*(a-b*r.count(0)) for r in q} for q in qs];mx=max(abs(v) for ff in f for v in ff.values());expected=[]
                    for k in range(1,8):
                        div=max(1,(n*mx+cap-1)//cap);f=[{r:quotient(r,n,t,f[min(p+1,t)])//div for r in qs[p]} for p in range(t+1)];mn=min(v for ff in f for v in ff.values());mx=max(abs(v) for ff in f for v in ff.values());expected.append((k,mn,f[0][()],div,mx,min(f[t].values()),max(f[t].values())))
                        if mn>0 and k>=t:break
                    res=subprocess.run([sys.argv[1],str(n),str(t),'7',str(sign),str(a),str(b)],capture_output=True,check=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
                    got=[tuple(map(int,l.split())) for l in res.stdout.splitlines()];assert got==expected,(n,t,sign,got,expected);checks+=len(got)
    print('PASS',rows,'abstract signed rows,',ct,'concrete rows,',checks,'integer iterations')
if __name__=='__main__':run()
