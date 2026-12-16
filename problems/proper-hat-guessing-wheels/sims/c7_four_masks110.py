#!/usr/bin/env python3
"""Exact four-hit mask classification for fixed-center C7, q=5.
Run with Python 3; --certify uses CaDiCaL 2.1.2 and Lean 4.36.0-rc2.
The graph-CSP computation is exact, with no search cap or solver assumption.
"""
from itertools import product, permutations, combinations
from functools import reduce
from pathlib import Path
import argparse, hashlib, subprocess
Q=range(5)
E=list(combinations(Q,2)); bit={e:1<<i for i,e in enumerate(E)}
RECT_REPS=(51,85,204)
WITNESSES={
51:['1211120022100111211112111','4434320000100001000010000','4444330402301011010122322','2244233303133011244112301','1442332423344031440210001','4442142323400014212130003','4211130000400001000030000'],
85:['1211120302101011211112111','2442220000100001000010000','4444343300141114412033300','2211222400431104444023112','2344344400333432440023321','4211243002434134440233303','4211140000300004000030000'],
204:['1211122300131001211112111','4212120000100001000010000','4444333300444002400223322','1212143320133114442033320','2344323323444004440023323','4211242002401134000233323','4211140000300004000030000']}

def orbit(m):
 return {sum(1<<(4*p[j]+p[i] if tr else 4*p[i]+p[j]) for i in range(4) for j in range(4) if m>>(4*i+j)&1) for p in permutations(range(4)) for tr in (0,1)}
def graph(S):return sum(bit[a,b] for a,b in E if S[a]&S[b])
def independent(g,s):return all(not(g&bit[a,b] and s>>a&1 and s>>b&1) for a,b in E)
def iterbits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b

def prep():
 T=[]
 for g in range(1024):
  opts=[]
  for c in Q:
   V=31^(1<<c); I=[i for i in range(32) if i&~V==0 and independent(g,i)]
   opts.append([V^i for i in I if not any(i!=k and i&~k==0 for k in I)])
  T.append(set(graph(S) for S in product(*opts)))
 assert sum(map(len,T))==67153
 K0=[sum(1<<h for h in range(1024) if not g&h) for g in range(1024)]
 K1=[reduce(int.__or__,(K0[h] for h in T[g]),0) for g in range(1024)]
 assert sum(k.bit_count() for k in K1)==344906
 assert all(bool(K1[g]>>h&1)==bool(K1[h]>>g&1) for g,h in product(range(1024),repeat=2))
 F=[list(product(*[[b for b in Q if b!=a and b!=x] for x in Q])) for a in Q]
 assert all(len(f)==324 for f in F)
 D={}
 for a in range(1,5):
  for A in range(32):
   if A>>a&1:continue
   gs=sorted({graph([A&~(1<<c)&~(1<<f[c]) for c in Q]) for f in F[a]})
   D[a,A]=tuple(g for g in gs if not any(h&g==h and h!=g for h in gs))
 assert sorted(set(len(x) for x in D.values()))==[1,3,18]
 F=F[0]
 safe=[tuple(sum(1<<x for x in Q if x!=a and L[x]!=a) for a in range(1,5)) for L in F]
 DS=[tuple(sum(1<<g for g in D[a+1,A]) for a,A in enumerate(s)) for s in safe]
 pairOK={}
 for da in set(x for d in DS for x in d):
  for db in set(x for d in DS for x in d):
   pairOK[da,db]=any(K1[g]&db for g in iterbits(da))
 miss=[]
 for i in range(324):
  row=[]
  for j in range(324):
   row.append(sum(1<<(4*a+c) for a,c in product(range(4),repeat=2) if not pairOK[DS[i][a],DS[j][c]]))
  miss.append(row)
 return F,DS,K1,miss

def arc(dom,adj,K):
 d=list(dom)
 while True:
  changed=False
  for i in range(8):
   if not d[i]:return False
   for j in adj[i]:
    z=sum(1<<g for g in iterbits(d[i]) if K[g]&d[j])
    if not z:return False
    if z!=d[i]:d[i]=z;changed=True
  if not changed:return True

def endpoint_pairs(m,DS,K,miss):
 adj=[[] for _ in range(8)]
 for a,c in product(range(4),repeat=2):
  if not m>>(4*a+c)&1:adj[a].append(4+c);adj[4+c].append(a)
 good=[];n=0
 for i,j in product(range(324),repeat=2):
  if miss[i][j]&~m:continue
  n+=1
  if arc(DS[i]+DS[j],adj,K):good.append((i,j))
 return n,good

