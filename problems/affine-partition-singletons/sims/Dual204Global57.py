#!/usr/bin/env python3
"""Exact replay of universal projective-plane inequalities, and capped leftovers.
Uses NumPy int64 only; the fixed certificates are verified, not trusted as LP outcomes.
Pass the JSON certificate file as sole argument. The final signed transform uses
Blokhuis and the affine blocking bound; see the accompanying proof.
"""
from Dual204Excess57 import *

def global_features(H):
    B=features(H); B[:,0]=307; B[:,1:10]*=18
    return B

def verify(path):
    data=candidates(10,12); assert len(data)==308721
    X=all_columns(); C=features(X)
    H=np.array([h+[F] for h,F,E in data],np.int64)
    B=global_features(H); covered=np.zeros(len(H),bool)
    d=json.load(open(path)); assert len(d['global'])==17
    for y in d['global']:
        assert len(y)==55 and all(type(v) is int for v in y)
        assert sum(abs(v) for v in y)*307**2<2**62
        v=np.array(y,np.int64); assert min(C@v)>=0
        covered|=B@v<0
    assert covered.sum()==308658
    remaining={tuple(H[i]):data[i] for i in np.flatnonzero(~covered)}
    total=0
    for z,y,k,s in d['local']:
        h,F,E=z; key=tuple(h+[F]); assert list(remaining.pop(key))==z
        A,b=instance(X,z); assert len(A)==k and check(A,b,y)==s; total+=k
    assert len(d['local'])==49 and total==54309
    assert len(remaining)==14
    for key in remaining:
        assert sum(key[3:7])==0 and key[7]+key[8]==37 and key[7]<=5
        assert sum(i*a for i,a in enumerate(key,1))==386
        # g weights 2,4,6,-1,1; line sum >=7 by congruence and >=-5.
        G=2*386-17*37; R=7; U=(18*G-307*R)//17
        assert G==143 and U==25 and (G-18*R)//17==1
        h=key[7]
        if h: assert U+h-1<33 # affine blocking bound
        else: assert U<27 and 7<18 # Blokhuis: no full dual line
    print('PASS: 17 universal integer certificates, 49 capped certificates, 14 signed-cover contradictions',flush=True)

if __name__=='__main__':verify(sys.argv[1])
