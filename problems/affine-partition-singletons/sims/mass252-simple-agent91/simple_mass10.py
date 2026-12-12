"""Replay the mass-10 census and two nonaligned quartic profile obstructions."""
from itertools import product,combinations
from math import comb
from pathlib import Path
import subprocess,os,re,sys
D=Path(__file__).resolve().parent;os.chdir(D);p=17
G=[]
for j in range(4):
 for lo in product(range(p),repeat=3-j):
  a,b,c,d=(*([0]*j),1,*lo)
  if (a*d-b*c)%p==0:continue
  g=tuple(p if (c*t+d)%p==0 else (a*t+b)*pow((c*t+d)%p,-1,p)%p for t in range(p))+(p if c==0 else a*pow(c,-1,p)%p,)
  G.append((g,(d,c,b,a)))
assert len(G)==4896
seen=set();masks=[]
for x in combinations(range(2,p),5):
 I=(0,1,*x,p)
 if I in seen:continue
 seen.update(tuple(sorted(g[i] for i in I)) for g,M in G)
 masks.append((x,[(g,M) for g,M in G if tuple(sorted(g[i] for i in I))==I]))
assert len(seen)==comb(18,8) and len(masks)==17
expected={
 '2-3-4-5-6':(32555,279317858,0),'2-3-4-5-7':(32555,251542346,0),
 '2-3-4-5-8':(32555,254248883,0),'2-3-4-5-9':(64843,544903615,0),
 '2-3-4-5-10':(32422,251309171,0),'2-3-4-5-11':(32555,280801792,0),
 '2-3-4-6-8':(64843,543696781,0),'2-3-4-6-10':(16278,110760198,0),
 '2-3-4-6-12':(32422,252437129,0),'2-3-4-6-13':(32422,247806275,0),
 '2-3-4-6-15':(16411,130404482,0),'2-3-4-8-9':(64843,527591975,1),
 '2-3-4-9-12':(4220,25619297,2),'2-3-5-6-9':(32422,246221214,0),
 '2-3-5-6-12':(64843,539198740,0),'2-3-5-6-14':(16278,112827442,0),
 '2-3-5-11-13':(8152,49530950,1)}
lines=[str(len(masks))]
for x,gs in masks:
 name='-'.join(map(str,x));lines.append(f'{name} {len(gs)}');lines.extend(' '.join(map(str,M)) for g,M in gs)
if '--existing' not in sys.argv:
 r=subprocess.run(['./negative4'],input='\n'.join(lines)+'\n',text=True,capture_output=True,check=True)
 assert r.stderr.splitlines()[0]=='base=64843';print(r.stderr)
def balanced(P,N):
 assert len(P)==17+len(N) and len(P)==len(set(P)) and not set(P)&set(N)
 R=[]
 for m in range(18):
  C=[0]*17
  for s,V in ((1,P),(-1,N)):
   for x,y in V:C[x if m==17 else (y-m*x)%17]+=s
  if C==[1]*17:R.append(m)
 return R
tot=[0,0,0]
for x,gs in masks:
 name='-'.join(map(str,x));data=Path('neg4_'+name+'.in').read_text();assert len(data.splitlines())==expected[name][0]
 if '--existing' in sys.argv:out=Path('signed4_'+name+'.out').read_text();log=Path('signed4_'+name+'.log').read_text()
 else:
  r=subprocess.run(['./signed4',*map(str,x)],input=data,text=True,capture_output=True,check=True);out,log=r.stdout,r.stderr
 nums=tuple(map(int,re.findall(r'\d+',log.strip().splitlines()[-1])))
 assert nums==expected[name] and len(out.splitlines())==nums[-1]
 for i,n in enumerate(nums):tot[i]+=n
 sep=set()
 for line in out.splitlines():
  a=list(map(int,line.split()));N=list(zip(a[:8:2],a[1:8:2]));P=[divmod(z,p) for z in a[8:]]
  B=balanced(P,N);assert set((0,1,*x,p))<=set(B) and len(set(N))==4
  slopes={p if a==c else (b-d)*pow((a-c)%p,-1,p)%p for (a,b),(c,d) in combinations(N,2)}
  assert len(slopes)==1;sep.update(g[next(iter(slopes))] for g,M in gs)
  print('leaf',name,N,B,P,flush=True)
 assert sep=={'2-3-4-8-9':{8},'2-3-4-9-12':{8,13},'2-3-5-11-13':{6,15}}.get(name,set())
 print('verified',name,nums,flush=True)
