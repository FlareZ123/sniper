#!/usr/bin/env python3
"""Hall-compressed exact local lower-tail envelope; integer replay."""
from functools import lru_cache
from math import comb
from collections import Counter
C=lambda n,k: comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def partitions(n,s,lo=1):
    if s==0: return ((),) if n==0 else ()
    return tuple((d,)+p for d in range(lo,n//s+1) for p in partitions(n-d,s-1,d))

@lru_cache(None)
def hist(part,t):
    dp=[Counter() for _ in range(t+1)];dp[0][0]=1
    for a in part:
        for j in range(t,0,-1):
            for k,v in dp[j-1].items():dp[j][k+a]+=v
    return tuple(sorted(dp[t].items()))

@lru_cache(None)
def local(r,s,c,t):
    out=set()
    for p in partitions(r-c,s):
        h=hist(p,t)
        out.add(tuple(sum(v for d,v in h if r-d<q) for q in range(1,r-t+1)))
    return tuple(sorted(out))

@lru_cache(None)
def envelope(r,s,c,t):
    return tuple(map(min,zip(*local(r,s,c,t))))

@lru_cache(None)
def moment(r,s,c,t,q):
    return max(0,C(s,t)-min((C(c,p)*C(s,t)+(C(r,p)-C(c,p))*C(s-1,t))//C(q,p) for p in range(1,q+1)))

def turan(n,w,j):
    if j==0:return 1
    if w<j or n<j:return 0
    a,b=divmod(n,w);dp=[1]+[0]*j
    for i in range(w):
        for h in range(j,0,-1):dp[h]+=(a+(i<b))*dp[h-1]
    return dp[j]

def sweep():
    expected={23:(26609,3810,210),24:(33605,4928,216),25:(41899,6302,396),
              26:(51701,7942,404),27:(63167,9905,792)}
    for n in range(23,28):
        total=improved=0;gain=0;best=None
        for r in range(10,n):
            m=n-r
            for s in range(2,min(r,m)+1):
                for t in range(1,s):
                    for c in range(r-s+1):
                        for q,L in enumerate(envelope(r,s,c,t),1):
                            M=moment(r,s,c,t,q)
                            assert L>=M
                            if t==s-1:
                                closed=0 if q<=c+1 else s-min(s,(r-c-s)//(q-c-1))
                                assert L==closed
                            total+=1;improved+=L>M
                            if L-M>gain:gain=L-M;best=(r,s,t,c,q,L,M)
        assert (total,improved,gain)==expected[n]
        print(n,total,improved,gain,best,flush=True)
    ex=envelope(12,7,0,5)[3];assert ex==10
    print('Example lower bound:',ex)

def audit():
    from importlib.util import module_from_spec, spec_from_file_location
    from pathlib import Path
    p=Path(__file__).with_name("core-intersection-profile-separation-agent23.py")
    spec=spec_from_file_location("base_agent23",p)
    base=module_from_spec(spec);spec.loader.exec_module(base)
    n,r=25,12;m=n-r;sk,A,b=base.base_system(n,r)
    data={(1,9):13,(2,6):63,(2,7):14,(3,3):12,(3,4):108,(3,5):157,(3,6):5,
      (4,1):3,(4,3):27,(4,4):270,(4,5):393,(4,6):12,(5,1):6,(5,3):49,
      (5,4):1070,(5,5):123,(5,6):21,(6,1):38,(6,2):290,(6,4):1173,
      (6,5):163,(6,6):28,(7,0):265,(7,2):1236,(7,5):191,(8,0):192,
      (8,2):921,(8,4):143,(9,2):511,(9,3):79,(10,1):171,(10,2):65,
      (11,0):64,(12,0):2}
    x=[data.get(key,0) for key in sk]
    assert len(b)==335 and all(v>=0 for v in x)
    assert all(sum(a*v for a,v in zip(row,x))<=rhs for row,rhs in zip(A,b))
    def count(s,q):return sum(v for (ss,j),v in data.items() if ss==s and j<q)
    zrows=mrows=0
    for t in range(1,min(r,m)+1):
        for q in range(1,r+1):
            coef=[C(j,q) if ss==t else 0 for ss,j in sk]
            if any(coef):zrows+=1
            assert sum(a*v for a,v in zip(coef,x))<=C(r,q)*turan(m,r-q,t)
    for s in range(2,min(r,m)+1):
        for t in range(1,s):
            z=turan(m-t,r-t,s-t)
            for q in range(1,r-t+1):
                coef=[moment(r,s,c,t,q) for c in range(r-s+1)]
                if max(coef)==0:continue
                mrows+=1
                assert sum(coef[c]*data.get((s,c),0) for c in range(r-s+1))<=z*count(t,q)
    assert (len(b),zrows,mrows)==(335,66,129)
    assert [envelope(12,7,c,6)[3] for c in range(6)]==[6,5,4,0,0,0]
    assert [moment(12,7,c,6,4) for c in range(6)]==[4,3,1,0,0,0]
    assert 4*265+1236==7*328
    assert 6*265+4*1236-7*328==4238
    print('PASS exact integer witness:',len(b),zrows,mrows,'rows; Hall cut violation 4238')
    print('Synthetic relaxation witness, not a graph or an order exclusion.')

if __name__=='__main__':
    sweep();audit()
