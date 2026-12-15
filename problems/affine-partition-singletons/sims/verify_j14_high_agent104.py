#!/usr/bin/env python3
"""Incremental J14 high-excess exact replay. No floating-point LP.
Uses A57's pinned enumeration and previously established J12 histograms.
The 19 residuals are excluded by the signed-cover argument in A104's note.
"""
from pathlib import Path
import base64,gzip,hashlib,json
import numpy as np
from Dual204Excess57 import histograms,point_ok,star_ok,all_columns,features
HERE=Path(__file__).resolve().parent

def global_features(H):
    B=features(H); B[:,0]=307; B[:,1:10]*=18
    return B

def new_candidates(e):
    total=point=0; out=[]
    for h,F,E in histograms(e,14):
        total+=1
        if not point_ok(h,F,E,e,14) or point_ok(h,F,E,e,12): continue
        point+=1
        if star_ok(h,F,E,e):out.append(h+(F,))
    print('increment',e,total,point,len(out),flush=True)
    return (total,point,len(out)),np.array(out,dtype=np.int64).reshape(-1,9)

def verify_vectors(C,Y):
    assert all(len(y)==55 and all(type(v) is int for v in y) and
               sum(abs(v) for v in y)*307**2<2**62 for y in Y)
    y=np.array(Y,np.int64).reshape(-1,55)
    for k in range(0,len(y),8):
        assert np.min(C@y[k:k+8].T)>=0
    return y

def signed(H):
    g=np.arange(1,10,dtype=np.int64)*2-17*(np.arange(1,10)>=8)
    G=int(g@H); assert (18*G-2149)%17==0
    U=(18*G-2149)//17
    c=(G-126)//17; assert G-126==17*c
    d=int(((g+c)*(g+c-1))@H)+(307-int(sum(H)))*c*(c-1)
    assert (d-U*(U-1))%17==0
    return G,U,c,(d-U*(U-1))//17

def main():
    raw=gzip.decompress(base64.b64decode((HERE/'dual204_j14_cuts104.json.gz.b64').read_text()))
    assert hashlib.sha256(raw).hexdigest()=='2856bfe8e6366811e530dd5be41d3f49e6572c62eeadfdf73f5c7fe2f5343a8f'
    cert=json.loads(raw);old=json.loads((HERE/'dual204_global10_cert57.json').read_text())['global']
    assert len(old)==17 and len(cert['global'])==51 and len(cert['local'])==47
    X=all_columns();C=features(X)
    assert len(C)==275695
    Y=verify_vectors(C,old); Ynew=verify_vectors(C,cert['global'])
    expected={13:(12,0,0),12:(3358,329,0),11:(84110,28538,15659),10:(826928,329319,302729)}
    for e in (13,12,11,10):
        counts,H=new_candidates(e);assert counts==expected[e]
        B=global_features(H);H=H[np.all(B@Y.T>=0,axis=1)]
        assert len(H)=={13:0,12:0,11:4,10:2729}[e]
        print('after old universal cuts',e,len(H),flush=True)
        if e>=12:continue
        if e==11:
            assert H.tolist()==[[22,11,0,0,0,0,0,1,39],[25,8,1,0,0,0,0,1,39],
                                [37,3,0,0,0,0,0,0,40],[40,0,1,0,0,0,0,0,40]]
            for h in H:
                assert sum(h[-2:])==40 and h[7]<=1 and not any(h[3:7])
                assert signed(h)[:3]==(126,7,0)
                if h[7]==0:assert signed(h)[3]==4
            continue
        H=H[np.all(global_features(H)@Ynew.T>=0,axis=1)]
        assert len(H)==62
        local={tuple(h):y for h,y in cert['local']}
        assert len(local)==47 and set(local)<=set(map(tuple,H))
        remaining=[]
        for h in H:
            key=tuple(h)
            if key not in local:remaining.append(h.tolist());continue
            y=local[key]; assert len(y)==55 and all(type(v) is int for v in y)
            assert sum(abs(v) for v in y)*307**2<2**62
            A=C[np.all(X<=h,axis=1)];v=np.array(y,np.int64)
            assert not len(A) or np.min(A@v)>=0
            assert global_features(h[None,:])[0]@v<0
        assert remaining==cert['remaining'] and len(remaining)==15
        kinds={}
        for h in map(np.array,remaining):
            k=int(sum(h[-2:]));kinds[k]=kinds.get(k,0)+1
            if k==36:
                assert h.tolist()==[1,8,17,0,0,0,0,6,30] and signed(h)==(160,43,2,4)
            elif k==37:
                assert not any(h[4:7]) and h[7]<=11 and signed(h)[:3]==(143,25,1)
            elif k==38:
                assert h[7]==10 and not any(h[3:7]) and signed(h)==(126,7,0,14)
            else:raise AssertionError(k)
        assert kinds=={36:1,37:12,38:2}
        print('new universal + local cuts: 2729 -> 62 -> 15',kinds,flush=True)
    print('EXACT PASS: 19 analytic residuals, no LP used')

if __name__=='__main__':main()
