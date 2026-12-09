"""Exact local-shape identities and global Vandermonde obstructions.
Usage: g++ -O3 Concurrent18748.cpp -o concurrent187; ./concurrent187 > wings.txt
        python3 concurrent_18748.py wings.txt
"""
from itertools import combinations
from functools import reduce
from pathlib import Path
import sys
P=17
INV=[0]+[pow(i,-1,P) for i in range(1,P)]

def lagrange(x,y,t):
 return sum(y[i]*reduce(lambda a,j:a*(t-x[j])*INV[(x[i]-x[j])%P]%P,[j for j in range(len(x)) if j!=i],1) for i in range(len(x)))%P

def weights(ts):
 return [INV[reduce(lambda a,u:a*(t-u)%P,(u for u in ts if u!=t),1)] for t in ts]

def conv(f,g):
 h=[0]*16
 for i,a in enumerate(f):
  for j,b in enumerate(g):h[(i+j)%16]=(h[(i+j)%16]+a*b)%P
 return h

def shapes(path):
 actual=set(tuple(map(int,l.split())) for l in Path(path).read_text().splitlines())
 expected={(1,1),(3,0,0,1),(7,0,0,0,0,0,0,1)}
 Rstar=[1,1,8,9,10,3,4,1]
 for a in range(P):
  for R in ([1,a]+[0]*6,[c*a**j%P for j,c in enumerate(Rstar)]):
   expected.add((8,*reversed(R)))
   f=[0]*8+R
   sq=conv(f,f);A0=-sq[8]*INV[2]%P;B0=-(sq[9]+2*A0*a)*INV[2]%P
   f[0]=A0;f[1]=B0;sq=conv(f,f);cube=conv(f,sq)
   assert sq[7]==sq[8]==sq[9]==0 and cube[8]==1,(a,R,sq,cube)
   for A in range(P):
    for B in range(P):
     g=f.copy();g[0]=(g[0]+A)%P;g[1]=(g[1]+B)%P
     q=conv(g,g);c=conv(g,q)
     assert c[8]==(1+3*INV[4]*q[8]**2)%P
 assert actual==expected and len(actual)==36
 print('local classification: 36 shapes; all 34 middle-family parameter choices satisfy the cubic identity')

def check():
 middle=cubic=0
 for mis in combinations(range(2,17),4):
  ts=[i for i in range(P) if i not in (0,1,*mis)];ws=weights(ts)
  for a,b in [(1,b) for b in range(P)]+[(0,1)]:
   ls=[(a+b*t)%P for t in ts];x=[t for t,l in zip(ts,ls) if l];y=[w*w*l**4%P for w,l in zip(ws,ls) if l];middle+=1
   assert not all(lagrange(x[:3],y[:3],t)==z for t,z in zip(x[3:],y[3:])),(mis,a,b)
  vals=[pow(w,5,P) for w in ws];cubic+=1
  assert not all(lagrange(ts[:4],vals[:4],t)==z for t,z in zip(ts[4:],vals[4:])),mis
 print('middle cases:',middle,'cubic cases:',cubic,'survivors: 0')
if __name__=='__main__':
 shapes(sys.argv[1]);check()
