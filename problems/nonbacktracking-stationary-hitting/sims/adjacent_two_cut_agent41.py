"""Exact bridge for adjacent root-shore ports and high-cut metric completions.
Uses the pinned A57 genuine/metric checkers and A41 polynomial utilities.
See adjacent-two-cut-agent41.md for the graph reductions.
"""
from fractions import Fraction as F
from math import ceil,lcm
from functools import lru_cache
import sole_two_cut_agent41 as s
import nb_cap8_highcut_metric_agent57 as m
from sole_two_cut_agent41 import add,sc,mul,pw,one,a,b,matrix,matmul,transform,terms,R,W,DA,DB,high
# Two length-two completions.
x=add(sc(one,2),a);y=add(sc(one,2),b);D=add(y,a)
H=mul(mul(pw(x,2),pw(y,2)),pw(D,2))
PA=mul(mul(mul(b,x),pw(y,2)),D);QA=mul(mul(b,add(D,x)),pw(y,2))
PB=mul(mul(mul(a,pw(x,2)),y),D);QB=mul(mul(a,add(D,y)),pw(x,2))
aa=pw(add(one,a),2);bb=pw(add(one,b),2)
Z=add(mul(mul(add(aa,bb),pw(x,2)),pw(y,2)),sc(mul(add(mul(add(aa,one),pw(y,2)),mul(add(bb,one),pw(x,2))),pw(D,2)),-1))
HM=matrix(sc(H,3))

@lru_cache(None)
def bases(alow,blow):
 f1,u,du,f2=terms(a,PA,QA,alow);g1,v,_,g2=terms(b,PB,QB,blow)
 return tuple((matrix(add(sc(Z,3),f,g)),matrix(u if i==0 else {}),matrix(du if i==0 else {}),matrix(v if j==0 else {})) for i,f in enumerate((f1,f2)) for j,g in enumerate((g1,g2)))

def bernstein(lo,hi,bl,bh,limit,U,V,du):
 assert lo<=hi<=1 and bl<=bh and (bh<=1 or bl>=1)
 den=lcm(limit.denominator,U.denominator,V.denominator,du.denominator)
 L,U,V,du=(int(x*den) for x in (limit,U,V,du))
 A=transform(DA,lo,hi);BT=tuple(zip(*transform(DB,bl,bh)))
 for f,u,d,v in bases(True,bh<=1):
  P=tuple(tuple(L*HM[i][j]-den*f[i][j]-U*u[i][j]-du*d[i][j]-V*v[i][j] for j in range(DB+1)) for i in range(DA+1))
  q=matmul(matmul(A,P),BT)
  if min(min(row) for row in q)>0:return True
 return False

DELTA=1-m.R
EXCESS=F(4,3)-m.R
EPS=F(1,1000)

def metric_margin(a,b,z,lens,rootport=None):
 sn=len(lens);n=a+b+z
 assert n>=11
 vals=[(m.G[4]*a+m.G[6]*b+m.G[8]*z+m.CONST+m.S*sn)/3,
       (m.target(a,b,z)-m.bound(a,b,z,sn))/3]
 vv=[]
 for es in m.edge_profiles(a,b,z,sn):
  if rootport is not None and a and es[0][0]!=int(rootport):continue
  if rootport is not None and b and es[0][1]!=int(rootport):continue
  qref=(lambda K:m.qlam(a,b,z,sn,K)) if n<=35 else None
  bases=(10,12,14,16,18) if qref else (10,)
  us=[m.length_bound(a,b,z,sn,es,lens,B,qref) for B in bases]
  if us[0] is not None:vv.append(min(us))
 if vv:vals.append((m.target(a,b,z)-max(vv))/3)
 return max(vals)

def profile(k,n):
 return {2:(0,0,n,(2,2)),4:(1,0,n-1,(2,)),6:(0,1,n-1,(2,))}[k]

