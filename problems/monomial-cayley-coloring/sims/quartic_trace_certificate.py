#!/usr/bin/env python3
"""Exact degree-14 noninteger and degree-18 monic quartic trace reduction."""
from cubic_trace_certificate import *

def golden_intervals():
 t=[(R(618033988,10**9),R(618033989,10**9)),(R(-1618033989,10**9),R(-1618033988,10**9))]
 assert all(evalpoly([-1,1,1],a)*evalpoly([-1,1,1],b)<0 for a,b in t)
 return t,list(map(neg,t))

def quartic_cases(non):
 a=2 if non else 1
 t5,u5=golden_intervals();t8=intervals(8);t16=intervals(16)
 assert all(amin(p_q(t,non)[0])>1 and amin(p_q(t,non)[1])>R(3,5) for t in t5+u5)
 assert all(amin(p_q(t,non)[0])>1 and amin(p_q(t,non)[1])>1 for t in t8)
 assert all(amin(sub(t,u))>R(9,10) for t in t5 for u in u5)
 assert all(amin(sub(t,v))>R(1,10) for t in t5+u5 for v in t8)
 L5=14 if non else 6;L8=9 if non else 6;L16=12 if non else 8
 out=set()
 for A in range(-129999,130000):
  for N in ([1,-7] if non else [1]):
   n=(1-4*A)**2-N
   if n<0 or n%8 or isqrt(n//8)**2!=n//8:continue
   Z=isqrt(n//8)
   for z in {Z,-Z}:
    def linear(t):
     P,B=p_q(t,non);H=mul(P,B)
     return H,add(add(scale(mul(H,mul(t,t)),a),mul(P,add(scale(t,A),const(z)))),const(1))
    def bound(t,L):
     H,K=linear(t);return div(sub((R(-L),R(L)),K),H)
    others=[(t,*linear(t),L) for ts,L in [(t8,L8),(t16,L16)] for t in ts]
    for t in t5:
     T=bound(t,L5)
     for u in u5:
      U=bound(u,L5)
      lo,hi=div(sub(T,U),sub(t,u))
      for b in range(ceil(lo),floor(hi)+1):
       V=sub(T,scale(t,b));W=sub(U,scale(u,b));low=max(V[0],W[0]);high=min(V[1],W[1])
       for C in range(ceil(low),floor(high)+1):
        def F(t,H,K):return add(mul(H,add(scale(t,b),const(C))),K)
        if all(amin(F(t,H,K))>L8 for t,H,K,_ in others[:4]):continue
        if all(amin(F(t,H,K))>L16 for t,H,K,_ in others[4:]):continue
        out.add((A,z,b,C))
 return sorted(out)

def quartic_poly(p,non):
 A,z,b,C=p;a=2 if non else 1
 F=conv([0,-4,0,1] if non else [0,4,0,-5,0,1],[z-2*C,A-2*b,C-2*a,b,a]);F[0]+=1
 r=len(F)-1;f=[0]*(2*r+1)
 for k,v in enumerate(F):
  for j in range(k+1):f[r-k+2*j]+=v*comb(k,j)
 assert sum(f)==1 and f==f[::-1]
 return f

EXTRA_M4={
 (-4,6,-4,5): ('P',24698,[-3491,-501,2897,-501,-3491,-2307,1791,3691,5543,5543,3691,1791,-2307]),
 (1,-1,-3,2): ('P',338,[-1,-75,-69,-83,-83,-69,-75,-1,81,35,-57,-57,35,81]),
 (25,-35,1,-13): ('P',1325986,[-11975,-35573,-16829,6999,-16829,-35573,-11975,129725,262649,262649,129725]),
}
EXTRA_N4={
 (-45,64,-12,29):('P','-13,35,-43,35,-13'),
 (-45,64,-11,28):('A','27,-7,-19,31,-19,-7,27'),
 (-16,-23,1,-8):('P','-11,-3,9,9,-3'),
 (-16,-23,2,-7):('P','3,5,3,-1,-5,-5,-1'),
 (-16,-23,3,-6):('A','-9,-3,3,9,11'),
 (-16,-23,4,-5):('A','--++---------'),
 (-16,23,-8,12):('P','+-+-+-+-+-+-+'),
 (-16,23,-7,11):('P','29,-35,29,-11,-11'),
 (-16,23,-6,10):('P','-++--+-+-+-'),
 (-16,23,-6,11):('P','+-+-+-+-+-+'),
 (-16,23,-5,10):('A','+-+-+-+-+-+-+-+-'),
 (-4,-6,3,-1):('A','--+++----++'),
 (-4,-6,4,-1):('A','++++--++---'),
 (-4,-6,4,0):('A','-1,1,3,3,3'),
 (-4,-6,5,1):('A','1,1,-1,-3,-1,1,1'),
 (-4,-6,6,2):('A','+---+++--+++-'),
 (-4,6,-4,3):('P','1,1,-3,3,-3'),
 (-1,-2,1,-1):('A','+++---++++++'),
 (-1,-2,2,-4):('A','+-++--+--+-'),
 (-1,-2,4,1):('A','1,3,3,1,-1,-1,1,1'),
 (0,-1,1,-5):('A','+-++--+--+-'),
 (0,-1,1,-3):('A','--++--+--++-'),
 (0,-1,4,1):('P','--++++++-----'),
 (0,0,-4,1):('P','+-+-+-+-+-+'),
 (0,0,-1,-1):('P','+-+-+-+-+-+-+-+'),
 (0,0,4,2):('P','---++---+++++'),
 (0,1,-1,0):('P','1,1,-3,3,-3'),
 (1,-1,-5,2):('A','+-+-+-+-+-+-+-+-'),
 (1,-1,-4,1):('P','1,1,-3,3,-3'),
 (1,-1,-3,-1):('A','1,-3,-1,1,3,-1,-1,-1'),
 (1,-1,-1,-3):('P','-++++--+-+-'),
 (1,1,1,0):('P','+------++++'),
 (1,1,5,3):('A','-5,-7,-7,-3,3,7,7,5,3,3'),
 (1,1,6,4):('A','++++++++--++--++'),
 (3,-4,-5,1):('P','+-+-+-+-+-+-+'),
 (3,-4,-5,2):('P','-++--+-+-+-'),
 (3,-4,-4,0):('P','-1,-1,3,-3,1,1,-1,1,1,-3,3'),
 (3,-4,-3,-2):('P','+-+-+-+-+-+'),
 (3,-4,-1,-2):('A','3,-3,1,3,-3,3,1'),
 (3,4,5,4):('A','+++++++++++++'),
 (3,4,6,5):('A','3,3,3,1,-1'),
 (3,4,7,6):('A','-++-----++--+'),
 (8,-11,-4,-2):('A','-1,7,-7,1,5,-7,5'),
 (8,-11,-3,-3):('A','-3,-7,7,3,-9'),
 (8,11,6,7):('A','-1,-3,-3,-3,-3,-3,-1'),
 (8,11,7,8):('A','-7,-9,-7,-3,3'),
 (8,11,8,9):('A','+++++++++++++'),
 (25,-35,-1,-12):('A','3,7,-7,-3,9'),
 (25,-35,0,-13):('P','+-+-+-+-+-+'),
 (25,35,8,16):('A','-29,-23,-9,9,23'),
 (25,35,9,17):('A','-3,-9,-13,-15,-13,-9,-3'),
 (25,35,10,18):('A','-7,-3,3,7,9'),
 (95,134,19,57):('A','+------------++-'),
 (95,134,20,58):('A','+++++++++++'),
}

def from_rhs(f,entry):
 kind,word=entry;w=list(map(int,word.split(','))) if ',' in word else [1 if t=='+' else -1 for t in word]
 assert all(t%2 for t in w)
 D,B=adj_scaled(matrix(f,len(w),kind=='A'))
 return kind,2*D,[sum(x*y for x,y in zip(row,w)) for row in B]

def run4(non):
 C=quartic_cases(non);k=3 if non else 4;n=0;bad=[]
 for p in C:
  f=quartic_poly(p,non);cert=(from_rhs(f,EXTRA_N4[p]) if non and p in EXTRA_N4 else EXTRA_M4.get(p) if not non else None) or search(f,k)
  if cert is None:bad.append(p);continue
  n+=verify(f,cert,k)
 print('noninteger' if non else 'monic','cases',len(C),'covered',len(C)-len(bad),'shifts',n,'remaining',bad,flush=True)
 assert bad==([(-4,6,-5,4),(-1,2,-2,1),(0,-1,2,0)] if non else [])
 return bad

if __name__=='__main__':
 import sys
 run4('--noninteger' in sys.argv)
