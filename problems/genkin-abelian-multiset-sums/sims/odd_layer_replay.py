"""Agent26: exact replay of Renneson layer certificates with odd-group bounds.
External source must be checked out at e6ccf3cfecc7f4f59521d5d495be477a24771944.
No solver output is accepted without rational replay."""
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
for n in range(9,100):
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
    table.rows[i]=(row,0,eq)
    raw=duals[str(n)]
    margin=m.replay(n,table,raw)
    mode="original"
    if margin<=0:
        try:
            raw=m.generate(table)
            margin=m.replay(n,table,raw)
            mode="regenerated"
        except Exception as exc:
            print("GENERATION FAILURE",n,repr(exc),flush=True)
    print(n,mode,str(margin),flush=True)
    out[str(n)]={"mode":mode,"margin":str(margin),"dual":raw}
    if margin<=0: failed.append(n)
Path("odd-layer-certificates.json").write_text(json.dumps(out,indent=2))
print("FAILED",failed,flush=True)
assert not failed
