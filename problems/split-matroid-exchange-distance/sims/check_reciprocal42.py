#!/usr/bin/env python3
"""Independent set replay of bad/dirty reciprocal external obstructions."""
import check_bigood42 as core
from check_bigood42 import A,B,C,G,H,J,D,E,F,T,S,U,V,FZ,owner,pair_choices,pair_ok,sync

CASE=None

def admissible(r,wx,wy):
    if any({A,B}|(r.s_owner-{S})<=line for line,_ in wx.lines): return False
    if not pair_ok(wx,r.x,{D,E}) or not pair_ok(wx,r.x,{A,F,T}) or not pair_ok(wy,r.y,{A,B}): return False
    for q in pair_choices(r.x[1]):
        u,v=sorted(q);yu,yv=owner(r.y,u),owner(r.y,v)
        if yu==yv or yu==r.y[1] or yv==r.y[1]:continue
        w=next(iter(r.x[1]-q));yw=owner(r.y,w)
        for z in (F,T):
            # External reciprocal arc: the reverse center pair contains a and z.
            p={A,z}
            forbid={G,H}|q
            if q!={G,H}:forbid|=r.x[1]
            x,y=wx.copy(),wy.copy()
            if not y.add(p|(yu-{u})|(yv-{v}),forbid) or not sync(x,y):continue
            if CASE=='bad':
                # Clean bad reverse source: intersection z belongs to P_Y(w).
                if not y.add((yw-{w})|{z},{w}):continue
            else:
                # Dirty reverse source: third demand w has a distinct paired donor.
                if yw in (yu,yv,r.y[1]):continue
                if not y.add(p|(yw-{w}),{w}):continue
            if sync(x,y) and pair_ok(x,r.x,{D,E}) and pair_ok(x,r.x,{A,F,T}) and pair_ok(y,r.y,{A,B}) and pair_ok(y,r.y,q):return True
    return False

if __name__=='__main__':
    core.admissible=admissible
    expected={
        'bad':[(166,25,473,2804,2779,909,11),(166,24,474,2964,2940,993,11),(652,175,1781,36953,36778,12535,11)],
        'dirty':[(166,12,486,855,843,222,10),(166,12,486,1272,1260,404,11),(652,147,1809,16807,16660,5513,11)],
    }
    for CASE in ('bad','dirty'):
        print('Reciprocal external case:',CASE)
        for kind in range(3):
            assert core.Replay(f'{CASE}42-{kind}-0-1000000.cert').all(kind)==expected[CASE][kind]
