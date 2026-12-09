#!/usr/bin/env python3
"""Certify every forced root from pure_cut32.cpp with explicitly guaranteed bases.
No failure of a heuristic is used as evidence. Run: python3 pure_cut32_cert.py ./pure_cut32
"""
from itertools import combinations
from hashlib import sha256
import json,subprocess,sys
import four_cut32 as core

def roots(exe):
 for n in range(5,9):
  for h in range(3):
   text=subprocess.check_output([exe,str(n),str(h)],text=True)
   for line in text.splitlines():
    p=line.split()
    if p[0]!='ROOT':continue
    a=p.index('X');b=p.index('Y');c=p.index('F')
    yield tuple(map(int,p[a+1:b])),tuple(map(int,p[b+1:c])),frozenset(map(int,p[c+1:]))
   print(text.splitlines()[-1],flush=True)

def find(X,Y,F):
 K=set(X+Y);U=0
 for x in K:U|=x
 badpairs={a|b for f in F for a,b in combinations(core.bits(f),2)}
 allowed=set(K)
 triples={a|b|c for a,b,c in combinations(core.bits(U),3)}
 for t in triples-F:
  if any(a|b in badpairs for a,b in combinations(core.bits(t),2)):allowed.add(t)
 unknown=triples-allowed
 core.N=len(X)
 q=core.heuristic(X,Y,unknown,9,500)
 if q:return False,q
 q=core.heuristic(Y,X,unknown,9,500)
 if q:return True,q
 raise RuntimeError('no witness')

def replay(X,Y,F,rev,path):
 def lit(x):return frozenset(i for i in range(x.bit_length()) if x>>i&1)
 def rs(s):return tuple(lit(x) for x in s)
 K=set(rs(X)+rs(Y));F=set(map(lit,F))
 assert not (F&K) and all(len(f)==3 for f in F)
 assert all(len(f&g)<2 for f,g in combinations(F,2))
 S,T=rs(Y if rev else X),rs(X if rev else Y)
 for stm in path:
  Z=rs(stm)
  for t in Z:
   assert len(t)==3 and t not in F
   assert t in K or any(len(t&f)>=2 for f in F)
  ch=[i for i in range(len(X)) if S[i]!=Z[i]];assert len(ch)==2
  i,k=ch;a,b=S[i]-Z[i],S[k]-Z[k]
  assert len(a)==len(b)==1 and Z[i]-S[i]==b and Z[k]-S[k]==a
  S=Z
 fixed=sum(a==b for a,b in zip(S,T));g=sum(len(a&b) for a,b in zip(S,T))
 assert fixed and len(path)<=3*fixed or g>=len(path)+3
 return fixed,g

if __name__=='__main__':
 exe=sys.argv[1];h=sha256();cnt=0
 for i,(X,Y,F) in enumerate(roots(exe)):
  rev,path=find(X,Y,F);q,g=replay(X,Y,F,rev,path)
  h.update(json.dumps((X,Y,sorted(F),rev,path),separators=(',',':')).encode()+b'\n')
  print('PASS',i,'length',len(path),'agreements',g,'fixed',q,flush=True);cnt+=1
 print('TOTAL',cnt,'digest',h.hexdigest(),flush=True)
