#!/usr/bin/env python3
"""Independent literal witness-to-CNF checker for unrestricted A110 W7 seed repairs.
The checked implication is exactly Repair.Witness.sat in W7RepairAgent110.lean.
No solver output is trusted. Every clause is reconstructed from its witness.
"""
import argparse,pathlib,collections,hashlib
ROWS=["6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"]
def seed(i,h,a,b):return int(ROWS[i][7*((a^h)-1)+(b^h)-1])^h
def atom(i,h,a,b,x):return 1+4096*i+512*h+64*a+8*b+x
def verify(mask,stem):
 c=pathlib.Path(stem+'.cnf').read_text().splitlines();header=c.pop(0).split();assert header[:2]==['p','cnf'] and int(header[2])==28672 and int(header[3])==len(c)
 counts=collections.Counter();free=[i for i in range(7) if mask>>i&1]
 for ln,wl in zip(c,pathlib.Path(stem+'.wit').read_text().splitlines(),strict=True):
  kind,*s=wl.split();z=list(map(int,s));counts[kind]+=1
  if kind=='w':
   h,k,n=z;assert 0<=h<k<8 and 0<=n<8**7;w=[n//8**i%8 for i in range(7)];assert h not in w and k not in w and all(w[i]!=w[(i+1)%7] for i in range(7));assert all(seed(i,u,w[(i-1)%7],w[(i+1)%7])!=w[i] for i in range(7) if i not in free for u in (h,k));cl=[atom(i,u,w[(i-1)%7],w[(i+1)%7],w[i]) for i in free for u in (h,k)]
  elif kind=='d':
   i,h,a,b=z;assert i in free and all(0<=u<8 for u in (h,a,b)) and h not in (a,b);cl=[atom(i,h,a,b,x) for x in range(8) if x not in (h,a,b)]
  elif kind=='m':
   i,h,a,b,x,y=z;assert i in free and all(0<=u<8 for u in (h,a,b,x,y)) and h not in (a,b) and x not in (h,a,b) and y not in (h,a,b,x);cl=[-atom(i,h,a,b,x),-atom(i,h,a,b,y)]
  else:raise ValueError(wl)
  actual=list(map(int,ln.split()));assert actual[-1]==0 and actual[:-1]==sorted(set(cl)),(wl,ln,cl)
 for i in range(7):
  for h in range(8):
   for a in range(8):
    for b in range(8):
     if h not in (a,b):assert seed(i,h,a,b) not in (h,a,b)
 print(stem,'literal witness ACCEPT',dict(counts),'total',len(c),'CNF sha256',hashlib.sha256(pathlib.Path(stem+'.cnf').read_bytes()).hexdigest())
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('stems',nargs='+');a=p.parse_args()
 for stem in a.stems:verify(int(stem.rsplit('-',1)[1]),stem)
