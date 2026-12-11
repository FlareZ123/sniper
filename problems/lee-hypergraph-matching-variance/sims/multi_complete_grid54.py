#!/usr/bin/env python3
"""Representative-contact certificate for complete-cross modules.
Usage: python3 multi_complete_grid54.py [rank=4] [grid=256] [L=3/2]
Default rank 3 uses L=3. Emits exact integer checker input.
"""
import sys
from itertools import combinations_with_replacement
from math import comb,factorial,isqrt
from fractions import Fraction as F
K=int(sys.argv[1]) if len(sys.argv)>1 else 4
N=int(sys.argv[2]) if len(sys.argv)>2 else 256
L=F(sys.argv[3]) if len(sys.argv)>3 else (F(3,2) if K==4 else F(3))
assert 2<=K<=5 and N>=2 and L>0
Q=10**9
A=[(a,b) for a in range(1,K) for b in range(1,K)]
Z=lambda a,b:sum(comb(a,j)*comb(b,j)*factorial(j)*L**j for j in range(min(a,b)+1))
Wmax=[Z(b,K)-1 for a,b in A]
rows=[];W=set(Wmax)
for i,(a,b) in enumerate(A):
    R=[]
    for d in range(1,K-a+1):
        for ch in combinations_with_replacement(range(len(A)),d):
            if sum(A[j][1] for j in ch)>K-a:continue
            cs=sorted([b]+[A[j][0] for j in ch])
            w=Z(cs[0],cs[1])-1;assert w<=Wmax[i]
            R.append((w,ch));W.add(w)
    rows.append(R)
W=sorted(W);WM={w:i for i,w in enumerate(W)}
print('types',len(A),'rows',sum(map(len,rows)),'unique child multisets',
      len({ch for R in rows for w,ch in R}),'activities',W,file=sys.stderr)
if K==4:assert len(A)==9 and sum(map(len,rows))==147
if K==3:assert len(A)==4 and sum(map(len,rows))==18
A0,B0=N-1,N
pa=[1];pb=[1]
w=max(W);P,D=w.numerator,w.denominator
while (D+P)*pa[-1]>=D*pb[-1]:
    pa.append(pa[-1]*A0);pb.append(pb[-1]*B0)
Jmax=len(pa)-1;M=(K-1)*Jmax
while len(pa)<=Jmax+M+1:
    pa.append(pa[-1]*A0);pb.append(pb[-1]*B0)
Js={};grids={}
for w in W:
    P,D=w.numerator,w.denominator;j=0
    while (D+P)*pa[j]>=D*pb[j]:j+=1
    J=Js[w]=j;cap=M;out=[]
    for j in range(J):
        num,den=pb[j+1]-pa[j+1],pb[j+1]
        if num*(D+P)>den*P:num,den=P,D+P
        v=(num*Q*Q+den-1)//den;u=isqrt(v);u+=u*u<v
        assert u*u*den>=Q*Q*num
        if j:
            lhs0=D*(pb[j]-pa[j])
            while lhs0*pb[cap]>P*pa[j+cap]:
                cap-=1;assert cap>=0
            assert lhs0*pb[cap]<=P*pa[j+cap]
            assert cap==M or lhs0*pb[cap+1]>P*pa[j+cap+1]
        out.append((u,cap))
    grids[w]=out
print(len(A),Q,len(W))
for w in W:
    print(Js[w]);print(*[cap for u,cap in grids[w]])
for i,a in enumerate(A):
    w=Wmax[i];print(Js[w],len(rows[i]))
    for wr,ch in rows[i]:print(WM[wr],len(ch),*ch)
    print(*[u for u,cap in grids[w]])
print('K',K,'N',N,'L',L,'Jmax',Jmax,'bins',sum(Js[w] for w in Wmax),file=sys.stderr)
