#!/usr/bin/env python3
"""Exhaustive all-size linear clone-profile relaxation and exact rational grid.
After removing original degree-one modules, every nonisolated module has <=16
alternatives, and every crossing uses <=4 slots per alternative. See proof.
Default N=512,L=1. Stdlib only. Pipe stdout to clone_all_cert54.cpp executable.
"""
from functools import lru_cache
from itertools import combinations
from math import comb,isqrt
from fractions import Fraction
from collections import defaultdict
import sys
T=16
N=int(sys.argv[1]) if len(sys.argv)>1 else 512
L=Fraction(sys.argv[2]) if len(sys.argv)>2 else Fraction(1)
assert N>=2 and L>0
Q=10**9
@lru_cache(None)
def pair_masks(a):
    return [sum(1<<j for j,(u,v) in enumerate(combinations(range(a),2))
                if s>>u&1 and s>>v&1) for s in range(1<<a)]
def exact_edges(a,b):
    # Each crossing port is a rectangle; choose the first uncovered cross cell.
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
    return [(a,b,*x) for x in sorted(dp((1<<(a*b))-1,0,0))
            if x[2]<=4*a and x[3]<=4*b]
def relaxed_edges(a,b):
    # For larger sizes use integer counts of crossing blocks x+y<=5,
    # or the full-common-point star (possible only for a,b<=5).
    C,D=comb(a,2),comb(b,2);limA=4*a;limB=4*b
    out=set()
    if a<=5 and b<=5:
        out.add((C,D,a,b))
    if a+b>21 or a*b*5>6*(limA+limB):
        return [(a,b,*x) for x in sorted(out)]
    types=[(x*y,comb(x,2),comb(y,2),x,y)
           for x in range(1,min(4,a)+1)
           for y in range(1,min(5-x,b)+1)]
    types.sort(reverse=True);types.remove((1,0,0,1,1))
    def rec(i,remain,p,q,s,t):
        if p>C or q>D or s>limA or t>limB:
            return
        if remain>4*(limA-s) or remain>4*(limB-t):
            return
        if remain*5>6*(limA-s+limB-t):
            return
        if i==len(types):
            s+=remain;t+=remain # all remaining cells are 1 by 1
            if a*((b+3)//4)<=s<=limA and b*((a+3)//4)<=t<=limB:
                out.add((p,q,s,t))
            return
        z,px,py,x,y=types[i]
        mx=min(remain//z,(C-p)//px if px else remain,
               (D-q)//py if py else remain,(limA-s)//x,(limB-t)//y)
        for n in range(mx+1):
            rec(i+1,remain-n*z,p+n*px,q+n*py,s+n*x,t+n*y)
    rec(0,a*b,0,0,0,0)
    # Safe Pareto relaxation: with fixed used pair counts, replacing contact
    # slots by weakly smaller counts on BOTH sides preserves all local budgets.
    keep=[];best={}
    for p,q,s,t in sorted(out):
        if t>=best.get((p,q),10**9):
            continue
        best[p,q]=t;keep.append((p,q,s,t))
    return [(a,b,*x) for x in keep]
Afull=[]
for a in range(1,T+1):
    for b in range(a,T+1):
        s=exact_edges(a,b) if b<=4 else relaxed_edges(a,b)
        Afull+=s
        if a!=b:
            Afull += [(b,a,pb,pa,sb,sa) for a,b,pa,pb,sa,sb in s]
Afull=sorted(set(Afull))
assert len(Afull)==11089
# A directed type only needs its own module size, used internal pair count,
# and contact slot count. Remote costs matter only when generating child types.
A=sorted({(a,p,s) for a,b,p,q,s,t in Afull})
ID={a:i for i,a in enumerate(A)}
opts=defaultdict(set);minB={}
for a,b,p,q,s,t in Afull:
    i=ID[(a,p,s)]
    opts[a].add((p,s,ID[(b,q,t)]))
    minB[i]=min(b,minB.get(i,10**9))
@lru_cache(None)
def internal(a,m):
    if m==0:
        return 0
    return min(h+internal(a,m-comb(h,2)) for h in range(2,min(a,5)+1)
               if comb(h,2)<=m)
rows=[set() for _ in A]
for a in range(1,T+1):
    C=comb(a,2);parents=[i for i,x in enumerate(A) if x[0]==a]
    O=sorted(opts[a])
    for i in parents:
        _,p0,s0=A[i]
        def gen(start,ch,p,s,btotal):
            if ch and s+internal(a,C-p)<=5*a:
                rows[i].add(tuple(sorted(ch)))
            if len(ch)==4:
                return
            for j in range(start,len(O)):
                p1,s1,ci=O[j]
                if p+p1>C or s+s1>5*a:
                    continue
                bnew=btotal+A[ci][0]
                if a>5 and a+bnew>21:
                    continue
                gen(j,ch+[ci],p+p1,s+s1,bnew)
        gen(0,[],p0,s0,minB[i])
        rows[i].add(())
    print('size',a,'compressed types',len(parents),'options',len(O),
          'rows',sum(len(rows[i]) for i in parents),file=sys.stderr)
assert len(A)==2399 and sum(map(len,rows))==61669
assert len(set.union(*rows))==6744
print('full arc count',len(Afull),'compressed arcs',len(A),'all rows',
      sum(map(len,rows)),'unique child multisets',len(set.union(*rows)),file=sys.stderr)
# Exact grid via unreduced integer powers, avoiding expensive Fraction gcds.
P,D=L.numerator,L.denominator
A0,B0=N-1,N
pa=[1];pb=[1]
while (D+P*T)*pa[-1]>=D*pb[-1]:
    pa.append(pa[-1]*A0);pb.append(pb[-1]*B0)
Jmax=len(pa)-1
M=4*Jmax
while len(pa)<=Jmax+M+1:
    pa.append(pa[-1]*A0);pb.append(pb[-1]*B0)
Js={}
for t in range(1,T+1):
    j=0
    while (D+P*t)*pa[j]>=D*pb[j]:
        j+=1
    Js[t]=j
def ceildiv(x,y):return (x+y-1)//y
def sqrt_upper(num,den):
    v=ceildiv(num*Q*Q,den);q=isqrt(v)
    return q+(q*q<v)
grids={}
for t,J in Js.items():
    cap=M;out=[]
    for j in range(J):
        num,den=pb[j+1]-pa[j+1],pb[j+1]
        if num*(D+P*t)>den*P*t:
            num,den=P*t,D+P*t
        U=sqrt_upper(num,den)
        assert U*U*den>=Q*Q*num
        if j:
            # R_lower <= Lt*r^cap, checked by exact cross multiplication.
            # The maximum capacity is nonincreasing with the parent bin.
            lhs0=D*(pb[j]-pa[j]);factor=P*t
            while cap>=0 and lhs0*pb[cap]>factor*pa[j+cap]:
                cap-=1
            assert cap>=0
            assert lhs0*pb[cap]<=factor*pa[j+cap]
            assert cap==M or lhs0*pb[cap+1]>factor*pa[j+cap+1]
        out.append((U,cap))
    grids[t]=out
print(len(A),Q)
for i,a in enumerate(A):
    print(Js[a[0]],len(rows[i]))
    for row in sorted(rows[i]):
        print(len(row),*row)
    for q,cap in grids[a[0]]:
        print(q,cap)
print('T',T,'N',N,'L',L,'Jmax',Jmax,'bins',sum(Js[a[0]] for a in A),
      file=sys.stderr)
