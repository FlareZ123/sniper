"""Replay the complete even high-order exclusion, using integer and RUP checks.
Requires Python, libz3.so.4, and C++17 compiler. Solver is untrusted.
"""
import base64,gzip,hashlib,json,os,subprocess,sys,tempfile
from pathlib import Path
import strict16 as v
from direct import Model,solve
HERE=Path(__file__).resolve().parent
MODES={
3:'1101:d 1102:d 1111:d 1112:d',
4:'0110:n 0230:d 1101:d 1102:d 1111:d 1112:d 1201:d 1202:d 1211:d 1212:d 1220:d 1221:d 1222:d 1230:d 1231:d 1232:n',
5:'0220:d 0230:d 0340:d 1101:d 1102:d 1111:d 1112:n 1202:d 1210:d 1211:d 1212:n3 1220:d 1221:d 1222:n 1230:d 1231:d 1232:s3 1241:d 1242:d',
6:'0220:d 0230:d 0330:d 0340:d 0350:n 1101:d 1111:d 1112:d 1210:d 1211:d 1212:d 1220:d 1221:d 1222:d 1230:d 1231:d 1232:d 1241:s13 1242:n7',
7:'0230:d 0330:n 0340:d 0350:d 1211:d 1212:n 1220:s13 1221:n 1222:n29 1230:d 1231:d 1232:split 1241:n',
8:'0230:d 0340:d 0350:n 1211:d 1220:n 1221:d 1230:n 1231:d 1232:n3',
}
COUNTS=[(4,0,1),(12,0,56),(20,4,301),(16,16,628),(17,19,1271),(18,19,2403),(24,13,6794),(28,9,14845)]
def modes(k):return {tuple(map(int,x)):y for x,y in (q.split(':') for q in MODES.get(k,'').split())}
def certificates(k):
 p=HERE/f'certs{k}.json'
 if p.exists():return json.loads(p.read_bytes())
 p=HERE/f'certs{k}.json.gz.b64'
 if p.exists():return json.loads(gzip.decompress(base64.b64decode(p.read_bytes())))
 if k<8 and (HERE/'certs1-7.json.gz.b64').exists():
  return json.loads(gzip.decompress(base64.b64decode((HERE/'certs1-7.json.gz.b64').read_bytes())))[k-1]
 with tempfile.TemporaryDirectory() as d:
  subprocess.run([sys.executable,str(HERE/'search.py'),str(k)],cwd=d,check=True)
  return json.loads((Path(d)/f'certs{k}.json').read_bytes())
def profile_check(k):
 certs=certificates(k);seen=set();n=0
 for kk,p,case,cert in certs:
  p=tuple(p);assert kk==k and not case and p not in seen;seen.add(p)
  num,gap=v.verify(k,p,(),cert);n+=num
 md=modes(k);assert not seen.intersection(md) and seen.union(md)==set(v.profiles(k))
 assert (len(seen),len(md),n)==COUNTS[k-1],(k,len(seen),len(md),n)
 print('PROFILE PASS',k,len(seen),len(md),n,flush=True)
 return md
def set_mode(mode):
 for var in ['NOMIN','STRONG','SEED']:os.environ.pop(var,None)
 if mode[0]=='n':os.environ['NOMIN']='1'
 if mode[0]=='s':os.environ['STRONG']='1'
 if len(mode)>1:os.environ['SEED']=mode[1:]
def direct_check(k,p,mode,branch,d,rup):
 set_mode(mode);M=Model(k,p,2);F=M.F
 if branch is not None:F.add(M.edge(k,k+1)*(1 if branch else -1))
 prefix=str(Path(d)/'check');F.dimacs(prefix+'.cnf')
 sha=hashlib.sha256(Path(prefix+'.cnf').read_bytes()).hexdigest()
 r,_=solve(F,prefix,120000);assert r=='unsat',(k,p,mode,branch,r)
 subprocess.run([str(rup),prefix+'.cnf',prefix+'.drat'],check=True)
 print('DIRECT PASS',k,p,mode,branch,sha,flush=True)
 for suffix in ['.cnf','.drat']:Path(prefix+suffix).unlink()
if __name__=='__main__':
 args=[x for x in sys.argv[1:] if x!='--profiles-only'];ks=list(map(int,args)) or list(range(1,9))
 with tempfile.TemporaryDirectory() as d:
  rup=Path(d)/'rup'
  if '--profiles-only' not in sys.argv:subprocess.run(['g++','-O2','-std=c++17',str(HERE/'rup.cpp'),'-o',str(rup)],check=True)
  for k in ks:
   for p,mode in profile_check(k).items():
    if '--profiles-only' in sys.argv:continue
    if mode=='split':
     direct_check(k,p,'d',0,d,rup);direct_check(k,p,'n11',1,d,rup)
    else:direct_check(k,p,mode,None,d,rup)
 print('PASS requested even orders',ks)
