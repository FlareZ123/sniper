"""Exact layer transfer to groups with at most one nonzero involution.
Requires the pinned Renneson source specified in the workflow.
Regenerated LP duals are suggestions only: exact rational replay decides."""
import importlib.util
import json
import sys
from fractions import Fraction as F
from math import comb
from pathlib import Path
p=Path(sys.argv[1])
s=importlib.util.spec_from_file_location("layers",p/"checks/layers.py")
m=importlib.util.module_from_spec(s)
s.loader.exec_module(m)
duals=json.loads((p/"checks/layers.json").read_text())
out={}
failed=[]
def replay(n,table,dual,rho):
    from collections import Counter
    c=Counter(); rhs=F(0); prev=-1
    for i,y in dual:
        assert type(i) is int and prev<i<len(table.rows)
        prev=i
        row,b,eq=table.rows[i]
        assert type(y) is int and y and (eq or y>=0)
        rhs+=y*b
        for v,a in row.items(): c[v]+=y*a
    return (min(0,c.pop("rho",0))*rho+sum(min(0,a) for a in c.values())-rhs)/m.SCALE
for n in range(6,100):
    table=m.instance(n)
    row,b,eq=table.rows[2]
    d=comb(n,2)
    assert row and b==1 and not eq
    assert all(k[0]=="p" and k[1]==2 and v==d for k,v in row.items())
    table.rows[2]=(row,n//2,eq)
    idx=[i for i,(r,b,e) in enumerate(table.rows) if not e and b==F(2,d)
        and r.get(("p",0,1))==-1 and r.get(("p",1,1))==-1
        and any(k[:3]==("x",0,1) and v==32 for k,v in r.items())]
    assert len(idx)==1,(n,idx)
    i=idx[0]
    row,b,eq=table.rows[i]
    row=row.copy()
    row[("p",2,-2)]-=2
    row[("p",2,0)]-=2
    table.rows[i]=(row,0,eq)
    # A noncyclic group with cyclic Sylow 2 has order divisible by an odd square.
    # Below 128,256 the last such orders are 126,252.
    rho=F({7:126,8:252}.get(n,2**n-1),2**n)
    raw=duals[str(n)]
    margin=replay(n,table,raw,rho)
    mode="original"
    if margin<=0:
        try:
            raw=m.generate(table)
            margin=replay(n,table,raw,rho)
            mode="regenerated"
        except Exception as exc:
            print("GENERATION FAILURE",n,repr(exc),flush=True)
    print(n,mode,str(margin),flush=True)
    out[str(n)]={"mode":mode,"rho":str(rho),"margin":str(margin),"dual":raw}
    if margin<=0: failed.append(n)
    Path("sylow-layer-certificates.json").write_text(json.dumps(out,indent=2))
print("FAILED",failed,flush=True)
assert not failed