assert tot==[580619,4648218148,4]
# Rank-two q=r=0 profiles.
def solve(lines):
 r=subprocess.run(['./row_profile'],input='\n'.join(' '.join(map(str,l)) for l in lines)+'\n',text=True,capture_output=True,check=True)
 return r.stdout,int(r.stderr.split()[0].split('=')[1])
H=sorted({pow(t,4,p) for t in range(1,p)});S=set(H);inv16=pow(16,-1,p);inv2=pow(2,-1,p)
for rho,n in [(4,3331),(13,3227),(16,2836)]:
 K=[t for t in range(p) if pow(t,4,p) in [1,rho]];t0=next(t for t in K if pow(t,4,p)==rho);V=[a for a in range(p) if pow(a,4,p)==4];lines=[[5]+[1]*16]
 for t in K:
  if t==t0:continue
  cap=[1]*p
  if pow(t,4,p)==rho:cap[0]+=4
  else:
   for a in V:cap[a]+=1
  lines.append([1,(t-t0)%p,*cap])
 out,n0=solve(lines);assert not out and n0==n
 print('rank-two exception',rho,n0,'excluded')
# Separable nondegenerate q profiles.
C=[]
for A,B,C0,D0 in product(range(1,p),repeat=4):
 L=[l for l in H if (A+C0*l)%p in S and (B+D0*l)%p in S and ((A+C0*l)*(B+D0*l)-inv16*l)%p==0]
 M=[m for m in H if (A+B*m)%p in S and (C0+D0*m)%p in S and ((A+B*m)*(C0+D0*m)-inv16*m)%p==0]
 if len(L)==len(M)==2:C.append((A,B,C0,D0,L,M))
assert len(C)==48
def roots(q,s):
 f=[(q*q-4*s)%p,0,(-2*q)%p,0,1];R=[]
 for x in range(p):
  while len(f)>1 and sum(a*pow(x,i,p) for i,a in enumerate(f))%p==0:
   h=[0]*(len(f)-1);h[-1]=f[-1]
   for i in range(len(h)-2,-1,-1):h[i]=(f[i+1]+x*h[i+1])%p
   assert (f[0]+x*h[0])%p==0;f=h;R.append(x)
 assert len(R)==4,(q,s,R)
 return R
def profile(A,B,C0,D0,v,w):
 x,y=v;u,z=w;q=2*x*y*u*z%p
 s=((A*pow(x,4,p)+C0*pow(y,4,p))*pow(u,4,p)+(B*pow(x,4,p)+D0*pow(y,4,p))*pow(z,4,p)+inv2*x*x*y*y*u*u*z*z)%p
 R=roots(q,s);return [1+R.count(t) for t in range(p)]
cache={};count=0
for A,B,C0,D0,L,M in C:
 K=[t for t in range(p) if pow(t,4,p) in M];t0=K[0]
 V=[(1,0),(0,1)]+[(1,t) for t in range(1,p) if pow(t,4,p) not in L]
 for v in V:
  lines=[profile(A,B,C0,D0,v,(1,t0))]
  for t in K[1:]:lines.append([1,(t-t0)%p,*profile(A,B,C0,D0,v,(1,t))])
  key=tuple(tuple(l) for l in lines)
  if key not in cache:cache[key]=solve(lines)
  out,n=cache[key];count+=1
  if not out:break
 else:raise AssertionError((A,B,C0,D0,L,M))
assert count==112 and len(cache)==64 and sum(n for out,n in cache.values())==1510502
print('PASS: 48 separable q exceptions, 64 distinct profiles, 1510502 nodes; all mass-10 obstructions')
