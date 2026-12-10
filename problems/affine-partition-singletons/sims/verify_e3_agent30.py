"""Exact replay of e=3 reduction and e=1 dual witness.
Usage: python verify_e3_agent30.py lacunary30.out dual30high3.json
First generate lacunary30.out with lacunary_pencil_agent30.cpp.
"""
from itertools import product
from math import comb
import json,sys
from pathlib import Path

def hist(e,V):
    W=216+17*e; E=948-187*e+17*(e*(e-1)-V)
    for h6 in range(min(W//6,18+3*e)+1):
        R=W-6*h6; D=5*R-E
        if not 0<=D<=4*R: continue
        for h5 in range(min(R//5,D//20)+1):
            for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
                for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
                    q=D-20*h5-12*h4-6*h3
                    if q%2: continue
                    h2=q//2;h1=R-5*h5-4*h4-3*h3-2*h2
                    if h1<0: continue
                    h=(h1,h2,h3,h4,h5,h6)
                    if sum(h[:5])>=36-e and sum(h)>=54+e:yield h

def pats(total,cap=18,k=6):
    if total<0 or cap<0:return
    if k==1:
        if total<=cap:yield (total,)
        return
    for n in range(min(total//k,cap)+1):
        yield from (h+(n,) for h in pats(total-n*k,cap-n,k-1))
def tprofiles(T,V,k=5):
    if k==1:
        if V==0:yield (T,)
        return
    for n in range(min(T//k,V//(k*(k-1)))+1):
        yield from (p+(n,) for p in tprofiles(T-k*n,V-k*(k-1)*n,k-1))
def f(p):return [1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i in range(6) for j in range(i+1,6))]
def rhs(h):return [307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i in range(6) for j in range(i+1,6))]
def dot(a,b):
    assert len(a)==len(b)
    return sum(x*y for x,y in zip(a,b))
def columns(ts,allowed):
    for j,n in enumerate(ts):
        if not n:continue
        for p in pats(12+17*j):
            if (j==0 and sum(p)<3) or not sum(p[:5]) or (j==1 and p not in allowed and sum(p)!=18):continue
            yield f(p)+[int(j==i) for i in range(len(ts))]
def test_witness(allowed):
    pts=[(1,a,b) for a,b in product(range(17),repeat=2)]+[(0,1,a) for a in range(17)]+[(0,0,1)]
    B={283,66,142,0,121,265,120,124,196,243,22,123,95,135,82,47,157,230,93,182,127,175,126,271,71,296,210,79,117,96}
    inc=[[i for i,p in enumerate(pts) if sum(a*b for a,b in zip(p,u))%17==0] for u in pts]
    w=[len(B.intersection(L))-1 for L in inc]
    assert min(w)==0 and max(w)==6
    assert tuple(w.count(j) for j in range(1,7))==(69,27,12,9,4,3)
    for v,L in enumerate(inc):
        p=tuple(sum(w[u]==j for u in L) for j in range(1,7))
        assert sum(p[:5]) and sum(j*p[j-1] for j in range(1,7))==12+17*(v in B)
        if v in B:assert p in allowed or sum(p)==18
        else:assert sum(p)>=3
    print('e=1 witness: 30-point blocking set; all direction conditions hold')
def run():
    allowed={tuple(map(int,l.split()[1:7])) for l in Path(sys.argv[1]).read_text().splitlines() if l.startswith('P ')}
    assert len(allowed)==367
    data=json.loads(Path(sys.argv[2]).read_text());known={(r['V'],tuple(r['ts'])):r for r in data}
    left=set();seen=set();pairs=cols=0
    for V in range(0,20,2):
        hs=list(hist(3,V));assert len(hs)==len(set(hs))
        for p in tprofiles(66,V):
            ts=[307-sum(p),*p]
            while ts[-1]==0:ts.pop()
            key=V,tuple(ts)
            if key not in known:left.add(key);continue
            seen.add(key);r=known[key];assert r['e']==3 and len(r['cuts'])==1
            y=r['cuts'][0];assert all(type(x)==int for x in y)
            C=list(columns(ts,allowed));assert C
            assert min(dot(y,c) for c in C)>=0
            assert max(dot(y,rhs(h)+ts) for h in hs)<0
            pairs+=len(hs);cols+=len(C)
    assert seen==set(known) and len(seen)==23
    assert left=={(0,(241,66)),(2,(242,64,1)),(4,(243,62,2)),(6,(244,60,3))}
    print('e=3: excluded',len(seen),'profiles;',pairs,'histogram/profile pairs;',cols,'column tests')
    test_witness(allowed)
if __name__=='__main__':run()
