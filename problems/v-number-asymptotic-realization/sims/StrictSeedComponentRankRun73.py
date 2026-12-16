"""Generate and independently replay exact certificates, preserving OPEN leaves."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1';os.environ['MKL_NUM_THREADS']='1'
import json,sys,time,hashlib,subprocess,argparse
from pathlib import Path
from multiprocessing import Pool
import StrictSeedComponentRank73 as lp

def intervals(S=None,A=None):
 args=[str(Path('./sixrank25').resolve()),'0']
 if S is not None:args.extend([format(S,'x'),format(A,'x')])
 p=subprocess.run(args,capture_output=True,text=True,check=True)
 if 'status COMPLETE' not in p.stderr:raise RuntimeError(p.stderr)
 return p.stdout.splitlines()

def check_leaf(line,level,c):
 _,M,b,_=lp.matrix(line,level)
 if not lp.check_matrix(M,b,c):raise RuntimeError(('invalid exact certificate',line,level))

def worker(arg):
 i,line,levels=arg;level,c=lp.propose(line,levels)
 if level is not None:
  check_leaf(line,level,c)
  return i,level,c
 return i,None,None

def verifier(arg):
 i,line,level,c=arg;check_leaf(line,level,c);return i

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--jobs',type=int,default=3);p.add_argument('--levels',type=int,nargs='+',default=[1,2,3]);p.add_argument('--census',type=Path);p.add_argument('--out',type=Path,default=Path('component-root.jsonl'));p.add_argument('--verify',action='store_true');p.add_argument('--indices',type=Path);p.add_argument('--limit',type=int);a=p.parse_args();st=time.monotonic()
 lines=a.census.read_text().splitlines() if a.census else intervals()
 selected=list(map(int,a.indices.read_text().split())) if a.indices else list(range(len(lines)))
 if a.limit is not None:selected=selected[:a.limit]
 print('root census',len(lines),'selected',len(selected),'digest',hashlib.sha256(('\n'.join(lines)+'\n').encode()).hexdigest(),flush=True)
 if a.verify:
  data={}
  for line in a.out.read_text().splitlines():
   i,l,c=json.loads(line);assert i not in data;data[i]=(l,c)
  assert set(data)==set(selected);closed=[i for i in selected if data[i][0] is not None];assert all(data[i][1] is None for i in selected if i not in closed)
  with Pool(a.jobs) as pool:
   for k,i in enumerate(pool.imap_unordered(verifier,[(i,lines[i],*data[i]) for i in closed],chunksize=8),1):
    if k%1000==0:print('verified',k,round(time.monotonic()-st),flush=True)
  print('EXACT REPLAY',len(closed),'OPEN',len(selected)-len(closed),flush=True);return
 counts={};opened=[]
 with Pool(a.jobs) as pool,a.out.open('w',buffering=1) as out:
  for k,(i,l,c) in enumerate(pool.imap_unordered(worker,[(i,lines[i],tuple(a.levels)) for i in selected],chunksize=4),1):
   out.write(json.dumps([i,l,c],separators=(',',':'))+'\n');counts[l]=counts.get(l,0)+1
   if l is None:opened.append(i)
   if k%250==0:print('checked',k,'counts',counts,'elapsed',round(time.monotonic()-st),flush=True)
 print('FINISHED',counts,'OPEN',len(opened),'elapsed',round(time.monotonic()-st),flush=True)
 a.out.with_suffix('.open').write_text(''.join(f'{i}\n' for i in sorted(opened)))
if __name__=='__main__':main()
