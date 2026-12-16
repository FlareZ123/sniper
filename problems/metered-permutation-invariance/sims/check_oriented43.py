#!/usr/bin/env python3
"""Independent literal all-queue test of every partial/full spatial-age row."""
from itertools import permutations
from pathlib import Path
from collections import defaultdict
import subprocess,sys,os,tempfile,random

def project(q,groups,phase,L):
    L0=int(os.environ.get("L0","0"))
    p=len(q);r=[0]*len(groups)
    for j in range(1,len(groups)+1):
        i=(phase+len(groups)-j)%len(groups);b=min(p,groups[i]);r[i]=sum(1<<x for x in q[p-b:p] if x<L)
        if b==2 and min(q[p-b:p])<L0 and q[p-2]>q[p-1]:r[i]|=1<<16
        p-=b
    assert p==0
    return tuple(r)

def check(exe,n,L,groups,sign,A,D,H):
    t=sum(groups);B=len(groups);qs=[q for p in range(t+1) for q in permutations(range(n),p)];by=[[]for _ in range(t+1)]
    for q in qs:by[len(q)].append(q)
    adj={}
    for q in qs:
        holes=set(range(n))-set(q);z=[]
        for p in range(n):
            yy=[x for x in holes if x<=p]
            if yy:z.append((q+(max(yy),))[-t:])
        adj[q]=z
    with tempfile.TemporaryDirectory() as d:
        env={**os.environ,'OMP_NUM_THREADS':'1'}
        if D==0:env['CYCLE']='1'
        r=subprocess.run([exe,str(n),str(L),str(sign),str(A),str(D),str(H),str(n-1),'1',*map(str,groups)],cwd=d,env=env,text=True,capture_output=True,check=True)
    rows=r.stdout.splitlines();f=[{} for _ in by];scale=10**9//max(1,A,abs(A-D*t));phase=0;h=0;history={};tests=0;steps=0
    for p in range(t+1):
        for q in by[p]:
            k=project(q,groups,phase,L);v=sign*(A-D*min(set(range(n))-set(q)))*scale;f[p][k]=min(f[p].get(k,v),v)
    i=0
    while i<len(rows):
        a=dict(x.split('=') for x in rows[i].split());i+=1;assert int(a['h'])==h and int(a['phase'])==phase
        for p in range(t+1):
            s=rows[i].split();i+=1;assert s[:2]==['row',f'p={p}'];g={}
            for z in s[2:]:
                k,v=z.split(':');g[tuple(int(x,16) for x in k.split(',') if x)]=int(v)
            assert g==f[p],(n,L,groups,sign,A,D,h,p,{k:(g.get(k),f[p].get(k)) for k in g.keys()|f[p].keys() if g.get(k)!=f[p].get(k)})
            tests+=len(g)
        vals=[x for g in f for x in g.values()];assert int(a['min'])==min(vals) and int(a['max'])==max(vals) and int(a['empty'])==next(iter(f[0].values()))
        F={q:f[len(q)][project(q,groups,phase,L)] for q in qs};assert int(a['one'])==sum(F[z] for z in adj[()])
        if D==0 and h%t==0:
            if h:
                x,y=int(a['ratio_num']),int(a['ratio_den']);rr=[(sign*f[p][k],sign*history[p][k]) for p in range(t+1) for k in f[p]];assert (x,y) in rr
                assert all(x*d<=y*c if sign>0 else x*d>=y*c for c,d in rr)
            history=[g.copy() for g in f]
        if i==len(rows):break
        b=int(a['b']);d=int(a['div']);phase=(phase-1)%B;h+=b
        for _ in range(b):F={q:sum(F[z] for z in adj[q]) for q in qs}
        f=[{}for _ in by]
        for p in range(t+1):
            for q in by[p]:
                k=project(q,groups,phase,L);z=F[q]//d;f[p][k]=min(f[p].get(k,z),z)
        steps+=1
    return tests,steps,len(qs)

def comps(t):
    if t==0:yield ();return
    for b in (1,2):
        if b<=t:
            for g in comps(t-b):yield (b,*g)

def main():
    exe=str(Path(sys.argv[1]).resolve());N=R=S=Q=0
    for n in range(2,8):
        for t in range(1,min(n,6)):
            for groups in comps(t):
                if len(groups)>4:continue
                for L in sorted({0,n//2,n-1,n}):
                    for L0 in sorted({0,L//2,L}):
                        os.environ["L0"]=str(L0)
                        for sign in (-1,1):
                            for A,D in [(1,0),(2,3)]:
                                a,b,c=check(exe,n,L,groups,sign,A,D,2*t);N+=1;R+=a;S+=b;Q+=c
    print(f'{N} cases, {R} exact projected rows, {S} block steps, {Q} literal queues across cases: PASS')
if __name__=='__main__':main()