class CNF:
 def __init__(self):self.ids={};self.cs=[]
 def v(self,*k):
  if k not in self.ids:self.ids[k]=len(self.ids)+1
  return self.ids[k]
 def add(self,*l):self.cs.append(l)
 def save(self,path):
  with open(path,'w') as f:
   print('p cnf',len(self.ids),len(self.cs),file=f)
   for c in self.cs:print(*c,0,file=f)

def base():
 f=CNF()
 for a,c in product(range(1,5),repeat=2):f.v('hit',0,a,c,0)
 for i in range(1,7):
  for a,c in product(Q,Q):
   if i==1 and a!=0 or i==6 and c!=0:continue
   vs=[f.v('hit',i,a,c,b) for b in Q if b not in (a,c)]
   f.add(*vs)
   for x,y in combinations(vs,2):f.add(-x,-y)
 n=0
 for w in product(Q,repeat=7):
  if w[0] or any(w[i]==w[(i+1)%7] for i in range(7)):continue
  n+=1;f.add(*(f.v('hit',i,w[i-1],w[(i+1)%7],w[i]) for i in range(7)))
 assert n==3276
 return f

def formula(m,F,good):
 f=base();vs=[f.v('hit',0,a,c,0) for a,c in product(range(1,5),repeat=2)]
 for i,v in enumerate(vs):f.add(v if m>>i&1 else -v)
 if not good:f.add();return f
 ls=sorted(set(i for i,j in good));rs=sorted(set(j for i,j in good));good=set(good)
 # Mask rows are w6 (left), columns w1 (right). Do not transpose these.
 for side,lside in [(6,ls),(1,rs)]:
  f.add(*[f.v('map',side,i) for i in lside])
  for i in lside:
   for x,b in enumerate(F[i]):f.add(-f.v('map',side,i),f.v('hit',side,0,x,b) if side==1 else f.v('hit',side,x,0,b))
 for i,j in product(ls,rs):
  if (i,j) not in good:f.add(-f.v('map',6,i),-f.v('map',1,j))
 return f

def verify_witness(m,T):
 h=lambda i,a,c:int(T[i][5*a+c]); assert len(T)==7 and all(len(t)==25 for t in T)
 assert all(h(i,a,c) in Q and h(i,a,c) not in(a,c) for i,a,c in product(range(7),Q,Q))
 mask=sum(1<<j for j,(a,c) in enumerate(product(range(1,5),repeat=2)) if h(0,a,c)==0);assert mask==m
 n=0
 for w in product(Q,repeat=7):
  if w[0] or any(w[i]==w[(i+1)%7] for i in range(7)):continue
  n+=1;assert any(h(i,w[i-1],w[(i+1)%7])==w[i] for i in range(7))
 assert n==3276

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,default=Path('c7_four_masks110'));ap.add_argument('--certify',action='store_true');ap.add_argument('--checker',default='Check97.lean');ap.add_argument('--lean',default='lean');ap.add_argument('--cadical',default='cadical');args=ap.parse_args();args.out.mkdir(parents=True,exist_ok=True)
 F,DS,K,miss=prep()
 all4=[sum(1<<i for i in p) for p in combinations(range(16),4)]
 reps=sorted(m for m in all4 if min(orbit(m))==m); assert len(reps)==59
 rect=set().union(*(orbit(m) for m in RECT_REPS));assert len(rect)==36
 for m in range(65536):
  if m.bit_count()<4:assert any(m&v==m and v not in rect for v in all4)
 for m in RECT_REPS:verify_witness(m,WITNESSES[m])
 total=0;zero=0;certs=0
 for m in reps:
  n,good=endpoint_pairs(m,DS,K,miss);total+=len(good)
  print('mask',m,'pairwise',n,'arc',len(good),flush=True)
  if not good:
   assert m not in RECT_REPS;zero+=1;continue
  f=formula(m,F,good);cnf=args.out/f'fixed{m}ep.cnf';f.save(cnf)
  if m in RECT_REPS:continue
  certs+=1
  if args.certify:
   proof=args.out/f'fixed{m}ep.lrat'
   p=subprocess.run([args.cadical,'-q','--lrat','--no-binary',str(cnf),str(proof)],capture_output=True,text=True)
   assert p.returncode==20,p.stdout+p.stderr
   p=subprocess.run([args.lean,'--run',args.checker,str(cnf),str(proof)],capture_output=True,text=True,check=True)
   assert 'LRAT accepted:' in p.stdout,p.stdout+p.stderr
   print('CERT',m,sha(cnf),sha(proof),next(l for l in p.stdout.splitlines() if 'LRAT accepted:' in l),flush=True)
 assert total==5778 and zero==20 and certs==36
 print('59 classes; 20 graph contradictions; 36 SAT obligations; 3 literal rectangle witnesses',flush=True)
if __name__=='__main__':main()
