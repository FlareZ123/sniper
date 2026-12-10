"""Origin-only elementary central r32 certificate from A49's signedCensus."""
import json,sys
from collections import defaultdict
from itertools import product

def load(path):
 s=open(path).read();s=s[s.index('def signedCensus'):];s=s[:s.index('def liftRejects')]
 return json.loads(s[s.index('[['):s.rindex(']]')+2])

def origin_cert(arr):
 assert len(arr)==161 and len(set(map(tuple,arr)))==161
 n=[3]*21;n[0]=7
 for i in [3,6,12]:n[i]=2
 groups=defaultdict(set);expanded=set()
 for b in arr:
  assert len(b)==21 and all(0<=v<=cap for v,cap in zip(b,n)) and sum(b)%2==1 and sum(b)<=32
  for u,v in product((1,2,4),(1,2)):
   a=[0]*21
   for i,x in enumerate(b):a[(7*(v*i%3)+3*u*(5*i%7))%21]=x
   a=tuple(a);expanded.add(a)
   t=tuple(sum(a[(7*j+3*z)%21] for j in range(3)) for z in range(7))
   groups[t].add(a)
 caps=(5,0,0,1,0,1,1);table=[]
 for t,bs in sorted(groups.items()):
  for z in range(7):
   vals=sorted({b[3*z] for b in bs})
   four={sum(x) for x in product(vals,repeat=4)}
   allowed={t[z]+3*k for k in range(caps[z]+1)}
   if four.isdisjoint(allowed):
    table.append((list(t),z,vals));break
  else:raise AssertionError(('unresolved column group',t))
 assert len(expanded)==257 and len(groups)==len(table)==52
 print('origin-only elementary closure: 161 -> 257 -> 52 groups -> 0; all single-coordinate witnesses')
 return table

if __name__=='__main__':
 a=load(sys.argv[1]);t=origin_cert(a)
 if len(sys.argv)>2:
  # Verify that both literal finite inputs in the standalone kernel theorem
  # were copied/generated from the actual earlier frontier, not a smaller one.
  s=open(sys.argv[2]).read()
  d=s[s.index('def signedData'):s.index('def certTable')]
  assert json.loads(d[d.index('[['):d.rindex(']]')+2])==a
  d=s[s.index('def certTable'):s.index('def caps')]
  d=d[d.index('[('):d.rindex(')]')+2].replace('(','[').replace(')',']')
  assert json.loads(d)==[[x,y,z] for x,y,z in t]
  print('literal Lean data and witnesses match upstream')
