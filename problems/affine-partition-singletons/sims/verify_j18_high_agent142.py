#!/usr/bin/env python3
"""Exact incremental mass204 J<=18 high-excess exclusion.
Numerical LP proposed fixed integer cuts; replay requires only NumPy.
Analytic terminal reductions are proved in the accompanying manuscript.
"""
from Dual204Excess57 import histograms,point_ok,star_ok,all_columns,features
from pathlib import Path
from functools import lru_cache
from math import comb
import base64,gzip,hashlib,json
import numpy as np
HERE=Path(__file__).resolve().parent

def payload(name,sha):
    raw=gzip.decompress(base64.b64decode((HERE/name).read_text()))
    assert hashlib.sha256(raw).hexdigest()==sha
    return json.loads(raw)

def global_features(H):
    B=features(H);B[:,0]=307;B[:,1:10]*=18
    return B

def check_vectors(C,Y):
    for y in Y:
        assert len(y)==55 and all(type(v) is int for v in y) and sum(abs(v) for v in y)*307**2<2**62
        assert not len(C) or int(np.min(C@np.array(y,np.int64)))>=0

def filter_vectors(H,Y):
    B=global_features(H)
    for y in Y:
        keep=B@np.array(y,np.int64)>=0;H=H[keep];B=B[keep]
    return H

def new_candidates(e):
    total=point=0;out=[]
    for h,F,E in histograms(e,18):
        total+=1
        if not point_ok(h,F,E,e,18) or point_ok(h,F,E,e,16):continue
        point+=1
        if star_ok(h,F,E,e):out.append(h+(F,))
    return (total,point,len(out)),np.array(out,np.int64).reshape(-1,9)

def modular_excluded(H):
    # g_i=(a*i mod17), r=12*a mod17, u(L)=(g(L)-r)/17>=0,
    # line masses of dual u are g+c, total18c+r. New discriminant lemma.
    a=np.arange(1,17,dtype=np.int64);g=(a[:,None]*np.arange(1,10))%17;r=12*a%17
    G=H@g.T;assert np.all((G-18*r)%17==0);c=(G-18*r)//17
    return ((c>=1)&(c+r<=16)&(r<=8)).any(axis=1)|((c<0).any(axis=1)&(H.sum(axis=1)<307))

def signed(H,threshold):
    g=np.arange(1,10,dtype=np.int64)*2-17*(np.arange(1,10)>=threshold)
    G=int(g@H);assert (G-126)%17==0;c=(G-126)//17;U=18*c+7
    d=int(((g+c)*(g+c-1))@H)+(307-int(sum(H)))*c*(c-1)-U*(U-1)
    assert d%17==0
    return U,c,d//17

def min_pairs(n,d):
    if n==0:return 0 if d==0 else 10**9
    q,r=divmod(d,n);return n*comb(q,2)+r*q

