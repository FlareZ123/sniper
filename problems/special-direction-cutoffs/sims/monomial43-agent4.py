#!/usr/bin/env python3
"""Exact classification of the monomial-profile subclass at (p,k)=(43,9).
Run with Python 3 and a C++ compiler, no numerical approximations.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
P,K=43,9
H={pow(x,7,P) for x in range(1,P)}
assert len(H)==6
reps=[];cls={}
for a in range(1,P):
 if a not in cls:
  for h in H:cls[a*h%P]=len(reps)
  reps.append(a)
assert len(reps)==7
# Every monomial profile has v multiple of 14 and mean n, c congruent n mod 7.
# Directly derive all possibilities (without relying on this congruence).
opts=defaultdict(list)
for i,a in enumerate(reps):
 for c in range(P):
  R=[(a*pow(x,7,P)+c)%P for x in range(P)]
  s=sum(R);q=sum(r*r for r in R)
  assert s%P==q%P==0
  n=s//P;v=q//P-n*n
  assert v>=28 and v%14==0 and (c-n)%7==0
  if 0<n<=21:opts[n,i].append((c,v))
# All unordered histograms of seven colors of total size nine.
def histograms(left=9,idx=0):
 if idx==6:yield (left,);return
 for i in range(left+1):
  for rest in histograms(left-i,idx+1):yield (i,)+rest

def allowed(n,counts):
 B=n*(P-n)
 states={(0,0)}
 for i,k in enumerate(counts):
  for j in range(k):
   states={( (r+c)%P,v+w) for r,v in states for c,w in opts[n,i] if v+w<=B}
   if not states:return False
 return (8*n%P,B) in states

eligible={}; by_n=Counter()
for hist in histograms():
 mask=0
 for n in range(1,22):
  if n*(P-n)%14==0 and allowed(n,hist):mask|=1<<n;by_n[n]+=1
 if mask:eligible[sum(k*10**i for i,k in enumerate(hist))]=mask
assert len(eligible)==17 and dict(by_n)=={15:1,21:16}
print('ELIGIBLE HISTOGRAMS',len(eligible),dict(sorted(by_n.items())),flush=True)
for code,mask in sorted(eligible.items()):print('HIST',tuple(code//10**i%10 for i in range(7)),[n for n in range(1,22) if mask>>n&1],flush=True)
# Projective maps on slopes: determinant formula incl. infinity.
def det(a,b):
 if a==P:return -1 if b!=P else 0
 if b==P:return 1
 return b-a

def proj(d,a,b,c):
 if d==a:return P
 return (det(d,b)*det(c,a)*pow(det(d,a)*det(c,b)%P,-1,P))%P

def canonical(D,colors,C):
 return min(tuple(sorted((proj(d,a,b,c),i,v) for d,i,v in zip(D,colors,C))) for a,b,c in permutations(D,3))

def options(n,colors):
 B=n*(P-n);target=8*n%P
 # Exact suffix sets, then list every solution rather than only one representative.
 suffix=[set() for _ in range(K+1)];suffix[-1].add((0,0))
 for j in range(K-1,-1,-1):
  suffix[j]={((r+c)%P,v+w) for r,v in suffix[j+1] for c,w in opts[n,colors[j]] if v+w<=B}
 def rec(j,r,v,C):
  if j==K:yield C;return
  for c,w in opts[n,colors[j]]:
   if ((target-r-c)%P,B-v-w) in suffix[j+1]:yield from rec(j+1,(r+c)%P,v+w,C+(c,))
 if (target,B) in suffix[0]:yield from rec(0,0,0,())

def check(D,A,C,n):
 R=[[(a*pow(x,7,P)+c)%P for x in range(P)] for a,c in zip(A,C)]
 assert all(sum(r)==P*n for r in R)
 S=set()
 for x,y in product(range(P),repeat=2):
  w=sum(R[j][y if d==P else (x+d*y)%P] for j,d in enumerate(D))
  assert w in (8*n,8*n+P)
  if w==8*n+P:S.add((x,y))
 assert len(S)==P*n
 for d in range(P+1):
  cnt=Counter(y if d==P else (x+d*y)%P for x,y in S)
  assert [cnt[t] for t in range(P)]==(R[D.index(d)] if d in D else [n]*P)
 return S

src=Path(__file__).with_suffix('.cpp')
with TemporaryDirectory() as tmp:
 exe=Path(tmp)/'scan';run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
 inp=''.join(f'{h} {m}\n' for h,m in eligible.items())
 out=run([str(exe)],input=inp,text=True,capture_output=True,check=True).stdout.splitlines()
assert out[-1]=='TOTAL 4496388 31474716 840'
print(out[-1],flush=True)
classes=defaultdict(dict);solutions=Counter();geometries=defaultdict(set)
for line in out[:-1]:
 assert line.startswith('HIT ')
 mask,*V=map(int,line.split()[1:]);assert len(V)==18
 D,A=tuple(V[:9]),tuple(V[9:]);colors=tuple(cls[a] for a in A)
 for n in range(1,22):
  if mask>>n&1:
   geometries[n].add((D,colors))
   for C in options(n,colors):
    solutions[n]+=1;key=canonical(D,colors,C)
    if key not in classes[n]:
     check(D,A,C,n);classes[n][key]=(D,A,C)
assert {n:len(g) for n,g in geometries.items()}=={21:840}
assert dict(solutions)=={21:1008} and {n:len(c) for n,c in classes.items()}=={21:4}
print('NORMALIZED GEOMETRIES', {n:len(g) for n,g in geometries.items()},flush=True)
print('NORMALIZED SOLUTIONS',dict(solutions),flush=True)
print('AFFINE CLASSES', {n:len(c) for n,c in classes.items()},flush=True)
for n in sorted(classes):
 for i,(key,(D,A,C)) in enumerate(sorted(classes[n].items()),1):
  print('CLASS',n,i,'D',D,'A',A,'C',C,'CANONICAL',key,flush=True)
