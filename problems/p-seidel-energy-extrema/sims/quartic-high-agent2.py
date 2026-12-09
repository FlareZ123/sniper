#!/usr/bin/env python3
"""Exact degree-four high-p certificate. Standard library only, plus sibling trace verifier.
Polynomial data were discovered numerically; all proof checks here are rational.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb
from collections import Counter
from pathlib import Path
import json, importlib.util, sys
try: from d4_trace_cert import census2,inside_records,advance,best,evalpoly,DEN
except ImportError:
    spec=importlib.util.spec_from_file_location('quartic_trace',Path(__file__).with_name('quartic-trace-agent2.py'));mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
    census2,inside_records,advance,best,evalpoly,DEN=(getattr(mod,x) for x in ('census2','inside_records','advance','best','evalpoly','DEN'))
N=81;SCALE=10**24
BINS=[(F(1),F(5,4),126),(F(5,4),F(3,2),115),(F(3,2),F(2),106),(F(2),F(3),94),(F(3),F(4),82),(F(4),F(6),77),(F(6),F(10),73),(F(10),None,72)]
POT=[(12436,-4814,0,-26227,-13568,-55762,0),(18405,4597,0,-27256,-11763,-55550,0),(2461,-1986,0,-24679,-9503,-44181,0),(4453,3889,0,-18434,-7395,-34444,0),(5552,5552,0,-15237,-6565,-29405,0),(0,0,0,-6377,-14777,-13934,0),(0,0,0,-5923,-13721,-12785,0),(0,0,0,-5858,-13571,-12643,0)]
@lru_cache(None)
def log_unit(q):
    assert 1<=q<=2
    t=(q-1)/(q+1);v=t;lo=0
    for j in range(28):
        x=2*v*SCALE/(2*j+1);lo+=x.numerator//x.denominator;v*=t*t
    # 28 floors plus the tail (< 1/SCALE, from t<=1/3).
    assert 2*F(1,3)**57/F(57)*(F(9,8))<F(1,SCALE)
    return F(lo,SCALE),F(lo+29,SCALE)
@lru_cache(None)
def log_bounds(q):
    assert q>0
    if q==1:return F(0),F(0)
    k=0
    while q>2:q/=2;k+=1
    while q<1:q*=2;k-=1
    l,h=log_unit(q);a,b=log_unit(F(2));return (l+k*a,h+k*b) if k>=0 else (l+k*b,h+k*a)
def iroot(n,k):
    assert n>=0 and k>=1
    if n==0 or k==1:return n
    x=1<<((n.bit_length()+k-1)//k)
    while True:
        y=((k-1)*x+n//x**(k-1))//k
        if y>=x:return x
        x=y
@lru_cache(None)
def pow_bounds(y,s):
    if s.denominator==1:
        v=y**s.numerator;return v,v
    q=y**s.numerator*SCALE**s.denominator;k=iroot(q.numerator//q.denominator,s.denominator)
    assert k**s.denominator<=q<(k+1)**s.denominator
    return F(k,SCALE),F(k+1,SCALE)
@lru_cache(None)
def deficit(y,s):
    if y in (1,81):return F(0),F(0)
    if s==1:
        a,b=log_bounds(F(81));a*=F(81,80);b*=F(81,80)
        c,d=log_bounds(y) if y else (F(0),F(0));c*=y;d*=y
        l,h=sorted(((y-1)*a,(y-1)*b));return l-d,h-c
    a,b=pow_bounds(F(81),s);c,d=pow_bounds(y,s);l,h=sorted(((y-1)*(a-1)/80,(y-1)*(b-1)/80));return 1+l-d,1+h-c
@lru_cache(None)
def ratio(y,s):
    if y==1 or y==81:return F(0),F(0)
    if y==49:return F(1),F(1)
    if s is None:
        assert 1<=y<=49
        v=(y-1)/48;return v,v
    l,h=deficit(y,s);a,b=deficit(F(49),s);assert 0<a<=b
    lo=min(l/a,l/b);hi=max(h/a,h/b);return lo,hi
@lru_cache(None)
def endpoint(z,s):return ratio((1+8*z)**2,s)[0]

def certify(poly,a,b):
    # poly is rational in z=lambda/4, lower target is the chosen exponent on each piece.
    # On a monotone y interval, concavity gives a chord below normalized deficit.
    def rec(l,h,s,depth):
        yl=(1+8*l)**2;yh=(1+8*h)**2;fl=endpoint(l,s);fh=endpoint(h,s)
        slope=(fh-fl)/(yh-yl);base=[fl+slope*(1-yl),16*slope,64*slope]
        d=max(len(poly),3)-1;c=[(base[k] if k<len(base) else 0)-(poly[k] if k<len(poly) else 0) for k in range(d+1)]
        z=[sum(c[k]*comb(k,j)*l**(k-j)*(h-l)**j for k in range(j,d+1)) for j in range(d+1)]
        bern=[sum(z[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]
        if min(bern)>=0:return 1,depth
        if depth>=18:raise ValueError(('Bernstein failed',l,h,s,min(bern)))
        mid=(l+h)/2;n1,d1=rec(l,mid,s,depth+1);n2,d2=rec(mid,h,s,depth+1);return n1+n2,max(d1,d2)
    pieces=[(F(-1),F(-1,4),b),(F(-1,4),F(-1,8),a),(F(-1,8),F(0),a),(F(0),F(3,4),b),(F(3,4),F(1),a)]
    r=[rec(l,h,s,0) for l,h,s in pieces];return sum(x[0] for x in r),max(x[1] for x in r)

def cheb_monomial(p):
    t0=[1];t1=[0,1];res=[F(0)]*len(p)
    for i,c in enumerate(p):
        t=t0 if i==0 else t1
        for j,v in enumerate(t):res[j]+=F(c*v,DEN)
        if i:
            nxt=[0]+[2*v for v in t1]
            for j,v in enumerate(t0):nxt[j]-=v
            t0,t1=t1,nxt
    return res

def candidates(a):
    d6=2*ratio(F(9),a)[1];d7=ratio(F(25),a)[1]+ratio(F(9),a)[1]
    return (F(0),d6,d7,F(1),d6+1)

def coarse_adjust(m,sh,pot):
    vals=[]
    for blocks,adj,v2 in sh:
        if len(adj)<=15 and all(len(a)==4 for a in adj):continue
        total=-4*pot[m[3]//2]
        for i in range(1,5):
            t=sum(1 for a,b in combinations(adj[i],2) if b in adj[a]);U=[a for a in adj[i] if a>=5];e=sum(1 for a,b in combinations(U,2) if len(adj[a])<4 and len(adj[b])<4)
            total+=min(pot[t:t+e+1])
        vals.append(total)
    return min(vals) if vals else None
class Checker:
    def __init__(self,idx,polys):
        self.idx=idx;self.a,self.b,t=BINS[idx];self.tau=F(t,1000);self.pot=tuple(F(v,10**6) for v in POT[idx]);self.polys=list(map(tuple,polys));self.count=Counter();self.margin=None
    def prove(self,points,th,signs=()):
        v=best(self.polys,points,signs)
        if v>=th:
            gap=v-th;self.margin=gap if self.margin is None else min(self.margin,gap);return True
        return False
    def run(self):
        assert all(self.tau*m>v for m,v in zip((15,16,17,18,19),candidates(self.a)))
        D=census2()[0]
        for m,sh in sorted(D.items()):
            adj=coarse_adjust(m,sh,self.pot)
            if adj is None:self.count['closed profiles']+=1;continue
            th=self.tau-adj
            if self.prove((m,),th):self.count['basic']+=1;continue
            if m[3]==0:
                H=max(sum(x*x for x in advance(adj,v2)[:5])+4*sum((4-len(bl))*len(bl)**2 for bl in blocks) for blocks,adj,v2 in sh)
                if self.prove((m+(0,H),),th,((5,1),(6,-1))):self.count['trianglefree coarse']+=1;continue
            groups={}
            for key,lo,hi,adj,v2,w,r,mm6 in inside_records(sh):
                if not any(r) and len(adj)<=15:continue
                self.count['inside cases']+=1
                if key not in groups:groups[key]=[lo,hi]
                else:groups[key]=[min(lo,groups[key][0]),max(hi,groups[key][1])]
            for (m5,ts),(lo,hi) in sorted(groups.items()):
                th=self.tau+4*self.pot[m[3]//2]-sum(self.pot[t] for t in ts)
                assert self.prove((m+(m5,lo),m+(m5,hi)),th),(self.idx,m,m5,ts,lo,hi,th)
                self.count['groups']+=1
            self.count['refined profiles']+=1
        print('PASS local bin',self.idx,dict(self.count),'margin',self.margin,flush=True)

def main():
    data=json.loads(Path(__file__).with_name('quartic-high-polys-agent2.json').read_text());assert len(data)==8
    for idx,entry in enumerate(data):
        a,b,t=BINS[idx];polys=entry['local'];global_poly=entry['global'];assert all(2<=len(p)<=7 and all(type(v) is int for v in p) for p in polys);assert len(global_poly)<=21 and all(type(v) is int for v in global_poly)
        stats=[certify([F(v,DEN) for v in p],a,b) for p in polys];stats.append(certify(cheb_monomial(global_poly),a,b))
        print('Bernstein',idx,len(polys),sum(x[0] for x in stats),max(x[1] for x in stats),flush=True);Checker(idx,polys).run()
    if len(sys.argv)>1:
        # Transfer the certified integer coefficients and rounded-up bounds to C++.
        with open(sys.argv[1],'w') as f:
            print(len(data),file=f)
            for i,e in enumerate(data):
                print(len(e['global']),*e['global'],file=f)
                print(*(-(-x.numerator*10**6//x.denominator) for x in candidates(BINS[i][0])),file=f)
if __name__=='__main__':main()
