#!/usr/bin/env python3
"""Deterministic geometry diagnostic, not used as a proof.
Enumerate the saturation-set classification through a chosen cyclic order;
then randomly sample actual remainder data of admissible rectangles.
"""
from math import gcd
from random import Random
import argparse
from collections import Counter


def classification(max_g):
    n=0; cases=Counter()
    for g in range(3,max_g+1):
      for lam in range(1,g):
       if gcd(lam,g)!=1:continue
       m=[lam*j%g for j in range(g)]
       M=[max(m[:j+1]) for j in range(g)]
       for b in range(2,g):
        a=g+1-b
        for b0 in range(b-1):
         if M[b0]>b-2:continue
         J=b-b0
         x=m[J-1]
         # exact prefix shape fixes I from the maximum.
         I=M[b]-b+2
         if not(2<=I<=a and x<I):continue
         if any(m[j]<=a for j in range(1,J-1)):continue
         if any(m[j]<I for j in range(J,b+1)):continue
         assert set(m[1:b+1])=={x}|set(range(I,I+b-1))
         n+=1
         if a==2:
          assert I==2 and x==1
          cases['a2']+=1
         elif b==2:
          assert J==2 and I==2*x
          cases['b2']+=1
         elif b==3:
          assert lam==1 and I==2 and J==2 and x==1
          cases['b3']+=1
         elif lam==1:
          assert I==2 and J==2 and x==1
          cases['phase1']+=1
         else:
          assert lam==g-2 and a==3 and b==g-2 and I==3 and x==1 and J-1==(g-1)//2
          cases['minus2']+=1
    return n,cases


def random_rectangles(samples, max_g, seed):
    rng=Random(seed); checked=0; no_transfer=0; hist=Counter()
    for _ in range(samples):
      g=rng.randrange(3,max_g+1)
      lam=rng.randrange(1,g)
      if gcd(lam,g)!=1:continue
      m=[lam*j%g for j in range(g)]
      M=[max(m[:j+1]) for j in range(g)]
      b=rng.randrange(2,g);a=g+1-b
      if M[b]>=g:continue
      a0=rng.randrange(min(a-1,g-1-M[b])+1)
      b0=rng.randrange(b-1)
      if M[b0]>b-2:continue
      P=rng.randrange(1,25);Q=rng.randrange(2,25)
      e=rng.randrange(P);e0=rng.randrange(P);f=rng.randrange(Q);f0=rng.randrange(Q)
      E=rng.randrange(Q)
      if Q+f-f0>=E:continue
      A=P*(a-a0)+e-e0;B=Q*(b-b0)+f-f0
      S=P*a+e;T=Q*b+f
      assert min(A,B)>0
      checked+=1
      if any((P*m[j]<=S and Q*j<=B-E and P*m[j]*B>=Q*j*A) or
             (P*m[j]<=A-1 and Q*j<=T and P*m[j]*B<=Q*j*A)
             for j in range(1,b+1)):
       continue
      no_transfer+=1
      ell=min(2*P//Q+1,P//2+1)
      assert P-1-e>=ell and Q-1-f>=2,(g,lam,P,Q,a,b,a0,b0,e,e0,f,f0,E,ell)
      hist[ell]+=1
    return checked,no_transfer,hist


def literal_pure_descent_obstruction():
    from check_nested_transfer104 import group_data, count_table, capacity
    d=20;u=(2,18,0);v=(2,3,15);a=(21,74,169)
    P,Q,g,Lu,Lv=group_data(d,u,v)
    H=count_table(d,u,v,Lu,Lv)
    assert (P,Q,g,Lu,Lv)==(2,4,5,10,20)
    assert max(s+t for s,t,z in H)==12 and len(H)==72
    def caps(b):
        return (capacity(d,H,b),tuple(capacity(d,H,tuple(x+(i==j) for i,x in enumerate(b))) for j in range(3)))
    assert caps(a)==(12,(13,13,13))
    expected=[(11,(11,11,11)),(11,(12,11,12)),(11,(11,12,12))]
    for i in range(3):
        assert caps(tuple(x-d*(j==i) for j,x in enumerate(a)))==expected[i]
    assert caps(tuple(x-y for x,y in zip(a,v)))==(11,(12,12,12))
    print('literal obstruction: R=12, k=13, defect=5, no pure descent; mixed-v descent PASS')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-g',type=int,default=80);ap.add_argument('--samples',type=int,default=500000);ap.add_argument('--seed',type=int,default=10420261209)
    a=ap.parse_args()
    print('prefix classification:',classification(a.max_g),flush=True)
    print('random geometry:',random_rectangles(a.samples,a.max_g,a.seed),flush=True)
    literal_pure_descent_obstruction()

if __name__=='__main__':main()
