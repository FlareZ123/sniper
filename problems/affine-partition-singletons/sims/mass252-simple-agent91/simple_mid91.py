"""Replay complete signed2/signed3 censuses and independently check all leaves."""
from itertools import combinations
from math import comb
from pathlib import Path
import subprocess,re,os,sys
D=Path(__file__).resolve().parent
os.chdir(D)
# The generator also defines its group and canonicalization.
import negative3 as g
assert len(g.base)==889
assert len(g.seen)==comb(18,7)
def masks(k):
 seen=set();R=[]
 for x in combinations(range(2,17),k-3):
  I=(0,1,*x,17)
  if I in seen:continue
  R.append(x);seen.update(tuple(sorted(a[i] for i in I)) for a,M in g.G)
 assert len(seen)==comb(18,k)
 return R
def balanced(P,N):
 assert len(P)==17+len(N) and len(P)==len(set(P)) and not set(P)&set(N)
 R=[]
 for m in range(18):
  C=[0]*17
  for s,V in ((1,P),(-1,N)):
   for x,y in V:C[x if m==17 else (y-m*x)%17]+=s
  if C==[1]*17:R.append(m)
 return R
m2=[(2,3,4),(2,3,5),(2,3,6),(2,3,8),(2,3,9),(2,3,10),(2,5,6),(2,5,14),(2,6,8),(3,7,8)]
n2=[1760498,1677656,1625823,1610561,1647842,1728336,1676507,1756010,1649194,1608414]
m3=[(2,3,4,5),(2,3,4,6),(2,3,4,8),(2,3,4,9),(2,3,5,6),(2,3,5,7),(2,3,5,9),(2,3,5,11),(2,3,5,14),(2,3,6,9)]
n3=[10516295,20587407,9478152,9844345,19746968,9468587,9400386,19562443,9963155,9425195]
c3=[457,889,457,457,889,457,457,889,457,457]
assert masks(6)==m2 and masks(7)==m3
# --existing uses previously completed output/log files, otherwise rerun exactly.
for k,ms,ns in ((2,m2,n2),(3,m3,n3)):
 for i,(M,n) in enumerate(zip(ms,ns)):
  stem='signed'+str(k)+'_'+'-'.join(map(str,M))
  data=None if k==2 else (D/('neg3_'+'-'.join(map(str,M))+'.in')).read_text()
  if k==3:assert len(data.splitlines())==c3[i]
  if '--existing' in sys.argv:
   out=(D/(stem+'.out')).read_text();err=(D/(stem+'.log')).read_text()
  else:
   r=subprocess.run([str(D/('signed'+str(k))),*map(str,M)],input=data,text=True,capture_output=True,check=True)
   out,err=r.stdout,r.stderr
  last=err.strip().splitlines()[-1]
  assert int(re.search(r'nodes=(\d+)',last)[1])==n,(M,last)
  leaves=2 if k==2 and i==2 else 1 if k==3 and i==3 else 0
  assert int(re.search(r'leaves=(\d+)',last)[1])==len(out.splitlines())==leaves
  for L in out.splitlines():
   a=list(map(int,L.split()))
   N=[(0,0),tuple(a[:2])] if k==2 else list(zip(a[:6:2],a[1:6:2]))
   P=[divmod(z,17) for z in a[2 if k==2 else 6:]]
   B=balanced(P,N)
   if k==2:
    assert B==[0,1,2,3,6,17] and N[1] in [(1,7),(1,13)]
   else:
    assert B==[0,1,2,3,4,9,12,17] and N==[(0,0),(1,8),(2,16)]
   print('leaf',k,M,N,B,flush=True)
  print('verified',k,M,n,leaves,flush=True)
print('PASS: all signed-pair and signed-triple cases')
