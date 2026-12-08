#!/usr/bin/env python3
"""Convert the already-completed quartic census's 24 finalists to exact relations."""
from certify_full_degree53 import columns,elimination,normalized,enc
import sys,json

def certs(path):
    out=[]
    for ln in open(path):
        if not ln.startswith('FINALIST '):continue
        row=list(map(int,ln.split()[1:]));assert len(row)==17
        job,p0,p1,p2,om,r,x5,y5,fail,*flat=row
        x=flat[::2]+[x5];y=flat[1::2]+[y5]
        for u in normalized(5):
            if not u[-1]:continue
            p,I,A=columns(r,x,y,u);rank,rel=elimination(A)
            if rank<8:
                v=[0]*5;w=[0]*5
                for k,i in enumerate(I):v[i]=rel[k];w[i]=rel[4+k]
                out.append([job,r,x,y,enc(u),enc(v),enc(w),p]);break
        else:raise AssertionError(('positive',job))
    assert len(out)==len({row[0] for row in out})==24
    return out
if __name__=='__main__':print(json.dumps(certs(sys.argv[1]),separators=(',',':')))
