#!/usr/bin/env python3
"""Check all base-case and rectangle witness placements by exact set equality."""
from pathlib import Path
import json
from reptile import canon,orientations
S={3:canon(((0,0),(0,1),(1,0))),4:canon(((0,0),(0,1),(0,2),(1,0))),5:canon(((0,0),(0,1),(0,2),(1,0),(1,1)))}
RECT=tuple((x,y) for x in range(2) for y in range(5))
def dec(s,p):
    i,a,b=p
    return {(x+a,y+b) for x,y in orientations(s)[i]}
def target(s,k):
    return {(k*x+i,k*y+j) for x,y in s for i in range(k) for j in range(k)}
def rec(w,h):
    return {(x,y) for x in range(w) for y in range(h)}
def verify(data):
    required={"3":{"2","3","5","7","2x3"},"4":{"2","3","5","7","2x4","3x8"},"5":{"2","3","5","2x5","10x7","m7","m11","m13"}}
    assert set(data)==set(required)
    for n,ds in data.items():
        assert set(ds)==required[n]
        s=S[int(n)]
        for key,ws in ds.items():
            if 'x' in key: T=rec(*map(int,key.split('x')));shapes=[s]*len(ws)
            elif key.startswith('m'):
                assert n=="5"
                T=target(s,int(key[1:]));shapes=[s]+[RECT]*(len(ws)-1)
            else:T=target(s,int(key));shapes=[s]*len(ws)
            U=set()
            for sh,p in zip(shapes,ws):
                assert 0<=p[0]<len(orientations(sh))
                cells=dec(sh,p);assert not U&cells;U|=cells
            assert U==T,(n,key)
            print(n,key,"PASS",len(T),len(ws))
    return True
if __name__=="__main__":
    assert verify(json.loads(Path(__file__).with_name("certificates.json").read_text()))
