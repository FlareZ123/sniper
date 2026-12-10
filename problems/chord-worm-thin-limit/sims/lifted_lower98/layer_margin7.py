#!/usr/bin/env python3
"""Exact per-height asymmetric trapezoid constraints and improved height caps."""
from profile_range7 import *

@lru_cache(maxsize=16384)
def margin_profile(h,D):
 assert 0<=h<=F(1,2) and D>=0
 p=(1-sqfloor(1-4*h*h,10**6))/2
 return max(1-4*h*h,1-D-p-2*h*h)

@lru_cache(maxsize=16384)
def margin_height(T,Wgrid,Dgrid,N=64):
 # Wgrid/1000 <= actual width <= 1+Dgrid/1000.
 W=F(Wgrid,GRID);D=F(Dgrid,GRID);H=2*T/W;stack=[(F(0),W)];area=F(0)
 for j in range(1,N//2):
  x=F(j,N);y=margin_profile(x,D)
  while len(stack)>=2:
   a,b=stack[-2];c,d=stack[-1]
   if (d-b)*(x-c)>(y-d)*(c-a):break
   area-=(c-a)*(b+d)/2;stack.pop()
  a,b=stack[-1];area+=(x-a)*(y+b)/2;stack.append((x,y))
  H=min(H,x+2*(T-area)/y)
 return F(ceil(H*10**6),10**6)

def lower_width_margin(T,D):
 ans=F(0)
 for k in range(1,1+floor(D*GRID)):
  d=F(k,GRID);H=min(height_cap(T,GRID),margin_height(T,GRID,k))
  if H>=0 and H*H>=F(9,16)*d and T+H*d-d*sqfloor(d)/2<F(787,2000):ans=d
 return 1+ans

if __name__=='__main__':
 for T in (F(369,1000),F(37,100),F(3,8),F(38,100)):
  D=width_cap(T);print('T',T,'width',lower_width(T,D),lower_width_margin(T,D),'Wmax',1+D)
  for d in (F(1,20),F(1,10),F(1,8)):
   print('delta',d,'H previous',float(height_cap(T,GRID)), 'new',float(margin_height(T,GRID,ceil(d*GRID))))
