#!/usr/bin/env python3
"""Exact D=13 exclusion for first-zero-one four-pair threshold cores."""
from fractions import Fraction
D=13; W=2*D+1

def endpoints():
 out=[]
 for b in range(1,D):
  for h in range(2,D):
   for bp in range(b+1,D):
    for hp in range(b+2,h):
     if h<bp+2 or b+h>D-2 or bp+hp>D-2: continue
     K=(bp-b)*h*(hp-1)-b*(bp+1)*(h-hp)
     if K<=0: continue
     num=2*h*hp*(bp-b)
     if num%K: continue
     t=num//K
     if t<5: continue
     Z=t*(b+1)-hp*(t-2-4*b); N=2*b*hp*W*W*(t+2)
     out.append((b,h,bp,hp,t,K,Z,N,Fraction(N,Z)))
 return out

def q(t,z): return 8*z*z+t*(4*z-1)

def main():
 rows=endpoints()
 assert len(rows)==19
 positive=[r for r in rows if r[6]>0 and r[8].denominator==1 and r[8]>0]
 expected=[
  (1,6,2,3,12,3,6,61236,10206),
  (1,6,3,3,6,12,12,34992,2916),
  (1,8,3,3,8,12,10,43740,4374),
  (1,9,2,4,6,12,12,46656,3888),
  (1,9,3,3,9,12,9,48114,5346),
  (1,9,5,3,6,36,12,34992,2916),
  (1,10,3,3,10,12,8,52488,6561),
  (2,6,3,4,24,2,16,303264,18954),
  (2,8,3,5,10,8,30,174960,5832),
  (2,8,4,4,16,8,24,209952,8748),
  (2,8,5,4,8,24,32,116640,3645),
  (2,9,4,4,36,4,4,443232,110808),
  (3,8,5,5,16,10,54,393660,7290),
 ]
 got=[r[:8]+(r[8].numerator,) for r in positive]
 assert got==expected, got
 count=0
 for b,h,bp,hp,t,K,Z,N,T in positive:
  R=int(T)-(t+2)*D*W
  for f in range(1,D-b-h):
   a,bcoef,c=q(t,D-b),q(t,f+h),q(t,h)
   for x in range(R//a+1):
    for y in range((R-a*x)//bcoef+1):
     rem=R-a*x-bcoef*y
     assert rem<0 or rem%c!=0, (b,h,bp,hp,t,f,x,y,rem//c)
   count+=1
 assert count==32
 assert 2844*2+2204*6+1908*49==112404
 print("PASS D=13: 19 endpoint candidates; 13 positive integral T rows; 32 exact nonnegative-integer exclusions")
 print("D=14 scalar obstruction has a nonnegative solution (2,6,49); further invariants are required")
if __name__=="__main__": main()
