#!/usr/bin/env python3
"""Exact endpoint-only CNF for the eight-colour isolated P3 K4,4 problem.
Modes: all, integer edit bound, left, right, A, B, hubs:<decimal frozen mask>.
The literal seed is from im-results/p3-fifteen-agent69.md.
"""
import itertools as I
import sys
SEED = [
 [12579920,14675970,12049443,12013956,14615129,8914139,86747,1204817],
 [12055792,14641411,9597465,9588818,4391641,14442499,10743809,1332306],
]
Q=range(8)

def decode_seed(rows=SEED):
 return [[[row >> (3*h) & 7 for h in Q] for row in side] for side in rows]

class F:
 def __init__(self): self.n=0; self.cl=[]
 def var(self): self.n+=1; return self.n
 def add(self,*ls): self.cl.append(tuple(dict.fromkeys(l for l in ls if l)))
 def one(self,vs):
  self.add(*vs); self.cl.extend((-a,-b) for a,b in I.combinations(vs,2))
 def atmost(self,x,k):
  # Prefix implications. s[i][j] is required if >=j+1 of x[:i+1] are true.
  if k>=len(x): return
  if k==0:
   for v in x:self.add(-v)
   return
  assert k>0
  s=[]
  for i,v in enumerate(x):
   row=[self.var() for j in range(min(i+1,k))]
   self.add(-v,row[0])
   if i:
    for j,w in enumerate(s):self.add(-w,row[j])
    for j,w in enumerate(s):
     if j+1<len(row):self.add(-v,-w,row[j+1])
     else:self.add(-v,-w)
   s=row
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def build(mode='all',rows=SEED):
 T=decode_seed(rows);f=F();v={};edits=[]
 for s in range(2):
  for b in Q:
   for h in Q:
    if h==b:continue
    legal=[x for x in Q if x not in (b,h)]
    assert T[s][b][h] in legal
    for x in legal:v[s,b,h,x]=f.var()
    f.one([v[s,b,h,x] for x in legal])
    edits.append(-v[s,b,h,T[s][b][h]])
 for a,c in I.product(Q,repeat=2):
  sel={b:f.var() for b in Q if b not in (a,c)}
  for h in Q:
   if h in (a,c):continue
   for b,d in I.combinations([b for b in sel if b!=h],2):
    f.add((-sel[b] if h<4 else sel[b]),(-sel[d] if h<4 else sel[d]),v[0,b,h,a],v[1,b,h,c],v[0,d,h,a],v[1,d,h,c])
 if mode.isdecimal():f.atmost(edits,int(mode))
 elif mode!='all':
  mask=int(mode[5:]) if mode.startswith('hubs:') else 0
  assert mode in ('left','right','A','B') or mode.startswith('hubs:')
  for s in range(2):
   for b in Q:
    for h in Q:
     if b==h:continue
     fix=(mode=='left' and s==0 or mode=='right' and s==1 or mode=='A' and h<4 or mode=='B' and h>=4 or mask>>h&1)
     if fix:f.add(v[s,b,h,T[s][b][h]])
 return f,v

def complete_and_verify(T):
 """Independent literal completion and all 2400 paired triple checks."""
 M={}
 for a,c in I.product(Q,repeat=2):
  active=[]
  for b in Q:
   if b in (a,c):continue
   S={h for h in Q if h not in (a,b,c) and T[0][b][h]!=a and T[1][b][h]!=c}
   active.append((b,S))
  chosen=None
  for flags in I.product(range(2),repeat=len(active)):
   hits={};good=True
   for (b,S),side in zip(active,flags):
    for h in S:
     if h//4==side:
      if h in hits:good=False;break
      hits[h]=b
    if not good:break
   if good:chosen=hits;break
  if chosen is None:return None
  for h in Q:
   if h not in (a,c):M[h,a,c]=chosen.get(h,next(x for x in Q if x not in (h,a,c)))
 for h in Q:
  for b in Q:
   if h==b:continue
   assert T[0][b][h] not in (h,b) and T[1][b][h] not in (h,b)
 count=0
 for h,k in I.product(range(4),range(4,8)):
  D=[x for x in Q if x not in (h,k)]
  for a,b,c in I.product(D,repeat=3):
   if a==b or b==c:continue
   assert any(T[0][b][j]==a or M[j,a,c]==b or T[1][b][j]==c for j in (h,k))
   count+=1
 assert count==2400
 return M

if __name__=='__main__':
 mode,path=sys.argv[1:3];rows=SEED
 if len(sys.argv)>3:
  vals=list(map(int,open(sys.argv[3]).read().split()));assert len(vals)==16;rows=[vals[:8],vals[8:]]
 f,v=build(mode,rows);f.write(path);print(f.n,len(f.cl))
