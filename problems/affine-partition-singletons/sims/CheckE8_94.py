"""Exact replay of e=8 exclusion, no LP solver. NumPy signed 64-bit ints.
Use: python CheckE8_94.py e8cert.b64
"""
import base64,itertools,sys,zlib
from pathlib import Path
import numpy as np

P=list(itertools.combinations_with_replacement(range(8),2))
def pair(h):
    return [h[i]*(h[j]-(i==j))//(1+(i==j)) for i,j in P]

def histograms(e):
    W=96+11*e
    def rec(a,left):
        if len(a)==6:
            h7,rem=divmod(W-sum((i+1)*v for i,v in enumerate(a)),7)
            h0=133-h7-sum(a)
            if rem==0 and h7>=0 and h0>=0 and left%22==0:
                yield (h0,*a,h7)
        else:
            i=len(a)+1; c=i*(7-i)
            for n in range(left//c+1):
                yield from rec(a+[n],left-n*c)
    yield from rec([],616-33*e-W)

def transformed(h):
    ds=[]
    for c in range(1,11):
        z=[c*i%11 for i in range(8)]; r=c*8%11
        Z=sum(n*v for n,v in zip(h,z)); d,rem=divmod(Z-12*r,11)
        if rem or d<0 or any(Z-v<12*((r-v)%11) for n,v in zip(h,z) if n):
            return None
        D=sum(n*v*(r-v) for n,v in zip(h,z))
        if D%11:return None
        V=d*d+(r-12)*d+r*r-r-D//11
        if V<0 or V%2 or V>10*(r+12*d):return None
        ds.append(d)
    return np.array(ds,dtype=np.int64)

def lines(a=(),left=12,s=0):
    if len(a)==7:
        if (s+7*left)%11==8:yield (*a,left)
    else:
        for n in range(left+1):yield from lines(a+(n,),left-n,s+n*len(a))

def main():
    # The certificate data are whitespace-separated integer rows compressed
    # with zlib and encoded in base64 solely for transport.
    data=Path(sys.argv[1] if len(sys.argv)>1 else 'e8cert.b64').read_bytes()
    cert=np.array([[int(v) for v in row.split()] for row in zlib.decompress(base64.b64decode(data)).decode().splitlines()],dtype=np.int64)
    assert cert.shape==(51,37) and np.max(np.abs(cert))<=10001 and (cert[:,-1]>=0).all()
    B=np.array(list(lines()),dtype=np.int64)
    E=(B[:,0]==10)&(B[:,1]==1)&(B[:,7]==1)
    Q=np.array([pair(b.tolist()) for b in B],dtype=np.int64)
    C=np.column_stack([Q,E])
    Z=np.array([[c*i%11 for i in range(8)] for c in range(1,11)],dtype=np.int64)
    r=np.array([c*8%11 for c in range(1,11)],dtype=np.int64)
    L=(B@Z.T-r)//11
    zmin=np.array([[min(z[i] for i in range(8) if b[i]) for z in Z] for b in B],dtype=np.int64)
    top2=np.array([[sum(sorted([z[i] for i in range(8) for _ in range(min(2,b[i]))],reverse=True)[:2]) for z in Z] for b in B],dtype=np.int64)
    # Every feature vector sums to at most C(133,2)+133^2, so the
    # dot products are bounded by 3e8, safely below 2^63.
    n=m=covered=0
    for h in histograms(8):
        n+=1; ds=transformed(h)
        if ds is None:continue
        m+=1
        S=(352-sum(i*(8-i)*v for i,v in enumerate(h)))//11
        assert S>=0 and S%2==0
        cap=min((2+S//2)*h[1],h[1]*h[7])
        target=np.array([*pair(h),cap],dtype=np.int64)
        keep=(B<=h).all(axis=1)&(L<=ds+zmin).all(axis=1)&(L>=top2-r-10*ds).all(axis=1)
        candidates=cert[cert@target<0]
        ok=(C[keep]@candidates.T>=0).all(axis=0).any()
        assert ok, ('uncovered',h)
        covered+=1
    assert (n,m,covered)==(2658,996,996)
    print('PASS: e=8, 2658 histograms, 996 transformed survivors, all covered by 51 exact integer certificates')

if __name__=='__main__':main()
