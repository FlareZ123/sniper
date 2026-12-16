#!/usr/bin/env python3
"""Lossless compact storage of a=9 witnesses using their equal-sum groups."""
import base64, itertools, math, struct
from pathlib import Path
ALPH='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
ORIENT=list(itertools.permutations(range(3)))
def canon(k,H,kind):
 m=4;N=18*k+1;n=4*k;t=n//2;shift=(36*k+4-H)//3
 assert H==36*k+4-3*shift
 A=N-3*n+1-shift;B=A+n;C=B+n
 if kind==0:
  return sorted([(A+x-1,B+x+t,C+2*t-1-2*x) for x in range(t)]+[(A+t+x,B+x,C+2*t-2-2*x) for x in range(t)])
 return sorted([(A+1+x,B+(x+t-1)%(n-1),C+3*(t-1)-x-(x+t-1)%(n-1)) for x in range(n-1)]+[(A-t,B+n-1,C+n-1)])
def encode_line(line):
 k,H,O,h,s=line.split();k,H,O,h=map(int,(k,H,O,h));es=[64*ALPH.index(s[i])+ALPH.index(s[i+1]) for i in range(0,len(s),2)]
 rows=[es[9*i:9*i+9] for i in range(k)]
 groups=[(row[j],row[j+1],H-row[j]-row[j+1]) for row in rows for j in (1,3,5,7)]
 actual=sorted(tuple(sorted(g)) for g in groups);aset=set(actual);assert len(aset)==4*k
 cs=[canon(k,H,kind) for kind in range(2)]
 kind=next(q for q in range(2) if [sorted(g[i] for g in cs[q]) for i in range(3)]==[sorted(g[i] for g in actual) for i in range(3)])
 can=cs[kind]; assert [g[0] for g in can]==[g[0] for g in actual]
 rm=[i for i,(g,f) in enumerate(zip(can,actual)) if g!=f]; n=len(can);t=len(rm)
 # The changed A-coordinate positions and permutation of their B labels determine C by H.
 rrank=sum(math.comb(x,i+1) for i,x in enumerate(rm));nr=(math.comb(n,t).bit_length()+7)//8
 bpool=sorted(can[i][1] for i in rm);bperm=0;rad=1
 for i in rm:
  j=bpool.index(actual[i][1]);bperm+=rad*j;rad*=len(bpool);bpool.pop(j)
 nb=(math.factorial(t).bit_length()+7)//8
 patches=rrank.to_bytes(nr,'little')+bperm.to_bytes(nb,'little')
 # Encode sorted-support permutation and orientations in mixed radix. No search in decode.
 pool=actual.copy();v=0;rad=1
 for g in groups:
  gs=tuple(sorted(g));idx=pool.index(gs);ori=ORIENT.index(tuple(gs.index(x) for x in g));v+=rad*(6*idx+ori);rad*=6*len(pool);pool.pop(idx)
 vb=v.to_bytes((rad.bit_length()+7)//8,'little')
 # Encode ordered root edges separately; h stored in header. All values <=1243.
 hub=[row[0] for row in rows];pool=sorted(hub);assert len(set(hub))==k;hv=0;hrad=1
 for x in hub:
  i=pool.index(x);hv+=hrad*i;hrad*=len(pool);pool.pop(i)
 hb=hv.to_bytes((hrad.bit_length()+7)//8,'little')
 # Pack hub set as combinatorial number system of rank sum binomial(x-1,i+1).
 rank=sum(math.comb(x-1,i+1) for i,x in enumerate(sorted(hub)));size=math.comb(18*k+1,k); rb=rank.to_bytes((size.bit_length()+7)//8,'little')
 raw=struct.pack('<HHHBH',H,O,h,kind,t)+patches+rb+hb+vb
 return raw,(k,len(rm),len(raw))
def decode_line(k,raw):
 H,O,h,kind,t=struct.unpack_from('<HHHBH',raw);at=9;groups=canon(k,H,kind);n=len(groups)
 nr=(math.comb(n,t).bit_length()+7)//8;rrank=int.from_bytes(raw[at:at+nr],'little');at+=nr
 rm=[];x=n-1
 for i in range(t,0,-1):
  while math.comb(x,i)>rrank:x-=1
  rm.append(x);rrank-=math.comb(x,i);x-=1
 assert rrank==0;rm.reverse();bpool=sorted(groups[i][1] for i in rm)
 nb=(math.factorial(t).bit_length()+7)//8;bperm=int.from_bytes(raw[at:at+nb],'little');at+=nb
 for i in rm:
  bperm,j=divmod(bperm,len(bpool));a=groups[i][0];b=bpool.pop(j);groups[i]=(a,b,H-a-b)
 assert bperm==0
 size=math.comb(18*k+1,k);nbytes=(size.bit_length()+7)//8;rank=int.from_bytes(raw[at:at+nbytes],'little');at+=nbytes
 hub=[];x=18*k+1
 for i in range(k,0,-1):
  while math.comb(x-1,i)>rank:x-=1
  hub.append(x);rank-=math.comb(x-1,i);x-=1
 assert rank==0;hub.reverse()
 nbytes=(math.factorial(k).bit_length()+7)//8;hv=int.from_bytes(raw[at:at+nbytes],'little');at+=nbytes;roots=[]
 for i in range(k,0,-1):hv,j=divmod(hv,i);roots.append(hub.pop(j))
 assert hv==0
 v=int.from_bytes(raw[at:],'little');es=[]
 for root in roots:
  es.append(root)
  for _ in range(4):
   v,j=divmod(v,6*len(groups));idx,ori=divmod(j,6);g=groups.pop(idx);a,b,c=[g[q] for q in ORIENT[ori]];es.extend((a,b))
 assert v==0 and not groups
 s=''.join(ALPH[x//64]+ALPH[x%64] for x in es)
 return f'{k} {H} {O} {h} {s}\n'
def pack(path,first=3,last=69):
 out=[];stats=[]
 for line in Path(path).read_text().splitlines():
  k=int(line.split()[0]);
  if not first<=k<=last:continue
  raw,stat=encode_line(line);assert decode_line(k,raw).strip()==line;stats.append(stat);out.append(f'{k} '+base64.urlsafe_b64encode(raw).decode()+'\n')
 return ''.join(out),stats
def unpack(path):
 return ''.join(decode_line(int(k),base64.urlsafe_b64decode(raw)) for k,raw in (line.split() for line in Path(path).read_text().splitlines()))
def materialize(root):
 return (root/'edges9-03-20.txt').read_text()+''.join(unpack(p) for p in sorted(root.glob('packed9-*.txt')))
if __name__=='__main__':
 import sys
 p=Path(__file__).parent
 sys.stdout.write(materialize(p))
