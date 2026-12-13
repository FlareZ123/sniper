"""Reproduce the exact cover, marked quartic and quartet-vector deductions.
Usage: python3 TripleLargeLift89.py LARGE_SIDE_OUTPUT_DIR QUARTIC_EXE GENUINE_OUTPUT_DIR
LARGE_SIDE_OUTPUT_DIR contains full TripleLargeSides89 output named 3-*.out, 4-*.out.
GENUINE_OUTPUT_DIR contains 3-1-0.out through 3-1-18.out and 4-0-0.out through 4-0-18.out.
Run the two input rows printed by this script with TripleGenuine89 k k+1 0 0.
The script reruns the small marked quartic searches itself. Use --prepare as final
argument to print the genuine inputs and skip reading the large genuine output.
"""
import re, glob, itertools, collections, subprocess, sys
from pathlib import Path
src=Path(sys.argv[1]);qexe=sys.argv[2];gs=Path(sys.argv[3])
P=17
lines=[]
for m in range(1,16):
 for b in range(17):
  pts=frozenset((x,(m*x+b)%P) for x in range(P))
  lines.append((m,b,pts))
def canonical(A,B,C,M,fixA=False):
 A=frozenset(A)
 best=None
 for d in range(1,17):
  for u in range(17):
   Ap=tuple(sorted((d*x+u)%17 for x in A))
   if fixA and frozenset(Ap)!=A:continue
   for v in range(17):
    Bp=tuple(sorted((d*x+v)%17 for x in B))
    Cp=tuple(sorted((d*x-u-v)%17 for x in C))
    Mp=tuple(sorted((m,(d*b+v-m*u)%17) for m,b in M))
    z=(Ap,Bp,Cp,Mp)
    if best is None or z<best:best=z
 return best
arr={}
for r in (3,4):
 rows=[]
 for f in sorted(src.glob(f'{r}-*.out')):
  for l in f.read_text().splitlines():
   if l.startswith('SURVIVOR'):
    rows.append(tuple(frozenset(map(int,s.strip(',').split(','))) for s in re.findall(r'\{([^}]*)\}',l)))
 assert len(rows)==len(set(rows))==(16 if r==3 else 88)
 out=set();stats=collections.Counter()
 for A,B,C in rows:
  O={(x,y) for x in A for y in B if (-x-y)%P in C}
  hits={i:O&pts for i,(m,b,pts) in enumerate(lines) if O&pts}
  solutions=set()
  def dfs(left,chosen,k):
   stats['nodes']+=1
   if not left:
    solutions.add(tuple(sorted(chosen)));return
   if not k:return
   if len(left)>k*max(len(h&left) for h in hits.values()):return
   if any(max(collections.Counter((p[0],p[1],(-p[0]-p[1])%P)[i] for p in left).values())>k for i in range(3)):return
   p=min(left,key=lambda p:(sum(p in h for h in hits.values()),p))
   for i,h in hits.items():
    if p in h:dfs(left-h,chosen+(i,),k-1)
  dfs(O,(),r)
  assert len(solutions)==1
  for sol in solutions:
   assert len(sol)==r
   M=tuple((lines[i][0],lines[i][1]) for i in sol)
   out.add(canonical(A,B,C,M,True))
 arr[r]=sorted(out)
 assert len(out)==(2 if r==3 else 4)
 print('r',r,'arrangements',len(out),'cover nodes',stats['nodes'])
 for i,z in enumerate(arr[r]):print(i,z)
def hist(z,t):
 A,B,C,M=z
 return tuple(2-(t in A)-(s in B)-((-t-s)%17 in C)+sum(s==(m*t+b)%17 for m,b in M) for s in range(17))
def quartic(h):
 pm=[0]+[sum(h[s]*pow(s,e,17) for s in range(17))%17 for e in range(1,5)]
 c=[1]
 for e in range(1,5):
  c.append(-sum(c[e-j]*pm[j] for j in range(1,e+1))*pow(e,-1,17)%17)
 return tuple(c)
def roots(h):
 f=list(quartic(h));rr=[]
 for s in range(17):
  while len(f)>1 and sum(f[j]*pow(s,len(f)-1-j,17) for j in range(len(f)))%17==0:
   q=[f[0]]
   for a in f[1:-1]:q.append((a+s*q[-1])%17)
   f=q;rr.append(s)
 assert len(f)==1
 return rr
# Verify E24 side swaps; two cases suffice.
cs=[canonical(*z) for z in arr[4]]
for i,j in [(0,1),(3,2)]:
 A,B,C,M=arr[4][i]
 swapped=(B,A,C,[(pow(m,-1,17),-b*pow(m,-1,17)%17) for m,b in M])
 assert canonical(*swapped)==cs[j]
