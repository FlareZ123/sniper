#!/usr/bin/env python3
"""Bounded numerical proof search; all acceptance is through cert_branch.

The generated system and exact integer Farkas checker are unchanged. Optional
shape-first splitting writes ordinary exhaustive integer branch records.
"""
import importlib.util
import json
import os
from pathlib import Path
import sys
import time
import numpy as np
from scipy.optimize import linprog as solve
import cert_branch as CB

class IPM:
    def __init__(self,mode):
        self.mode=mode;self.warm=np.zeros(0,dtype=np.int64);self.calls=0
    def __call__(self,c,A_ub,b_ub,bounds,method='highs',**kw):
        M=A_ub.tocsr();b=b_ub;m,n=M.shape;self.calls+=1
        start=time.monotonic();limit=float(os.environ.get('AGENT93_LP_ROUND_LIMIT','120'))
        active=np.zeros(m,dtype=bool)
        if self.mode=='ipm':active[:]=True
        else:
            lens=np.diff(M.indptr)
            active[(lens<=3)|(b<0)]=True
            active[self.warm[self.warm<m]]=True
        if not active.any():active[:min(m,100)]=True
        for rnd in range(1,21):
            ix=np.flatnonzero(active)
            print('A93 LP START',self.calls,rnd,'rows',len(ix),'/',m,'cols',n,flush=True)
            opts=dict(kw.pop('options',{}));opts['time_limit']=limit
            p=solve(c,A_ub=M[ix],b_ub=b[ix],bounds=bounds,method='highs-ipm',options=opts,**kw)
            print('A93 LP END',self.calls,rnd,'status',p.status,'slack',p.fun,'sec',round(time.monotonic()-start,2),flush=True)
            if not p.success:
                # A numerical limit never proves a contradiction. Try a
                # bounded alternative algorithm on the same row subset.
                p=solve(c,A_ub=M[ix],b_ub=b[ix],bounds=bounds,method='highs-ds',options=opts,**kw)
                print('A93 DS END',self.calls,rnd,'status',p.status,'slack',p.fun,'sec',round(time.monotonic()-start,2),flush=True)
                if not p.success:return p
            if p.fun>1e-10:
                y=np.zeros(m);y[ix]=p.ineqlin.marginals
                self.warm=ix[np.abs(p.ineqlin.marginals)>1e-12]
                p.ineqlin.marginals=y
                return p
            viol=M@p.x-b;viol[active]=-np.inf
            add=np.flatnonzero(viol>1e-8)
            if not len(add):
                y=np.zeros(m);y[ix]=p.ineqlin.marginals
                self.warm=ix[np.abs(p.ineqlin.marginals)>1e-12]
                p.ineqlin.marginals=y
                return p
            # Geometric growth reduces cold-start rounds on highly coupled
            # profiles. Full screening is required before accepting a point.
            batch=max(1500,min(16000,len(ix)//3))
            if len(add)>batch:add=add[np.argpartition(viol[add],-batch)[-batch:]]
            active[add]=True
            if rnd==19:active[:]=True
        raise RuntimeError('IPM row generation did not return a screened result')

def main():
    mode,script=sys.argv[1:3]
    assert mode in ('ipm','active-ipm','shape-ipm')
    r,q,e,sec=map(int,sys.argv[3:7]);journal=Path(sys.argv[7]);verify='--verify' in sys.argv[8:]
    spec=importlib.util.spec_from_file_location('agent93_adapter',script)
    mod=importlib.util.module_from_spec(spec);sys.modules[spec.name]=mod;spec.loader.exec_module(mod)
    CB.T=mod
    if not verify:
        CB.linprog=IPM(mode)
        if mode=='shape-ipm' and not journal.exists():
            selectors=[];old=mod.add_mark_rows
            def capture(*args,**kw):
                for g,a,b,x in args[-1]:
                    assert len(x)==1 and next(iter(x.values()))==1
                    selectors.append((sum(g),a,b,next(iter(x))))
                return old(*args,**kw)
            mod.add_mark_rows=capture
            root=CB.root_system(r,q,e)
            mod.add_mark_rows=old
            S,rules,G,ri,bd=root
            assert len(selectors)>=2 and len(set(x[-1]for x in selectors))==len(selectors)
            ix=[x[-1]for x in sorted(selectors,reverse=True)]
            pos={i:1 for i in ix};neg={i:-1 for i in ix}
            assert any(row==pos and b==1 for row,b in zip(S.rows,S.rhs))
            assert any(row==neg and b==-1 for row,b in zip(S.rows,S.rhs))
            key={'r':r,'q':q,'edge':e,'system_sha256':CB.digest(S,bd,G)}
            with journal.open('x') as f:
                f.write(json.dumps(key)+'\n');path=''
                for i in ix[:-1]:
                    f.write(json.dumps({'path':path,'split':['v',i,0]},separators=(',',':'))+'\n')
                    path+='0'
            CB.root_system=lambda rr,qq,ee:root if (rr,qq,ee)==(r,q,e) else (_ for _ in ()).throw(ValueError('root mismatch'))
            print('A93 SHAPE PREBRANCH',len(ix),'selectors',flush=True)
    ok=CB.run(r,q,e,sec,journal,verify)
    sys.exit(0 if ok else 2)

if __name__=='__main__':main()
