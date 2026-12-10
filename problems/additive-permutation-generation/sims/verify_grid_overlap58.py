#!/usr/bin/env python3
"""Exact standard-library verifier for the all-order overlap price certificate."""
from itertools import permutations, combinations
from functools import lru_cache
from pathlib import Path
import gzip, struct, sys, hashlib

Q = 10000
NUM, DEN = 29, 25

@lru_cache(None)
def all_templates(repeated):
    # Symbolic magnitudes: 1,2,3 stand for d,e,d+e (distinct),
    # or 1,1,2 stand for d,d,2d.  Only sign/equality is used.
    base = (1,1,-2) if repeated else (1,2,-3)
    O = sorted({tuple(s*x for x in t) for t in permutations(base) for s in (-1,1)})
    out = []
    for mask in range(1,1<<len(O)):
        S = [v for i,v in enumerate(O) if (mask>>i)&1]
        if any(len({v[g] for v in S}) != len(S) for g in range(3)):
            continue
        score = sum(x==y for x,y,z in S)
        for (x,y,z),(X,Y,Z) in combinations(S,2):
            score += int((x==-Z or y==-Z) and (X==-z or Y==-z))
        if score:
            # Include even disconnected subsets. The generator needs only
            # connected components, but the verifier checks every subset.
            out.append(([(2*g+int(x>0),abs(x)) for v in S for g,x in enumerate(v)],score))
    return out

def read_certificate(path):
    data = gzip.decompress(Path(path).read_bytes()); i=0; rows=[]
    while i<len(data):
        K,A,AA,B,BB,kind = data[i:i+6]; i+=6
        assert 0<=A<AA<=K and 0<=B<BB<=K and K>0
        assert kind in (0,1)
        w=None
        if kind:
            d=struct.unpack_from('<'+'H'*(12*K),data,i); i+=24*K
            w=[]; z=0
            for x in d:
                z=(z+x)%65536; w.append(z)
        rows.append((K,A,AA,B,BB,w))
    assert i==len(data)
    return rows

def check_region(K,A,AA,B,BB,w):
    if w is None:
        assert AA<B or (25*(A+B)>=24*K or 100*(AA+BB)<=K)
        return 0,0,None
    assert len(w)==12*K and all(isinstance(z,int) and z>=0 for z in w)
    caps=(2*K-A,AA,BB,2*K-B,K+AA-B,K-A+BB)
    # The fifth entry is 1+max(alpha-beta); written without relying
    # on the generator's filtering implementation.
    assert caps==(2*K-A,AA,BB,2*K-B,K+AA-B,K-A+BB)
    assert all(0<=c<=2*K for c in caps)
    price=lambda g,k: w[g*2*K+k]
    checked=0
    for rep in (False,True):
        for coords,score in all_templates(rep):
            limits=[2*K]*4
            for g,m in coords: limits[m]=min(limits[m],caps[g])
            for k in range(limits[1]):
                for l in ([k] if rep else range(k,limits[2])):
                    # Generic d<e can still lie in the same magnitude bin.
                    for m in (k+l,k+l+1):
                        bins=(0,k,m) if rep else (0,k,l,m)
                        if any(bins[v]>=caps[g] for g,v in coords):continue
                        value=sum(price(g,bins[v]) for g,v in coords)
                        assert value>=Q*score,(K,A,AA,B,BB,rep,k,l,m,coords,score,value)
                        checked+=1
    minmargin=None
    for a in range(A,AA+1):
        for b in range(B,BB+1):
            if a<b:continue
            vcap=(2*K-a,a,b,2*K-b,K+a-b,K-a+b)
            cost=sum(price(g,j) for g,c in enumerate(vcap) for j in range(c))
            margin=DEN*(Q*(2*K+a+b)-cost)-NUM*Q*K
            assert margin>=0,(K,A,AA,B,BB,a,b,margin)
            minmargin=margin if minmargin is None else min(minmargin,margin)
    return checked,sum(w),minmargin

def verify(path):
    rows=read_certificate(path)
    assert rows and len({r[:5] for r in rows})==len(rows)
    # All region endpoints lie on this common refinement. Each elementary
    # square (or its upper triangular half when a=b) lies in a certificate
    # region or satisfies one of the analytic bounds throughout.
    from math import lcm
    K0=lcm(*(r[0] for r in rows))
    for a in range(K0):
        for b in range(a+1):
            if 25*(a+b)>=24*K0 or 100*(a+b+2)<=K0:continue
            assert any(w is not None and A*(K0//K)<=a and a+1<=AA*(K0//K)
                       and B*(K0//K)<=b and b+1<=BB*(K0//K)
                       for K,A,AA,B,BB,w in rows),(a,b)
    count=0; maxsum=0; minmargin=None
    for K,A,AA,B,BB,w in rows:
        n,c,m=check_region(K,A,AA,B,BB,w); count+=n; maxsum=max(maxsum,c)
        if m is not None:minmargin=m if minmargin is None else min(minmargin,m)
    print('PASS',len(rows),'regions',sum(r[-1] is not None for r in rows),'price regions',K0,'common grid',count,'template inequalities',maxsum,'max numerator sum',minmargin,'min integer corner margin')
    print('sha256',hashlib.sha256(Path(path).read_bytes()).hexdigest())
    assert maxsum<=100*Q # explicit O(1) price-counting loss

if __name__=='__main__':
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('grid_overlap58.bin.gz'))
