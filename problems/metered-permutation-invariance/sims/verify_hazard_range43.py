#!/usr/bin/env python3
"""Check exact signed certificates and optionally reproduce each native log."""
import argparse, csv, os, re, subprocess, tempfile
from pathlib import Path

def verify(log, n, t, sign, A, D, groups):
    rows=[dict(x.split('=') for x in line.split()) for line in log.splitlines() if line.strip()]
    h=phase=0; scale=1; v={}; last=None
    assert rows and sum(groups)==t and all(b in (1,2) for b in groups)
    init=10**9//max(1,A,abs(A-D*t))
    for r in rows:
        h1,p,b,mn,mx,sc,div,e,o,ii=map(int,[r[x] for x in ['h','phase','b','min','max','scale','div','empty','one','init']])
        assert (h1,p,sc,ii)==(h,phase,scale,init)
        assert b==groups[(phase-1)%len(groups)] and -10**9<=mn<=e<=mx<=10**9
        rate=n**b
        assert div==max(1,(rate*max(abs(mn),abs(mx))+10**9-1)//10**9)
        assert n*mn<=o<=n*mx
        assert int(r['cert'])==0 and int(r['ratio_num'])==0 and int(r['ratio_den'])==1
        v[h]=e;v.setdefault(h+1,o)
        if h==0:assert e==init*sign*A
        last=(h,mn);h+=b;phase=(phase-1)%len(groups);scale*=div
    H,minimum=last
    assert minimum>0
    assert all(v.get(k,0)>0 for k in range(23,H))
    return H,minimum,min((v[k] for k in range(23,H)),default=1)

def main():
    p=argparse.ArgumentParser();p.add_argument('table',type=Path);p.add_argument('--replay',action='store_true');p.add_argument('--threads',type=int,default=2);p.add_argument('--source-dir',type=Path,default=Path(__file__).parent);p.add_argument('--streets',nargs='*',type=int);a=p.parse_args()
    root=a.table.parent; rs=list(csv.DictReader(a.table.open(),delimiter='\t')); seen=set();tot=0
    with tempfile.TemporaryDirectory() as d:
        exe={}
        if a.replay:
            for k,src in [('pair','meter_pair_spatial43.cpp'),('oriented','meter_oriented43.cpp')]:
                x=Path(d)/k;subprocess.run(['g++','-std=c++17','-O3','-march=native','-fopenmp',str(a.source_dir/src),'-o',str(x)],check=True);exe[k]=str(x)
        for r in rs:
            n,t,sign,L,L0,A,D,H,mn,fm=map(int,[r[x] for x in ('n','t','sign','L','L0','A','D','H','min','finite_min')]);groups=list(map(int,r['groups'].split(',')))
            if a.streets and n not in a.streets:continue
            assert sign==(1 if t==10 else -1) and t in (10,11) and A==108 and D==10*(n-10)
            log=(root/r['log']).read_text();assert verify(log,n,t,sign,A,D,groups)==(H,mn,fm)
            if a.replay:
                env={**os.environ,'OMP_NUM_THREADS':str(a.threads),'STOP':'1','L0':str(L0)}
                z=subprocess.run([exe[r['solver']],str(n),str(L),str(sign),str(A),str(D),str(H),'1','1',*map(str,groups)],env=env,capture_output=True,text=True,check=True)
                assert z.stdout==log,(n,t,'native log mismatch')
            assert (n,t) not in seen;seen.add((n,t));tot+=1
            print(n,t,H,mn,fm,'PASS',flush=True)
    assert all((n,10) in seen and (n,11) in seen for n,t in seen)
    print(tot,'sign certificates;',tot//2,'complete street comparisons: PASS')
if __name__=='__main__':main()
