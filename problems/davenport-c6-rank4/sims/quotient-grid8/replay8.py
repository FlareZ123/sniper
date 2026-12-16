"""Exact replay of the four quotient-shape obstructions and exceptional domain.
Usage: python replay8.py [--jobs N] [--bounded-only]
Requires Python 3 and a GNU-compatible C++17 compiler; uses no external data.
"""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse, re, subprocess, sys, tempfile

SRC=Path(__file__).resolve().parent
BOUND=(454,301,1136,3098)
LARGE=(1054,584,2182,7020)


def run(cmd,cwd):
 return subprocess.run(cmd,cwd=cwd,check=True,text=True,capture_output=True).stdout


def main():
 p=argparse.ArgumentParser();p.add_argument('--jobs',type=int,default=4);p.add_argument('--bounded-only',action='store_true');a=p.parse_args()
 assert a.jobs>=1
 with tempfile.TemporaryDirectory(prefix='quotient-grid8-') as tmp:
  tmp=Path(tmp)
  for name in ('degree4_grid8','exceptional8'):
   run(['g++','-O3','-std=c++17',str(SRC/(name+'.cpp')),'-o',str(tmp/name)],tmp)
  print(run([sys.executable,str(SRC/'quotient_profiles8.py'),'3'],tmp),end='',flush=True)
  work=[(s,i,min(i+50,n),'') for s,n in enumerate(BOUND) for i in range(0,n,50)]
  if not a.bounded_only:
   print(run([sys.executable,str(SRC/'quotient_profiles8.py'),'13'],tmp),end='',flush=True)
   work += [(s,i,min(i+50,n),'large') for s,n in enumerate(LARGE) for i in range(0,n,50)]
  for ns,suffix in [(BOUND,'')]+([] if a.bounded_only else [(LARGE,'large')]):
   for s,n in enumerate(ns):assert len((tmp/f'profiles{s}{suffix}.txt').read_text().splitlines())==n
  def check(task):
   s,i,j,suf=task
   out=run([str(tmp/'degree4_grid8'),str(s),str(i),str(j),suf],tmp)
   lines=out.splitlines();assert len(lines)==j-i+1 and lines[-1]==f'shape={s} pass=0 excluded={j-i}',out
   for index,line in zip(range(i,j),lines[:-1]):
    assert line.startswith(f'{index} EXCLUDED ') and re.search(r' certificate=[1-9][0-9]*$',line),line
   return task
  total={}
  with ThreadPoolExecutor(max_workers=a.jobs) as ex:
   for s,i,j,suf in ex.map(check,work):
    total[s,suf]=total.get((s,suf),0)+j-i
    print(f'{s}{suf} [{i},{j}) dual certificates PASS',flush=True)
  assert all(total[s,'']==n for s,n in enumerate(BOUND))
  if not a.bounded_only:assert all(total[s,'large']==n for s,n in enumerate(LARGE))
  out=run([str(tmp/'exceptional8')],tmp);print(out,end='')
  assert 'total_zero=49656 excluded=49656 survivors=0' in out
  print('All requested profiles and the exceptional domain: PASS')

if __name__=='__main__':main()
