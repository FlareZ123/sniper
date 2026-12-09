#!/usr/bin/env python3
"""Exact certificate: no golden-root graph of order 33 and elimination cap 3."""
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations,chain
from math import gcd,lcm
from functools import reduce
import subprocess,tempfile

def mul(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for j in range(6,3,-1):c[j-4]-=c[j];c[j-2]-=3*c[j]
 return tuple(c[:4])
P=(1,1,0,0);Pinv=tuple(F(x,5) for x in (4,-4,1,-1));X=(0,1,0,0);H=(0,3,0,1)
def power(x,j):
 if j<0:assert x==P;return power(Pinv,-j)
 y=(1,0,0,0)
 for i in range(j):y=mul(y,x)
 return y

def shapes(m):
 out={(0,0,(1,0,0,0))}
 for k in range(1,m+1):
  for d in range(2,2*k+1):
   for e in combinations(combinations(range(d),2),k):
    if len(set(chain.from_iterable(e)))<d:continue
    c=[0]*(d+1)
    for mask in range(1<<d):
     if not any(mask>>i&1 and mask>>j&1 for i,j in e):c[mask.bit_count()]+=1
    a=max(i for i,v in enumerate(c) if v)
    w=tuple(sum(c[j]*power(X,j)[i] for j in range(a+1)) for i in range(4))
    out.add((a,d-a,w))
 return sorted(out)

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def inverse(M):
 n=len(M);A=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for j in range(n):
  k=next(k for k in range(j,n) if A[k][j]);A[j],A[k]=A[k],A[j];v=A[j][j];A[j]=[x/v for x in A[j]]
  for k in range(n):
   if k!=j:
    v=A[k][j];A[k]=[a-v*b for a,b in zip(A[k],A[j])]
 return [row[n:] for row in A]

ENC='1:-1000,1000,-1000,1000;2:-1000,1000,-1000,0;1:-1000,1000,1000,-200;1:-193,781,1000,-1000;1:-120,792,1000,-1000;1:71,443,160,-1000;1:73,398,-55,-1000;1:53,400,-136,-1000;1:63,398,-107,-1000;7:-;10:58,397,-141,-1000;1:58,397,-143,-1000;1:-5,1000,959,-1000;1:159,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0'
PIV={11:[(2,0),(0,2),(1,2),(0,3),(3,8),(7,8),(-1,3)],12:[(3,0),(1,2),(0,6),(0,7),(4,8),(8,8),(-1,3)],13:[(4,0),(1,6),(0,7),(0,8),(5,8),(9,8),(-1,3)],14:[(5,0),(3,3),(1,7),(0,8),(1,8),(6,8),(10,8)],15:[(6,0),(4,3),(2,7),(1,8),(2,8),(7,8),(11,8)],16:[(7,0),(5,3),(3,7),(2,8),(3,8),(8,8),(12,8)],17:[(8,0),(6,3),(4,7),(3,8),(4,8),(9,8),(13,8)]}
EXPECTED={11:(8021591,1479608,0),12:(122,0,0),13:(0,0,0),14:(217631919,764,0),15:(2337063,4,0),16:(1530,1,0),17:(0,0,0)}

def generate(r,sh,N=33):
 t=N-r;dim=7;cs=[(a,s) for s,(al,ta,w) in enumerate(sh) for a in range(r-al)]+[(-1,k) for k in range(1,4)];A=[];cost=[]
 for a,s in cs:
  if a>=0:
   al,ta,w=sh[s];A.append(mul(power(P,a-r),w)+tuple(int(ta<k) for k in range(1,4)));cost.append(1)
  else:A.append((0,)*4+tuple(-int(k==s) for k in range(1,4)));cost.append(0)
 target=H+(1,2,3);piv=[cs.index(c) for c in PIV[r]];B=inverse([[A[j][i] for j in piv] for i in range(dim)])
 q=[tuple(dot(row,v) for row in B) for v in A];h=tuple(dot(row,target) for row in B);pc=[cost[i] for i in piv];sl=[c-dot(pc,v) for c,v in zip(cost,q)];assert min(sl)>=0
 budget=t-dot(pc,h);assert budget>=0
 den=lcm(budget.denominator,*(x.denominator for x in sl));S=int(budget*den);ix=sorted((i for i,s in enumerate(sl) if 0<s<=budget),key=lambda i:sl[i]);w=[int(sl[i]*den) for i in ix];g=reduce(gcd,w+[S]);assert g>0;w=[a//g for a in w];S//=g
 zero=[i for i,s in enumerate(sl) if not s and i not in piv];L=lcm(*(x.denominator for v in q for x in v),*(x.denominator for x in h));Q=[tuple(int(x*L) for x in v) for v in q];z0=tuple(int(x*L) for x in h)
 rows=[[dim,t,len(ix),len(zero),len(cs),S,L],piv,pc,z0]+[[i,cost[i],a,*Q[i]] for i,a in zip(ix,w)]+[[i,cost[i],0,*Q[i]] for i in zero]
 return '\n'.join(' '.join(map(str,row)) for row in rows)+'\n'

def main():
 sh=shapes(3);assert len(sh)==9;ds=[]
 for v in ENC.split(';'):
  k,d=v.split(':');ds.extend([None if d=='-' else tuple(map(int,d.split(',')))]*int(k))
 assert len(ds)==33
 with tempfile.TemporaryDirectory() as d:
  exe=Path(d)/'hall';subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('golden-ratio-hall-enum-agent12.cpp')),'-o',str(exe)],check=True)
  for r,D in enumerate(ds,1):
   if D is None:
    inp=generate(r,sh);res=subprocess.run([str(exe)],input=inp,text=True,capture_output=True,check=True);print(r,res.stdout.strip(),flush=True)
    assert res.stdout.splitlines()==['DONE '+' '.join(map(str,EXPECTED[r]))]
   else:
    cols=[(ta,mul(power(P,a-r),w)) for al,ta,w in sh for a in range(r-al)]
    assert dot(D,H)>sum(max(dot(D,v) for ta,v in cols if ta<=j) for j in range(33-r))
 print('PASS all 33 clique sizes')
if __name__=='__main__':main()
