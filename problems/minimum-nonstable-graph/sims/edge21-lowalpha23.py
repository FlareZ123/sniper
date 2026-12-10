#!/usr/bin/env python3
"""New m=21 driver for A108's exact coefficient-box/dual engine.
Use the unchanged pinned engine d779492f0bf6440ea1a270c646c55acb89c51275.
Discovery is optional; replay checks every supplied integer dual.
"""
from pathlib import Path
import importlib.util,sys,argparse,json,hashlib,zlib,base64
s=importlib.util.spec_from_file_location('a108',Path(__file__).with_name('edge20-all-m-agent108.py'))
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
p=argparse.ArgumentParser();p.add_argument('--nmin',type=int,default=13);p.add_argument('--nmax',type=int,default=22);p.add_argument('--rmin',type=int,default=4);p.add_argument('--rmax',type=int,default=8);p.add_argument('--discover',action='store_true');p.add_argument('--certs');p.add_argument('--out');p.add_argument('--m',type=int,default=21);args=p.parse_args()
assert __debug__ and 13<=args.nmin<=args.nmax<=22 and 4<=args.rmin<=args.rmax<=8 and args.m>=args.nmax-1
old=A.loadcerts(args.certs) if args.certs else {};out={};unresolved=[];tot=[0]*4
for n in range(args.nmin,args.nmax+1):
 for r in range(args.rmin,min(n-1,args.rmax)+1):
  # r<=3 is impossible for n>=13 and m<=21 by Turan/Maclaurin.
  m=args.m;t=n-r;cnt=steps=good=nc=0
  for e in range(min(A.C(t,2),m-max(r,t))+1):
   key=f'{n},{r},{m},{e}';cnt+=1;certs=old.get(key,[])
   if certs:s,g,b,certs=A.runlp(n,r,m,e,certs=certs,discover=args.discover)
   else:
    s,g,b=A.run(n,r,m,e,10000)
    if b is not None:s,g,b=A.runcuts(n,r,m,e,30000,3)
    if b is not None:s,g,b,certs=A.runlp(n,r,m,e,discover=args.discover)
   if certs:out[key]=certs
   if b is not None:unresolved.append((key,b));print('UNRESOLVED',key,b,flush=True)
   steps+=s;good+=g;nc+=len(certs)
  tot=[a+b for a,b in zip(tot,[cnt,steps,good,nc])]
  print(f'n={n} r={r} cells={cnt} nodes={steps} stable_boxes={good} exact_duals={nc}',flush=True)
raw=json.dumps(out,separators=(',',':'),sort_keys=True).encode();packed=base64.b64encode(zlib.compress(raw,9)).decode()
if args.out:Path(args.out).write_text(packed+'\n' if args.out.endswith('.b64') else raw.decode()+'\n')
print('TOTAL cells,nodes,stable_boxes,exact_duals:',tot,'unresolved:',len(unresolved),flush=True)
print('CERT_SHA256',hashlib.sha256(raw).hexdigest(),'compressed_base64_bytes',len(packed),flush=True)
if unresolved:raise SystemExit(1)
print('PASS: exact exclusion',flush=True)
