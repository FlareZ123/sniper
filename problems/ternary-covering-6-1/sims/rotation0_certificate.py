#!/usr/bin/env python3
import argparse, concurrent.futures, itertools, json, pathlib, subprocess, tempfile, functools, collections
import rotation3_balanced as lib
X=range(27);Y=range(11);F=(1<<27)-1
A={(a,b):i+3 for i,(a,b) in enumerate((a,b) for a in range(3) for b in range(3) if a!=b)}
N=[set() for _ in Y]
for (a,b),i in A.items():
 N[i]|={a,A[(a,3-a-b)],A[(b,a)],9,10}
for i in Y:
 for j in list(N[i]):N[j].add(i)
B=[sum(1<<j for j in X if sum(x//3**k%3!=j//3**k%3 for k in range(3))<=1) for x in X]
P=[tuple(map(int,l.split())) for l in open('rotation0_profiles.txt')]
I=[int(s) for s in open('rotation0_survivors2.txt')]
assert len(P)==642 and len(I)==57
Dtab={(2,2):[10,10,14],(2,3):[12,12,14],(3,3):[18,17,17,21],(3,4):[19,19,19,21],(4,4):[22,22,21,23,23]}
class CNF(lib.CNF):
 def __init__(self):self.nv=297;self.clauses=[]
 def land(self,ls):return -self.lor(-x for x in ls)
H=lambda k:7*k if k<=3 else 23 if k==4 else 27
# H(3,3) automorphism group; canonical representatives of small masks.
S=[]
for q in itertools.permutations(range(3)):
 for s in itertools.product(list(itertools.permutations(range(3))),repeat=3):
  S.append(tuple(sum(s[i][x//3**q[i]%3]*3**i for i in range(3)) for x in X))
assert len(set(S))==1296

def transform(a,p):return sum(1<<p[x] for x in X if a>>x&1)
def masks(k):
 for A in itertools.combinations(X,k):yield sum(1<<x for x in A),functools.reduce(int.__or__,(B[x] for x in A),0)
def reps(k):
 d=dict(masks(k));out=[]
 while d:
  a,b=d.popitem();out.append((a,b))
  for p in S:d.pop(transform(a,p),None)
 return sorted(out)
R={k:reps(k) for k in range(1,4)}
def ovbound(m):
 a=sum(m[3:9]);tab=Dtab.get(m[9:]);return next((k for k,h in enumerate(tab) if h>=27-a),0) if tab else 0

def cases():
 for i in I:
  m=P[i];ov=ovbound(m);D=m[9]+m[10]-ov
  opts=[]
  for z in Y:
   if m[z] not in R:continue
   ext=sum(m[y] for y in N[z])-(ov if z in range(3,9) else 0)
   masks1=[a for a,b in R[m[z]] if b.bit_count()+ext>=27]
   opts.append((len(masks1),H(m[z])+ext-27,z,masks1))
  _,_,z,ms=min(opts)
  for k,mask in enumerate(ms):yield i,k,z,mask

def make(case,path,cut):
 i,k,z0,mask=case;m=P[i];ov=ovbound(m);D=m[9]+m[10]-ov;cnf=CNF();v=lambda z,x:27*z+x+1
 for z in Y:cnf.exact([v(z,x) for x in X],m[z])
 for x in X:cnf.add(v(z0,x) if mask>>x&1 else -v(z0,x))
 if ov>=m[9]:
  for x in X:cnf.add(-v(9,x),v(10,x))
 DU={x:cnf.lor((v(9,x),v(10,x))) for x in X};cnf.atmost(list(DU.values()),D)
 U={};J={}
 for z in Y:
  for x in X:
   I1=cnf.lor(v(z,y) for y in X if B[x]>>y&1);U[z,x]=-I1
   ext=[v(y,x) for y in sorted(N[z]) if y not in (9,10)]
   if z in range(3,9):ext.append(DU[x])
   cnf.add(I1,*ext)
 # Both D layers need exactly the same outside A union. Exact capacity upper
 # bound also when A centers are repeated between their different layers.
 Aunion={x:cnf.lor(v(z,x) for z in range(3,9)) for x in X};cnf.atmost(list(Aunion.values()),sum(m[3:9]))
 cnf.atmost([cnf.lor((U[9,x],U[10,x])) for x in X],sum(m[3:9]))
 for z in (9,10):cnf.atmost([U[z,x] for x in X],sum(m[3:9]))
 # Exact mandatory F_i set from the two A layers with majority i.
 for a in range(3):
  b,c=[x for x in range(3) if x!=a];y,z=A[a,b],A[a,c];r,t=A[b,a],A[c,a]
  req={}
  for x in X:
   u=cnf.land([U[y,x],-v(z,x),-v(r,x),-DU[x]])
   w=cnf.land([U[z,x],-v(y,x),-v(t,x),-DU[x]])
   req[x]=cnf.lor((u,w));cnf.add(-req[x],v(a,x))
  cnf.atmost(list(req.values()),m[a])
  # Pair union capacity before the common F,D supply, using actual D union.
  u1=[cnf.land((U[y,x],-v(z,x))) for x in X]
  v1=[cnf.land((U[z,x],-v(y,x))) for x in X]
  cnf.atmost(u1,m[a]+D+m[r]);cnf.atmost(v1,m[a]+D+m[t]);cnf.atmost([cnf.lor((p,q)) for p,q in zip(u1,v1)],m[a]+D+m[r]+m[t])
  if cut>=2:
   # Remaining F-layer targets not covered by the mandatory F centers
   # nor the two external A layers. Each additional F center covers <=7.
   need=[cnf.land([-v(y,x),-v(z,x)]+[-req[w] for w in X if B[x]>>w&1]) for x in X]
   Rge=cnf.threshold(list(req.values()),m[a]+1);Uge=cnf.threshold(need,27)
   for k in range(1,m[a]+1):
    n=7*(m[a]-k)+1
    if n<=27:cnf.add(-Rge[k-1],-Uge[n-1])
 # Additional all-pair union cuts, including pairs sharing only one of D,F.
 if cut>=1:
  for z,y in itertools.combinations(Y,2):
   nz=N[z]-{y};ny=N[y]-{z};s=sum(m[j] for j in nz&ny);t=sum(m[j] for j in nz|ny)
   if 9 in nz|ny and 10 in nz|ny:t-=ov
   if s==0 or t>=27:continue
   ls=[]
   for x in X:
    a=U[z,x];b=U[y,x]
    if y in N[z]:a=cnf.land((a,-v(y,x)));b=cnf.land((b,-v(z,x)))
    ls.append(cnf.lor((a,b)))
   cnf.atmost(ls,t)
 cnf.dump(path);return cnf.nv,len(cnf.clauses)

def solve(case,args):
 i,k,z,mask=case;r={'profile':i,'case':k,'mask':mask,'layer':z}
 with tempfile.TemporaryDirectory(prefix='rot0r-',dir=args.tmp) as t:
  p=pathlib.Path(t);cnf=p/'input.cnf';lrat=p/'proof.lrat';nv,nc=make(case,cnf,args.cut);r.update(nv=nv,nc=nc)
  cmd=[args.cadical,'-t',str(args.seconds),str(cnf)]
  if args.proof:cmd.insert(1,'--lrat');cmd.append(str(lrat))
  rr=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  if rr.returncode==10:r.update(status='SAT',model=rr.stdout);return r
  if rr.returncode!=20:r.update(status='UNKNOWN',exit=rr.returncode);return r
  r['status']='UNSAT'
  if args.proof:
   r.update(proof_bytes=lrat.stat().st_size,proof_sha256=lib.core.sha(lrat),cnf_sha256=lib.core.sha(cnf))
   a=subprocess.run([args.lean,'--run',str(args.checker),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
   r['status']='UNSAT_LRAT' if a.returncode==0 and 'LRAT VERIFIED' in a.stdout else 'CHECK_FAILED';r['check']=a.stdout[-500:]
  return r
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=10);p.add_argument('--jobs',type=int,default=1);p.add_argument('--cases');p.add_argument('--cut',type=int,default=2);p.add_argument('--proof',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('rotation_lrat.lean'));p.add_argument('--tmp');args=p.parse_args()
 C=[c for c in cases() if not args.cases or f'{c[0]}.{c[1]}' in args.cases.split(',')];print(json.dumps({'cases':len(C)}),flush=True)
 with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
  for f in concurrent.futures.as_completed([ex.submit(solve,c,args) for c in C]):print(json.dumps(f.result(),sort_keys=True),flush=True)
