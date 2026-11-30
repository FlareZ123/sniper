#!/usr/bin/env python3
import argparse,concurrent.futures,itertools,json,pathlib,subprocess,tempfile
import rotation3_certificate as core
import rotation3_balanced as lib
X=core.X;Y=core.Y;T=core.T;A=core.A;B=core.B;O=core.O;DP=core.DP;outside=core.outside
class CNF(lib.CNF):pass

def option_table(C,m):
 k=24-sum(m);D=[]
 for o,dp in DP:
  M=len(o);dem=0
  for j,c in enumerate(C):
   I=0
   for x in X:
    if c>>x&1:I|=B[x]
   dem|=sum(1<<(j*M+r) for r,x in enumerate(o) if not I>>x&1)
  xs=[(z,x) for z in outside for x in o];cl=[]
  for z,x in xs:
   b=0
   for u in A[27*z+x]:
    zz,w=divmod(u,27)
    if zz in T:b|=1<<(T.index(zz)*M+o.index(w))
   cl.append(b)
  D.append((xs,cl,dem,dp[dem]))
 mn=sum(d[3] for d in D);slack=k-mn;assert slack in (0,1)
 out=[]
 for xs,cl,dem,mi in D:
  opts=[]
  for n in range(mi,mi+slack+1):
   for idx in itertools.combinations(range(len(xs)),n):
    b=0
    for i in idx:b|=cl[i]
    if b&dem==dem:opts.append((sum(1<<i for i in idx),n-mi))
  assert opts;out.append((xs,opts))
 return slack,out

def make(case,path,cut):
 m,i,C=case;cnf=CNF();v=lambda z,x:z*27+x+1
 for z,c in zip(T,C):
  for x in X:cnf.add(v(z,x) if c>>x&1 else -v(z,x))
 slack,D=option_table(C,m);extras=[]
 for xs,opts in D:
  # Exactly one complete outside selection per orbit, then channel selection bits.
  vs=[cnf.fresh() for _ in opts];cnf.add(*vs);cnf.atmost(vs,1)
  for j,(z,x) in enumerate(xs):
   a=[w for w,(b,e) in zip(vs,opts) if b>>j&1]
   if not a:cnf.add(-v(z,x));continue
   cnf.add(-v(z,x),*a)
   for w in a:cnf.add(-w,v(z,x))
  ex=[w for w,(b,e) in zip(vs,opts) if e]
  if ex:extras.append(cnf.lor(ex))
 if slack:cnf.add(*extras);cnf.atmost(extras,1)
 for z in outside:
  cnf.add(*(v(z,x) for x in X))
  for x in X:cnf.add(*(a+1 for a in A[27*z+x]))
 if cut:
  U={(z,x):-cnf.lor(v(z,y) for y in X if B[x]>>y&1) for z in Y for x in X}
  lib.cuts(cnf,U,v)
  # Outside group incidence bounds; each layer sees only the fixed low group
  # and the other outside group. The total budget is 24.
  for G in lib.G:
   if tuple(G)==T:continue
   xs=[v(z,x) for z in G for x in X]
   for z in G:cnf.atmost(xs+[U[z,x] for x in X],24)
 cnf.dump(path);return cnf.nv,len(cnf.clauses),[len(o) for _,o in D]

def solve(case,args):
 m,i,C=case;r={'m':m,'case':i,'masks':C}
 with tempfile.TemporaryDirectory(prefix='rot3t-',dir=args.tmp) as t:
  p=pathlib.Path(t);cnf=p/'input.cnf';lrat=p/'proof.lrat';nv,nc,opts=make(case,cnf,args.cut);r.update(nv=nv,nc=nc,options=opts,cnf_sha256=core.sha(cnf))
  cmd=[args.cadical,'--lrat','-t',str(args.seconds),str(cnf),str(lrat)]
  rr=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  if rr.returncode==10:r.update(status='SAT',code=core.verify_sat(rr.stdout));return r
  if rr.returncode!=20:r.update(status='UNKNOWN',exit=rr.returncode);return r
  r.update(proof_bytes=lrat.stat().st_size,proof_sha256=core.sha(lrat))
  a=subprocess.run([args.lean,'--run',str(args.checker),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  r['status']='UNSAT_LRAT' if a.returncode==0 and 'LRAT VERIFIED' in a.stdout else 'CHECK_FAILED';r['check']=a.stdout[-500:]
  return r
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=120);p.add_argument('--jobs',type=int,default=1);p.add_argument('--cases');p.add_argument('--cut',type=int,default=0);p.add_argument('--sum',type=int,default=3);p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('rotation_lrat.lean'));p.add_argument('--tmp');args=p.parse_args()
 m=(1,1,1) if args.sum==3 else (1,1,2)
 C=[(m,i,c) for i,c in enumerate(core.cases(m)) if not args.cases or str(i) in args.cases.split(',')];print(json.dumps({'cases':len(C)}),flush=True)
 with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
  for f in concurrent.futures.as_completed([ex.submit(solve,c,args) for c in C]):print(json.dumps(f.result(),sort_keys=True),flush=True)
