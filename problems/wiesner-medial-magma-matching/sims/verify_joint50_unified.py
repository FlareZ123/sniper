"""Exact unified coefficient certificate, Agent 50. Python standard library only."""
from fractions import Fraction as F
from pathlib import Path
import os
import gzip,json
import verify_joint50_core as core
import verify_joint16 as base
from verify_charge_capped50 import check_test,TS
HERE=Path(__file__).parent

def verify():
    data=json.load(gzip.open(HERE/'joint50_unified_data.json.gz','rt'))
    # Optional override enables an exact reverse-branch audit at a stricter target.
    target_override = os.environ.get("SNIPER_JOINT50_TARGET")
    d = F(*map(int, target_override.split("/"))) if target_override else F(*data["target"]);core.D=d
    assert F(141,20)<d<=F(71,10)
    assert base.TS==TS
    old=[(*x,F(0),F(10),F(10)) for x in base.make_rows(json.load(open(HERE/'joint16_tests.json')))]
    olddata=json.load(open(HERE/'joint16_anchors.json'))
    assert len(old)==29
    rows=old.copy();cnt=0
    for t in data['tests']:
        if 'vbound' in t:
            assert F(*t['dmax'])*(1-F(*t['vbound']))**2<=1
        row,c=check_test(t);rows.append(row);cnt+=c
    olda=core.prepare(old,olddata);newa=core.prepare(rows,data)
    Y=F(23,10);z=1-Y+Y**3/d
    assert 2<d<8 and -1+8/d>0 and -1+12/d>0
    assert Y*Y/d*z*z+2/Y>1 and 2*Y/d*z*z+2*Y*Y/d*z*(-1+3*Y*Y/d)-2/(Y*Y)>0
    e=F(2);margin=None;count=0
    for branch,al,br,yi,src in data['boxes']:
        assert branch=='unified' and src in ('old','new')
        a,b,y=F(al),F(br),F(yi);assert a==e and a<b
        low=core.positive_lower(a);assert low>0
        anchor=(olda if src=='old' else newa)[y]
        U=core.upper_charge(b,anchor,low*low,1536);gap=low-U
        assert gap>0,(a,b,y,gap)
        e=b;count+=1;margin=min(margin,gap) if margin is not None else gap
    assert e==Y
    print('PASS unified coefficient',d,'new exact endpoint comparisons',cnt,'intervals',count,'margin >=',(margin*10**9).__floor__(),'/ 1e9',flush=True)
if __name__=='__main__':verify()
