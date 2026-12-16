#!/usr/bin/env python3
"""Necessary q25 class-count bound: with <=7 row twins, >=8 distinct
reduced transversals must exist. Encode the required number outside P.
See square-class-count-agent28.md for the analytic proof.
"""
from exact_twins import gen_exact,xor
from component_cegar import symmetries,lex
from high_twin_sat import N,neg
from twohole import bits
from itertools import combinations
import sys

def gen_count(t,i,k=8,sym=True,second=True):
 s,v,q,z,types,blocks,shape=gen_exact(t,i,second)
 if not v:return s,v,types
 if sym:symmetries(s,v,types,blocks,t)
 n=len(v);typ=[j//2 if j<2*t else j-t for j in range(N)]
 P=sorted({sum(1<<typ[j]for j in bl)for bl in blocks})
 assert all(m.bit_count()==5 for m in P)
 Z=[[s.var()for _ in range(n)]for _ in range(max(0,k-len(P))) ]
 for row in Z:
  s.exact(row,5)
  for m in P:s.add(*(neg(row[e])for e in bits(m)))
  for h in range(N):s.exact([s.conj(row[e],v[e][h])for e in range(n)],1)
 for a,b in zip(Z,Z[1:]):
  lex(s,a,b);s.add(*(xor(s,x,y)for x,y in zip(a,b)))
 return s,v,types

if __name__=='__main__':
 t,i,path=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
 s,*_=gen_count(t,i,int(sys.argv[4])if len(sys.argv)>4 and sys.argv[4].isdigit()else 8,'nosym' not in sys.argv,'nosecond' not in sys.argv);s.dump(path);print(t,i,s.n,len(s.cl))
