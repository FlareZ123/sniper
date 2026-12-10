from mixed69 import *
from math import lcm,prod

def genlift():
 for m in range(5,4096,2):
  if len(factor(m))==1 and factor(m)[0][0]==3:continue
  for s in range(2,(m-1)//2+1):
   if m>=256 and s>=8:continue
   yield m,s
