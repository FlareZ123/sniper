#!/usr/bin/env python3
"""Independent direct rank-eleven signed-balance witness replay."""
from base64 import b64decode
from zlib import decompress
from pathlib import Path
from sys import argv
Q,L=64,32
B=(1,2,4,8,16)
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&64:a^=0x43
 return c
M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
S=[M[a][a] for a in range(Q)];R=[S.index(a) for a in range(Q)]
I=[0]+[M[a].index(1) for a in range(1,Q)]
def trace(x):
 z=0
 for _ in range(6):z^=x;x=S[x]
 assert z in (0,1)
 return z
TR=[trace(a) for a in range(Q)];assert set(range(32))=={a for a in range(Q) if TR[a]==0}
QU=[sum(TR[M[x][a]]<<j for j,x in enumerate(B)) for a in range(Q)];assert [a for a in range(Q) if QU[a]==0]==[0,1]
SQD=[next(QU[S[a]] for a in range(Q) if QU[a]==z) for z in range(L)]
assert all(SQD[QU[a]]==QU[S[a]] for a in range(Q))
def lin(v,x):
 y=0
 for j,a in enumerate(v):
  if x>>j&1:y^=a
 return y
def dual(H):
 G,C,E=H
 return C,G,tuple(sum((E[j]>>i&1)<<j for j in range(5)) for i in range(5))
def frob(H):
 G,C,E=H
 return (tuple(S[lin(G,R[x])] for x in B),tuple(S[lin(C,R[x])] for x in B),tuple(SQD[lin(E,R[x])] for x in B))
def defect(H):
 G,C,E=H;gb=[sum(TR[M[g][b]]<<i for i,g in enumerate(G)) for b in range(Q)];assert len({lin(E,x) for x in range(L)})==L
 stab=[t for t in range(Q) if all(gb[M[t][x]]==QU[M[t][c]^M[S[t]][x]] for x,c in zip(B,C))];assert len(stab)==4
 out=[]
 for x in range(1,L):
  c,e=lin(C,x),lin(E,x);r=[0]*L
  for b in range(Q):r[gb[b]^e^QU[M[M[b][b^c]][I[x]]]]+=1
  assert r[0]==0 and sum(r)==Q;out.append(tuple(r[1:]))
 return tuple(out)
def main():
 data=decompress(b64decode(Path(argv[1]).read_text())).decode().splitlines();den=int(data[0]);assert den==1
 tally=[[0]*(L-1) for _ in range(L-1)];mass=0;rows=0;pos=neg=0
 for row in data[1:]:
  code,*v=map(int,row.split());assert len(v)==12 and 0<=code<1<<30
  H=(tuple(code>>(6*i)&63 for i in range(5)),(0,*v[:4]),tuple(v[4:9]));length,stab,w=v[9:];assert stab==4 and w!=0
  assert all(0<=c<64 for c in H[1]) and all(0<=e<32 for e in H[2]);cur=H;O=set()
  for _ in range(6):O.add(defect(cur));O.add(defect(dual(cur)));cur=frob(cur)
  assert cur==H and len(O)==length
  rows+=1;pos+=w>0;neg+=w<0;mass+=w*length
  for p in O:
   for i,r in enumerate(p):
    for j,z in enumerate(r):tally[i][j]+=w*z
 assert mass==62 and all(v==128 for r in tally for v in r)
 print(f'PASS signed: {rows} profile orbits, {pos} positive and {neg} negative weights; mass {mass}; 961 direct defect bins equal 128; every stabilizer has order four')
if __name__=='__main__':main()
