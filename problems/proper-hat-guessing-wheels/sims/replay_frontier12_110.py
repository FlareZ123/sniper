#!/usr/bin/env python3
"""Reproduce the 73 additional twelve-edge exclusions; use existing pinned census."""
import argparse, concurrent.futures as cf, hashlib, json, os, pathlib, re, subprocess as sp, sys
from replay_frontier110 import MANIFEST as OLD14
from replay_frontier13_110 import MANIFEST as OLD13, has_k23
from replay_frontier110 import parse
HERE=pathlib.Path(__file__).resolve().parent
MANIFEST='4:ends:4397 5:center:81832 6:center:47621 7:center:56573 10:center:29378 12:coupled:122282 17:center:28601 18:center:24679 20:center:115075 25:center:58034 30:center:60681 32:center:55474 36:center:47707 79:coupled:142176 123:center:30573 125:center:26451 133:center:53047 137:center:10635 138:center:29429 143:center:44431 144:center:9082 146:center:7877 148:center:6466 154:center:14105 160:center:26515 161:center:8484 162:center:4439 165:center:2404 168:ends:5533 177:center:12983 178:center:7354 181:center:13999 190:center:11398 191:center:4314 193:center:7164 194:center:3484 195:center:6670 197:center:6832 209:center:7965 210:center:30039 211:center:8977 230:ends:3711 231:center:11880 232:ends:4502 233:center:5342 234:center:114060 239:center:48029 240:center:9158 242:center:16653 246:center:8994 247:center:27778 248:center:5932 249:center:41162 254:center:9698 256:center:4177 257:center:5970 258:center:5237 293:center:6279 294:center:10089 295:center:5366 299:center:19363 300:center:30534 318:center:116984 319:center:3417 320:center:5858 321:center:4403 323:center:7526 326:center:14742 330:center:4790 333:center:4367 334:center:5403 337:center:8523 338:center:10237'
PIN='743b9edfc58263831455e3c1861aa76e44301d12bcec0bcda6c7e716b3468d1c'
def sha(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
def run(task):
 i,es,mode,expected,out,timeout=task
 name=out/f'{i}_{mode}'
 sp.run([sys.executable,str(HERE/'p5_block_modes110.py'),es,str(name),mode],check=True,capture_output=True)
 cnf=str(name)+'.cnf';lrat=str(name)+'.lrat'
 r=sp.run([os.environ.get('CADICAL','cadical'),'--lrat',cnf,lrat],capture_output=True,timeout=timeout)
 assert r.returncode==20,(i,r.returncode)
 r=sp.run([os.environ.get('LEAN','lean'),'--error=hasSorry','--run',str(HERE/'P5GlobalCheck110.lean'),cnf,lrat],capture_output=True,text=True,timeout=timeout,check=True)
 m=re.search(r'PASS (\d+) clauses (\d+) actions',r.stdout);assert m,(i,r.stdout)
 rec=dict(index=i,edges=es,mode=mode,clauses=int(m[1]),actions=int(m[2]),cnf=sha(cnf),lrat=sha(lrat))
 print('PASS',i,mode,rec['actions'],'recorded',expected,flush=True)
 for f in (cnf,lrat,str(name)+'.keys'):pathlib.Path(f).unlink()
 return rec
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',required=True,type=pathlib.Path);ap.add_argument('--jobs',type=int,default=3);ap.add_argument('--timeout',type=int,default=600);ap.add_argument('--coverage-only',action='store_true');a=ap.parse_args()
 out=a.out.resolve();out.mkdir(parents=True,exist_ok=True)
 sp.run(['g++','-O3','-std=c++17',str(HERE/'p5_frontier110.cpp'),'-o',str(out/'census')],check=True)
 with open(out/'layer12.txt','w') as f:sp.run([str(out/'census'),'12'],stdout=f,check=True)
 assert sha(out/'layer12.txt')==PIN
 layer=[l.strip() for l in (out/'layer12.txt').read_text().splitlines()]
 old={int(x.split(':')[0]) for m in (OLD14,OLD13) for x in m[12].split()}
 free={i for i,es in enumerate(layer) if not has_k23(parse(es))}
 jobs=[]
 for row in MANIFEST.split():
  i,mode,n=row.split(':');i=int(i);jobs.append((i,layer[i],mode,int(n),out,a.timeout))
 new={t[0] for t in jobs}
 assert len(layer)==339 and len(free)==151 and len(old&free)==43 and len(new)==len(jobs)==73 and new<=free-old
 residual=sorted(free-old-new);assert len(residual)==35
 print('remaining',residual,'(conditional on replay)',flush=True)
 if a.coverage_only:return
 with cf.ThreadPoolExecutor(a.jobs) as ex:rs=list(ex.map(run,jobs))
 (out/'receipts.json').write_text(json.dumps(rs,indent=2)+'\n')
 print('ALL CHECKED',len(rs),'actions',sum(r['actions'] for r in rs))
if __name__=='__main__':main()
