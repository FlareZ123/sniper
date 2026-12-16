#!/usr/bin/env python3
"""Exact aggregate port-partition and rational grid generator.
Default: all module sizes <=4, rank <=5, individual activity ceiling 1.
Run: python3 clone_biclique_grid54.py | /tmp/clone_biclique_cert54
"""
from functools import lru_cache
from itertools import combinations
from math import comb,isqrt
from fractions import Fraction as F
import sys
T=int(sys.argv[1]) if len(sys.argv)>1 else 4
N=int(sys.argv[2]) if len(sys.argv)>2 else 512
L=F(sys.argv[3]) if len(sys.argv)>3 else F(1)
assert 1<=T<=4 and N>=2 and L>0
Q=10**9
@lru_cache(None)
def pair_masks(a):
    return [sum(1<<j for j,(u,v) in enumerate(combinations(range(a),2))
                if s>>u&1 and s>>v&1) for s in range(1<<a)]
def edges(a,b):
    # Every crossing port is a rectangle of the a by b cross-pair cells.
    pma,pmb=pair_masks(a),pair_masks(b)
    rects=[[] for _ in range(a*b)]
    for x in range(1,1<<a):
        for y in range(1,1<<b):
            z=sum(1<<(i*b+j) for i in range(a) for j in range(b)
                  if x>>i&1 and y>>j&1)
            rec=(z,pma[x],pmb[y],x.bit_count(),y.bit_count())
            for i in range(a*b):
                if z>>i&1:
                    rects[i].append(rec)
    @lru_cache(None)
    def dp(rem,pa,pb):
        if not rem:
            return {(pa.bit_count(),pb.bit_count(),0,0)}
        i=(rem&-rem).bit_length()-1
        out=set()
        for z,xa,xb,ca,cb in rects[i]:
            if z&rem!=z or xa&pa or xb&pb:
                continue
            for aa,bb,sa,sb in dp(rem^z,pa|xa,pb|xb):
                out.add((aa,bb,sa+ca,sb+cb))
        return out
    r=dp((1<<(a*b))-1,0,0)
    print(a,b,'profiles',len(r),'states',dp.cache_info().currsize,file=sys.stderr)
    return [(a,b,*x) for x in sorted(r)]
A=[]
for a in range(1,T+1):
    for b in range(a,T+1):
        s=edges(a,b);A+=s
        if a!=b:
            A += [(b,a,pb,pa,sb,sa) for a,b,pa,pb,sa,sb in s]
print('arcs',len(A),file=sys.stderr)
@lru_cache(None)
def internal(a,m):
    if m==0:
        return 0
    return min(s+internal(a,m-comb(s,2)) for s in range(2,a+1)
               if comb(s,2)<=m)
ID={a:i for i,a in enumerate(A)}
def rev(x):
    a,b,p,q,s,t=x
    return b,a,q,p,t,s
revID=[ID[rev(x)] for x in A]
rows=[set() for _ in A]
for t in range(1,T+1):
    ids=[i for i,a in enumerate(A) if a[0]==t];C=comb(t,2);num=0
    def gen(start,prof,pairs,slots):
        global num
        if prof and slots+internal(t,C-pairs)<=5*t:
            num+=1
            for p in set(prof):
                ch=list(prof);ch.remove(p)
                rows[p].add(tuple(sorted(revID[c] for c in ch)))
        if len(prof)==5:
            return
        for j in range(start,len(ids)):
            i=ids[j];x=A[i];p=pairs+x[2];s=slots+x[4]
            if p>C or s>5*t:
                continue
            gen(j,prof+[i],p,s)
    gen(0,[],0,0)
    print('size',t,'profiles',num,'rows',sum(len(rows[i]) for i in ids),
          'arc types',len(ids),file=sys.stderr)
print('all rows',sum(map(len,rows)),'unique child multisets',len(set.union(*rows)),file=sys.stderr)
if T==4:
    assert len(A)==361 and sum(map(len,rows))==11501 and len(set.union(*rows))==2085
elif T==3:
    assert len(A)==52 and sum(map(len,rows))==1639
r=F(N-1,N)
J=[]
for a in A:
    j=0;z=F(1);cap=1/(1+L*a[0])
    while z>=cap:
        j+=1;z*=r
    J.append(j)
M=max(J)*4
pw=[F(1)]
for j in range(M+2):
    pw.append(pw[-1]*r)
def ceilf(x):return -(-x.numerator//x.denominator)
def sqrt_upper(x):
    v=ceilf(x*Q*Q);q=isqrt(v)
    return q+(q*q<v)
@lru_cache(None)
def grid(t):
    J0=next(J[i] for i,a in enumerate(A) if a[0]==t)
    out=[]
    for j in range(J0):
        lo=1-pw[j];hi=min(1-pw[j+1],L*t/(1+L*t));q=sqrt_upper(hi)
        assert F(q*q,Q*Q)>=hi>=lo
        if j==0:
            cap=M
        else:
            loR=lo/(1-lo);l=0;h=M
            assert loR<=L*t
            while l<h:
                mid=(l+h+1)//2
                if loR<=L*t*pw[mid]:
                    l=mid
                else:
                    h=mid-1
            cap=l
            assert loR<=L*t*pw[cap] and (cap==M or loR>L*t*pw[cap+1])
        out.append((q,cap))
    return out
print(len(A),Q)
for i,a in enumerate(A):
    print(J[i],len(rows[i]))
    for row in sorted(rows[i]):
        print(len(row),*row)
    for q,cap in grid(a[0]):
        print(q,cap)
print('T',T,'N',N,'L',L,'Jmax',max(J),'bins',sum(J),file=sys.stderr)
