#!/usr/bin/env python3
"""Compact branch skeleton: regenerate dual proposals, check every one exactly."""
from gridpoly14 import *
import zlib,base64,json,sys
from pathlib import Path

def compact(src,dst):
    out=[]
    for ln in open(src):
        r=json.loads(ln)
        if r[0] in ('dual','phase'):r=['check']
        elif r[0]=='tight':r=['tight',[[j,s,v] for j,s,v,ws in r[1]]]
        else:assert r[0]!='unresolved'
        out.append(r)
    raw=json.dumps(out,separators=(',',':')).encode();Path(dst).write_text(base64.b64encode(zlib.compress(raw,9)).decode()+'\n');print('COMPACT',len(out),len(raw),Path(dst).stat().st_size)

def regenerate_tight(md,rec):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import vstack,csr_matrix
    A,B,bounds=md.arrays();row=tuple((i,v) for i,v in enumerate(md.c) if v)
    A=vstack((A,csr_matrix(np.array(md.c,float).reshape(1,-1))));B=np.r_[B,float(md.limit)]
    md.rows.append((row,md.limit));out=[]
    for j,s,v in rec[1]:
        i=0 if j==-1 else md.si[j];c=[F(0)]*len(md.bounds);c[i]=F(1 if s==0 else -1);target=F(v) if s==0 else -F(v);got=None
        for method,opts in [('highs',{}),('highs-ds',{'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9}),('highs-ipm',{'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})]:
            r=linprog(np.array(c,float),A_ub=A,b_ub=B,bounds=bounds,method=method,options=opts)
            if not r.success:continue
            for Q0 in (10**10,10**13):
                ws=weights(r,Q0);q=md.dual(ws,c)
                if q>=target:got=ws;break
            if got is not None:break
        assert got is not None,(j,s,v)
        out.append([j,s,v,[[i,str(q)] for i,q in got]])
    md.rows.pop();return ['tight',out]

def replay(part,parts,m,src,dst):
    check_assumptions();records=json.loads(zlib.decompress(base64.b64decode(Path(src).read_text())));stack=[root2(part,parts,m)]
    with open(dst,'w') as f:
        for r in records:
            node=stack.pop();md=PolyModel(node[0],node[1],node[2],node[3],node[4])
            if r[0]=='check':
                R,r=md.solve();assert r is not None and r[0] in ('dual','phase')
            elif r[0]=='tight':r=regenerate_tight(md,r);verify_tight(md,r)
            if r[0] not in ('dual','phase','empty','empty-orbit'):stack.extend(reversed(list(children(node,r))))
            f.write(json.dumps(r,separators=(',',':'))+'\n')
    assert not stack;verify2(part,parts,m,dst)
if __name__=='__main__':
    if sys.argv[1]=='compact':compact(sys.argv[2],sys.argv[3])
    else:replay(int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5],sys.argv[6])