# Build all centered marked histogram orbits and exact input.
H={};rows=[]
for r in (3,4):
 for i,z in enumerate(arr[r]):
  for t in range(17):
   h=hist(z,t)
   assert min(h)>=0 and sum(h)==(4 if t in z[0] else 21)
   if t in z[0]:continue
   mu=sum(s*h[s] for s in range(17))*13%17
   hs={tuple(h[(d*s+mu)%17] for s in range(17)) for d in range(1,17)}
   k=min(hs)
   if k not in H:H[k]=(len(H),hs)
   rows.append((r,i,t,H[k][0]))
assert len(H)==18 and sum(len(h) for i,h in H.values())==203
inp=''.join(' '.join(map(str,(i,*h)))+'\n' for k,(i,hs) in H.items() for h in sorted(hs))
output=subprocess.check_output([qexe,'0'],input=inp,text=True)
print(output,end='')
assert 'generated=183515 split>=7=5651 valid=5047 spurious=1868' in output
stat={int(l.split()[1]):list(map(int,l.split()[2:])) for l in output.splitlines() if l.startswith('ID ')}
assert all(stat[i][0]==0 for i in range(5))
assert stat[5][6]==120 and stat[7][6]==0
output=subprocess.check_output([qexe,'1'],input=''.join(l+'\n' for l in inp.splitlines() if l.split()[0]=='5'),text=True)
print(output,end='')
stat5=[list(map(int,l.split()[2:])) for l in output.splitlines() if l.startswith('ID 5 ')][0]
assert stat5[1:3]==[2016,6024960] and stat5[4]==0
# At most one exceptional light per remaining representative.
for r,i,reg in [(3,1,5),(4,0,7),(4,3,7)]:
 assert sum(rr==r and ii==i and k==reg for rr,ii,t,k in rows)==8
# Verify affine root trajectories and exact marked scaling across all regular lights.
for r,i,ref,t0,exc,center in [(3,1,1,14,14,7),(4,0,5,2,15,7),(4,3,1,14,14,2)]:
 z=arr[r][i];X=roots(hist(z,ref));assert len(set(X))==4
 for t in range(17):
  lam=(t-t0)*pow((ref-t0)%17,-1,17)%17
  xx=sorted((center+lam*(x-center))%17 for x in X)
  assert roots(hist(z,t))==xx
  if t not in z[0] and t!=exc:
   assert lam!=0
   assert all(hist(z,t)[(center+lam*(s-center))%17]==hist(z,ref)[s] for s in range(17))
 print('regular-scale verified',r,i,'root collision',t0,'exception',exc)
for r,i,t in [(3,1,1),(4,0,5)]:
 z=arr[r][i];h=hist(z,t);X=roots(h)
 print('GENUINE INPUT',r,i,' '.join(map(str,(*X,*h))))
if len(sys.argv)>4 and sys.argv[4]=='--prepare':sys.exit(0)
# Normalize each reported full local solution to every canonical affine slope mask.
for case,expected in [('3-1',(351283,3469903893,10,5)),('4-0',(351283,3710791276,37,29))]:
 by=collections.defaultdict(set);tot=[0]*4
 for k in range(19):
  for l in (gs/f'{case}-{k}.out').read_text().splitlines():
   if l.startswith('Yclass'):
    nums=list(map(int,re.findall(r'\d+',l)));assert nums[0]==k
    tot=[a+b for a,b in zip(tot,[nums[1],nums[2],nums[3],nums[4]])]
   if not l.startswith('SLICE'):continue
   M=int(re.search(r'mask=(\d+)',l)[1]);V=[tuple(map(int,s.split(':'))) for s in re.search(r'V=([^ ]+)',l)[1].strip(',').split(',')]
   D=[d for d in range(17) if M>>d&1]
   mx=sum(x for x,y in V)*13%17;my=sum(y for x,y in V)*13%17
   trans=[(sum(1<<((a*d+b)%17) for d in D),a,b) for a in range(1,17) for b in range(17)]
   mn=min(z[0] for z in trans)
   for z,a,b in trans:
    if z==mn:by[mn].add(tuple((a*(y-my)+b*(x-mx))%17 for x,y in V))
 assert tuple(tot[:3])==expected[:3] and tot[2]==tot[3] and len(by)==expected[3]
 assert max(map(len,by.values()))==2
 print(case,'total',tot,'mask classes',len(by),'max centered vectors',max(map(len,by.values())))
 for mask,vs in sorted(by.items()):print(mask,sorted(vs))
