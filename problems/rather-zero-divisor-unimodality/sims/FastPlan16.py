#!/usr/bin/env python3
"""Generate text plan for exact C++ accelerator; no trust in stored plan required."""
from GeneralEnumerate16 import plan,maxprime
from GeneralLowHalf16 import width
from ast import literal_eval
import sys

def load_plan(w,path):
 for l in open(path):
  if not l.startswith(f'{w} '):continue
  _,s=l.split(' ',1);pos=s.index(') ')+1
  yield literal_eval(s[:pos]),literal_eval(s[pos:].strip())

def output(w,rows):
 for e,r in rows:
  lim,K,C,t,a,rr,B,v=r
  assert lim==C*K*K
  print(w,K,C,maxprime(e,lim),width(tuple(x+1 for x in e))+1,a,*e,flush=True)
if __name__=='__main__':
 args=sys.argv[1:];cached='--cached' in args;args=[a for a in args if a!='--cached']
 for w in map(int,args):output(w,load_plan(w,'general-plan.out') if cached else plan(w))
