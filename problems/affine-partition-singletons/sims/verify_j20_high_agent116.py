#!/usr/bin/env python3
"""Exact incremental high-excess screen J<=20, using A142's J18 input.
The remaining e=10 profiles have S=0 at J=20; their elimination is
geometric, proved in the accompanying manuscript, not asserted by LP.
"""
import json
from pathlib import Path
import numpy as np
from Dual204Excess57 import histograms, point_ok, star_ok, all_columns, features
from verify_j18_high_agent142 import payload, check_vectors, filter_vectors, modular_excluded

HERE=Path(__file__).resolve().parent

def candidates(e):
    total=point=0
    out=[]
    for h,F,E in histograms(e,20):
        total+=1
        if not point_ok(h,F,E,e,20) or point_ok(h,F,E,e,18):
            continue
        point+=1
        if star_ok(h,F,E,e):
            out.append(h+(F,))
    return (total,point,len(out)),np.array(out,np.int64).reshape(-1,9)

def main():
    old=json.loads((HERE/'dual204_global10_cert57.json').read_text())['global']
    old+=payload('dual204_j14_cuts104.json.gz.b64','2856bfe8e6366811e530dd5be41d3f49e6572c62eeadfdf73f5c7fe2f5343a8f')['global']
    old+=payload('dual204_j16_cuts104.json.gz.b64','59f3ca6bf832a8a538f562eab537423db2d0afe6c0e046dfdcc97f343966ffc7')['global']
    old+=payload('dual204_j18_cuts142.json.gz.b64','a914eb27e259f91e93a5ea265973800ed79f838c4a0cc52f533a5eee884cfe1e')['global']
    assert len(old)==291
    check_vectors(features(all_columns()),old)
    expected={
        14:(2,0,0,0,0),
        13:(1146,75,0,0,0),
        12:(42199,14234,5471,4855,2),
        11:(495305,207762,181442,75272,0),
        10:(3231314,1148908,1141660,146933,23819),
    }
    for e in range(14,9,-1):
        n,H=candidates(e)
        if len(H):
            mask=modular_excluded(H)
            mod=int(mask.sum())
            H=filter_vectors(H[~mask],old)
        else:
            mod=0
        actual=n+(mod,len(H))
        assert actual==expected[e],(e,actual,expected[e])
        if e==12:
            assert H.tolist()==[[10,16,0,0,0,0,0,0,42],[13,13,1,0,0,0,0,0,42]]
            g=2*np.arange(1,10,dtype=np.int64)%17
            for h in H:
                G=int(g@h);assert G==126
                c=(G-18*7)//17;assert c==0
                D=int((g*(g-1))@h)-7*6
                assert D==170
            # Nonnegative line weights have total U=7 and ordered
            # collisions D=10. Each occupied line has an exclusive
            # point, so weights must be in {1,2,4,6}. No partition.
            assert not any(a+2*b+4*c+6*d==7 and 2*b+12*c+30*d==10
                           for a in range(8) for b in range(4)
                           for c in range(2) for d in range(2))
        elif e==10:
            energy=H@np.array([i*(9-i) for i in range(1,10)],np.int64)
            assert np.all(energy==576) # E9=236+17*20; J<=20 forces S=0,J=20
        else:
            assert not len(H)
        print('PASS e',e,'all/point/star/modular/final',actual,flush=True)
    print('J20 HIGH-EXCESS EXACT SCREEN PASS; analytic S=0 terminal separate',flush=True)

if __name__=='__main__':main()
