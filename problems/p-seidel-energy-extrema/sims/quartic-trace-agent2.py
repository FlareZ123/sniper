#!/usr/bin/env python3
"""Exact local spectral-moment certificate for all 4-regular graphs.
Replay uses only the Python standard library. The optional generator is separate.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations
from collections import defaultdict, Counter
from math import comb
import json, sys
from pathlib import Path
DEN=10**9
TAU=F(26001,10000)
# Other basic profiles do not donate. The numbers are certified lower bounds,
# in units of 1/10000, on the root diagonal of |I+2A|.
DONOR={(0,34):29538,(0,36):28971,(0,38):28466,(0,40):28017,(0,42):27619,(0,44):27271,(0,46):26970,
       (2,36):26318,(2,38):27057,(2,40):26845,(2,42):26326,(2,46):26085,(2,48):26503,(2,52):26598,
       (4,32):27728,(4,34):26853,(4,36):26950,(6,36):26531,(6,38):26337,(8,40):26073}
PERMS=tuple(permutations(range(1,5)))

@lru_cache(None)
def partitions(stubs):
    if not stubs: return ((),)
    a=stubs[0]; out=set()
    others=sorted(set(stubs[1:])-{a})
    for k in range(min(3,len(others))+1):
        for extra in combinations(others,k):
            block=(a,)+extra; rem=list(stubs)
            for b in block: rem.remove(b)
            for rest in partitions(tuple(rem)): out.add(tuple(sorted((block,)+rest)))
    return tuple(sorted(out))

def advance(adj,v):return tuple(sum(v[j] for j in row) for row in adj)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def canon(inside,blocks):
    return min((tuple(sorted(tuple(sorted((p[a-1],p[b-1]))) for a,b in inside)),
                tuple(sorted(tuple(sorted(p[a-1] for a in b)) for b in blocks))) for p in PERMS)

def basic(adj,v=0):
    v1=advance(adj,tuple(int(i==v) for i in range(len(adj))));v2=advance(adj,v1)
    return (1,0,4,dot(v1,v2),dot(v2,v2))

def census2():
    data=defaultdict(list); seen=set(); labeled=0
    pairs=list(combinations(range(1,5),2))
    for mask in range(64):
        inside=tuple(e for i,e in enumerate(pairs) if mask>>i&1)
        left=[3]*4
        for a,b in inside:left[a-1]-=1;left[b-1]-=1
        stubs=tuple(i+1 for i,c in enumerate(left) for _ in range(c))
        for blocks in partitions(stubs):
            labeled+=1;code=canon(inside,blocks)
            if code in seen:continue
            seen.add(code);adj=[set() for _ in range(5+len(blocks))]
            for a,b in [(0,j) for j in range(1,5)]+list(inside)+[(a,5+i) for i,bl in enumerate(blocks) for a in bl]:
                adj[a].add(b);adj[b].add(a)
            v1=advance(adj,(1,)+(0,)*(len(adj)-1));v2=advance(adj,v1)
            data[basic(adj)].append((blocks,adj,v2))
    assert labeled==4777 and len(data)==59 and len(seen)==sum(map(len,data.values()))
    return data,labeled,len(seen)

def upper_extra(w,r):
    # Each parent may share at most min(r_i,r_j) blocks with another.
    # At most 3 r_i partner occurrences total; take the largest weights.
    y=sum(ri*wi*wi for wi,ri in zip(w,r))
    for i,(wi,ri) in enumerate(zip(w,r)):
        cap=3*ri
        for wj,rr in sorted(((wj,min(ri,rj)) for j,(wj,rj) in enumerate(zip(w,r)) if i!=j and rj),reverse=True):
            k=min(cap,rr);y+=wi*wj*k;cap-=k
            if not cap:break
    z=sum(sum(wi for wi,ri in zip(w,r) if ri>=q)**2 for q in range(1,4))
    return min(y,z)

def inside_records(skeletons):
    # All simple edges among distance-two vertices, respecting residual degree.
    for blocks,adj,v2 in skeletons:
        k=len(blocks);w=list(map(len,blocks));r=[4-wi for wi in w]
        v3=advance(adj,v2);m5=dot(v2,v3);base=sum(z*z for z in v3[:5]);values=list(v3[5:])
        ts=[sum(1 for a,b in combinations(adj[i],2) if b in adj[a]) for i in range(1,5)]
        inter={(i,j):tuple(a-1 for a in set(blocks[i])&set(blocks[j])) for i,j in combinations(range(k),2)}
        def rec(i,mm5):
            if i==k:
                mm6=base+sum(z*z for z in values)
                lo=mm6+sum(ri*wi*wi for wi,ri in zip(w,r));hi=mm6+upper_extra(w,r)
                yield (mm5,tuple(sorted(ts))),lo,hi,adj,v2,w,r,mm6
                return
            cand=[j for j in range(i+1,k) if r[j]]
            for s in range(min(r[i],len(cand))+1):
                for sub in combinations(cand,s):
                    r[i]-=s
                    for j in sub:
                        r[j]-=1;values[j]+=w[i];values[i]+=w[j];adj[5+i].add(5+j);adj[5+j].add(5+i)
                        for a in inter[i,j]:ts[a]+=1
                    yield from rec(i+1,mm5+2*w[i]*sum(w[j] for j in sub))
                    for j in sub:
                        r[j]+=1;values[j]-=w[i];values[i]-=w[j];adj[5+i].remove(5+j);adj[5+j].remove(5+i)
                        for a in inter[i,j]:ts[a]-=1
                    r[i]+=s
        yield from rec(0,m5)

def polytope(adj,v3):
    v4=advance(adj,v3);m7=dot(v3,v4);m8=dot(v4,v4)
    U=[i for i,a in enumerate(adj) if len(a)<4];w=[v3[i] for i in U];r=[4-len(adj[i]) for i in U];b=[v4[i] for i in U]
    L=m8+sum(ri*wi*wi for ri,wi in zip(r,w));H=m8+4*sum(ri*wi*wi for ri,wi in zip(r,w))
    if len(U)<=1:return ((m7,L),)
    R=sum(wi*sum(sorted(w[:i]+w[i+1:],reverse=True)[:ri]) for i,(wi,ri) in enumerate(zip(w,r)))
    pairs=tuple(combinations(range(len(U)),2))
    al=[F(b[i],w[i])+F(b[j],w[j]) for i,j in pairs]
    ah=[a-F((4-r[i])*w[j],2*w[i])-F((4-r[j])*w[i],2*w[j]) for a,(i,j) in zip(al,pairs)]
    return ((m7,L),(m7,H),(m7+R,L+min(al)*R),(m7+R,H+max(ah)*R))

def target(m):return F(DONOR.get(m[3:],26001),10000)
def incoming(adj):
    ans=F(0)
    for u in range(1,5):
        m=basic(adj,u);margin=target(m)-TAU
        if m[3]==2:
            tri=[(a,b) for a,b in combinations(adj[u],2) if b in adj[a]]
            assert len(tri)==1
            a,b=tri[0]
            if adj[a]|{a}==adj[b]|{b}:
                if 0 in (a,b):ans+=margin/2
                continue
        ans+=margin/4
    return ans


def certify(p):
    # p is in z=x/4, scaled by DEN. Target |1+8z| is piecewise linear.
    def rec(a,b,s,depth):
        d=len(p)-1;c=[F(-x,DEN) for x in p];c[0]+=s;c[1]+=8*s
        z=[sum(c[k]*comb(k,j)*a**(k-j)*(b-a)**j for k in range(j,d+1)) for j in range(d+1)]
        bern=[sum(z[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]
        if min(bern)>=0:return 1,depth
        if depth>=18:raise ValueError(('Bernstein failure',p,a,b,min(bern)))
        mid=(a+b)/2;n1,d1=rec(a,mid,s,depth+1);n2,d2=rec(mid,b,s,depth+1)
        return n1+n2,max(d1,d2)
    x=rec(F(-1),F(-1,8),-1,0);y=rec(F(-1,8),F(1),1,0)
    return x[0]+y[0],max(x[1],y[1])

@lru_cache(None)
def evalpoly(p,m):
    deg=len(p)-1
    return sum(p[j]*m[j]*4**(deg-j) for j in range(deg+1))/F(DEN*4**deg)

def best(polys,points,signs=()):
    vals=[]
    for p in polys:
        if len(p)>len(points[0]) or any((p[j] if j<len(p) else 0)*s<0 for j,s in signs):continue
        vals.append(min(evalpoly(p,m) for m in points))
    return max(vals,default=F(-1000000))

class Checker:
    def __init__(self,polys):self.polys=list(map(tuple,polys));self.count=Counter();self.margin=None
    def prove(self,points,th,signs=()):
        v=best(self.polys,points,signs)
        if v>=th:
            gap=v-th;self.margin=gap if self.margin is None else min(self.margin,gap)
            return True
        return False
    def run(self):
        data,labeled,ncanon=census2();assert set(DONOR)<=set(m[3:] for m in data)
        self.count['radius2 labeled']=labeled;self.count['radius2 canonical']=ncanon
        for m,sh in sorted(data.items()):
            if m[3]==12:
                assert len(sh)==1 and len(sh[0][1])==5 and all(len(a)==4 for a in sh[0][1])
                continue
            th=target(m)
            if self.prove((m,),th):self.count['basic']=self.count['basic']+1;continue
            if m[3]==0:
                # m5>=0. For the sixth moment the frontier contribution is
                # <= 4 sum (4-w_i) w_i² by Cauchy; no internal edges needed.
                H=max(sum(x*x for x in advance(adj,v2)[:5])+4*sum((4-len(bl))*len(bl)**2 for bl in blocks) for blocks,adj,v2 in sh)
                assert self.prove((m+(0,H),),th,((5,1),(6,-1))),(m,H,th)
                self.count['trianglefree coarse']+=1;continue
            groups={}
            for key,lo,hi,*_ in inside_records(sh):
                self.count['inside first pass']+=1
                if key not in groups:groups[key]=[lo,hi]
                else:groups[key]=[min(lo,groups[key][0]),max(hi,groups[key][1])]
            fail=set()
            for key,(lo,hi) in sorted(groups.items()):
                self.count['groups']+=1
                if not self.prove((m+(key[0],lo),m+(key[0],hi)),th):fail.add(key)
            if not fail:continue
            self.count['groups refined']+=len(fail)
            for key,lo,hi,adj,v2,w,r,mm6 in inside_records(sh):
                if key not in fail:continue
                stubs=tuple(j for j,ri in enumerate(r) for _ in range(ri))
                for ext in partitions(stubs):
                    self.count['radius3 completions']+=1
                    mm=m+(key[0],mm6+sum(sum(w[j] for j in bl)**2 for bl in ext))
                    if self.prove((mm,),th):continue
                    n=len(adj);exadj=[set(a) for a in adj]+[set() for _ in ext]
                    for j,bl in enumerate(ext):
                        for i in bl:exadj[5+i].add(n+j);exadj[n+j].add(5+i)
                    v3=advance(exadj,v2+(0,)*len(ext));assert dot(v3,v3)==mm[-1]
                    pts=tuple(mm+tuple(p) for p in polytope(exadj,v3))
                    bonus=incoming(exadj) if th==TAU else F(0)
                    assert self.prove(pts,th-bonus),(mm,pts,th,bonus)
                    self.count['radius4 bounds']+=1
                    if bonus:self.count['donation used']+=1
        print('PASS',dict(self.count),'minimum certificate surplus',self.margin)


def main():
    polys=json.loads(Path(__file__).with_name('quartic-trace-polys-agent2.json').read_text())
    assert all(2<=len(p)<=9 and all(type(x) is int for x in p) for p in polys)
    b=[certify(p) for p in polys];print('polynomials',len(polys),'Bernstein leaves',sum(x[0] for x in b),'max depth',max(x[1] for x in b))
    Checker(polys).run()
if __name__=='__main__':main()
