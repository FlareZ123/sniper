#!/usr/bin/env python3
"""Literal independent test of run/tag profile transfer and cyclic packing."""
import argparse,itertools,os,re,struct,subprocess,tempfile
from fractions import Fraction
from pathlib import Path
CAP=32760

def parse(l):return {k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',l)}

def check(exe,n,t,L,K,sign,a,b,H,warm=None):
    G=n-L
    def lead(q,begin=0):return next((i-begin for i in range(begin,n) if i not in q),n-begin)
    def project(q,l=L,k=K):
        r=lead(q,l);tail=[x-l for x in q if x>=l]
        bits=sum(1<<j for j,x in enumerate(tail[:k]) if x<r)
        return tuple(min(x,l) for x in q),r,bits
    rows=[]
    for p in range(t+1):
        v=[]
        for q in itertools.permutations(range(n),p):
            outputs=[]
            for pref in range(n):
                avail=[x for x in range(pref+1) if x not in q]
                if avail:outputs.append(project((q[1:] if p==t else q)+(max(avail),)))
            v.append((project(q),outputs,lead(q)))
        rows.append(v)
    def apply(f,p):
        out={}
        for q,rr,_ in rows[p]:
            x=sum(f[r] for r in rr)
            if q in out:out[q]=min(out[q],x)
            else:out[q]=x
        return out
    def prefix(f):
        for p in range(t-1,-1,-1):f=apply(f,p)
        return f[((),0,0)]
    scale0=CAP//max(1,a,abs(a-b*t)) if b else CAP
    f={}
    for q,_,r in rows[t]:
        x=scale0*sign*(a-b*r) if b else sign*CAP
        if q in f:assert f[q]==x
        f[q]=x
    old=f.copy();scale=1
    with tempfile.TemporaryDirectory() as tmp:
        snapshot=Path(tmp)/'board.bin'
        cmd=[exe,*map(str,(n,t,L,K,H,sign,a,b,0)),str(snapshot)]
        if warm:
            l,k,h0=warm;assert not b and h0%t==0
            parent=Path(tmp)/'parent.bin';p0={project(q,l,k):sign*CAP for q in itertools.permutations(range(n),t)}
            rr=[]
            for q in itertools.permutations(range(n),t):
                out=[]
                for pref in range(n):
                    avail=[x for x in range(pref+1) if x not in q]
                    if avail:out.append(project(q[1:]+(max(avail),),l,k))
                rr.append((project(q,l,k),out))
            for i in range(h0):
                d=max(1,(n*max(map(abs,p0.values()))+CAP-1)//CAP);p1={}
                for q,out in rr:
                    v=sum(p0[z] for z in out)//d;p1[q]=min(p1.get(q,v),v)
                p0=p1
            subprocess.run([exe,*map(str,(n,t,l,k,h0,sign,1,0,-1)),str(parent)],capture_output=True,check=True,env={**os.environ,'OMP_NUM_THREADS':'3','SCAN_FROM':str(h0+1)})
            assert struct.unpack('<'+'h'*len(p0),parent.read_bytes())==tuple(p0[q] for q in sorted(p0))
            f={}
            for q in itertools.permutations(range(n),t):
                z=project(q);v=p0[project(q,l,k)]
                if z in f:assert f[z]==v
                f[z]=v
            old=f.copy();cmd.extend([*map(str,warm),str(parent)])
        run=subprocess.run(cmd,capture_output=True,text=True,check=True,env={**os.environ,'OMP_NUM_THREADS':'3','SCAN_FROM':'0'})
        data=run.stdout.splitlines();hdr=parse(data.pop(0));assert hdr['state']==len(f) and hdr['init_scale']==scale0
        def state(h,d):return dict(h=h,min=min(f.values()),max=max(f.values()),absmax=max(map(abs,f.values())),divisor=d,orientation=(-h)%t,prefix=prefix(f))
        assert parse(data.pop(0))==state(0,1)
        if warm:
            assert (hdr['warm_L'],hdr['warm_K'],hdr['warm_seed'])==warm
            raw=apply(f,t);z=parse(data.pop(0));rs=[Fraction(raw[q],f[q]) for q in f]
            assert z['rate_seed']==0 and Fraction(z['rate_min_num'],z['rate_min_den'])==min(rs) and Fraction(z['rate_max_num'],z['rate_max_den'])==max(rs)
        for h in range(1,H+1):
            d=max(1,(n*max(map(abs,f.values()))+CAP-1)//CAP);scale*=d
            f={q:x//d for q,x in apply(f,t).items()}
            assert parse(data.pop(0))==state(h,d),(n,t,L,K,sign,a,b,h)
            if not b and h%t==0:
                c=parse(data.pop(0));rr=(min if sign>0 else max)(Fraction(f[q],old[q]) for q in f)
                assert c['cycle']==h and c['scale']==scale and Fraction(c['ratio_num'],c['ratio_den'])==rr
                old=f.copy();scale=1
                raw=apply(f,t);ratios=[Fraction(raw[q],f[q]) for q in f];z=parse(data.pop(0))
                assert z['rate_seed']==h and Fraction(z['rate_min_num'],z['rate_min_den'])==min(ratios) and Fraction(z['rate_max_num'],z['rate_max_den'])==max(ratios)
            if b and min(f.values())>0:
                assert data.pop(0)==f'ALL_STATE_POSITIVE h={h}'
                break
        assert not data
        if not b:
            vals=struct.unpack('<'+'h'*len(old),snapshot.read_bytes())
            assert vals==tuple(old[q] for q in sorted(old))
    return sum(len(x) for x in rows)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('exe');p.add_argument('--quick',action='store_true');args=p.parse_args();N=Q=0
    for n in range(3,8):
      for t in range(1,min(4,n-1)+1):
       for L in range(1,n):
        G=n-L
        for K in sorted(set((0,1,min(2,G),G))):
         if args.quick and (n>5 or K not in (0,G)):continue
         for s in (-1,1):
          for a,b in [(1,0),(2,3)]:
           Q+=check(args.exe,n,t,L,K,s,a,b,2*t+1);N+=1
    W=0
    for n in range(4,8 if not args.quick else 6):
      for t in range(2,min(4,n-1)+1):
       for L in range(2,n):
        for K in sorted(set((0,1,min(2,n-L)))):
         for s in (-1,1):
          for K0 in sorted(set((0,K))):
           Q+=check(args.exe,n,t,L,K,s,1,0,2*t+1,(L-1,K0,2*t));W+=1
    print('PASS',N,'literal configurations +',W,'warm refinements;' ,Q,'literal queue rows; signed count/hazard, tags, all prefixes cyclic snapshots and read-only rate scans')
