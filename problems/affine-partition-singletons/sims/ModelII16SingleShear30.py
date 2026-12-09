#!/usr/bin/env python3
"""Exact GF16 k12 quotient under one natural GF4 shear involution.
Uses the direction rigidity and field tables from ModelII16SuperHalfSpatial30.
Replay: g++ -O3 ExactCover30.cpp -o cover && python3 ModelII16SingleShear30.py ./cover
"""
from ModelII16SuperHalfSpatial30 import *
from itertools import combinations
def make(filename,c1):
 G={0,1};s=2;C={0:0,1:c1};assert T[c1]==0
 def gpoint(p,t):
  x,y,z=p;return (x^t,y^sq[t],z^M[sq[t]][x]^M[t][y]^C[t])
 def gline(l,t):
  a,b,c,e=l
  if a==q:
   bb=b^t;cc=c^t;ee=e^M[sq[t]][b]^C[t]^M[cc][sq[t]]
  else:
   bb=b^sq[t]^M[a][t];cc=c^sq[t]^M[t][a];ee=e^M[t][b]^C[t]^M[cc][t]
  return (a,bb,cc,ee)
 def gplane(p,t):
  A,D,Z=p;AA=A^sq[t];DD=D^t;ZZ=Z^C[t]^M[AA][t]^M[DD][sq[t]]
  return AA,DD,ZZ
 rp={p:min(gpoint(p,t)for t in G)for p in P}
 rq={p:min(gplane(p,t)for t in G)for p in planes}
 assert set(rp.values())<=P and set(rq.values())<=planes
 pp={p:i for i,p in enumerate(sorted(set(rp.values())))}
 qq={p:i+len(pp)for i,p in enumerate(sorted(set(rq.values())))}
 def b_represent(a,b):return min(gline((a,b,0,0),t)[:2]for t in G)
 def d_represent(a,c):return min((a,gline((a,0,c,0),t)[2])for t in G)
 BD=sorted({b_represent(a,b)for a,b in W});DD=sorted({d_represent(a,c)for a,c in DIR})
 bc={p:i+len(pp)+len(qq)for i,p in enumerate(BD)}
 dc={p:i+len(pp)+len(qq)+len(BD)for i,p in enumerate(DD)}
 rows=[]
 for (a,b) in BD:
  w=W[a,b];BO={gline((a,b,0,0),t)[:2]for t in G}
  assert all(W[B0]==w for B0 in BO)
  found={}
  for c in range(q):
   if DIR.get((a,c),0)!=w:continue
   E=list(range(q))
   if a==0 and b==min(x for aa,x in W if aa==0):
    E=[min(e for e in E if pts((a,b,c,e))<=P)]
   cand=[];seen=set()
   for e in E:
    O=tuple(sorted({gline((a,b,c,e),t)for t in G}))
    if O in seen:continue
    seen.add(O)
    if any(len({l[2]for l in O if l[:2]==B0})!=1 for B0 in BO):continue
    if any(W.get(l[:2],0)!=w or DIR.get((l[0],l[2]),0)!=w for l in O):continue
    nr=len(O)//len(BO)
    if nr>w:continue
    points=[p for l in O for p in pts(l)];Q=[p for l in O for p in plns(l)]
    if len(set(points))!=len(points)or not all(p in P for p in points) or len(set(Q))!=len(Q)or not all(p in planes for p in Q):continue
    P0={pp[rp[p]]for p in points};Q0={qq[rq[p]]for p in Q}
    assert len(P0)*s==len(points) and len(Q0)*s==len(Q)
    cand.append((nr,sum(1<<p for p in P0|Q0),O))
   def rec(i,left,mask,lines):
    if not left:
     cols=[]
     while mask:
      z=mask&-mask;mask^=z;cols.append(z.bit_length()-1)
     found[tuple(sorted(lines))]=cols+[bc[a,b],dc[d_represent(a,c)]];return
    for j in range(i,len(cand)):
     nr,bits,O=cand[j]
     if nr<=left and not(bits&mask):rec(j+1,left-nr,mask|bits,lines+O)
   rec(0,w,0,())
  for lines,row in sorted(found.items()):rows.append(row)
 ncol=len(pp)+len(qq)+len(BD)+len(DD)
 assert (len(pp),len(qq),len(BD),len(DD))==(1888,1888,72,72)
 print('C',C,'columns',ncol,'rows',len(rows),'nnz',sum(map(len,rows)),flush=True)
 with open(filename,'w')as f0:
  print(ncol,len(rows),file=f0)
  for row in rows:print(len(row),*row,file=f0)
 return len(rows)
if __name__=='__main__':
 assert len(sys.argv)==2
 expected=[(0,52836,284890),(2,52836,193176),(4,52836,194397),(6,52884,3383308)]
 with tempfile.TemporaryDirectory()as d:
  for c,nr,nodes in expected:
   fn=os.path.join(d,'matrix.txt');assert make(fn,c)==nr
   res=subprocess.run([sys.argv[1],fn],capture_output=True,text=True)
   print(res.stdout.strip(),flush=True)
   assert res.returncode==20 and res.stdout.split()[:3]==['UNSAT','nodes',str(nodes)]
