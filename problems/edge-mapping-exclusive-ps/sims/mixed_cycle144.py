#!/usr/bin/env python3
"""Mixed residual/regular paired cycles at a three-q8 site; necessary projection."""
from cycle6_projection144 import CNF
from itertools import combinations, permutations
from pathlib import Path
import subprocess, argparse, hashlib, json

def build(D,short=False):
 c=CNF(); T=c.T;Z=-T;N=18;V=range(N);R=range(8);y=8;G0=range(9,14);cyc=(0,9,1,10,2,11) if short else (0,9,1,10,2,11,3,12,4,13)
 def E(i,j):return Z if i==j else T if (i==y and j<14) or (j==y and i<14) else c.var(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else c.var(('F',*sorted((i,j)),k))
 def Q(i,j):
  if i==j or i==y and j<8:return Z
  if j==y and i in cyc:return T
  if i not in D:return E(i,j)
  return c.var(('Q',i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 else c.var(('G',i,*sorted((j,k))))
 def And(a,b):
  z=c.var(('and',*sorted((a,b))));c.add(-z,a);c.add(-z,b);c.add(z,-a,-b);return z
 def Res(i,j):return And(E(i,j),-Q(i,j))
 def cardmax(xs,k):
  prev=[T]+[Z]*(k+1)
  for x in xs:
   new=[T]
   for j in range(1,k+2):new.append(-And(-prev[j],-And(x,prev[j-1])))
   prev=new
  c.add(-prev[-1])
 for i,j in combinations(V,2):
  e=E(i,j);c.add(-Q(i,j),e);c.add(-Q(j,i),e)
  fs=[F(i,j,k) for k in V if k not in (i,j)];c.max(fs,2)
  for f in fs:c.add(-f,e)
 for i in V:
  vs=[j for j in V if j!=i]
  for j,k in combinations(vs,2):
   g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
   c.add(-g,Q(i,j));c.add(-g,Q(i,k));c.add(-g,f,h);c.add(-g,-f,-h)
   c.add(-Q(i,j),-f,g);c.add(-Q(i,k),-h,g)
  for j,k,a in combinations(vs,3):
   x,z,w=G(i,j,k),G(i,j,a),G(i,k,a)
   c.add(-x,-z,w);c.add(-x,-w,z);c.add(-z,-w,x)
  for j in vs:
   ks=[k for k in vs if k!=j]
   cardmax([G(i,j,k) for k in ks],4)
   for a in combinations(ks,3):c.add(*[-G(i,j,k) for k in a],*[-F(i,k,j) for k in a])
 for i in R:
  fs=[F(y,i,j) for j in V if j not in (i,y)]
  for j in range(len(fs)):c.add(*[f for k,f in enumerate(fs) if k!=j])
 cardmax([F(y,i,j) for i in R for j in range(9,N)],4)
 for i in (y,*D):
  vs=[j for j in V if j!=i];rr={j:Res(i,j) for j in vs};C={}
  for j,k in combinations(vs,2):
   z=C[j,k]=c.var(('conflict',i,j,k));a=F(i,j,k);b=F(i,k,j);c.add(-a,z);c.add(-b,z);c.add(-z,a,b)
  for a in combinations(vs,3):c.add(*[-rr[j] for j in a],*[C[j,k] for j,k in combinations(a,2)])
  for a in combinations(vs,5):c.add(*[-rr[j] for j in a],*[-C[j,k] for j,k in combinations(a,2)])
  cardmax(list(rr.values()),8)
 if short:
  imgs={9:(10,12),10:(11,12),11:(9,13),12:(11,13),13:(9,10)}
  for i,zs in imgs.items():
   for j in V:
    if j in (i,y):continue
    c.add(F(y,i,j) if j in zs else -F(y,i,j))
   for j in G0:
    if j!=i:c.add(G(y,i,j))
 else:
  for i in G0:
   for j in G0:
    if i!=j:c.add(G(y,i,j))
 for j,i in enumerate(cyc):
  s=cyc[(j+1)%len(cyc)];p=cyc[(j-1)%len(cyc)];r=cyc[(j+2)%len(cyc)];back=cyc[(j-2)%len(cyc)]
  c.add(F(y,i,r));c.add(-F(y,i,p));c.add(-F(y,i,s));c.add(-F(y,i,back))
  for a,b in [(i,p),(i,s),(i,r)]:c.add(Q(a,b));c.add(Q(b,a)) if b in (p,s) else None
  c.add(F(i,p,y));c.add(F(i,p,s));c.add(F(i,s,y));c.add(F(i,s,r));c.add(F(i,r,p))
  for k in V:
   if i==k or k==y:continue
   if k in (p,s,r):c.add(G(i,y,k))
   else:c.eq(G(i,y,k),F(y,i,k))
   if k in (i,p,s,r,back):continue
   c.eq(F(i,r,k),F(y,i,k));c.add(-F(y,i,k),F(i,k,p));c.add(-F(y,i,k),F(i,k,s))
  for k in V:
   if k in (i,y):continue
   c.add(-F(i,k,y),-Q(i,k),Q(k,i))
 return c

def reps():
 V=[i for i in range(18) if i!=8]
 ps=[]
 for r in range(5):
  for extra in permutations(range(5,8)):
   for ext in permutations(range(14,18)):
    ps.append(tuple((i+r)%5 if i<5 else extra[i-5] if i<8 else i if i==8 else 9+(i-9+r)%5 if i<14 else ext[i-14] for i in range(18)))
 return [d for k in range(3) for d in combinations(V,k) if d==min(tuple(sorted(p[i] for i in d)) for p in ps)]

EXPECTED={
 'short':'4896b87611545d769ef87e80a6d774f2d878878beda8ff1dc11b2e2e99528ad5',
 'd':'70db1f18c0e66566c57d98779d4bcf5592d7c336cb9689393a28f45b5b4d0835',
 'd0':'8a4b37fc489d5d2ab32f995ad4a0ec69bf2aa8a62e6d3987ea735f392bb6007e',
 'd5':'7a88f2223860e052ede857b372c210b0a75844d6989f95876d0bde04acc399cd',
 'd9':'5cb2a50653ea1b6f5343cec75c5bd36e53bbc0acc01328d25ebc3bcec7928650',
 'd14':'495fb27e3b75e6d0a3c790cb096ab6112aa3394b73942a91e751cdde4c74bbd7',
 'd0_1':'f4a6bc4a8d4e4fec220cc9ddd8a6a9f03cc5eca17389f7e918fffde9f7b819e0',
 'd0_2':'be828b72261077cda64abc50b8e9917241fc44d62d237c3d785062658143f666',
 'd0_5':'d9e71d64a44ae2a5736b16d0ff3f5a7bb55667fd670931671473fc6f802a7562',
 'd0_9':'80894a9b5c6839203da0eb43a7614d17484f819cf328caa8a8059cac1a4efe6f',
 'd0_10':'c098fbac30f356a385b78e1c716816e906fb2585a0d15e1546683dc457d75219',
 'd0_11':'4d508a57851545129d37ed72627897f51702fc73608a8fa03a5d208f1cf481fc',
 'd0_12':'4ad71838674b824b1b6ac9366076d60a6263c9211510ff0a88292d3a4945d09e',
 'd0_13':'d6a948752190727325b49eb726e485c39dd6c2039f610c203def2fd85a27048d',
 'd0_14':'890cb782d929b704d0b3770abd1ef5f4ee4030ecd844db19a5740a9303536a4c',
 'd5_6':'1a993a055a0b88e3e7a86dacf34fc8df933ce4277c36ac04b4cdc7beb99a31c6',
 'd5_9':'4efa0d1e1dfd0202118ccd032ef2411240e94541b6e9320474cedaa9c76b3742',
 'd5_14':'2af5a9f232f332696a45991c55962eb6e7d828df9a48f4f88a35d222d0b19ba2',
 'd9_10':'3fada1a57f89db353d0750a26699dc3b4764b6f87ab6de2a617a566726fbf10f',
 'd9_11':'7f7777b35ac19a08b0c5c7c27bab5ee7e94f7732cdf1ca58abb868da9f8dea0d',
 'd9_14':'fb011ae214fb97fad0c4fba1c5f780192184b88d8fdec1e3293826492d5a8d69',
 'd14_15':'40a474009a0e7df0fc62edcbd4c809e5d9d814f1367bfa09762e1cfd84359bb4',
}
def main():
 a=argparse.ArgumentParser()
 a.add_argument('--checker',required=True);a.add_argument('--cadical',default='cadical')
 a.add_argument('--root',default='mixed-cycle-144-out');a=a.parse_args()
 root=Path(a.root);root.mkdir(exist_ok=True,parents=True)
 rows=[]
 cases=[('short',(10,12),True)]+[('d'+'_'.join(map(str,d)),d,False) for d in reps()]
 assert len(cases)==len(EXPECTED)==22
 for name,d,short in cases:
  c=build(d,short);stem=root/name;cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat')
  cnf.write_bytes(c.dimacs());sha=hashlib.sha256(cnf.read_bytes()).hexdigest()
  assert sha==EXPECTED[name],(name,sha)
  p=subprocess.run([a.cadical,'--quiet','--lrat','--no-binary','-t','120',str(cnf),str(lrat)],capture_output=True,text=True)
  assert p.returncode==20,(name,p.returncode,p.stdout,p.stderr)
  q=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
  assert q.returncode==0,(name,q.stdout,q.stderr)
  print(name,q.stdout.strip(),flush=True)
  rows.append(dict(name=name,marks=d,short=short,cnf_sha256=sha,lrat_sha256=hashlib.sha256(lrat.read_bytes()).hexdigest(),checker=q.stdout.strip()))
 (root/'manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
if __name__=='__main__':main()
