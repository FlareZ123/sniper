#!/usr/bin/env python3
"""A49 rank sum with exact second-Weyr histogram and constrained A6 witnesses.

All optional refinements are safe minima. For bins not selected for the new
histogram use the original marked gain records. The same marked-rank census
and rooted color-preserving Hamiltonian sieve apply: unmarked X, J, q, and
marked component categories are invariant under the rooted relabeling.
"""
import argparse,sys,tempfile,time,json,gc,importlib.util
from pathlib import Path
from collections import defaultdict
from functools import lru_cache as cache
here=Path(__file__).resolve().parent
sims=here.parent
sys.path[:0]=[str(here),str(sims/'agent49'),str(sims/'agent132')]
from marked_gain49 import spectral_cap,refined_records
from binary_run_census33 import marked
from marked_weyr33 import marked_second_cap
from joint_rho33 import range_bound,rho_graph_bound
import spectral_full49 as spectral

def weyr_records(N,l,o,cat,C,cross,d):
    from tight import rank_even_kernel
    n=N//2;a0=n-C//2
    compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if d not in ((N-l,N-l+1) if compat else (N-l+2,)):return ()
    kap=spectral_cap(N,d,l);out=[]
    kind='cross' if cross else 'same'
    for q in range(3):
        base=dict(marked(N,l,o,cat,C,q,kind))
        sp=dict(marked(N,l,o,cat,C,q,'special')) if cross else {}
        for (J,X),num in base.items():
            S=sp.get((J,X),0);assert 0<=S<=num
            s=J-q;assert s>=0
            U=marked_second_cap(X,q,cat);assert U>=0
            if not compat:
                r=N-d-rank_even_kernel(o,cat)
                if cross:
                    out.extend(((r,True,a0,a0,s,s,kap,U,num),(r,True,a0+1,a0+1,s,s,kap,U,num-S),(r,True,a0+1,a0+1,s+1,s+1,kap,U,S)))
                else:out.append((r,True,a0,a0,s,s,kap,U,2*num))
            else:
                r=N-d;low=d==N-l;ex=not low
                if r>d:
                    if not low or r-2>d:continue
                    r-=2;ex=True
                if cross:
                    out.extend(((r,ex,a0,a0+1,s,s+int(low),kap,U,num-S),(r,ex,a0,a0+1,s,s+1+int(low),kap,U,S)))
                else:out.append((r,ex,a0,a0,s,s+int(low),kap,U,num))
    return tuple(x for x in out if x[-1])

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2)
    p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int)
    p.add_argument('--threshold-factor',type=int,default=5000)
    p.add_argument('--weyr-factor',type=int,default=500)
    p.add_argument('--max-l',type=int,default=48);p.add_argument('--weyr-max-l',type=int,default=12)
    p.add_argument('--zmax',type=int,default=24)
    p.add_argument('--spectral-cap',type=int,default=20);p.add_argument('--spectral-max-n',type=int,default=35)
    p.add_argument('--double-cycles',action='store_true');p.add_argument('--all-w',action='store_true')
    p.add_argument('--output',type=Path,required=True);p.add_argument('--quiet',action='store_true')
    a=p.parse_args();out=a.output.resolve()
    from run_spectral132 import helpers
    with tempfile.TemporaryDirectory(prefix='weyr-rho33-') as tmp:
        helpers(sims,tmp)
        import joint_fast6 as joint
        import run_joint_active6 as old
        import marked_inactive117 as inactive
        from tight import census,good_symmetric,tight_radical_graph
        from exact_cross61 import marked_cross
        from paired143 import sieve_ratio
        N=2*a.n;n=a.n;g=a.g;den=good_symmetric(n)
        threshold=max(1,den//(a.threshold_factor*N));Wthreshold=max(1,den//a.weyr_factor)
        if a.double_cycles:
            tables=inactive.h_tables
            inactive.h_tables=lambda nn,ml: tables(N,ml)
        def make_joint(kap):
            spec=importlib.util.spec_from_file_location('_joint33_'+str(kap),joint.__file__)
            m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
            base=m.interval_cap
            @cache(None)
            def cap(nn,dd,rr,gg,lo,hi):
                v=base(nn,dd,rr,gg,lo,hi)
                c=2*nn-dd+gg-1
                if v and 0<=c<min(nn,a.spectral_cap+1) and nn<=a.spectral_max_n and nn<n:
                    v=min(v,spectral.signed_bound(nn,dd,gg,max(0,lo),min(hi,nn),kap))
                return v
            m.interval_cap=cap
            return m
        modules=[make_joint(k) for k in range(3)]
        @cache(None)
        def cheap(d,r,exact,lo,hi,kap):
            return old.cheap_weight(n,d,g,r,exact,lo,hi)
        @cache(None)
        def one_range(d,r,lo,hi,slo,shi,kap):
            m=(d-r)//2;j=modules[kap]
            if not 0<=r<=min(d,N-d) or (d-r)%2:return 0
            return max((min(j.interval_cap(n,d,r,g,b,b),j.one_sided(n,d,r,g,b,s))
                        for b in range(max(lo,0),min(hi,m+r)+1)
                        for s in range(max(0,b-m,slo),min(b,r,shi)+1)),default=0)
        @cache(None)
        def interval_rho(d,r,b,s,kap,U):
            m=(d-r)//2;z=b-s;j=modules[kap]
            return max((j.joint_interval_fixed(n,d,r,g,b,s,rho,kappa,int(a.all_w))
                        for rho in range(max(0,b-U),z+1)
                        for kappa in range(max(0,2*z-rho-m),min(z-rho,r-s)+1)),default=0)
        def improved(d,r,lo,hi,slo,shi,kap,U,cut):
            m=(d-r)//2;j=modules[kap];best=0
            if not 0<=r<=min(d,N-d) or (d-r)%2:return 0
            for b in range(max(0,lo),min(hi,m+r)+1):
                for s in range(max(0,b-m,slo),min(b,r,shi)+1):
                    val=min(j.interval_cap(n,d,r,g,b,b),j.one_sided(n,d,r,g,b,s))
                    if U>=0:
                        z=b-s;rho=max(0,b-U,2*z-m-(r-s))
                        if rho>z:continue
                        val=min(val,rho_graph_bound(n,b,s,g,rho))
                    if val<=best:continue
                    if val>cut:val=min(val,j.joint_coarse(n,d,r,g,b,s,0))
                    if val>max(cut,best) and b-s<=a.zmax:
                        val=min(val,interval_rho(d,r,b,s,kap,U) if U>=0 else j.joint_interval(n,d,r,g,b,s,0))
                    # When a reliable Weyr cap excludes most rho values, use
                    # the constrained exact marginal even above the old z cutoff.
                    if U>=0 and val>max(cut,best) and b-s>a.zmax and b-U>=b-s-12:
                        val=min(val,interval_rho(d,r,b,s,kap,U))
                    best=max(best,val)
            return best
        raw=marked_cross(N);B=0;results=[]
        last=N if a.last is None else a.last
        for d in range(a.first,last+1):
            start=time.monotonic();groups=defaultdict(int);items=[];refined=0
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
                    if l<=a.weyr_max_l and estimate>Wthreshold:
                        rs=weyr_records(N,l,o,cat,C,cross,d);refined+=1
                        assert sum(x[-1] for x in rs)==num*(1 if compat else 2),(N,l,o,cat,C,cross,d,'weyr count mismatch')
                    elif l>a.max_l or estimate<=threshold:
                        rs=tuple((*x[:-1],kap,-1,x[-1]) for x in coarse)
                    else:
                        oldrs=refined_records(N,l,o,cat,C,cross,d,a.max_l,a.double_cycles)
                        assert sum(x[-1] for x in oldrs)==num*(1 if compat else 2),(N,l,o,cat,C,cross,d)
                        rs=tuple((*x[:-1],-1,x[-1]) for x in oldrs)
                    for r,ex,lo,hi,slo,shi,k,U,num1 in rs:
                        if not 0<=r<=min(d,N-d):continue
                        cnt=num1*q.numerator//q.denominator
                        if cnt:groups[r,ex,lo,hi,slo,shi,k,U]+=cnt
            print('groups',d,len(groups),'weyr refined',refined,'sec',time.monotonic()-start,flush=True)
            work=sorted(((cheap(d,r,ex,lo,hi,k)*cnt,cnt,r,ex,lo,hi,slo,shi,k,U)
                         for (r,ex,lo,hi,slo,shi,k,U),cnt in groups.items()),reverse=True)
            for idx,(weighted,cnt,r,ex,lo,hi,slo,shi,k,U) in enumerate(work):
                rs=[r] if ex else list(range(max(d%2,r-2),r+1,2));v=weighted//cnt
                if U>=0 and v:v=min(v,max((range_bound(n,d,x,g,lo,hi,slo,shi,U) for x in rs),default=0))
                if cnt*v>threshold:v=min(v,max((one_range(d,x,lo,hi,slo,shi,k) for x in rs),default=0))
                if cnt*v>threshold:v=min(v,max((improved(d,x,lo,hi,slo,shi,k,U,threshold//cnt) for x in rs),default=0))
                if cnt*v>threshold and (shi-slo<r or r==0) and d>=N-18:
                    v=min(v,old.group_weight(n,d,g,r,ex,lo,hi,slo,shi))
                if cnt*v>threshold and d<N-18:
                    v=min(v,max((tight_radical_graph(n,d,x,max(0,d-min(hi,(d+x)//2)),g) for x in rs if lo<=min(hi,(d+x)//2)),default=0))
                if v:items.append((v,cnt,r,ex,lo,hi,slo,shi,k,U))
                if not a.quiet and idx%100==0:print('group',d,idx,'/',len(groups),'sec',time.monotonic()-start,flush=True)
            remaining=census(N,d,'marked');term=0
            for v,c,*_ in sorted(items,key=lambda row:row[0],reverse=True):
                used=min(remaining,c);term+=used*v;remaining-=used
                if not remaining:break
            B+=term;results.append({'rank':d,'numerator':hex(term),'weyr_refined':refined})
            print('rank',d,'ratio',term/den,'hex',hex(term),'seconds',time.monotonic()-start,'top',
                  [(r,ex,lo,hi,slo,shi,k,U,(v*c).bit_length()-den.bit_length()) for v,c,r,ex,lo,hi,slo,shi,k,U in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
            out.write_text(json.dumps({'n':n,'g':g,'first':a.first,'last':d,'weyr_factor':a.weyr_factor,'ranks':results,'numerator':hex(B),'denominator':hex(den),'ratio':B/den},indent=2))
            with open('/proc/self/status') as f:rss=next(int(s.split()[1]) for s in f if s.startswith('VmRSS:'))
            if rss>2000000:
                import joint_kernel6,section143,radical143,update143,active49,binary_run_census33,joint_rho33
                for module in (*modules,joint_kernel6,section143,radical143,update143,active49,spectral,binary_run_census33,joint_rho33):
                    for obj in tuple(vars(module).values()):
                        if hasattr(obj,'cache_clear'):obj.cache_clear()
                for f in (cheap,one_range,interval_rho,old.group_weight,old.range_lift,old.profile_lift,old.profile_bound,old.factor_core):f.cache_clear()
                gc.collect()
        print('RESULT',n,g,a.first,last,'ratio',B/den,'success',B<den,'numerator',hex(B),'denominator',hex(den),flush=True)

if __name__=='__main__':main()
