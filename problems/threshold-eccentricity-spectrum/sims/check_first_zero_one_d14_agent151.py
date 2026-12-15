#!/usr/bin/env python3
"""Exact D=14 endpoint, scalar-run, and first-moment obstruction replay."""
from fractions import Fraction
D=14; W=2*D+1

def q(t,z): return 8*z*z+t*(4*z-1)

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
     Z=t*(b+1)-hp*(t-2-4*b)
     N=2*b*hp*W*W*(t+2)
     out.append((b,h,bp,hp,t,K,Z,N,Fraction(N,Z)))
 return out

def solve_moments(xs,S0,M,N):
 x1,x2,x3=xs
 A=[[Fraction(1),Fraction(1),Fraction(1),Fraction(S0)],
    [Fraction(x1),Fraction(x2),Fraction(x3),Fraction(M)],
    [Fraction(x1*x1),Fraction(x2*x2),Fraction(x3*x3),Fraction(N)]]
 for i in range(3):
  p=next((j for j in range(i,3) if A[j][i]),None)
  if p is None: return None
  A[i],A[p]=A[p],A[i]
  v=A[i][i]; A[i]=[x/v for x in A[i]]
  for j in range(3):
   if j!=i:
    v=A[j][i]; A[j]=[A[j][k]-v*A[i][k] for k in range(4)]
 return tuple(A[i][3] for i in range(3))

def main():
 rows=endpoints()
 assert len(rows)==23
 positive=[r for r in rows if r[6]>0 and r[8].denominator==1 and r[8]>0]
 expected=[
  (1,6,2,3,12,11774),(1,6,3,3,6,3364),(1,8,3,3,8,5046),
  (1,9,5,3,6,3364),(1,10,3,3,10,7569),(2,6,3,4,24,21866),
  (2,8,3,5,10,6728),(2,8,4,4,16,10092),(2,8,5,4,8,4205),
  (2,9,4,4,36,127832),(3,8,5,5,16,8410),(3,9,5,6,6,3364)]
 got=[r[:5]+(r[8].numerator,) for r in positive]
 assert got==expected, got
 scalar=[]
 for b,h,bp,hp,t,K,Z,N,Tfrac in positive:
  T=int(Tfrac); R=T-(t+2)*D*W
  for f in range(1,D-b-h):
   d=D-b-h-f
   A,B,C=q(t,D-b),q(t,f+h),q(t,h)
   for c in range(1,R//A+1):
    for e in range(1,(R-A*c)//B+1):
     rem=R-A*c-B*e
     if rem>0 and rem%C==0:
      g=rem//C
      if g>0: scalar.append((b,h,bp,hp,t,f,c,e,g,d))
 assert scalar==[(2,9,4,4,36,1,2,6,49,2)], scalar
 b,h,bp,hp,t,f,c,e,g,d=scalar[0]
 S0=c+e+g
 M=b*c+(b+d)*e+(D-h)*g
 N=b*b*c+(b+d)**2*e+(D-h)**2*g
 assert (S0,M,N)==(57,273,1329)
 candidate=[]
 for dp in range(1,D-bp-hp):
  sol=solve_moments((bp,bp+dp,D-hp),S0,M,N)
  candidate.append((dp,sol))
 expected_solutions=[
  (1,(Fraction(14),Fraction(213,5),Fraction(2,5))),
  (2,(Fraction(127,4),Fraction(213,8),Fraction(-11,8))),
  (3,(Fraction(113,3),Fraction(71,3),Fraction(-13,3))),
  (4,(Fraction(325,8),Fraction(213,8),Fraction(-41,4))),
  (5,(Fraction(212,5),Fraction(213,5),Fraction(-28)))]
 assert candidate==expected_solutions, candidate
 assert all(not all(x.denominator==1 and x>0 for x in sol) for _,sol in candidate)
 print("PASS D=14: 23 endpoints; 12 positive-integral T rows; unique scalar solution")
 print("PASS common S,M,N moments: d'=1 is nonintegral; d'=2..5 force a negative zero-run mass")

if __name__=="__main__": main()
