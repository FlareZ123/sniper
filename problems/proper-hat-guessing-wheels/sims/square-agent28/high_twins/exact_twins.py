#!/usr/bin/env python3
"""Strengthen the fixed-resolution q25 relaxation by exact row-twin count.
The declared twin types are the entire equality partition, so every pair of
singleton V rows must differ. Other type equalities are automatically barred
by the no-three-twins property of AK=J-I.
"""
from high_twin_sat import gen,neg,N,read_model
from itertools import combinations
import sys

def xor(s,a,b):
 return neg(s.conj(neg(s.conj(a,neg(b))),neg(s.conj(neg(a),b))))

def distinct(s,v,t):
 for x,y in combinations(range(t,len(v)),2):
  s.add(*(xor(s,a,b) for a,b in zip(v[x],v[y])))

def gen_exact(t,i,second=True):
 s,v,q,z,types,blocks,shape=gen(t,i,second,True,True)
 if v:distinct(s,v,t)
 return s,v,q,z,types,blocks,shape

if __name__=='__main__':
 t,i,path=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
 s,*_=gen_exact(t,i,'second' in sys.argv);s.dump(path);print(t,i,s.n,len(s.cl))