@lru_cache(None)
def possible_m(A,B,c,D):
    # All negative lines have weight -1, shown analytically; their g-sum -10.
    # Exact relaxation on incidences and pairs of the A weight-seven and B
    # weight-eight points. No coordinates and no solver.
    vals=[(a,b,comb(a,2),a*b,comb(b,2)) for a in range(A+1) for b in range(B+1) if 3*a+b>=10 and a+b<=18]
    needA=A*max(0,3-c);needB=B*max(0,1-c);out=[]
    for m in range(D//2+1):
        if m<max(0,3-c) and A:continue
        if m<max(0,1-c) and B:continue
        lim=(comb(A,2),A*B,comb(B,2));P=comb(m,2);states={(0,0,0,0,0)}
        for i in range(m):
            left=m-i-1;S=set()
            for x in states:
                for y in vals:
                    z=tuple(a+b for a,b in zip(x,y));a,b=z[:2]
                    if any(z[j+2]>lim[j] for j in range(3)):continue
                    if a+left*A<needA or b+left*B<needB:continue
                    if min_pairs(A,max(a,needA))+min_pairs(B,max(b,needB))>P:continue
                    S.add(z)
            states=S
            if not states:break
        if any(z[0]>=needA and z[1]>=needB for z in states):out.append(m)
    return tuple(out)

def terminal(H):
    from collections import Counter
    counts=Counter()
    for h in H:
        A,B,F=map(int,h[6:]);K8=B+F;K7=A+K8
        assert h[5]==0
        if A==0:
            assert h[4]==0;U,c,D=signed(h,8);assert (U,c)==(18*(38-K8)+7,38-K8)
            if K8==36:
                assert 9<=B<=12 and D>=0;counts['8/36']+=1
                # If no negative line, pair B deficits into R<=6 repair copies.
                R=(B+1)//2;assert 3<=R<=6
                assert min((R-d)*(9-R+d) for d in range(R-2))>B
            elif K8==37:
                assert 10<=B<=16 and (B<=15 or D>0);counts['8/37']+=1
            elif K8==38:
                assert 13<=B<=18 and D>=2 and (D-2)//2>B-10;counts['8/38']+=1
            else:raise AssertionError(h)
            continue
        U,c,D=signed(h,7);assert (U,c)==(18*(38-K7)+7,38-K7)
        assert 3*A+B<=28
        # Any weight -2 needs >=27 negative g; if it exists all other negative
        # lines meet it in at most one negative point (weight <=3), so none.
        # Then v7=c-3=-3 for the only possible c=0 case, impossible.
        assert 3*A+B<27 or c==0
        M=possible_m(A,B,c,D)
        if not M:counts['7/empty']+=1;continue
        if K7==36:
            assert M==(1,) and A<=4 and h[4]==0
            bmax=B-max(0,10-3*A);assert 0<=bmax<=4
            for b in range(bmax+1):
                R=2+(b+1)//2;Q=2*A+b;L=min((R-d)*(8-R+d) for d in range(R-1))
                assert L>Q or (A,b,R,Q,L)==(4,4,4,12,12)
            counts['7/36']+=1
        elif K7==37:
            assert (A,B,D,M)==(6,4,24,(4,));counts['7/37']+=1
        elif K7==38:
            assert (A,B,D,M)==(8,4,38,(8,));counts['7/38']+=1
        else:raise AssertionError(h)
    assert counts=={'8/36':20,'8/37':40,'8/38':5,'7/empty':42,'7/36':22,'7/37':4,'7/38':1},counts
    print('terminal cases',dict(counts),flush=True)

def main():
    old=json.loads((HERE/'dual204_global10_cert57.json').read_text())['global']
    old+=payload('dual204_j14_cuts104.json.gz.b64','2856bfe8e6366811e530dd5be41d3f49e6572c62eeadfdf73f5c7fe2f5343a8f')['global']
    old+=payload('dual204_j16_cuts104.json.gz.b64','59f3ca6bf832a8a538f562eab537423db2d0afe6c0e046dfdcc97f343966ffc7')['global']
    new=payload('dual204_j18_cuts142.json.gz.b64','a914eb27e259f91e93a5ea265973800ed79f838c4a0cc52f533a5eee884cfe1e')
    assert len(old)==191 and len(new['global'])==100 and len(new['local'])==1
    X=all_columns();C=features(X);check_vectors(C,old+new['global'])
    expected={13:(334,6,0,0),12:(19692,5102,957,0),11:(286041,118224,94474,6),10:(2106051,787848,771661,7856)}
    for e in (13,12,11,10):
        N,H=new_candidates(e);H=filter_vectors(H,old);assert N+(len(H),)==expected[e]
        if e>=12:assert not len(H);print('e',e,'PASS',expected[e],flush=True);continue
        mask=modular_excluded(H);print('e',e,'old residual',len(H),'modular',int(mask.sum()),flush=True);H=H[~mask]
        if e==11:assert not len(H);continue
        assert len(H)==4809
        H=filter_vectors(H,new['global']);assert len(H)==135
        for h,y in new['local']:
            z=np.array(h,np.int64);A=C[np.all(X<=z,axis=1)];check_vectors(A,[y]);assert global_features(z.reshape(1,-1))[0]@np.array(y,np.int64)<0
            keep=np.any(H!=z,axis=1);assert keep.sum()==len(H)-1;H=H[keep]
        assert sorted(map(tuple,H.tolist()))==sorted(map(tuple,new['remaining']))
        terminal(H)
    print('J18 HIGH-EXCESS EXACT PASS',flush=True)
if __name__=='__main__':main()
