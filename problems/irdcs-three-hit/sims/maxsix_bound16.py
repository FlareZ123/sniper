#!/usr/bin/env python3
"""Exact signed-weight certificates for every three-hit IRDCS.
Only standard-library Fraction arithmetic, no optimizer or sampling.
A16: at least 6.4% of points asymptotically belong to rows with >=6 hits.
Also independently checks A14's original max-five obstruction.
"""
from fractions import Fraction as Q
from itertools import pairwise
from math import ceil, floor
from functools import lru_cache

Y=(-757,215,863,1302,1742,2204,2669,3007,3254,3335,3251,2843,2339,1582,727,-307,-1362,-2087,-2652,-3074,-3314)
# Each right endpoint is the next left endpoint; final endpoint is 1.
F_RAW=[('0',0,0),('1/9',-20360,2350),('9/80',-18600,2152),('23/200',-14200,1646),('823/7100',0,0),('473/3640',3640,-473),('13/100',8040,-1045),('21/160',-18360,2420),('121/918',0,0),('71/490',15680,-2272),('29/200',-3520,512),('8/55',0,0),('1/6',43120,-2118),('27/160',27440,528),('17/100',2040,4846),('7/40',-240,5245),('11/60',-15480,8039),('3/16',-23320,9509),('23/120',-21880,9233),('31/160',-21720,9202),('1/5',-21880,9234),('49/240',-21640,9185),('241/1160',-20480,8944),('5/24',-20360,8919),('17/80',-28040,10551),('13/60',-45440,14321),('7/32',-45280,14286),('9/40',-9240,6177),('263/1120',-7000,5651),('19/80',-14760,7494),('1/4',-14720,7484),('31/120',-25640,10305),('2991/11560',-14080,7314),('97/370',-12600,6926),('21/80',-12360,6863),('11/40',-11400,6599),('99/355',-2880,4223),('23/80',-10160,6316),('5/16',-20320,9491),('959/2980',-14360,7573),('13/40',-6200,4921),('283/864',-1880,3506),('27/80',-9560,6098),('7/20',-9640,6126),('29/80',-35480,15493),('31/80',-48760,20639),('33/80',-56040,23642),('11821/28020',0,0)]
Y14=(-10,6,16,25,31,32,25,12,-10,-20,-26)
F14_RAW=[('0',0,0),('1/6',400,-6),('17/100',100,45),('7/40',-140,87),('11/60',-320,120),('1/5',-400,136),('13/60',-760,214),('161/740',-20,53),('9/40',-220,98),('1/4',-100,68),('4/15',-160,84),('11/40',-120,73),('3/10',-160,85),('13/40',-200,98),('3/8',-480,203),('2/5',-440,187),('17/40',0,0)]

def pieces(raw):
 return [(Q(a),Q(raw[i+1][0]) if i+1<len(raw) else Q(1),Q(m),Q(b)) for i,(a,m,b) in enumerate(raw)]

def W(y,x):
 D=2*(len(y)-1);z=D*min(x,1-x);i=z.numerator//z.denominator;f=z-i
 assert 0<=z<=D//2
 return y[i]*(1-f)+(y[i+1]*f if f else 0)

def phases(t,D,k):
 lo=max(Q(0),1-k*t);hi=min(t,1-(k-1)*t)
 if lo>hi:return []
 return sorted({lo,hi}|{Q(h,D)-j*t for j in range(k) for h in range(D+1) if lo<=Q(h,D)-j*t<=hi})

@lru_cache(None)
def maxrow(y,t,k):
 D=2*(len(y)-1)
 return max(sum(W(y,u+j*t) for j in range(k)) for u in phases(t,D,k))

def tnodes(D,k):
 lo,hi=Q(1,k+1),Q(1,k-1)
 return {Q(i,D*j) for j in range(1,k+2) for i in range(ceil(lo*D*j),floor(hi*D*j)+1)}|{lo,hi}

def verify(y,raw,H,penalty):
 E=pieces(raw);D=2*(len(y)-1)
 assert E[0][0]==0 and E[-1][1]==1 and all(p[1]==q[0] for p,q in pairwise(E))
 assert all(a<b and m*a+c>=0 and m*b+c>=0 for a,b,m,c in E)
 tests=0
 # Between successive nodes every feasible phase candidate remains feasible,
 # and its total weight is affine. All W knots and F knots are included.
 for k in range(3,H+1):
  lo,hi=Q(1,k+1),Q(1,k-1)
  T=sorted(tnodes(D,k)|{a for a,_,_,_ in E if lo<=a<=hi})
  cut=penalty*k if k>=6 else 0
  for a,b in pairwise(T):
   mid=(a+b)/2
   _,_,m,c=next(p for p in E if p[0]<=mid<p[1])
   assert maxrow(y,a,k)-cut<=m*a+c,(k,a)
   assert maxrow(y,b,k)-cut<=m*b+c,(k,b)
   tests+=2
  for t in T:
   assert maxrow(y,t,k)-cut<=max(m*t+c for a,b,m,c in E if a<=t<=b)
   tests+=1
 print('envelope',H,'pieces',len(E),'exact endpoint comparisons',tests)
 return E

