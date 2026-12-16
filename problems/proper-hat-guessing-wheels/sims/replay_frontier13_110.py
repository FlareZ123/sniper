#!/usr/bin/env python3
"""Reproduce K2,3 exclusion and the complete 13-edge exclusion.
Use Lean 4.36.0-rc2 (lean, leanc), g++ and CaDiCaL 2.1.2 on PATH.
"""
import argparse, concurrent.futures as cf, hashlib, itertools as I, json, os, pathlib, re, subprocess
from p5_shared110 import graph, run
from replay_frontier110 import parse, canon
HERE=pathlib.Path(__file__).resolve().parent
PINS={12:'743b9edfc58263831455e3c1861aa76e44301d12bcec0bcda6c7e716b3468d1c',13:'3756ca4e602c405d8515d0602ebd5af2687490f85d2e4ae13492596914722715'}
NO23PIN='a43fddf3490e2b45356417c0568b63297ad8da9540c5261df197852509c7fed4'
MANIFEST={12:'3:coupled:1171923 31:center:24964 37:full:2532929 38:coupled:1104152 48:coupled:1149847 50:ends:2917 51:center:9911 147:ends:2768 153:center:24515 171:center:30243 183:center:5871 185:center:7103 186:center:7492 241:center:3575 259:center:10700 292:center:5313 298:center:4272 328:center:9632 329:center:2541',13:'2:full:1125216 99:coupled:739713 100:full:1144055 101:coupled:1100726 121:coupled:918717 164:full:1142070'}
K23='02 03 04 12 13 14'

def sha(p):
 h=hashlib.sha256()
 with open(p,'rb') as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()

def has_k23(es):
 N=[set() for _ in range(10)]
 for i,j in es:N[i].add(j);N[j].add(i)
 return any(len(N[i]&N[j])>=3 for i,j in I.combinations(range(10),2))

def check(t):
 n,i,es,mode,expected,out,timeout=t
 base=out/f'{n}_{i}';base.mkdir(exist_ok=True)
 name=str(base/mode)
 st,nv,nc,tm=run(graph(parse(es)),mode,name,timeout=timeout,certificate=True)
 if st!='UNSAT':raise RuntimeError((n,i,st))
 chunks=base/'chunks'
 chunks.mkdir(exist_ok=True)
 if list(chunks.iterdir()):raise RuntimeError('chunk directory not empty')
 subprocess.run([str(out/'split'),name+'.lrat',str(chunks),'4194304'],check=True,capture_output=True)
 r=subprocess.run([str(out/'checker'),name+'.cnf',*[str(p) for p in sorted(chunks.glob('*.lrat'))]],check=True,capture_output=True,text=True,timeout=timeout)
 m=re.search(r'PASS (\d+) clauses (\d+) actions in (\d+) chunks',r.stdout);assert m and int(m[1])==nc
 rec={'edges':es,'status':'UNSAT_CHECKED','mode':mode,'variables':nv,'clauses':nc,'actions':int(m[2]),'cnf':sha(name+'.cnf'),'lrat':sha(name+'.lrat')}
 print(n,i,mode,'PASS',rec['actions'],'recorded',expected,flush=True)
 for p in chunks.glob('*.lrat'):p.unlink()
 pathlib.Path(name+'.cnf').unlink();pathlib.Path(name+'.lrat').unlink()
 return rec

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',required=True,type=pathlib.Path);ap.add_argument('--jobs',type=int,default=3);ap.add_argument('--timeout',type=int,default=1200);ap.add_argument('--coverage-only',action='store_true');a=ap.parse_args();out=a.out.resolve();out.mkdir(parents=True,exist_ok=True)
 os.environ.setdefault('CADICAL','cadical')
 subprocess.run(['g++','-O3','-std=c++17',str(HERE/'p5_frontier110.cpp'),'-o',str(out/'census')],check=True)
 tasks=[];layers={};proved={}
 for n in (12,13):
  p=out/f'frontier{n}.txt'
  with p.open('w') as w:subprocess.run([str(out/'census'),str(n)],stdout=w,check=True)
  assert sha(p)==PINS[n],(n,sha(p));layers[n]=[l.strip() for l in p.read_text().splitlines()];proved[n]=set()
  for item in MANIFEST[n].split():
   idx,mode,expected=item.split(':');idx=int(idx);es=layers[n][idx];proved[n].add(canon(parse(es)));tasks.append((n,idx,es,mode,int(expected),out,a.timeout))
 p=out/'frontier13no23.txt'
 with p.open('w') as w:subprocess.run([str(out/'census'),'13','1'],stdout=w,check=True)
 assert sha(p)==NO23PIN
 no23=[l for l in layers[13] if not has_k23(parse(l))]
 assert no23==[l.strip() for l in p.read_text().splitlines()]
 assert len(layers[12])==339 and len(layers[13])==234 and len(no23)==68 and len(tasks)==25
 for es in no23:
  ss=parse(es);assert canon(ss) in proved[13] or any(canon(t) in proved[12] for t in I.combinations(ss,12)),es
 print('234/234 covered: 166 containing K2,3, 68 covered by 25 additional proofs (conditional until replay)',flush=True)
 if a.coverage_only:return
 subprocess.run(['g++','-O3','-std=c++17',str(HERE/'split_lrat110.cpp'),'-o',str(out/'split')],check=True)
 lean=os.environ.get('LEAN','lean');leanc=os.environ.get('LEANC','leanc')
 subprocess.run([lean,'-c',str(out/'checker.c'),str(HERE/'P5StreamCheck110.lean')],check=True)
 subprocess.run([leanc,'-O3','-o',str(out/'checker'),str(out/'checker.c')],check=True)
 tasks.insert(0,(6,0,K23,'full',4517476,out,a.timeout))
 with cf.ProcessPoolExecutor(a.jobs) as ex:rs=list(ex.map(check,tasks))
 (out/'receipts.json').write_text(json.dumps(rs,indent=2)+'\n')
 print('ALL CHECKED',len(rs),'actions',sum(x['actions'] for x in rs))
if __name__=='__main__':main()
