#!/usr/bin/env python3
"""Verify the complete scalar enumeration and six explicit incidence-row collisions for m=22,r=11,p=19."""
from itertools import combinations_with_replacement
from math import comb
from pathlib import Path
import subprocess,tempfile
P,R,M=19,11,22
K=comb(M,R)//P
CERT=[
 ((0,0,0),[0,0,1,-1,-1,0,0,1,1,1,-1,-1,-1,0,0,1,1,-1,0],[0,12475,31617,298,12988,8047,20594,35291,2682,894]),
 ((6,6,7),[0,0,0,1,0,-1,0,0,1,0,-1,-1,0,0,1,-1,1,0,0],[0,21495,5863,27357,11725,33220,17587,1954,23449,7817]),
 ((18,0,1),[0,0,0,0,0,0,1,-1,-1,1,-1,1,1,-1,0,0,0,0,0],[0,0,37127,37127,1,1,37126,0,1,0]),
 ((5,6,8),[0,0,0,0,0,0,0,0,0,1,0,-1,0,0,0,0,-1,0,1],[0,19541,1954,21495,3909,23449,5862,25403,7817,27358]),
 ((11,12,15),[0,0,0,0,0,0,1,0,0,0,-1,0,0,-1,0,0,0,1,0],[0,5863,11724,17587,23449,29312,35174,3908,9771,15633]),
 ((16,17,5),[0,0,0,0,0,0,1,-1,1,-1,0,0,0,1,-1,-1,0,0,1],[0,11724,23449,35175,9770,21496,33220,7816,19541,31266]),
]
def canon(E):return min(tuple(sorted((a*x+b)%P for x in E)) for a in range(1,P) for b in range(P))
def main():
 assert K==37128
 orbits={canon(E) for E in combinations_with_replacement(range(P),3)}
 assert orbits=={canon(E) for E,_,_ in CERT}
 for E,v,lam in CERT:
  assert len(v)==P and len(lam)==10 and set(v)<={-1,0,1} and not any(v[x] for x in E)
  assert 0<sum(x==1 for x in v)==sum(x==-1 for x in v)<=R
  assert sum(x*v[x] for x in range(P))%P==0
  A=[[0]*P for _ in range(P)]
  for y in range(P):
   for mask in range(8):
    n=mask.bit_count();sigma=sum(E[i] for i in range(3) if mask>>i&1)
    x=(y-sigma)*pow(R-n,-1,P)%P
    A[y][x]+=(-1)**n
  assert all((sum(lam[y]*A[y][x] for y in range(10))-v[x])%K==0 for x in range(P))
  print('collision',E, [x for x in range(P) if v[x]==1],[x for x in range(P) if v[x]==-1])
 print('six explicit incidence certificates PASS')
 with tempfile.TemporaryDirectory() as td:
  exe=str(Path(td)/'central')
  subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('exact_eleven_scalar_agent18.cpp')),'-o',exe],check=True)
  result=subprocess.run([exe,'19'],check=True,capture_output=True,text=True)
  print(result.stderr,end='')
  counts=[list(map(int,l.split())) for l in result.stdout.splitlines()]
  assert len(counts)==6 and all(len(a)==P and sum(a)==M and min(a)==1 for a in counts)
  assert {canon(tuple(x for x,n in enumerate(a) for _ in range(n-1))) for a in counts}==orbits
 print('complete exact-eleven central certificate PASS')
if __name__=='__main__':main()
