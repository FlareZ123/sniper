#!/usr/bin/env python3
"""Exact reference-family certificates for rank-six chromatic curvature.
No float enters an acceptance test. Python 3 standard library only.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
import argparse
import time

D_MAX=48

def rank_counts(caps):
    a=[1]+[0]*D_MAX
    for cap in list(caps)+[D_MAX]*(6-len(caps)):
        a=[sum(a[max(0,j-cap):j+1]) for j in range(D_MAX+1)]
    assert all(x>0 for x in a)
    assert all(a[j]*a[j]>=a[j-1]*a[j+1] for j in range(1,D_MAX))
    return tuple(a)

def check_family(caps, prefix, d):
    B=rank_counts(caps)[:d]; D=d-1; k=len(prefix)-1
    assert k<=D and prefix[0]==1 and all(x>0 for x in prefix)
    # jth ratio from degree j-1 to j; decreasing in j.
    R=tuple(Q(B[j],B[j-1]) for j in range(1,d))
    qmax=min(Q(prefix[-1],prefix[-2]),R[k]) if k<D else Q(0)
    breaks=sorted({Q(0),qmax,*[q for q in R[k:] if 0<q<qmax]})
    @lru_cache(maxsize=16384)
    def moments(q,z):
        # Compute exact integer weights after clearing a shared denominator.
        # For j>k the reference coefficients are prefix[-1]*q^(j-k)
        # up to m, then prefix[-1]*q^(m-k)*B_j/B_m.
        m=k
        while m<D and R[m]>=q: m+=1
        qn,qd=q.numerator,q.denominator
        zn,zd=z.numerator,z.denominator
        qpow=[1]*(m-k+1); qdpow=[1]*(m-k+1)
        for i in range(1,m-k+1):
            qpow[i]=qpow[i-1]*qn; qdpow[i]=qdpow[i-1]*qd
        zp=[1]*d; zdp=[1]*d
        for i in range(1,d):zp[i]=zp[i-1]*zn;zdp[i]=zdp[i-1]*zd
        denq=qdpow[-1]*B[m]
        S=J=K=0
        for j in range(d):
            if j<=k: a=prefix[j]*denq
            elif j<=m: a=prefix[-1]*qpow[j-k]*qdpow[m-j]*B[m]
            else: a=prefix[-1]*qpow[-1]*B[j]
            w=a*zp[j]*zdp[D-j]
            S+=w;J+=j*w;K+=j*(j+1)*w
        assert S>0
        return Q(J,S),Q(K,S)
    # High-z bound: J<=D and Var(J)<=D^2/4. At z>=23/24,
    # mu+var-d-(1-z)^-2 <= 48+576-49-576 = -1.
    nodes=0; maxdepth=0
    def prove(a,b,u,v,depth):
        nonlocal nodes,maxdepth
        nodes+=1; maxdepth=max(maxdepth,depth)
        corners=[moments(q,z) for q,z in product((u,v),(a,b))]
        mus=[m for m,K in corners]; t=(min(mus)+max(mus))/2
        threshold=d+1/(1-a)**2
        if all(K-2*t*m+t*t < threshold for m,K in corners): return
        if depth>=60:
            raise AssertionError(('unresolved',caps,prefix,d,a,b,u,v))
        # Split the dimension contributing most to the endpoint mean spread,
        # unless one dimension is fixed. Exact decision; acceptance independent.
        zspread=max(mus[1]-mus[0],mus[3]-mus[2])
        qspread=max(mus[2]-mus[0],mus[3]-mus[1])
        if u==v or zspread>=qspread:
            c=(a+b)/2
            prove(a,c,u,v,depth+1);prove(c,b,u,v,depth+1)
        else:
            c=(u+v)/2
            prove(a,b,u,c,depth+1);prove(a,b,c,v,depth+1)
    for u,v in zip(breaks,breaks[1:]):prove(Q(0),Q(23,24),u,v,0)
    if len(breaks)==1:prove(Q(0),Q(23,24),breaks[0],breaks[0],0)
    return nodes,maxdepth,len(breaks)-1,moments.cache_info().misses

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--family',choices=['four','five','both'],default='both');args=ap.parse_args()
    fs=[]
    if args.family in ('four','both'):
        fs.extend(('four-triangles',(1,)*4,(1,6,h2),4) for h2 in range(11,18))
    if args.family in ('five','both'):
        fs.append(('five-cycles-8-short',(4,6,6,6,6),(1,6),4))
        fs.extend(('five-cycles-8-one7',(5,6,6,6,6),(1,6,h2),4) for h2 in (20,21))
        fs.extend(('five-cycles-8-all8',(6,)*5,(1,6,h2),30) for h2 in (20,21))
    totals=[0,0,0,0]; now=time.monotonic()
    for name,caps,prefix,lo in fs:
        total=[0,0,0,0]
        for d in range(lo,50):
            a=check_family(caps,prefix,d)
            total[0]+=a[0];total[1]=max(total[1],a[1]);total[2]+=a[2];total[3]+=a[3]
        print(name,prefix,'d',lo,49,'nodes,depth,segments,moments',total,flush=True)
        totals[0]+=total[0];totals[1]=max(totals[1],total[1]);totals[2]+=total[2];totals[3]+=total[3]
    print('PASS',totals,'seconds',round(time.monotonic()-now,3),flush=True)
if __name__=='__main__':main()
