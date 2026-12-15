#!/usr/bin/env python3
"""A49: joint-witness descent with the inherited signed spectral cap.

The quotient lemma preserves nullity(h+xi*Omega) minus ambient codimension.
Every invocation of the spectral bound is therefore valid even after witness
quotients.  Skipping it keeps the original certified A6 bound.
"""
import argparse, sys, tempfile
from pathlib import Path
from functools import lru_cache as cache

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2)
    p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int)
    p.add_argument('--threshold-factor',type=int,default=5000)
    p.add_argument('--max-l',type=int,default=48)
    p.add_argument('--zmax',type=int,default=24)
    p.add_argument('--spectral-cap',type=int,default=20)
    p.add_argument('--spectral-max-n',type=int,default=35)
    p.add_argument('--direct',action='store_true')
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--quiet',action='store_true')
    a=p.parse_args()
    sims=Path(__file__).resolve().parent.parent
    sys.path.insert(0,str(sims/'agent132'))
    from run_spectral132 import helpers
    import spectral132 as spectral
    out=a.output.resolve()
    with tempfile.TemporaryDirectory(prefix='joint-spectral49-') as tmp:
        helpers(sims,tmp)
        import joint_fast6 as joint
        import run_joint_active6 as runner
        old_interval=joint.interval_cap
        old_cheap=runner.cheap_weight
        @cache(None)
        def joint_spectral_cap(n,d,r,g,lo,hi):
            v=old_interval(n,d,r,g,lo,hi)
            c=2*n-d+g-1
            if (v and 0<=c<min(n,a.spectral_cap+1) and
                n<=a.spectral_max_n and n<a.n):
                v=min(v,spectral.signed_bound(n,d,g,max(0,lo),min(hi,n)))
            return v
        joint.interval_cap=joint_spectral_cap
        runner.interval_cap=joint_spectral_cap
        # The imported joint functions resolve interval_cap in their own module,
        # not in this runner. Thus all three witness refinements use the lemma.
        # Direct spectral cap is optional; the default focuses on smaller quotients.
        if a.direct:
            @cache(None)
            def cheap(n,d,g,r,exact,lo,hi):
                v=old_cheap(n,d,g,r,exact,lo,hi)
                c=2*n-d+g-1
                if v and 0<=c<min(n,a.spectral_cap+1):
                    v=min(v,spectral.signed_bound(n,d,g,lo,hi))
                return v
            runner.cheap_weight=cheap
        runner.bound(a.n,a.g,a.first,a.last,a.max_l,a.threshold_factor,
                     not a.quiet,0,a.zmax,str(out))
        print('JOINT_SPECTRAL_CACHE',joint_spectral_cap.cache_info(),spectral.signed_bound.cache_info(),flush=True)
if __name__=='__main__':main()
