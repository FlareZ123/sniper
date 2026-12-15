#!/usr/bin/env python3
"""A49 marked-gain + joint-witness finite bound; all arithmetic exact.
A6 marked census and active cap, A132 spectral routines, A49 exact marked
gain theorem and spectral descent. Each spectral cap uses a separate module
cache; no tighter cap can leak into a looser metadata class.
"""
import argparse,sys,tempfile,time,json,gc,importlib.util
from pathlib import Path
from collections import defaultdict
from functools import lru_cache as cache
from marked_gain49 import spectral_cap,refined_records

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2)
    p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int)
    p.add_argument('--threshold-factor',type=int,default=5000)
    p.add_argument('--max-l',type=int,default=48);p.add_argument('--zmax',type=int,default=24)
    p.add_argument('--spectral-cap',type=int,default=20);p.add_argument('--spectral-max-n',type=int,default=35)
    p.add_argument('--direct',action='store_true');p.add_argument('--double-cycles',action='store_true');p.add_argument('--full-spectrum',action='store_true')
    p.add_argument('--output',type=Path,required=True);p.add_argument('--quiet',action='store_true')
    a=p.parse_args();out=a.output.resolve()
    sims=Path(__file__).resolve().parent.parent
    sys.path.insert(0,str(sims/'agent132'))
    from run_spectral132 import helpers
    if a.full_spectrum:
        import spectral_full49 as spectral
    else:
        import spectral132 as spectral
    with tempfile.TemporaryDirectory(prefix='marked-spectral49-') as tmp:
        helpers(sims,tmp)
        import joint_fast6 as joint
        import run_joint_active6 as old
        import marked_inactive117 as inactive
        from tight import census,good_symmetric,tight_radical_graph
        from exact_cross61 import marked_cross
        from paired143 import sieve_ratio
        N=2*a.n;n=a.n;g=a.g;den=good_symmetric(n)
        threshold=max(1,den//(a.threshold_factor*N))
        # Prefix of the N-table is exactly the smaller h_tables table.
        # Avoid allocating a separate large table for each deleted cycle count.
        if a.double_cycles:
            tables=inactive.h_tables
            inactive.h_tables=lambda nn,ml: tables(N,ml)
        def make_joint(kap):
            spec=importlib.util.spec_from_file_location('_joint49_'+str(kap),joint.__file__)
            m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
            base=m.interval_cap
            @cache(None)
            def cap(nn,dd,rr,gg,lo,hi):
                v=base(nn,dd,rr,gg,lo,hi)
                c=2*nn-dd+gg-1
                if v and 0<=c<min(nn,a.spectral_cap+1) and nn<=a.spectral_max_n and (nn<n or a.direct):
                    v=min(v,spectral.signed_bound(nn,dd,gg,max(0,lo),min(hi,nn),kap))
                return v
            m.interval_cap=cap
            return m
        modules=[make_joint(k) for k in range(3)]
        @cache(None)
        def cheap(d,r,exact,lo,hi,kap):
            v=old.cheap_weight(n,d,g,r,exact,lo,hi)
            c=N-d+g-1
            if a.direct and v and 0<=c<min(n,a.spectral_cap+1):
                v=min(v,spectral.signed_bound(n,d,g,lo,hi,kap))
            return v
        @cache(None)
        def one_range(d,r,lo,hi,slo,shi,kap):
            m=(d-r)//2;j=modules[kap]
            if not 0<=r<=min(d,N-d) or (d-r)%2:return 0
            return max((min(j.interval_cap(n,d,r,g,b,b),j.one_sided(n,d,r,g,b,s))
                        for b in range(max(lo,0),min(hi,m+r)+1)
                        for s in range(max(0,b-m,slo),min(b,r,shi)+1)),default=0)
        def improved(d,r,lo,hi,slo,shi,kap,cut):
            m=(d-r)//2;j=modules[kap];best=0
            if not 0<=r<=min(d,N-d) or (d-r)%2:return 0
            for b in range(max(lo,0),min(hi,m+r)+1):
                for s in range(max(0,b-m,slo),min(b,r,shi)+1):
                    val=min(j.interval_cap(n,d,r,g,b,b),j.one_sided(n,d,r,g,b,s))
                    if val<=best:continue
                    if val>cut:val=min(val,j.joint_coarse(n,d,r,g,b,s,0))
                    if val>max(cut,best) and b-s<=a.zmax:
                        val=min(val,j.joint_interval(n,d,r,g,b,s,0))
                    best=max(best,val)
            return best
        raw=marked_cross(N);B=0;results=[]
        last=N if a.last is None else a.last
        for d in range(a.first,last+1):
            start=time.monotonic();groups=defaultdict(int);items=[]
            for (l,o,cat,C),counts in raw.items():
                compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
                if d not in ((N-l,N-l+1) if compat else (N-l+2,)):continue
                kap=spectral_cap(N,d,l);q=sieve_ratio(n,o,C)
                if not q:continue
                for cross in (False,True):
                    num=counts[int(cross)]
                    if not num:continue
                    coarse=old.coarse_records(N,l,o,cat,C,cross,d,num)
                    if not coarse:continue
                    estimate=sum(cheap(d,r,ex,lo,hi,kap)*(v*q.numerator//q.denominator)
                                 for r,ex,lo,hi,_,_,v in coarse if 0<=r<=min(d,N-d))
                    if l>a.max_l or estimate<=threshold:
                        rs=tuple((*x[:-1],kap,x[-1]) for x in coarse)
                    else:
                        rs=refined_records(N,l,o,cat,C,cross,d,a.max_l,a.double_cycles)
                        assert sum(x[-1] for x in rs)==num*(1 if compat else 2),(N,l,o,cat,C,cross,d)
                    for r,ex,lo,hi,slo,shi,k,num1 in rs:
                        if not 0<=r<=min(d,N-d):continue
                        cnt=num1*q.numerator//q.denominator
                        if cnt:groups[r,ex,lo,hi,slo,shi,k]+=cnt
            print('groups',d,len(groups),'sec',time.monotonic()-start,flush=True)
            work=sorted(((cheap(d,r,ex,lo,hi,k)*cnt,cnt,r,ex,lo,hi,slo,shi,k)
                         for (r,ex,lo,hi,slo,shi,k),cnt in groups.items()),reverse=True)
            for idx,(weighted,cnt,r,ex,lo,hi,slo,shi,k) in enumerate(work):
                rs=[r] if ex else list(range(max(d%2,r-2),r+1,2));v=weighted//cnt
                if cnt*v>threshold:v=min(v,max((one_range(d,x,lo,hi,slo,shi,k) for x in rs),default=0))
                if cnt*v>threshold:v=min(v,max((improved(d,x,lo,hi,slo,shi,k,threshold//cnt) for x in rs),default=0))
                if cnt*v>threshold and (shi-slo<r or r==0) and d>=N-18:
                    v=min(v,old.group_weight(n,d,g,r,ex,lo,hi,slo,shi))
                if cnt*v>threshold and d<N-18:
                    v=min(v,max((tight_radical_graph(n,d,x,max(0,d-min(hi,(d+x)//2)),g) for x in rs if lo<=min(hi,(d+x)//2)),default=0))
                if v:items.append((v,cnt,r,ex,lo,hi,slo,shi,k))
                if not a.quiet and idx%100==0:print('group',d,idx,'/',len(groups),'sec',time.monotonic()-start,flush=True)
            remaining=census(N,d,'marked');term=0
            for v,c,*_ in sorted(items,key=lambda row:row[0],reverse=True):
                used=min(remaining,c);term+=used*v;remaining-=used
                if not remaining:break
            B+=term;results.append({'rank':d,'numerator':hex(term)})
            print('rank',d,'ratio',term/den,'hex',hex(term),'seconds',time.monotonic()-start,'top',
                  [(r,ex,lo,hi,slo,shi,k,(v*c).bit_length()-den.bit_length()) for v,c,r,ex,lo,hi,slo,shi,k in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
            out.write_text(json.dumps({'n':n,'g':g,'first':a.first,'last':d,'double_cycles':a.double_cycles,'full_spectrum':a.full_spectrum,'ranks':results,'numerator':hex(B),'denominator':hex(den),'ratio':B/den},indent=2))
            with open('/proc/self/status') as f:rss=next(int(s.split()[1]) for s in f if s.startswith('VmRSS:'))
            if rss>2000000:
                import joint_kernel6,section143,radical143,update143,active49
                for module in (*modules,joint_kernel6,section143,radical143,update143,active49,spectral):
                    for obj in tuple(vars(module).values()):
                        if hasattr(obj,'cache_clear'):obj.cache_clear()
                for f in (cheap,one_range,old.group_weight,old.range_lift,old.profile_lift,old.profile_bound,old.factor_core):f.cache_clear()
                gc.collect()
        print('RESULT',n,g,a.first,last,'ratio',B/den,'success',B<den,'numerator',hex(B),'denominator',hex(den),flush=True)
if __name__=='__main__':main()
