"""Exact rational feasibility and signed-cycle witnesses on the 14-price m405 masks."""
import base64, hashlib, struct, zlib
from pathlib import Path
from itertools import product, combinations
import numpy as np
LOW=(201,202,203,205)
HIGH=range(501,595)
LF=set(range(286,297))|{404}|set(range(406,417))
LO=set(range(251,271))|set(range(297,319))|set(range(334,382))|set(range(401,404))|set(range(417,453))
D=sorted(set(LOW)|set(HIGH)|(set(range(223,501))-{405}))
def allowed(d):
    if d in LOW:return {9}
    if d in HIGH:return {4}
    k=2000//d; ks=[k]+([k+1] if 2000%d and k<8 else [])
    return set(ks) if d in LO else {ks[d in LF]}
def fold(r):
    d,a,k=r
    assert d in D and k in allowed(d) and 1<=a<=d and a+(k-1)*d<=2000<a+k*d
    assert 2*a<=2001-(k-1)*d
    sym=2*a==2001-(k-1)*d
    mp={min(p,2001-p):int(p>1000) for p in range(a,a+k*d,d)}
    assert len(mp)==(k//2 if sym else k)
    return sym,mp
def labelmask(r,s):
    a,x=fold(r);b,y=fold(s);common=x.keys()&y.keys()
    if not common:return 0
    if a or b:return 3
    m=0
    for p in common:m|=1<<(1^x[p]^y[p])
    return m
def main():
    raw=zlib.decompress(base64.b64decode(Path(__file__).with_name("m405_fractional_support51.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()=="58fd2c78e5eef2f2413a44e72f3850d54bb154044d62915edd4da18e811cf1f4"
    rows=list(struct.iter_unpack("<HHB",raw))
    assert len(rows)==len(set(rows))==1373 and len(D)==375
    A=np.zeros((1375,1373),dtype=np.int64); b=np.array([2]*1000+[1]*375,dtype=np.int64)
    group={d:1000+i for i,d in enumerate(D)}
    for j,r in enumerate(rows):
        fold(r);d,a,k=r; A[group[d],j]=1
        for p in range(a,a+k*d,d):A[min(p,2001-p)-1,j]+=1
    assert np.array_equal(A[725],A[1036]+A[1023]) and b[725]==b[1036]+b[1023]
    assert np.array_equal(A[1096],A[740]-A[1033]) and b[1096]==b[740]-b[1033]
    idx=[i for i in range(len(b)) if i not in (725,1096)]
    B=A[idx];bv=b[idx];n=len(idx);K=10**8;L=10**12
    Yf=np.linalg.inv(B.astype(float));fy=Yf*K;fx=(Yf@bv)*L
    assert np.isfinite(fy).all() and np.isfinite(fx).all()
    assert np.max(abs(fy))<2**60 and np.max(abs(fx))<2**60
    Y=np.rint(fy).astype(np.int64);x0=np.rint(fx).astype(np.int64)
    assert int(np.max(abs(Y)))*int(np.max(np.sum(abs(B),axis=0)))+K<2**62
    E=np.zeros_like(Y)
    for j in range(n):
        ii=np.flatnonzero(B[:,j]);E[:,j]=-Y[:,ii]@B[ii,j];E[j,j]+=K
    assert n*int(np.max(abs(E)))<2**62
    e=int(np.max(np.sum(abs(E),axis=1)));assert e<K
    assert int(np.max(abs(x0)))*int(np.max(np.sum(abs(B),axis=1)))+2*L<2**62
    r=bv*L-B@x0
    assert int(np.max(abs(Y)))*sum(map(abs,map(int,r)))<2**62
    err=int(np.max(abs(Y@r)));lo=int(np.min(x0))
    assert lo*(K-e)>err
    print("Exact rational positive solution:",n,K,L,e,err,lo)
    lookup={r:i for i,r in enumerate(rows)}
    tri=[(252,237,7),(315,111,6),(378,111,5)]
    quad=[(205,156,9),(257,202,7),(247,50,8),(274,87,7)]
    def orientable(rs):
        return any(all(labelmask(r,s) in (0,1<<(bits[i]^bits[j])) for (i,r),(j,s) in combinations(enumerate(rs),2)) for bits in product(range(2),repeat=len(rs)))
    for rs in [tri,quad]:
        assert not orientable(rs)
        assert all(orientable(rs[:i]+rs[i+1:]) for i in range(len(rs)))
    assert labelmask(quad[0],quad[2])==labelmask(quad[1],quad[3])==0
    fixtures=[("triangle",[[r] for r in tri],[1,1,1]),("quadrangle",[[r] for r in quad],[0,0,0,1]),
      ("rectangle-3",[[(378,111,5),(378,237,5)],[(252,111,8),(252,237,7)],[(315,48,7),(315,111,6),(315,174,6)]],[1,1,1]),
      ("rectangle-2",[[(201,a,9) for a in range(193,197)],[(202,192,9)]],[0,1])]
    for name,sets,bits in fixtures:
        m=len(sets);assert sum(bits)%2==1
        ds=[{r[0] for r in s} for s in sets];assert all(len(s)==1 for s in ds) and len(set.union(*ds))==m
        for i in range(m):
            for r,s in product(sets[i],sets[(i+1)%m]):assert labelmask(r,s)&(1<<bits[i])
        support=[lookup[r] for s in sets for r in s if r in lookup]
        numerator=(sum(int(x0[j]) for j in support)-(m-1)*L)*(K-e)-len(support)*err
        assert numerator>0
        print(name,"exact strict lower gap",numerator,"/",L*(K-e))
if __name__=="__main__":main()
