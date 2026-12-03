#!/usr/bin/env python3
"""Optional certificate generator. Requires scipy. Exact verifier does not."""
import json,sys,math,gzip,base64
from fractions import Fraction
from scipy.optimize import linprog
import numpy as np
from right_regular_band_q4_verify_agent1 import valid,canonical,system,verify

def cert(rows):
    A=np.array([r[0] for r in rows],dtype=float);b=np.array([r[1] for r in rows],dtype=float)
    res=linprog(np.ones(len(rows)),A_eq=np.vstack([A.T,b]),b_eq=np.r_[np.zeros(A.shape[1]),-1],bounds=(0,None),method='highs')
    if not res.success:raise RuntimeError(('dual failed',res.message))
    q=[Fraction(float(x)).limit_denominator(1000000) for x in res.x]
    den=math.lcm(*(x.denominator for x in q));v=[int(x*den) for x in q]
    g=math.gcd(*v);v=[x//g for x in v]
    if not (all(x>=0 for x in v) and all(sum(x*r[0][j] for x,r in zip(v,rows))==0 for j in range(len(rows[0][0]))) and sum(x*r[1] for x,r in zip(v,rows))<0):
        raise RuntimeError('rational reconstruction failed')
    return [[i,x] for i,x in enumerate(v) if x]

def solve(F):
    base,pairs,disj=system(F)
    def visit(rows,used):
        A=np.array([r[0] for r in rows],float);b=np.array([r[1] for r in rows],float)
        res=linprog(np.zeros(len(F)),A_ub=A,b_ub=b,bounds=(None,None),method='highs')
        if res.status==2:return ['c',cert(rows)]
        if not res.success:raise RuntimeError(('LP failure',res.message))
        x=res.x;viol=[]
        for i,(l,r) in enumerate(disj):
            if i in used:continue
            v=min(np.dot(l[0],x)-l[1],np.dot(r[0],x)-r[1])
            if v>1e-7:viol.append((v,i))
        if not viol:raise RuntimeError(('POSSIBLE',F,x,used))
        _,i=max(viol)
        return ['b',i,visit(rows+[disj[i][0]],used|{i}),visit(rows+[disj[i][1]],used|{i})]
    return visit(base,set())

if __name__=='__main__':
    out=[]
    for mask in range(1<<15,1<<16):
        F=tuple(x for x in range(16) if mask&(1<<x))
        if valid(F) and canonical(F)==mask:out.append([list(F),solve(F)])
    verify(out)
    raw=json.dumps(out,separators=(',',':')).encode()
    dst=sys.argv[1] if len(sys.argv)>1 else 'right_regular_band_q4_regenerated.json.gz.b64'
    with open(dst,'w') as f:f.write(base64.b64encode(gzip.compress(raw,mtime=0)).decode()+'\n')
