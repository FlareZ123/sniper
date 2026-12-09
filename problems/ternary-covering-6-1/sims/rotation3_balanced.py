#!/usr/bin/env python3
import argparse, concurrent.futures, itertools, json, pathlib, subprocess, tempfile
import rotation3_certificate as core
X=core.X;Y=core.Y;A=core.A;O=core.O;B=core.B
G=[tuple(y for y in Y if (y%3+y//3)%3==i) for i in range(3)]
class CNF(core.CNF):
 def fresh(self):self.nv+=1;return self.nv
 def lor(self,ls):
  ls=list(ls)
  if len(ls)==1:return ls[0]
  y=self.fresh();self.add(-y,*ls)
  for x in ls:self.add(-x,y)
  return y
 def threshold(self,xs,k):
  # Return literals meaning at least 1,...,k selections, exactly encoded.
  def neg(x):return not x if isinstance(x,bool) else -x
  prev=[True]+[False]*k
  for x in xs:
   cur=[True]
   for j in range(1,k+1):
    y=self.fresh();a,b=prev[j],prev[j-1];cur.append(y)
    self.add(neg(a),y);self.add(-x,neg(b),y);self.add(-y,a,x);self.add(-y,a,b)
   prev=cur
  return prev[1:]

def cases():
 return [(x,u) for x,u in core.masks(2) if x==min(core.transform(x,p) for p in core.S)]

def cuts(cnf,U,v):
 for T in G:
  # Translate base group 0 to T; ordinary translations of last two coordinates preserve edges.
  z0=T[0];trans=lambda z:(z%3+z0%3)%3+3*((z//3+z0//3)%3)
  assert tuple(sorted(trans(z) for z in core.T))==T
  TT=tuple(trans(z) for z in core.T)
  outside=[z for z in Y if z not in T]
  for o,dp in core.DP:
   M=len(o);xs=[v(z,x) for z in outside for x in o];ge=cnf.threshold(xs,M)
   for k in range(M):
    for mask in range(1,1<<(3*M)):
     if dp[mask]<=k or any(dp[mask^(1<<j)]>k for j in range(3*M) if mask>>j&1):continue
     # If all these points are internally uncovered, at least k+1 outside centers in the orbit are necessary.
     cnf.add(ge[k],*(-U[TT[j//M],o[j%M]] for j in range(3*M) if mask>>j&1))

def make(case,path,profile=None):
 mask,u=case;cnf=CNF();v=lambda z,x:z*27+x+1
 for z in Y:
  xs=[v(z,x) for x in X]
  if profile:cnf.exact(xs,profile[z])
  else:
   # no singleton or empty layer; at least two centers.
   cnf.atmost([-x for x in xs],25)
  for x in X:cnf.add(*(a+1 for a in A[27*z+x]))
 if not profile:cnf.exact(list(range(1,244)),24)
 for x in X:cnf.add(v(0,x) if mask>>x&1 else -v(0,x))
 # Internal deficit bits, exact and local.
 U={(z,x):-cnf.lor(v(z,y) for y in X if B[x]>>y&1) for z in Y for x in X}
 cuts(cnf,U,v)
 # Layer demand cardinality using exact group occupancy: any target layer can
 # use at most one external incidence per center outside its group.
 # Thus outside selected count + internal covered count >=27. Equivalent:
 # total selected in target group + internal deficit count <=24.
 for T in G:
  if profile:
   k=24-sum(profile[z] for z in T)
   for z in T:cnf.atmost([U[z,x] for x in X],k)
  else:
   xs=[v(z,x) for z in T for x in X]
   for z in T:cnf.atmost(xs+[U[z,x] for x in X],24)
 cnf.dump(path);return cnf.nv,len(cnf.clauses)

def solve(arg,args):
 i,case,profile=arg;r={'case':i,'mask':case[0],'profile':profile}
 with tempfile.TemporaryDirectory(prefix='rot3b-',dir=args.tmp) as t:
  p=pathlib.Path(t);cnf=p/'input.cnf';lrat=p/'proof.lrat';nv,nc=make(case,cnf,profile);r.update(nv=nv,nc=nc)
  cmd=[args.cadical,'-t',str(args.seconds),str(cnf)]
  if args.proof:cmd.insert(1,'--lrat');cmd.append(str(lrat))
  rr=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  if rr.returncode==10:r.update(status='SAT',code=core.verify_sat(rr.stdout));return r
  if rr.returncode!=20:r.update(status='UNKNOWN',exit=rr.returncode);return r
  r['status']='UNSAT'
  if args.proof:
   r.update(proof_bytes=lrat.stat().st_size,proof_sha256=core.sha(lrat),cnf_sha256=core.sha(cnf))
   a=subprocess.run([args.lean,'--run',str(args.checker),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
   r['status']='UNSAT_LRAT' if a.returncode==0 and 'LRAT VERIFIED' in a.stdout else 'CHECK_FAILED';r['check']=a.stdout[-500:]
  return r
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=10);p.add_argument('--jobs',type=int,default=1);p.add_argument('--cases');p.add_argument('--profile');p.add_argument('--proof',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('rotation_lrat.lean'));p.add_argument('--tmp');args=p.parse_args()
 profile=tuple(map(int,args.profile.split(','))) if args.profile else None
 C=[(i,c,profile) for i,c in enumerate(cases()) if not args.cases or str(i) in args.cases.split(',')];print(json.dumps({'cases':len(C)}),flush=True)
 with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
  for f in concurrent.futures.as_completed([ex.submit(solve,c,args) for c in C]):print(json.dumps(f.result(),sort_keys=True),flush=True)