def quadrature_data(y,E):
 D=2*(len(y)-1);w=y+y[-2::-1]
 Iw=Q(y[0]+y[-1]+2*sum(y[1:-1]),D)
 If=sum((b-a)*(m*(a+b)/2+c) for a,b,m,c in E)
 vw=sum(D*abs(w[i+1]-2*w[i]+w[i-1]) for i in range(1,D))
 vf=sum(abs(p[2]-q[2]) for p,q in pairwise(E))
 jumps=[(q[0],q[2]*q[0]+q[3]-p[2]*q[0]-p[3]) for p,q in pairwise(E) if q[2]*q[0]+q[3]!=p[2]*q[0]+p[3]]
 J=sum(abs(j) for _,j in jumps)
 assert E[0][3]==0 and E[-1][2]+E[-1][3]==0
 return Iw,Iw-If,vw,vf,jumps,-y[0]-J/2,Q(vw+vf,8)

def longer():
 D=40;S=1000
 maximum=max(maxrow(Y,t,k)/k for k in range(13,41) for t in tnodes(D,k))
 assert maximum==Q(2918,3)<S
 Iw=Q(Y[0]+Y[-1]+2*sum(Y[1:-1]),D);s=D*(Y[1]-Y[0]);w=Y+Y[-2::-1];vw=sum(D*abs(w[i+1]-2*w[i]+w[i-1]) for i in range(1,D))
 # For k>=41, t<=1/40; both tails lie in the first linear piece.
 # The trapezoid hinge bound on a grid of step t gives this bound for
 # t*sum W - 1000*k*t, valid uniformly in the two fractional end gaps.
 assert Iw-S+abs(Y[0]-S)*Q(1,40)+(Q(max(s,0),4)+Q(vw,8))*Q(1,40)**2==Q(-3171,80)<0
 print('longer rows: maximum average k=13..40',maximum,'; analytic tail k>=41 PASS')

def finite14():
 def impossible(n):
  rows=[];by=[[] for _ in range(n)]
  for d in range(2,(n-1)//2+1):
   for a in range(1,min(d,n-2*d)+1):
    p=tuple(range(a,n+1,d))
    if len(p)>5:continue
    mask=sum(1<<(x-1) for x in p);i=len(rows);rows.append((mask,1<<d))
    for x in p:by[x-1].append(i)
  @lru_cache(None)
  def dfs(left,used):
   if not left:return True
   C=min(([i for i in by[x] if not rows[i][1]&used and rows[i][0]&left==rows[i][0]] for x in range(n) if left>>x&1),key=len)
   return any(dfs(left^rows[i][0],used|rows[i][1]) for i in C)
  assert not dfs((1<<n)-1,0)
  return dfs.cache_info().currsize
 E=pieces(F14_RAW);res=[]
 for n in range(1,54):
  vals=[Q(0)]+[W(Y14,Q(x,n+1)) for x in range(1,n+1)]
  cap=sum(max([Q(0)]+[sum(vals[x] for x in range(a,n+1,d)) for a in range(1,min(d,n-2*d)+1) if (n-a)//d+1<=5]) for d in range(2,(n-1)//2+1))
  if cap>=sum(vals):res.append((n,impossible(n)))
 assert [n for n,_ in res]==[1,9,10,11,17,23,29]
 assert sum(v for n,v in res)==44
 print('A14 finite residual: 46 capacity exclusions; 7 complete searches',res)

def main():
 E=verify(Y,F_RAW,12,1000);a,g,vw,vf,jumps,c,v=quadrature_data(Y,E)
 assert a==Q(35631,40) and g==Q(44582638848527804993483,695610591103113285600)>64
 assert (vw,vf)==(250720,495840)
 assert jumps==[(Q(1,9),Q(790,9)),(Q(1,6),Q(15206,3))]
 assert c==Q(-16391,9) and v==93320
 assert 64*55+c-v/55>0
 longer();print('A16 PASS: 1000 R >= 64 M - 16391/9 - 93320/M; exact leading coefficient',g)
 E14=verify(Y14,F14_RAW,5,0);a,g,vw,vf,jumps,c,v=quadrature_data(Y14,E14)
 assert a==Q(99,10) and g==Q(82877,133200) and (vw,vf)==(2400,3560)
 assert jumps==[(Q(1,6),Q(182,3))] and c==Q(-61,3) and v==745
 finite14();print('A14 independent ACCEPT: original max-five and quantitative bound')
if __name__=='__main__':main()
