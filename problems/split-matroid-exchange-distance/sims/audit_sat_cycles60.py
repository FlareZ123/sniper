#!/usr/bin/env python3
"""Independent semantic audit of every CNF clause and every dihedral root.
Does not import the generator or assume its template enumeration is exhaustive:
each path clause has a literal sequence of exchanges, and UNSAT of any sound
subset of constraints suffices. Pattern coverage is exhaustive by orbit deletion.
"""
from itertools import combinations
from pathlib import Path
import sys,json,hashlib

def involutions(n,mask):
 if not mask:
  yield ();return
 a=(mask&-mask).bit_length()-1
 rem=mask^(1<<a)
 yield from involutions(n,rem)
 for b in range(a+1,n):
  if rem&(1<<b) and (b-a) not in (1,n-1):
   for rest in involutions(n,rem^(1<<b)):
    yield ((a,b),)+rest

def orbits(n):
 pending=set(involutions(n,(1<<n)-1));ans=[]
 for p in sorted(pending):
  if p not in pending:continue
  ans.append(p)
  for sign in (-1,1):
   for shift in range(n):
    q=tuple(sorted(tuple(sorted(((sign*a+shift)%n,(sign*b+shift)%n))) for a,b in p))
    pending.discard(q)
 assert not pending
 return ans

def root_model(n,p):
 paired={a for pair in p for a in pair};rows=sorted(list(p)+[(i,) for i in range(n) if i not in paired])
 # literal rows and fixed anchors, indexed by sorted moving slots
 X=[];Y=[];A=[];v=n
 for row in rows:
  a=set(range(v,v+3-len(row)));v+=len(a);A.append(a)
  X.append(set(row)|a);Y.append({(i-1)%n for i in row}|a)
 known={frozenset(x) for x in X+Y}
 for r,row in enumerate(rows):
  for i in row:
   known.add(frozenset((X[r]-{i})|{(i-1)%n}))
 # Force blocker lines directly from no-cross/no-two-child hypotheses.
 L=[]
 for r,row in enumerate(rows):
  for i in row:
   l=A[r]|{(i+1)%n,(i-2)%n}
   for j in row:
    if i!=j:l|={j,(j-1)%n}
   L.append(set(l))
 # Saturate all forced lines, not sequentially as in constructor.
 while True:
  hit=next(((i,j) for i in range(len(L)) for j in range(i+1,len(L)) if len(L[i]&L[j])>=2),None)
  if hit is None:break
  i,j=hit;L[i]|=L[j];L.pop(j)
 if any(b<=l for b in known for l in L):return None
 assert all(len(r)==3 for r in X+Y)
 assert set().union(*X)==set(range(v)) and sum(map(len,X))==v
 assert set().union(*Y)==set(range(v)) and sum(map(len,Y))==v
 return X,Y,known,L,v

def audit(n,p,path):
 X,Y,known,L,v=root_model(n,p);triples=list(combinations(range(v),3));index={frozenset(t):i+1 for i,t in enumerate(triples)}
 B={index[t] for t in known};D={index[frozenset(t)] for l in L for t in combinations(l,3)};assert not B&D
 allowed={(i,) for i in D}|{(-i,) for i in B}
 # Each closure clause: two distinct triples of a 4-set dependent implies
 # any third triple of that set dependent. Simplify only known root facts.
 for Q in combinations(range(v),4):
  ts={index[frozenset(t)] for t in combinations(Q,3)}
  for conclusion in ts:
   for a,b in combinations(ts-{conclusion},2):
    c=(-a,-b,conclusion)
    if a in B or b in B or conclusion in D:continue
    z=tuple(sorted(x for x in c if -x not in D and x not in B))
    assert z;allowed.add(z)
 paths=0
 for line in open(str(path)+'.paths'):
  c,moves=json.loads(line);z=[set(r) for r in X];test=set()
  assert 0<len(moves)<=n
  for r,a,s,b in moves:
   assert 0<=r<len(z) and 0<=s<len(z) and r!=s
   assert a in z[r] and b in z[s] and b not in z[r] and a not in z[s]
   z[r]=(z[r]-{a})|{b};z[s]=(z[s]-{b})|{a}
   for j in (r,s):assert len(z[j])==3;test.add(index[frozenset(z[j])])
  assert z==Y
  assert tuple(c)==tuple(sorted(test-B)) and c
  allowed.add(tuple(c));paths+=1
 with open(str(path)+'.cnf') as f:
  h=f.readline().split();assert h[:2]==['p','cnf'];nv,nc=map(int,h[2:]);assert nv==len(triples)
  count=0
  for line in f:
   x=tuple(map(int,line.split()));assert x and x[-1]==0 and 0 not in x[:-1]
   assert tuple(sorted(x[:-1])) in allowed,(path,count,x)
   count+=1
  assert count==nc
 return {'root':path.name,'pattern':p,'variables':nv,'clauses':nc,'paths':paths,'cnf_sha256':hashlib.sha256(Path(str(path)+'.cnf').read_bytes()).hexdigest()}

def main():
 d=Path(sys.argv[1]);m=json.loads((d/'patterns.json').read_text());n=m['n'];ps=orbits(n)
 assert len(ps)==m['classes'];surv=[p for p in ps if root_model(n,p) is not None]
 assert surv==[tuple(tuple(x) for x in p) for p in m['consistent']]
 print('coverage PASS',n,'classes',len(ps),'consistent',len(surv),'inconsistent',len(ps)-len(surv),flush=True)
 out=[]
 for k,p in enumerate(surv):
  r=audit(n,p,d/f'r{k:03d}');out.append(r);print('semantic PASS',r,flush=True)
 (d/'audit.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':main()