def small_A(k,rootport):
 a,b,z,lens=profile(k,100);slen=len(lens)
 c=m.CONST+m.G[4]*a+m.G[6]*b+m.S*slen-m.G[8]*(a+b)
 tail=ceil((3*DELTA-c)/m.G[8]);assert (m.G[8]*tail+c)/3>=DELTA
 small={}
 for n in range(21 if k==2 else 22,tail):
  v=metric_margin(*profile(k,n),rootport=rootport)
  assert v>0,(k,n,rootport,v)
  if v<DELTA:small[n]=v
 print('A',k,rootport,'tail',tail,'small',len(small),min(small),max(small),flush=True)
 return small

def small_B():
 tail=1+ceil((3*DELTA-high.INTERCEPT[2])/high.GAP)
 assert tail-1>=high.START_N[2]
 assert (high.GAP*(tail-1)+high.INTERCEPT[2])/3>=DELTA
 small={}
 for nb in range(23,tail):
  v=max(min(high.endpoint_margins(nb,2))/3,metric_margin(0,0,nb-1,(2,)))
  assert v>0,(nb,v)
  if v<DELTA:small[nb]=v
 print('B tail',tail,'small',len(small),min(small),max(small),flush=True)
 return small

def universal():
 # 3H times (-1/3 minus the universal F1+F1+Z upper bound).
 f,u,_,_=terms(a,PA,QA,False);g,v,_,_=terms(b,PB,QB,False)
 p=add(sc(H,-1),sc(Z,-3),sc(f,-1),sc(u,-1),sc(g,-1),sc(v,-1))
 assert p=={(4,0):2,(3,1):4,(3,0):16,(2,2):2,(2,1):24,(2,0):48,(1,3):4,(1,2):24,(1,1):64,(1,0):64,(0,4):2,(0,3):16,(0,2):48,(0,1):64,(0,0):32}
 assert min(p.values())>0

def main():
 universal()
 # Use the same exact recurrence incrementally rather than recomputing from 0.
 for p in (1,2,3,4,5,6,7):
  for n in range(2,35):assert s.flow(n,p)==high.flowlength(n,p)==m.L(n,p)
 high.flowlength=m.L=s.flow
 B=small_B();count=nodes=0
 expected={(2,False):352,(4,False):802,(4,True):603,(6,False):704,(6,True):507}
 for k in (2,4,6):
  for rootport in ((False,) if k==2 else (False,True)):
   A=small_A(k,rootport);pc=bc=0
   for na,ma in A.items():
    n=na+(1 if k==2 else 0) # original rooted shore order
    if k==2:U=F(1);du=F(0);a1=W(n,6)
    elif rootport:
     U=W(n,6);alt=F(1,k-2)+R(n-1,8-k//2)
     a1=min(W(n,k-2),alt/(1+alt));du=max(F(0),a1-U)
    else:U=max(W(n,6),W(n,k-1));a1=W(n,6);du=F(0)
    # Adjacent port endpoints have these degrees in the rooted shore.
    a0=m.ell(k-1 if rootport else 7,7)
    for nb,mb in B.items():
     if ma+mb>=DELTA:continue
     pc+=1;V=W(nb-1,6);b1=R(nb-1,7);b0=F(1,4)
     limit=ma+mb-EXCESS-EPS
     bb=[b0]+([F(1)] if b0<1<b1 else [])+[b1]
     for bl,bh in zip(bb,bb[1:]):
      assert bernstein(a0,a1,bl,bh,limit,U,V,du),(k,rootport,na,nb,bl,bh)
      bc+=1
   assert pc==expected[k,rootport] and bc==2*pc
   count+=pc;nodes+=bc
   print('CASE',k,rootport,'pairs',pc,'rectangles',bc,flush=True)
 assert (count,nodes)==(2968,5936)
 print('PASS',count,'order/port pairs',nodes,'rectangles; margin >=',EPS,flush=True)
if __name__=='__main__':main()
